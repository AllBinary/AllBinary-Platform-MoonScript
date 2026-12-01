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
-- package org.allbinary.logic.visual.dhtml.style
StylesValidationFactory = {}
package.loaded['org.allbinary.logic.visual.dhtml.style.StylesValidationFactory'] = StylesValidationFactory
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
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
NameSpaceRequestParamData = java_lazy('org.allbinary.logic.communication.http.request.NameSpaceRequestParamData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CssElementData = java_lazy('org.allbinary.logic.visual.dhtml.style.css.CssElementData')
CssElementsValidationFactory = java_lazy('org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
StyleData = java_lazy('org.allbinary.logic.visual.dhtml.style.StyleData')
StylesData = java_lazy('org.allbinary.logic.visual.dhtml.style.StylesData')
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
StylesValidationFactory.__index = StylesValidationFactory
StylesValidationFactory.className = 'StylesValidationFactory'
StylesValidationFactory.javaClassName = 'org.allbinary.logic.visual.dhtml.style.StylesValidationFactory'
StylesValidationFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
StylesValidationFactory.getInstance_j0 = ->
  return StylesValidationFactory.instance_f
StylesValidationFactory._jinit = (self) ->
  StylesValidationFactory._init_fields(self)
  return self
StylesValidationFactory.new = (...) ->
  self = setmetatable({}, StylesValidationFactory)
  StylesValidationFactory._jinit(self, ...)
  return self
StylesValidationFactory.getInstance = (document) =>
  commonStrings = CommonStrings.getInstance()
  nodeList = document\getElementsByTagName(StylesData.getInstance().NAME)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Style Present: ') .. require('allbinary_java').to_string(XmlDocumentHelper.toString(document)), self, commonStrings.GET_INSTANCE)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Styles Present: ') .. require('allbinary_java').to_string(nodeList\getLength()), self, commonStrings.GET_INSTANCE)
  for index = 0, nodeList\getLength() - 1
    stylesNode = nodeList\item(index)
    styleNodeList = DomSearchHelper.getAllNodes(StyleData.getInstance().NAME, stylesNode\getChildNodes())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Number Of Style Nodes Present: ') .. require('allbinary_java').to_string(styleNodeList\size()), self, commonStrings.GET_INSTANCE)
    for styleNodesIndex = 0, styleNodeList\size() - 1
      styleNode = styleNodeList\get(styleNodesIndex)
      cssElementStyleNodeList = DomSearchHelper.getAllNodes(CssElementData.getInstance().NAME, styleNode\getChildNodes())
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF(require('allbinary_java').to_string('Number Of Element Nodes Present: ') .. require('allbinary_java').to_string(cssElementStyleNodeList\size()), self, commonStrings.GET_INSTANCE)
      return CssElementsValidationFactory.getInstance(cssElementStyleNodeList)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('No Style Present', self, commonStrings.GET_INSTANCE)
  return BasicArrayListD.new()
StylesValidationFactory.getInstance_j1 = (hashMap) ->
  stylesDocument = hashMap\get(NameSpaceRequestParamData.DOCUMENT)
  return StylesValidationFactory.getInstance_j0()\getInstance(stylesDocument)
StylesValidationFactory.getInstance = (...) ->
  count = select('#', ...)
  if count == 0
    return StylesValidationFactory.getInstance_j0(...)
  if count == 1
    return StylesValidationFactory.getInstance_j1(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
StylesValidationFactory.getInstance__jdispatcher = StylesValidationFactory.getInstance
StylesValidationFactory.instance_f = StylesValidationFactory.new()
return StylesValidationFactory

