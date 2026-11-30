import subprocess
import sys
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent


def test_verify_catalog_script():
    res = subprocess.run(
        [sys.executable, str(ROOT / "scripts" / "verify-catalog.py")],
        capture_output=True,
        text=True,
        check=False,
    )
    assert res.returncode == 0, res.stderr + res.stdout
    assert "85 verified repos" in res.stdout


def test_install_shell_syntax_and_dry_run():
    syntax = subprocess.run(["bash", "-n", str(ROOT / "scripts" / "install.sh")], capture_output=True, text=True)
    assert syntax.returncode == 0, syntax.stderr

    dry = subprocess.run(
        ["bash", str(ROOT / "scripts" / "install.sh"), "--profile", "video", "--dry-run", "--merge-mcp", "minimal-swe"],
        capture_output=True,
        text=True,
    )
    assert dry.returncode == 0, dry.stderr
    assert "[dry-run]" in dry.stdout
    assert "video-editor-studio" in dry.stdout
