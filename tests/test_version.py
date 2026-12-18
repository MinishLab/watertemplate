from PACKAGE.version import __version__, __version_triple__


def test_version() -> None:
    """Test that the version string matches the version triple."""
    assert __version__ == ".".join(map(str, __version_triple__))
