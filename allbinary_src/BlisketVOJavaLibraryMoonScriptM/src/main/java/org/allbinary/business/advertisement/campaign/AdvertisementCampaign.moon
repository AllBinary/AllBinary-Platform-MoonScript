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
-- package org.allbinary.business.advertisement.campaign
AdvertisementCampaign = {}
package.loaded['org.allbinary.business.advertisement.campaign.AdvertisementCampaign'] = AdvertisementCampaign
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
HashMap = java_lazy('java.util.HashMap')
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
AdvertisementsInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementsInterface')
AdvertisementSearchInterface = java_lazy('org.allbinary.business.advertisement.search.AdvertisementSearchInterface')
AdvertisementCampaignInterface = require('org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface')
AdvertisementCampaignData = java_lazy('org.allbinary.business.advertisement.campaign.AdvertisementCampaignData')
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
AdvertisementCampaign.__index = AdvertisementCampaign
AdvertisementCampaign.className = 'AdvertisementCampaign'
AdvertisementCampaign.javaClassName = 'org.allbinary.business.advertisement.campaign.AdvertisementCampaign'
AdvertisementCampaign.java_implements = ' AdvertisementCampaignInterface '
AdvertisementCampaign.java_interfaces = ->
  return {AdvertisementCampaignInterface}
AdvertisementCampaign._init_fields = =>
  if self.hashMap == nil
    self.hashMap = nil
  return
AdvertisementCampaign._jinit = (self, hashMap) ->
  AdvertisementCampaign._init_fields(self)
  self.hashMap = hashMap
  return self
AdvertisementCampaign.new = (...) ->
  self = setmetatable({}, AdvertisementCampaign)
  AdvertisementCampaign._jinit(self, ...)
  return self
AdvertisementCampaign.getComponent = =>
  return nil
AdvertisementCampaign.getName = =>
  return self.hashMap\get(AdvertisementCampaignData.getInstance().NAME)
AdvertisementCampaign.setComponentName = (name) =>
  self.hashMap\put(DynamicObjectData.NAME, name)
  return
AdvertisementCampaign.setName = (name) =>
  self.hashMap\put(AdvertisementCampaignData.getInstance().NAME, name)
  return
AdvertisementCampaign.search = (advertisementSearchInterface) =>
  return nil
return AdvertisementCampaign

