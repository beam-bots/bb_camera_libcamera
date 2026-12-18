# SPDX-FileCopyrightText: 2026 James Harton
#
# SPDX-License-Identifier: Apache-2.0

# `:rpicam` tests run `rpicam-vid` against a real camera, so they only pass on
# a Raspberry Pi with one attached.

# Every `assert_receive` here waits on another process - the sensor, its hub,
# the runtime - so the default 100 ms is a race under load, not an upper bound.
ExUnit.start(exclude: [:rpicam], assert_receive_timeout: 5_000)
