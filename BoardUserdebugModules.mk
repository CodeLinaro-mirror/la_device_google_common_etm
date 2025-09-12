#
# Copyright (C) 2024 The Android Open-Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# ETM hardware can't be enabled on user builds. So only ship ETM kernel modules on
# USERDEBUG/ENG builds.

ifneq (,$(filter userdebug eng, $(TARGET_BUILD_VARIANT)))

ifeq ($(TARGET_LINUX_KERNEL_VERSION),5.15)
    BOARD_VENDOR_KERNEL_MODULES += device/google/common/etm/5_15/coresight.ko \
                                   device/google/common/etm/5_15/coresight-etm4x.ko \
                                   device/google/common/etm/5_15/coresight-funnel.ko \
                                   device/google/common/etm/5_15/coresight-tmc.ko

else ifeq ($(TARGET_LINUX_KERNEL_VERSION),6.1)
    BOARD_VENDOR_KERNEL_MODULES += device/google/common/etm/6_1/coresight.ko \
                                   device/google/common/etm/6_1/coresight-etm4x.ko \
                                   device/google/common/etm/6_1/coresight-funnel.ko \
                                   device/google/common/etm/6_1/coresight-tmc.ko

else ifeq ($(TARGET_LINUX_KERNEL_VERSION),6.6)
    BOARD_VENDOR_KERNEL_MODULES += device/google/common/etm/6_6/coresight.ko \
                                   device/google/common/etm/6_6/coresight-etm4x.ko \
                                   device/google/common/etm/6_6/coresight-funnel.ko \
                                   device/google/common/etm/6_6/coresight-tmc.ko

else ifeq ($(TARGET_LINUX_KERNEL_VERSION),6.12)
    BOARD_VENDOR_KERNEL_MODULES += device/google/common/etm/6_12/coresight.ko \
                                   device/google/common/etm/6_12/coresight-etm4x.ko \
                                   device/google/common/etm/6_12/coresight-funnel.ko \
                                   device/google/common/etm/6_12/coresight-tmc.ko

endif

endif
