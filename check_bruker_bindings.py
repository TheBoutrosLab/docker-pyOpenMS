"""Verify the Bruker streaming bindings required by the DIA QC pipeline."""

from pyopenms import BrukerTimsFile


def main():
    """Check the streaming method and the frame-selection controls."""
    reader = BrukerTimsFile()
    if not callable(getattr(reader, "transform", None)):
        raise RuntimeError("BrukerTimsFile.transform is missing or not callable")

    config = BrukerTimsFile.Config()
    fields = ("load_ms2", "frame_id_min", "frame_id_max")
    missing = [field for field in fields if not hasattr(config, field)]
    if missing:
        raise RuntimeError(f"BrukerTimsFile.Config is missing: {', '.join(missing)}")


if __name__ == "__main__":
    main()
