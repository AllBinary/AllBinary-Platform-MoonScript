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
CssPropertyValues.__index = CssPropertyValues
CssPropertyValues.className = 'CssPropertyValues'
CssPropertyValues.javaClassName = 'org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues'
CssPropertyValues.java_implements = ' DomNodeInterface '
CssPropertyValues.java_interfaces = ->
  return {DomNodeInterface}
CssPropertyValues._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.propertyValueVector_pCssPropertyValues == nil
    self.propertyValueVector_pCssPropertyValues = nil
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
  self.propertyValueVector_pCssPropertyValues = BasicArrayListD.new()
  return self
CssPropertyValues._new1 = (self, node) ->
  CssPropertyValues._init_fields(self)
  indexPropertyValueHashMap = StdUtil.getInstance()\createHashMap()
  self.propertyValueVector_pCssPropertyValues = BasicArrayListD.new()
  cssPropertyNodeVector = DomSearchHelper.getAllNodes(CssPropertyValueData.getInstance().NAME, node\getChildNodes())
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STYLE)
    self.logUtil\putF('Number Of Properties: ' .. require('allbinary_java').to_string(cssPropertyNodeVector\size()), self, 'CssProperties()')
  size = cssPropertyNodeVector\size()
  for index = 0, size - 1
    cssPropertyValueNode = cssPropertyNodeVector\get(index)
    valueNode = DomSearchHelper.getNode(DomData.VALUE, cssPropertyValueNode\getChildNodes())
    propertyValue = DomNodeHelper.getTextNodeValue(valueNode)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().STYLE)
      self.logUtil\putF('Property Value: ' .. require('allbinary_java').to_string(propertyValue), self, 'CssProperties()')
    indexNode = DomSearchHelper.getNode(DomData.INDEX, cssPropertyValueNode\getChildNodes())
    indexValue = DomNodeHelper.getTextNodeValue(indexNode)
    indexPropertyValueHashMap\put(indexValue, propertyValue)
  size2 = indexPropertyValueHashMap\keySet()\size()
  for index = 0, size2 - 1
    indexInt = index
    propertyValue = indexPropertyValueHashMap\get(require('allbinary_java').to_string(indexInt))
    self.propertyValueVector_pCssPropertyValues\add(propertyValue)
  return self
CssPropertyValues.toHashMap = =>
  commonSeps = CommonSeps.getInstance()
  cssPropertyValueData = CssPropertyValueData.getInstance()
  hashMap = StdUtil.getInstance()\createHashMap()
  stringBuffer = StringMaker.new()
  size = self.propertyValueVector_pCssPropertyValues\size()
  do
    index = 0
    while index < size
      value = self.propertyValueVector_pCssPropertyValues\get(index)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(cssPropertyValueData.NAME)
      stringBuffer\append(commonSeps.BRACKET_OPEN)
      stringBuffer\appendint(index)
      stringBuffer\append(commonSeps.BRACKET_CLOSE)
      hashMap\put(require('allbinary_java').to_string(stringBuffer), value)
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return hashMap
CssPropertyValues.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    hashMap = self\toHashMap()
    self.logUtil\putF('CssPropertyValues HashMap: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(hashMap)), self, 'toXmlNode()')
  return ModDomHelper.createNameValueIndexNodes(document, CssPropertyData.getInstance().VALUES, CssPropertyValueData.getInstance().NAME, self.propertyValueVector_pCssPropertyValues)
return CssPropertyValues

