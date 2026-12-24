#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'vendor/oppo/sdm660-common',
]

blob_fixups: blob_fixups_user_type = {
    # No UI or GUI symbols are imported. IBase now lives in libhidlbase.
    'vendor/lib/libmmcamera2_stats_modules.so': blob_fixup()
        .remove_needed('libui.so')
        .remove_needed('libgui_vendor.so')
        .remove_needed('libhidltransport.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'R11s',
    'oppo',
    blob_fixups=blob_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(module, 'sdm660-common', module.vendor)
    utils.run()
