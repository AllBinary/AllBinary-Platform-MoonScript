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
-- package views
HttpComponentView = {}
package.loaded['views.HttpComponentView'] = HttpComponentView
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomNodeHelper = java_lazy('org.allbinary.data.tree.dom.DomNodeHelper')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
BasicTransformer = java_lazy('org.allbinary.logic.visual.transform.BasicTransformer')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
TransformDocumentInterface = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
TransformHttpRequestDocumentFactory = java_lazy('org.allbinary.logic.visual.transform.data.TransformHttpRequestDocumentFactory')
TransformInfoHttpComposite = require('org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
HttpComponentView.__index = HttpComponentView
HttpComponentView.className = 'HttpComponentView'
HttpComponentView.javaClassName = 'views.HttpComponentView'
setmetatable(HttpComponentView, {__index: TransformInfoHttpComposite})
HttpComponentView.java_implements = ' TransformInterface '
HttpComponentView.java_interfaces = ->
  return {TransformInterface}
HttpComponentView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.domNodeInterfaceVector == nil
    self.domNodeInterfaceVector = nil
  if self.transformDocumentInterface == nil
    self.transformDocumentInterface = nil
  self.NO_TYPE = 0
  return
HttpComponentView._jinit = (self, transformInfoInterface) ->
  java_super_init(TransformInfoHttpComposite, self, transformInfoInterface)
  HttpComponentView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('View Name: ') .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, self.commonStrings.CONSTRUCTOR)
  self.domNodeInterfaceVector = BasicArrayListD.new()
  self\setTransformDocumentInterface(TransformHttpRequestDocumentFactory.getInstance(self\getPageContext(), self\getWeblisketSession()))
  return self
HttpComponentView.new = (...) ->
  self = setmetatable({}, HttpComponentView)
  HttpComponentView._jinit(self, ...)
  return self
HttpComponentView.getTypeId = =>
  return self.NO_TYPE
java_overload(HttpComponentView, 'getTypeId', 0)
HttpComponentView.getTransformDocumentInterface = =>
  return self.transformDocumentInterface
java_overload(HttpComponentView, 'getTransformDocumentInterface', 0)
HttpComponentView.setTransformDocumentInterface = (transformDocumentInterface) =>
  self.transformDocumentInterface = transformDocumentInterface
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TransformDocumentInterface'))
  java_overload(HttpComponentView, 'setTransformDocumentInterface', 1, jm_fn_3)
HttpComponentView.addDomNodeInterface = (domNodeInterface) =>
  self.domNodeInterfaceVector\add(domNodeInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DomNodeInterface'))
  java_overload(HttpComponentView, 'addDomNodeInterface', 1, jm_fn_4)
HttpComponentView.toXmlDoc = =>
  jm_fn_5 = ->
    size = self.domNodeInterfaceVector\size()
    for index = 0, size - 1
      domNodeInterface = self.domNodeInterfaceVector\get(index)
      self.transformDocumentInterface\getBaseNode()\appendChild(domNodeInterface\toXmlNode(self.transformDocumentInterface\getDoc()))
    do
      return '__jreturn', self\getTransformDocumentInterface()\getDoc()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlDoc()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(HttpComponentView, 'toXmlDoc', 0)
HttpComponentView.getDoc = =>
  document = self\getTransformInfoInterface()\getDataDocument()
  node = DomNodeHelper.getFirstChildElement(document)
  if not rawequal(node, nil)
    dataNode = self\getTransformDocumentInterface()\getDoc()\importNode(node, true)
    if not rawequal(dataNode, nil)
      self\getTransformDocumentInterface()\getBaseNode()\appendChild(dataNode)
  return self\getTransformDocumentInterface()\getDoc()
java_overload(HttpComponentView, 'getDoc', 0)
HttpComponentView.view = =>
  jm_fn_6 = ->
    self\toXmlDoc()
    success = XmlDocumentHelper.toString(self\getDoc())
    result = BasicTransformer.new(self.abeClientInformation, self\getTransformInfoInterface())\translate(success)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(HttpComponentView, 'view', 0)
HttpComponentView.getTransformInfoInterface = =>
  return java_super(TransformInfoHttpComposite, 'getTransformInfoInterface', 0)(self)
java_overload(HttpComponentView, 'getTransformInfoInterface', 0)
return HttpComponentView

