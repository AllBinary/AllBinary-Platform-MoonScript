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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
AdvertisementArea.__index = AdvertisementArea
AdvertisementArea.className = 'AdvertisementArea'
AdvertisementArea.javaClassName = 'org.allbinary.business.advertisement.area.AdvertisementArea'
AdvertisementArea.java_implements = ' AdvertisementAreaInterface '
AdvertisementArea.java_interfaces = ->
  return {AdvertisementAreaInterface}
AdvertisementArea._init_fields = =>
  if self.name_f_pAdvertisementArea == nil
    self.name_f_pAdvertisementArea = nil
  if self.storeName_pAdvertisementArea == nil
    self.storeName_pAdvertisementArea = nil
  if self.description_pAdvertisementArea == nil
    self.description_pAdvertisementArea = nil
  if self.advertisementAreaConstraintsInterface_pAdvertisementArea == nil
    self.advertisementAreaConstraintsInterface_pAdvertisementArea = nil
  if self.campaign_pAdvertisementArea == nil
    self.campaign_pAdvertisementArea = nil
  return
AdvertisementArea._jinit = (self, hashMap) ->
  AdvertisementArea._init_fields(self)
  self.name_f_pAdvertisementArea = hashMap\get(AdvertisementAreaData.getInstance().NAME)
  self.storeName_pAdvertisementArea = hashMap\get(StoreFrontData.getInstance().NAME)
  self.description_pAdvertisementArea = hashMap\get(AdvertisementAreaData.getInstance().DESCRIPTION)
  constraintsDomString = hashMap\get(AdvertisementAreaData.getInstance().CONSTRAINTS)
  document = DomDocumentHelper.create(constraintsDomString)
  self.advertisementAreaConstraintsInterface_pAdvertisementArea = AdvertisementAreaConstraints.new(document)
  self.campaign_pAdvertisementArea = hashMap\get(AdvertisementCampaignData.getInstance().NAME)
  return self
AdvertisementArea.new = (...) ->
  self = setmetatable({}, AdvertisementArea)
  AdvertisementArea._jinit(self, ...)
  return self
AdvertisementArea.getName = =>
  return self.name_f_pAdvertisementArea
AdvertisementArea.getStoreName = =>
  return self.storeName_pAdvertisementArea
AdvertisementArea.getDescription = =>
  return self.description_pAdvertisementArea
AdvertisementArea.getConstraints = =>
  return self.advertisementAreaConstraintsInterface_pAdvertisementArea
AdvertisementArea.getCampaign = =>
  return self.campaign_pAdvertisementArea
AdvertisementArea.setName = (name) =>
  self.name_f_pAdvertisementArea = name
  return
AdvertisementArea.setStoreName = (storeName) =>
  self.storeName_pAdvertisementArea = storeName
  return
AdvertisementArea.setDescription = (description) =>
  self.description_pAdvertisementArea = description
  return
AdvertisementArea.setConstraints = (advertisementConstraintsInterface) =>
  self.advertisementAreaConstraintsInterface_pAdvertisementArea = self.advertisementAreaConstraintsInterface_pAdvertisementArea
  return
AdvertisementArea.setCampaign = (campaign) =>
  self.campaign_pAdvertisementArea = campaign
  return
return AdvertisementArea

