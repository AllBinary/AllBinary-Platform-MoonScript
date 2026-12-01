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
AdvertisementCampaigns = {}
package.loaded['org.allbinary.business.advertisement.campaign.AdvertisementCampaigns'] = AdvertisementCampaigns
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AdvertisementInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementInterface')
AdvertisementsInterface = java_lazy('org.allbinary.business.advertisement.AdvertisementsInterface')
AdvertisementSearchInterface = java_lazy('org.allbinary.business.advertisement.search.AdvertisementSearchInterface')
AdvertisementCampaignsInterface = require('org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface')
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
AdvertisementCampaigns.__index = AdvertisementCampaigns
AdvertisementCampaigns.className = 'AdvertisementCampaigns'
AdvertisementCampaigns.javaClassName = 'org.allbinary.business.advertisement.campaign.AdvertisementCampaigns'
AdvertisementCampaigns.java_implements = ' AdvertisementCampaignsInterface '
AdvertisementCampaigns.java_interfaces = ->
  return {AdvertisementCampaignsInterface}
AdvertisementCampaigns._init_fields = =>
  if self.advertisementsVector == nil
    self.advertisementsVector = nil
  return
AdvertisementCampaigns._jinit = (self, vector) ->
  AdvertisementCampaigns._init_fields(self)
  self.advertisementsVector = self.advertisementsVector
  return self
AdvertisementCampaigns.new = (...) ->
  self = setmetatable({}, AdvertisementCampaigns)
  AdvertisementCampaigns._jinit(self, ...)
  return self
AdvertisementCampaigns.add = (advertisementInterface) =>
  self.advertisementsVector\add(advertisementInterface)
  return
AdvertisementCampaigns.get = (index) =>
  return self.advertisementsVector\get(index)
AdvertisementCampaigns.size = =>
  return self.advertisementsVector\size()
AdvertisementCampaigns.isEnabled = =>
  return true
AdvertisementCampaigns.search = (advertisementSearchInterface) =>
  return nil
return AdvertisementCampaigns

