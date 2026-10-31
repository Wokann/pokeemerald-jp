#!/usr/bin/env python3
"""Compatibility entry point for the complete current M4A song converter.

The retired aggregate and its three special-case ownership fixes are no
longer inputs. The default and --check validate; --apply regenerates the
complete canonical song family after checking all existing bytes.
"""
from decompile_m4a_tracks import main

if __name__ == "__main__":
    main()
