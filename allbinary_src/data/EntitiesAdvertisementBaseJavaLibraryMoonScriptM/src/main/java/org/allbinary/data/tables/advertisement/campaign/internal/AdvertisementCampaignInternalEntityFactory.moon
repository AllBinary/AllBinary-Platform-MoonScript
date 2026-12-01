-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
-- 
-- By agreeing to this license you and any business entity you represent are
-- legally bound to the AllBinary Open License Version 1 legal agreement.
-- 
-- You may obtain the AllBinary Open License Version 1 legal agreement from
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository.
-- 
-- Created By: Travis Berthelot
-- 
-- Generated Code Do Not Modify
-- package org.allbinary.data.tables.advertisement.campaign.internal
AdvertisementCampaignInternalEntityFactory = {}
package.loaded['org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityFactory'] = AdvertisementCampaignInternalEntityFactory
require('java.lang.String')
local java_lazy
java_lazy = (name) ->
  jm_fn_1 = (_, key) ->
    return require(name)[key]
  jm_fn_2 = (_, key, value) ->
    require(name)[key] = value
    return
  return setmetatable({}, {__jmodule: name, __index: jm_fn_1, __newindex: jm_fn_2})
local java_real
java_real = (class_jm) ->
  metatable = type(class_jm) == 'table' and getmetatable(class_jm)
  if metatable and rawget(metatable, '__jmodule')
    return require(metatable.__jmodule)
  return class_jm
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AdvertisementCampaignInternalEntity = java_lazy('org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntity')
AdvertisementCampaignInternalEntityInterface = java_lazy('org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityInterface')
local java_idiv
java_idiv = (a, b) ->
  q = a / b
  if q < 0
    return math.ceil(q)
  return math.floor(q)
local java_int
java_int = (value) ->
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value < 0
    return math.tointeger(math.ceil(value))
  return math.tointeger(math.floor(value))
AdvertisementCampaignInternalEntityFactory.__index = AdvertisementCampaignInternalEntityFactory
AdvertisementCampaignInternalEntityFactory.className = 'AdvertisementCampaignInternalEntityFactory'
AdvertisementCampaignInternalEntityFactory.javaClassName = 'org.allbinary.data.tables.advertisement.campaign.internal.AdvertisementCampaignInternalEntityFactory'
AdvertisementCampaignInternalEntityFactory._jinit = (self) ->
  return self
AdvertisementCampaignInternalEntityFactory.new = (...) ->
  self = setmetatable({}, AdvertisementCampaignInternalEntityFactory)
  AdvertisementCampaignInternalEntityFactory._jinit(self, ...)
  return self
AdvertisementCampaignInternalEntityFactory.getInstance = ->
  logUtil = LogUtil.getInstance()
  jm_fn_3 = ->
    do
      return '__jreturn', AdvertisementCampaignInternalEntity.new()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, 'AdvertisementCampaignEntityFactory', commonStrings.GET_INSTANCE, e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AdvertisementCampaignInternalEntityFactory.CLASSNAME = 'org.allbinary.data.tables.AdvertisementCampaignEntity'
return AdvertisementCampaignInternalEntityFactory

