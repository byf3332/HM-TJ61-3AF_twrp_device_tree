# SPDX-License-Identifier: Apache-2.0

# AOSP looks up BoardConfig.mk under a directory named for TARGET_DEVICE.
include $(dir $(lastword $(MAKEFILE_LIST)))../BoardConfig.mk
