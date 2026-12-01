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
-- package org.allbinary.logic.visual.dhtml.style.css.property
CssPropertyValues = {}
package.loaded['org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues'] = CssPropertyValues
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
DomData = java_lazy('org.allbinary.data.tree.dom.DomData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CssPropertyData = java_lazy('org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyData')
CssPropertyValueData = java_lazy('org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValueData')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
CssPropertyValues.__index = CssPropertyValues
CssPropertyValues.className = 'CssPropertyValues'
CssPropertyValues.javaClassName = 'org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues'
CssPropertyValues.java_implements = ' DomNodeInterface '
CssPropertyValues.java_interfaces = ->
  return {DomNodeInterface}
CssPropertyValues._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.propertyValueVector == nil
    self.propertyValueVector = nil
  return
CssPropertyValues._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return CssPropertyValues._new0(self, ...)
  elseif count == 1
    return CssPropertyValues._new1(self, ...)
  error('No constructor of CssPropertyValues takes ' .. count .. ' arguments')
  return
CssPropertyValues.new = (...) ->
  self = setmetatable({}, CssPropertyValues)
  CssPropertyValues._jinit(self, ...)
  return self
CssPropertyValues._new0 = (self) ->
  CssPropertyValues._init_fields(self)
  self.propertyValueVector = BasicArrayListD.new()
  return self
CssPropertyValues._new1 = (self, node) ->
  CssPropertyValues._init_fields(self)
  indexPropertyValueHashMap = StdUtil.getInstance()\createHashMap()
  self.propertyValueVector = BasicArrayListD.new()
  cssPropertyNodeVector = DomSearchHelper.getAllNodes(CssPropertyValueData.getInstance().NAME, node\getChildNodes())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STYLE)
    self.logUtil\putF(require('allbinary_java').to_string('Number Of Properties: ') .. require('allbinary_java').to_string(cssPropertyNodeVector\size()), self, 'CssProperties()')
  size = cssPropertyNodeVector\size()
  for index = 0, size - 1
    cssPropertyValueNode = cssPropertyNodeVector\get(index)
    valueNode = DomSearchHelper.getNode(DomData.VALUE, cssPropertyValueNode\getChildNodes())
    propertyValue = DomNodeHelper.getTextNodeValue(valueNode)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STYLE)
      self.logUtil\putF(require('allbinary_java').to_string('Property Value: ') .. require('allbinary_java').to_string(propertyValue), self, 'CssProperties()')
    indexNode = DomSearchHelper.getNode(DomData.INDEX, cssPropertyValueNode\getChildNodes())
    indexValue = DomNodeHelper.getTextNodeValue(indexNode)
    indexPropertyValueHashMap\put(indexValue, propertyValue)
  size2 = indexPropertyValueHashMap\keySet()\size()
  for index = 0, size2 - 1
    indexInt = index
    propertyValue = indexPropertyValueHashMap\get(tostring(indexInt))
    self.propertyValueVector\add(propertyValue)
  return self
CssPropertyValues.toHashMap = =>
  commonSeps = CommonSeps.getInstance()
  cssPropertyValueData = CssPropertyValueData.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  stringBuffer = StringMaker.new()
  size = self.propertyValueVector\size()
  do
    index = 0
    while index < size
      value = self.propertyValueVector\get(index)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(cssPropertyValueData.NAME)
      stringBuffer\append(commonSeps.BRACKET_OPEN)
      stringBuffer\appendint(index)
      stringBuffer\append(commonSeps.BRACKET_CLOSE)
      hashMap\put(tostring(stringBuffer), value)
      index = index + 1
      index = index + 1
  return hashMap
CssPropertyValues.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    hashMap = self\toHashMap()
    self.logUtil\putF(require('allbinary_java').to_string('CssPropertyValues HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toXmlNode()')
  return ModDomHelper.createNameValueIndexNodes(document, CssPropertyData.getInstance().VALUES, CssPropertyValueData.getInstance().NAME, self.propertyValueVector)
return CssPropertyValues

