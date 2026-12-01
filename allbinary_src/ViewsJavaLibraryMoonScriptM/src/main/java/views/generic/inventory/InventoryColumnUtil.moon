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
-- package views.generic.inventory
InventoryColumnUtil = {}
package.loaded['views.generic.inventory.InventoryColumnUtil'] = InventoryColumnUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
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
InventoryColumnUtil.__index = InventoryColumnUtil
InventoryColumnUtil.className = 'InventoryColumnUtil'
InventoryColumnUtil.javaClassName = 'views.generic.inventory.InventoryColumnUtil'
InventoryColumnUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  return
InventoryColumnUtil._jinit = (self) ->
  InventoryColumnUtil._init_fields(self)
  return self
InventoryColumnUtil.new = ->
  return InventoryColumnUtil._jinit(setmetatable({}, InventoryColumnUtil))
InventoryColumnUtil.getInstance = ->
  return InventoryColumnUtil.instance_f
InventoryColumnUtil.getColumnWhereLike = (inventoryEntity, category, column) =>
  self.logUtil\putF(require('allbinary_java').to_string('Start Category: ') .. require('allbinary_java').to_string(category), self, 'getKeywords')
  keywords = BasicArrayListD.new()
  vectorOfHashMaps = inventoryEntity\getAllRows()
  size = vectorOfHashMaps\size()
  for index = 0, size - 1
    hashMap = vectorOfHashMaps\get(index)
    categoryName = hashMap\get(self.basicItemData.CATEGORY)
    if (not (StringValidationUtil.getInstance()\isEmpty(categoryName))) and (string.sub(categoryName, 1, #category) == category)
      keywords\add(hashMap\get(column))
  return keywords
InventoryColumnUtil.instance_f = InventoryColumnUtil.new()
return InventoryColumnUtil

