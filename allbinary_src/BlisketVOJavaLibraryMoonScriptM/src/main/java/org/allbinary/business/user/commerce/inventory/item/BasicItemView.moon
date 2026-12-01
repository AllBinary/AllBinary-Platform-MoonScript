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
  if self.itemInterface == nil
    self.itemInterface = nil
  if self.vector == nil
    self.vector = nil
  return
BasicItemView._jinit = (self, itemInterface, vector) ->
  BasicItemView._init_fields(self)
  self.itemInterface = itemInterface
  self.vector = vector
  return self
BasicItemView.new = (...) ->
  self = setmetatable({}, BasicItemView)
  BasicItemView._jinit(self, ...)
  return self
BasicItemView.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'toXmlNode')
  hashMap = self.itemInterface\toHashMap()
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
  totalNode = ModDomHelper.createNameValueNodes(document, self.basicItemData.TOTAL, tostring(self.itemInterface\getTotal()))
  node\appendChild(totalNode)
  size = self.vector\size()
  for index = 0, size - 1
    domNodeInterface = self.vector\get(index)
    customNode = domNodeInterface\toXmlNode(document)
    node\appendChild(customNode)
  return node
BasicItemView.toXmlDoc = =>
  return nil
BasicItemView.view = =>
  return nil
return BasicItemView

