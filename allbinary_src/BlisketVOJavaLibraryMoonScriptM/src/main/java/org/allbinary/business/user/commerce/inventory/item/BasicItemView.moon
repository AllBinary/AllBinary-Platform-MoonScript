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
BasicItemView = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.BasicItemView'] = BasicItemView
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
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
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
BasicItemView.__index = BasicItemView
BasicItemView.className = 'BasicItemView'
BasicItemView.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.BasicItemView'
BasicItemView.java_implements = ' DomNodeInterface '
BasicItemView.java_interfaces = ->
  return {DomNodeInterface}
BasicItemView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.itemInterface_pBasicItemView == nil
    self.itemInterface_pBasicItemView = nil
  if self.vector_pBasicItemView == nil
    self.vector_pBasicItemView = nil
  return
BasicItemView._jinit = (self, itemInterface, vector) ->
  BasicItemView._init_fields(self)
  self.itemInterface_pBasicItemView = itemInterface
  self.vector_pBasicItemView = vector
  return self
BasicItemView.new = (...) ->
  self = setmetatable({}, BasicItemView)
  BasicItemView._jinit(self, ...)
  return self
BasicItemView.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'toXmlNode')
  hashMap = self.itemInterface_pBasicItemView\toHashMap()
  EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  hashMap\put(self.basicItemData.IMAGE, EMPTY_STRING)
  stringUtil = StringUtil.getInstance()
  keySet = hashMap\keySet()
  node = document\createElement(self.basicItemData.ITEM)
  nameArray = keySet\toArray()
  size2 = (nameArray.n or (#nameArray))
  for index = 0, size2 - 1
    name = nameArray[index + 1]
    value = hashMap\get(name)
    value = stringUtil\getNonNull(value)
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  totalNode = ModDomHelper.createNameValueNodes(document, self.basicItemData.TOTAL, require('allbinary_java').to_string(self.itemInterface_pBasicItemView\getTotal()))
  node\appendChild(totalNode)
  size = self.vector_pBasicItemView\size()
  for index = 0, size - 1
    domNodeInterface = self.vector_pBasicItemView\get(index)
    customNode = domNodeInterface\toXmlNode(document)
    node\appendChild(customNode)
  return node
BasicItemView.toXmlDoc = =>
  return nil
BasicItemView.view = =>
  return nil
return BasicItemView

