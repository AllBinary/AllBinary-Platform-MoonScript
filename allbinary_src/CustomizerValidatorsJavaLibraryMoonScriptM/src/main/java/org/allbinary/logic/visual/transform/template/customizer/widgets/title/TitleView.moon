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
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.title
TitleView = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView'] = TitleView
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
DomData = java_lazy('org.allbinary.data.tree.dom.DomData')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
DomSearchHelper = java_lazy('org.allbinary.data.tree.dom.DomSearchHelper')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TitleData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData')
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
TitleView.__index = TitleView
TitleView.className = 'TitleView'
TitleView.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleView'
TitleView.java_implements = ' DomNodeInterface '
TitleView.java_interfaces = ->
  return {DomNodeInterface}
TitleView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.title == nil
    self.title = nil
  return
TitleView._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 0
    return TitleView._new0(self, ...)
  elseif count == 1
    return TitleView._new1(self, ...)
  error('No constructor of TitleView takes ' .. count .. ' arguments')
  return
TitleView.new = (...) ->
  self = setmetatable({}, TitleView)
  TitleView._jinit(self, ...)
  return self
TitleView._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'Node'))
    return TitleView._new1_1(self, ...)
  return TitleView._new1_2(self, ...)
TitleView._new0 = (self) ->
  TitleView._init_fields(self)
  self.title = TitleView.NAME
  return self
TitleView._new1_1 = (self, node) ->
  TitleView._init_fields(self)
  titleTextNode = DomSearchHelper.getNode(TitleData.getInstance().TEXT, node\getChildNodes())
  valueNode = DomSearchHelper.getNode(DomData.VALUE, titleTextNode\getChildNodes())
  self.title = DomNodeHelper.getTextNodeValue(valueNode)
  if StringValidationUtil.getInstance()\isEmpty(self.title)
    self.title = TitleView.NAME
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('Title: ') .. require('allbinary_java').to_string(self\getTitle()), self, 'Consructor()')
  return self
TitleView._new1_2 = (self, hashMap) ->
  TitleView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, self.commonStrings.CONSTRUCTOR)
  self\getFormData(hashMap)
  return self
TitleView.getTitle = =>
  return self.title
TitleView.getFormData = (hashMap) =>
  self.title = hashMap\get(TitleData.getInstance().TEXT)
  if StringValidationUtil.getInstance()\isEmpty(self.title)
    self.title = TitleView.NAME
  return
TitleView.toHashMap = =>
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(TitleData.getInstance().TEXT, self\getTitle())
  return hashMap
TitleView.toXmlNode = (document) =>
  hashMap = self\toHashMap()
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('TitleView HashMap: ') .. require('allbinary_java').to_string(tostring(hashMap)), self, 'toXmlNode()')
  return ModDomHelper.createNameValueNodes(document, TitleData.getInstance().NAME, hashMap)
TitleView.NAME = 'None'
return TitleView

