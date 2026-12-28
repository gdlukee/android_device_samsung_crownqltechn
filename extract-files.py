#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/samsung/crownqltechn',
    'device/samsung/sdm845-common',
    'hardware/qcom-caf/sm8250',
    'hardware/samsung',
    'vendor/qcom/opensource/dataservices',
    'vendor/qcom/opensource/display',
    'vendor/samsung/sdm845-common',
]

blob_fixups: blob_fixups_user_type = {
    (
        'vendor/lib/J12QS_libTsAe.so',
        'vendor/lib/J12QS_libTsAf.so',
        'vendor/lib/W08QS_libTsAeFront.so',
        'vendor/lib/W08QS_libTsAfFront.so',
    ): blob_fixup()
        .fix_soname(),
    'vendor/lib/J12QS_libTsPdafm.so': blob_fixup()
        .fix_soname()
        .add_needed('libshim_ion.so'),
    'vendor/lib/camera/components/com.ss.stats.pdlib.so': blob_fixup()
        .add_needed('libshim_ion.so'),
    'vendor/lib/lib_SoundBooster_ver950.so': blob_fixup()
        .add_needed('libcompiler_rt.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'crownqltechn',
    'samsung',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(module, 'sdm845-common')
    utils.run()
