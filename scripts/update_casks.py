#!/usr/bin/env python3
"""Check GitHub Releases for all Casks and update version/sha256 automatically."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CASKS_DIR = ROOT / "Casks"

URL_RE = re.compile(
    r'^\s*url\s+"https://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^"]+)"\s*$',
    re.MULTILINE,
)
VERSION_RE = re.compile(r'^(\s*version\s+")([^"]+)("\s*)$', re.MULTILINE)
SHA256_RE = re.compile(r'^(\s*sha256\s+")([0-9a-f]{64}|:no_check)("\s*)$', re.MULTILINE)


def github_headers() -> dict[str, str]:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "erjin-zhi-homebrew-tap-updater",
    }
    token = os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    return headers


def fetch_latest_release(owner: str, repo: str) -> dict:
    api_url = f"https://api.github.com/repos/{owner}/{repo}/releases/latest"
    req = urllib.request.Request(api_url, headers=github_headers())
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def extract_version_from_tag(tag_name: str, tag_template: str) -> str | None:
    pattern = re.escape(tag_template).replace(re.escape("#{version}"), r"(.+)")
    match = re.fullmatch(pattern, tag_name)
    return match.group(1) if match else None


def compute_remote_sha256(download_url: str) -> str:
    req = urllib.request.Request(
        download_url,
        headers={"User-Agent": "erjin-zhi-homebrew-tap-updater"},
    )
    digest = hashlib.sha256()
    with urllib.request.urlopen(req, timeout=120) as resp:
        while True:
            chunk = resp.read(65536)
            if not chunk:
                break
            digest.update(chunk)
    return digest.hexdigest()


def update_cask(path: Path, dry_run: bool = False) -> tuple[str, str, str] | None:
    content = path.read_text(encoding="utf-8")
    url_match = URL_RE.search(content)
    version_match = VERSION_RE.search(content)
    sha_match = SHA256_RE.search(content)

    if not (url_match and version_match and sha_match):
        print(f"[skip] {path.name}: could not parse url/version/sha256")
        return None

    owner, repo, tag_template, asset_template = url_match.groups()
    current_version = version_match.group(2)
    current_sha = sha_match.group(2)

    try:
        release = fetch_latest_release(owner, repo)
    except urllib.error.HTTPError as exc:
        print(f"[warn] {path.name}: GitHub API error {exc.code} for {owner}/{repo}", file=sys.stderr)
        return None

    tag_name = release.get("tag_name", "")
    latest_version = extract_version_from_tag(tag_name, tag_template)
    if not latest_version:
        print(
            f"[warn] {path.name}: latest tag {tag_name!r} does not match template {tag_template!r}",
            file=sys.stderr,
        )
        return None

    expected_asset = asset_template.replace("#{version}", latest_version)
    assets = {a["name"]: a for a in release.get("assets", [])}
    asset = assets.get(expected_asset)
    if not asset:
        print(
            f"[warn] {path.name}: release {tag_name} missing expected asset {expected_asset!r}",
            file=sys.stderr,
        )
        return None

    if latest_version == current_version:
        print(f"[ok]   {path.stem}: already up to date ({current_version})")
        return None

    download_url = asset["browser_download_url"]
    print(f"[diff] {path.stem}: {current_version} -> {latest_version} ({expected_asset})")
    if dry_run:
        return (path.stem, current_version, latest_version)

    new_sha = compute_remote_sha256(download_url)
    if new_sha == current_sha and latest_version == current_version:
        return None

    updated = VERSION_RE.sub(rf"\g<1>{latest_version}\g<3>", content, count=1)
    updated = SHA256_RE.sub(rf"\g<1>{new_sha}\g<3>", updated, count=1)
    path.write_text(updated, encoding="utf-8")
    print(f"[done] {path.stem}: updated to {latest_version} (sha256={new_sha})")
    return (path.stem, current_version, latest_version)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Only check for updates without writing files")
    args = parser.parse_args()

    updated_items: list[tuple[str, str, str]] = []
    for cask_file in sorted(CASKS_DIR.glob("*.rb")):
        result = update_cask(cask_file, dry_run=args.dry_run)
        if result:
            updated_items.append(result)

    summary = ", ".join(f"{name} {new}" for name, _, new in updated_items)
    github_output = os.environ.get("GITHUB_OUTPUT")
    if github_output:
        with open(github_output, "a", encoding="utf-8") as fh:
            fh.write(f"updated={'true' if updated_items else 'false'}\n")
            fh.write(f"summary={summary}\n")

    if updated_items:
        print(f"Updated: {summary}")
    else:
        print("All casks are up to date.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
