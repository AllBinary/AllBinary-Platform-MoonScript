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
-- package org.allbinary.business.advertisement.area
AdvertisementArea = {}
package.loaded['org.allbinary.business.advertisement.area.AdvertisementArea'] = AdvertisementArea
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
AdvertisementCampaignData = java_lazy('org.allbinary.business.advertisement.campaign.AdvertisementCampaignData')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
Document = java_lazy('org.w3c.dom.Document')
AdvertisementAreaInterface = require('org.allbinary.business.advertisement.area.AdvertisementAreaInterface')
AdvertisementAreaConstraints = java_lazy('org.allbinary.business.advertisement.area.AdvertisementAreaConstraints')
AdvertisementAreaConstraintsInterface = java_lazy('org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface')
AdvertisementAreaData = java_lazy('org.allbinary.business.advertisement.area.AdvertisementAreaData')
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
AdvertisementArea.__index = AdvertisementArea
AdvertisementArea.className = 'AdvertisementArea'
AdvertisementArea.javaClassName = 'org.allbinary.business.advertisement.area.AdvertisementArea'
AdvertisementArea.java_implements = ' AdvertisementAreaInterface '
AdvertisementArea.java_interfaces = ->
  return {AdvertisementAreaInterface}
AdvertisementArea._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.storeName == nil
    self.storeName = nil
  if self.description == nil
    self.description = nil
  if self.advertisementAreaConstraintsInterface == nil
    self.advertisementAreaConstraintsInterface = nil
  if self.campaign == nil
    self.campaign = nil
  return
AdvertisementArea._jinit = (self, hashMap) ->
  AdvertisementArea._init_fields(self)
  self.name_f = hashMap\get(AdvertisementAreaData.getInstance().NAME)
  self.storeName = hashMap\get(StoreFrontData.getInstance().NAME)
  self.description = hashMap\get(AdvertisementAreaData.getInstance().DESCRIPTION)
  constraintsDomString = hashMap\get(AdvertisementAreaData.getInstance().CONSTRAINTS)
  document = DomDocumentHelper.create(constraintsDomString)
  self.advertisementAreaConstraintsInterface = AdvertisementAreaConstraints.new(document)
  self.campaign = hashMap\get(AdvertisementCampaignData.getInstance().NAME)
  return self
AdvertisementArea.new = (...) ->
  self = setmetatable({}, AdvertisementArea)
  AdvertisementArea._jinit(self, ...)
  return self
AdvertisementArea.getName = =>
  return self.name_f
AdvertisementArea.getStoreName = =>
  return self.storeName
AdvertisementArea.getDescription = =>
  return self.description
AdvertisementArea.getConstraints = =>
  return self.advertisementAreaConstraintsInterface
AdvertisementArea.getCampaign = =>
  return self.campaign
AdvertisementArea.setName = (name) =>
  self.name_f = name
  return
AdvertisementArea.setStoreName = (storeName) =>
  self.storeName = storeName
  return
AdvertisementArea.setDescription = (description) =>
  self.description = description
  return
AdvertisementArea.setConstraints = (advertisementConstraintsInterface) =>
  self.advertisementAreaConstraintsInterface = self.advertisementAreaConstraintsInterface
  return
AdvertisementArea.setCampaign = (campaign) =>
  self.campaign = campaign
  return
return AdvertisementArea

