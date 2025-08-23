-- Copyright (c) 2025 Huawei Technologies Co., Ltd.
-- openUBMC is licensed under Mulan PSL v2.
-- You can use this software according to the terms and conditions of the Mulan PSL v2.
-- You may obtain a copy of Mulan PSL v2 at: http://license.coscl.org.cn/MulanPSL2
-- THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
-- EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
-- MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
-- See the Mulan PSL v2 for more details.

local upgrade_service = require 'service.upgrade_service'
local lu = require 'luaunit'
local bios_factory = require 'factory.bios_factory'
local PATH<const> = '/bmc/kepler/Systems/1/'
local SYS_ID<const> = 1
local task_mgmt = require 'mc.mdb.task_mgmt'

TestUpgradeService = {}

function TestUpgradeService:test_set_collection()
    local mock = bios_factory.get_service
    bios_factory.get_service = function (...)
        return {
            bios_object_collection = {'test'}
        }
    end
    local ret, _ = pcall(upgrade_service.set_collection, upgrade_service, SYS_ID)
    lu.assertEquals(ret, true)

    local ret, _ = pcall(upgrade_service.set_collection, upgrade_service, nil)
    lu.assertEquals(ret, true)
    bios_factory.get_service = mock
end

function TestUpgradeService:test_pre_download_action()
    local ret, _ = pcall(upgrade_service.download_multi_bios, upgrade_service, "task_id", nil)
    lu.assertEquals(ret, false)
end
