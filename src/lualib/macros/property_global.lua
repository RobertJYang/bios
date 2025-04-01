-- Copyright (c) 2024 Huawei Technologies Co., Ltd.
-- openUBMC is licensed under Mulan PSL v2.
-- You can use this software according to the terms and conditions of the Mulan PSL v2.
-- You may obtain a copy of Mulan PSL v2 at:
--         http://license.coscl.org.cn/MulanPSL2
-- THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
-- EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
-- MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
-- See the Mulan PSL v2 for more details.

local propery_method = require "macros.property_method_app"
local propery_def = require "macros.property_def"
local property_global = {}

property_global.G_FILE_PROPERTY_NAME = {
    propery_method.BIOS_FILE_DISPLAY_NAME,
    propery_method.BIOS_FILE_OPTION_NAME,
    propery_method.BIOS_FILE_CHANGE_NAME,
    '', '', '', '', '',
    propery_method.PROPERTY_BIOS_CLP_NAME,
    propery_method.PROPERTY_BIOS_CLP_RESP_NAME,
    '', '',
    propery_method.PROPERTY_BIOS_MENU_DATA,
    propery_method.SMBIOS_DIFF_FILE_NAME,
    '', '', '', '', '',
    '', '', '', '', '', '',
    propery_method.BIOS_FILE_REGISTRY_NAME,
    propery_method.BIOS_FILE_CURRENT_VALUE_NAME,
    propery_method.BIOS_FILE_SETTING_NAME,
    propery_method.BIOS_FILE_RESULT_NAME,
    '',
    propery_method.PROPERTY_BIOS_CMES_FILE_NAME,
    '', '', '', ''
}

property_global.G_BIOS_FILE_CHANGE = {}

property_global.G_BIOS_SETTING_FILE_STATE = propery_def.BIOS_SETTING_FILE_INEFFECTIVE
property_global.G_BIOS_FIRMWARE_CUSTOM_CONFIG = false
property_global.G_SET_BIOS_OPTION = 0
property_global.G_SET_BIOS_OPTION_FLAG = 0

return property_global