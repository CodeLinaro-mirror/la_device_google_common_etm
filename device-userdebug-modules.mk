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

ifneq (,$(filter userdebug eng, $(TARGET_BUILD_VARIANT)))

ifneq ($(TARGET_LINUX_KERNEL_VERSION),5.10)

# Init files
PRODUCT_COPY_FILES += \
	device/google/common/etm/$(TARGET_BOARD_PLATFORM).init.etm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.etm.rc

# insmod files
PRODUCT_COPY_FILES += \
	device/google/common/etm/init.insmod.etm.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/init.insmod.etm.cfg

endif

endif
