-- Copyright (c) 2025 Huawei Technologies Co., Ltd.
-- openUBMC is licensed under Mulan PSL v2.
-- You can use this software according to the terms and conditions of the Mulan PSL v2.
-- You may obtain a copy of Mulan PSL v2 at:
--         http://license.coscl.org.cn/MulanPSL2
-- THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
-- EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
-- MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
-- See the Mulan PSL v2 for more details.

local IpmiCoreInterface = require 'stub_service.IpmiCoreInterface'

local childs = {}
local IpmiCore = {childs = childs}

local Mdb = require 'mc.mdb'

local TIpmiService = Mdb.register_object('/bmc/kepler/IpmiCore', {
    {name = 'IpmiServiceInterface', interface = IpmiCoreInterface.IIpmiServiceInterface}
})
IpmiCore.IpmiService = TIpmiService

function TIpmiService:ctor()
    self.path = '/bmc/kepler/IpmiCore'
end

return IpmiCore
