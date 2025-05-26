-- Copyright (c) 2025 Huawei Technologies Co., Ltd.
-- openUBMC is licensed under Mulan PSL v2.
-- You can use this software according to the terms and conditions of the Mulan PSL v2.
-- You may obtain a copy of Mulan PSL v2 at:
--         http://license.coscl.org.cn/MulanPSL2
-- THIS SOFTWARE IS PROVIDED ON AN "AS IS" BASIS, WITHOUT WARRANTIES OF ANY KIND,
-- EITHER EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO NON-INFRINGEMENT,
-- MERCHANTABILITY OR FIT FOR A PARTICULAR PURPOSE.
-- See the Mulan PSL v2 for more details.

local class = require 'mc.class'
local system_info = require 'domain.system_info.system_info'

local CharacterInfo = class(system_info)

function CharacterInfo:ctor(cfg)
    self.cfg = cfg
end

function CharacterInfo:init()
    CharacterInfo.super.init(self)
    local data = ''
    if self.db_obj and self.db_obj[self.prop] then
        data = self.db_obj[self.prop]
    end
    self.data = data
end

return CharacterInfo