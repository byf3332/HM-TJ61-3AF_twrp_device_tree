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
    for patch_name in default_locale.patch migrate_default_language.patch \
        migrate_default_clock.patch hide_advanced_actions.patch \
        hide_advanced_twrp_app.patch locked_screen_timeout.patch; do
        locale_patch="$tree_dir/patches/$patch_name"
        if ! git -C "$recovery_dir" apply --reverse --check "$locale_patch" 2>/dev/null; then
            git -C "$recovery_dir" apply "$locale_patch" || exit 1
        fi
    done
)
