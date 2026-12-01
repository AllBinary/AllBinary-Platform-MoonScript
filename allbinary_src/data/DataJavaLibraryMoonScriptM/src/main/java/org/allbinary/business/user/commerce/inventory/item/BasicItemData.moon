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
-- package org.allbinary.business.user.commerce.inventory.item
BasicItemData = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.BasicItemData'] = BasicItemData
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
BasicItemData.__index = BasicItemData
BasicItemData.className = 'BasicItemData'
BasicItemData.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.BasicItemData'
BasicItemData._init_fields = =>
  self.ITEM = 'BASICITEM'
  self.TOTAL = 'BASICITEM_TOTAL'
  self.ID = 'BASICITEM_ID'
  self.NUMBER = 'BASICITEM_NUMBER'
  self.INBASKETS = 'BASICITEM_IN_BASKETS'
  self.WEIGHT = 'BASICITEM_WEIGHT'
  self.NEWORUSED = 'BASICITEM_NEW_OR_USED'
  self.SUMMARY = 'BASICITEM_SUMMARY'
  self.DISTRIBUTOR = 'BASICITEM_DISTRIBUTOR'
  self.IDUSEDBYDISTRIBUTOR = 'BASICITEM_IDUSEDBYDISTRIBUTOR'
  self.PRODUCEDBY = 'BASICITEM_PRODUCEDBY'
  self.PRODUCTIONDATE = 'BASICITEM_PRODUCTIONDATE'
  self.STARTPRODUCTIONDATE = 'BASICITEM_STARTPRODUCTIONDATE'
  self.DESCRIPTION = 'BASICITEM_DESCRIPTION'
  self.KEYWORDS = 'BASICITEM_KEYWORDS'
  self.CATEGORY = 'BASICITEM_CATEGORY'
  self.TYPE = 'BASICITEM_TYPE'
  self.IMAGE = 'BASICITEM_IMG'
  self.SMALLIMAGE = 'BASICITEM_SMALL_IMG'
  self.MEDIUMIMAGE = 'BASICITEM_MEDIUM_IMG'
  self.LARGEIMAGE = 'BASICITEM_LARGE_IMG'
  self.PRICE = 'BASICITEM_PRICE'
  self.COMMENT = 'BASICITEM_COMMENT'
  self.CUSTOMS = 'BASICITEM_CUSTOMS'
  self.DOWNLOADS = 'BASICITEM_DOWNLOADS'
  self.GROUPS = 'BASICITEM_GROUPS'
  self.OPTIONS = 'BASICITEM_OPTIONS'
  self.PERMISSIONS = 'BASICITEM_PERMISSIONS'
  self.SPECIALS = 'BASICITEM_SPECIALS'
  return
BasicItemData._jinit = (self) ->
  BasicItemData._init_fields(self)
  return self
BasicItemData.new = ->
  return BasicItemData._jinit(setmetatable({}, BasicItemData))
BasicItemData.getInstance = ->
  return BasicItemData.instance_f
BasicItemData.instance_f = BasicItemData.new()
return BasicItemData

