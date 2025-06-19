-- Copyright (c) 2024 Huawei Technologies Co., Ltd.
-- openUBMC is licensed under Mulan PSL v2.
-- You can use this software according to the terms and conditions of the Mulan PSL v2.
-- You may obtain a copy of Mulan PSL v2 at:
--         http://license.coscl.org.cn/MulanPSL2
-- THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
-- EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
-- MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
-- See the Mulan PSL v2 for more details.

local bios_service = require 'service.bios_service'
local bios_enum = require 'bios.types.enums'
local lu = require 'luaunit'

TestBiosService = {}

function TestBiosService:test_write_data()
    local req = {}
    local data_opt = {}
    local info = {}
    data_opt.get_offset = function ()
        return 1
    end
    info.OffsetToWrite = 0
    local data = bios_service:write_data(req, info, data_opt, 1)
    lu.assertEquals(data.CompletionCode, bios_enum.BiosErrCode.BIOS_ERR_NORMALLY:value())
end

