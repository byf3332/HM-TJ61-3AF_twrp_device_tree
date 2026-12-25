#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

(
    tree_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)" || exit 1
    android_top="${ANDROID_BUILD_TOP:-}"
    if [[ -z "$android_top" ]] && declare -F gettop >/dev/null; then
        android_top="$(gettop)"
    fi
    if [[ -z "$android_top" ]]; then
        printf '%s\n' 'HM-TJ61-3AF: unable to locate Android build root' >&2
        exit 1
    fi

    recovery_dir="$android_top/bootable/recovery"
    defaults_patch="$tree_dir/patches/default_locale.patch"
    if git -C "$recovery_dir" apply --reverse --check "$defaults_patch" 2>/dev/null; then
        exit 0
    fi
    git -C "$recovery_dir" apply "$defaults_patch"
)
