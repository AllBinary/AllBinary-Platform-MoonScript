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
-- package org.allbinary.logic.visual.dhtml.style.css
CssElementView = {}
package.loaded['org.allbinary.logic.visual.dhtml.style.css.CssElementView'] = CssElementView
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CssPropertiesValidationFactory = java_lazy('org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
CssElementData = java_lazy('org.allbinary.logic.visual.dhtml.style.css.CssElementData')
CssElementsValidationFactory = java_lazy('org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
CssElementView.__index = CssElementView
CssElementView.className = 'CssElementView'
CssElementView.javaClassName = 'org.allbinary.logic.visual.dhtml.style.css.CssElementView'
CssElementView.java_implements = ' DomNodeInterface '
CssElementView.java_interfaces = ->
  return {DomNodeInterface}
CssElementView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.TITLE = 'title'
  self.DESCRIPTION = 'description'
  if self.value == nil
    self.value = nil
  if self.title == nil
    self.title = nil
  if self.description == nil
    self.description = nil
  if self.cssElementVector == nil
    self.cssElementVector = nil
  if self.cssPropertyVector == nil
    self.cssPropertyVector = nil
  return
CssElementView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return CssElementView._new0(self, ...)
  elseif count == 1
    return CssElementView._new1(self, ...)
  error('No constructor of CssElementView takes ' .. count .. ' arguments')
  return
CssElementView.new = (...) ->
  self = setmetatable({}, CssElementView)
  CssElementView._jinit(self, ...)
  return self
CssElementView._new0 = (self) ->
  CssElementView._init_fields(self)
  self.cssPropertyVector = BasicArrayListD.new()
  stringUtil = StringUtil.getInstance()
  self.title = stringUtil.EMPTY_STRING
  self.description = stringUtil.EMPTY_STRING
  self.value = stringUtil.EMPTY_STRING
  return self
CssElementView._new1 = (self, node) ->
  CssElementView._init_fields(self)
  jm_fn_4 = ->
    valueNode = DomSearchHelper.getNode(DomData.VALUE, node\getChildNodes())
    self.value = DomNodeHelper.getTextNodeValue(valueNode)
    titleValueNode = DomSearchHelper.getNodeNoThrow(self.TITLE, node\getChildNodes())
    if not rawequal(titleValueNode, nil)
      self.title = DomNodeHelper.getTextNodeValue(titleValueNode)
    else
      stringUtil = StringUtil.getInstance()
      self.title = stringUtil.EMPTY_STRING
    descriptionValueNode = DomSearchHelper.getNodeNoThrow(self.DESCRIPTION, node\getChildNodes())
    if not rawequal(descriptionValueNode, nil)
      self.description = DomNodeHelper.getTextNodeValue(descriptionValueNode)
    else
      self.description = StringUtil.getInstance().EMPTY_STRING
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(tostring(StringMaker.new()\append('Value: ')\append(self.value)\append('\nTitle: ')\append(self.title)\append('\nDescription: ')\append(self.description)), self, self.commonStrings.CONSTRUCTOR)
    cssElementStyleNodeVector = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, node\getChildNodes())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Child Css Elements: ') .. require('allbinary_java').to_string(cssElementStyleNodeVector\size()), self, 'CssElementView()')
    self.cssElementVector = CssElementsValidationFactory.getInstance(cssElementStyleNodeVector)
    nodeList = node\getChildNodes()
    self.cssPropertyVector = CssPropertiesValidationFactory.getInstance(nodeList)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(tostring(StringMaker.new()\append('Value: ')\append(self.value)\append('\nTitle: ')\append(self.title)\append('\nDescription: ')\append(self.description)), self, self.commonStrings.CONSTRUCTOR, e)
    error(require('java.lang.Exception').new('CssElementView'), 0)
  return self
CssElementView.getValue = =>
  return self.value
CssElementView.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(DomData.VALUE, self.value)
  hashMap\put(self.TITLE, self.title)
  hashMap\put(self.DESCRIPTION, self.description)
  return hashMap
CssElementView.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('CssView HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toXmlNode')
  node = ModDomHelper.createNodeWithValueNodes(document, CssElementData.getInstance().NAME, hashMap)
  size = self.cssPropertyVector\size()
  for index = 0, size - 1
    cssPropertyDomNodeInterface = self.cssPropertyVector\get(index)
    node\appendChild(cssPropertyDomNodeInterface\toXmlNode(document))
  size2 = self.cssElementVector\size()
  for index = 0, size2 - 1
    cssElementDomNodeInterface = self.cssElementVector\get(index)
    node\appendChild(cssElementDomNodeInterface\toXmlNode(document))
  return node
return CssElementView

