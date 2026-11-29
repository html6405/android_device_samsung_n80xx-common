# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

import sys
from pathlib import Path


blob = Path(sys.argv[1])
data = blob.read_bytes()
legacy = b"/data/data/com.android.providers.telephony/"
mounted = b"/data/vendor/n8020-apn/"

for suffix in (
    b"databases/telephony.db",
    b"databases/nwk_info.db",
    b"shared_prefs/preferred-apn.xml",
):
    original = legacy + suffix + b"\0"
    replacement = mounted + suffix + b"\0"
    if len(replacement) > len(original) or data.count(original) != 1:
        raise SystemExit(f"Unexpected N8020 RIL path layout for {suffix!r}")
    data = data.replace(original, replacement.ljust(len(original), b"\0"), 1)

blob.write_bytes(data)
