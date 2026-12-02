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
-- package org.allbinary.business.user.commerce.shipping.modules
BasicWeightShippingModuleView = {}
package.loaded['org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView'] = BasicWeightShippingModuleView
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
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicWeightShippingModule = require('org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule')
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
BasicWeightShippingModuleView.__index = BasicWeightShippingModuleView
BasicWeightShippingModuleView.className = 'BasicWeightShippingModuleView'
BasicWeightShippingModuleView.javaClassName = 'org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModuleView'
setmetatable(BasicWeightShippingModuleView, {__index: BasicWeightShippingModule})
BasicWeightShippingModuleView.java_implements = ' DomNodeInterface '
BasicWeightShippingModuleView.java_interfaces = ->
  return {DomNodeInterface}
BasicWeightShippingModuleView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
BasicWeightShippingModuleView._jinit = (self) ->
  java_super_init(BasicWeightShippingModule, self)
  BasicWeightShippingModuleView._init_fields(self)
  return self
BasicWeightShippingModuleView.new = (...) ->
  self = setmetatable({}, BasicWeightShippingModuleView)
  BasicWeightShippingModuleView._jinit(self, ...)
  return self
BasicWeightShippingModuleView.isValid = =>
  return nil
java_overload(BasicWeightShippingModuleView, 'isValid', 0)
BasicWeightShippingModuleView.toValidationInfoDoc = =>
  return nil
java_overload(BasicWeightShippingModuleView, 'toValidationInfoDoc', 0)
BasicWeightShippingModuleView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasicWeightShippingModuleView, 'toValidationInfoNode', 1, jm_fn_3)
BasicWeightShippingModuleView.validationInfo = =>
  return nil
java_overload(BasicWeightShippingModuleView, 'validationInfo', 0)
BasicWeightShippingModuleView.toXmlNode = (document) =>
  jm_fn_4 = ->
    shippingMethodNode = document\createElement(ShippingMethodData.NAME)
    shippingMethodNode\appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodData.NAME, self\getName()))
    shippingMethodNode\appendChild(ModDomHelper.createNameValueNodes(document, ShippingMethodData.DESCRIPTION, self\getDescription()))
    do
      return '__jreturn', shippingMethodNode
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlNode', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasicWeightShippingModuleView, 'toXmlNode', 1, jm_fn_5)
BasicWeightShippingModuleView.toXmlDoc = =>
  jm_fn_6 = ->
    document = DomDocumentHelper.create()
    do
      return '__jreturn', document
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'toXmlDoc', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicWeightShippingModuleView, 'toXmlDoc', 0)
BasicWeightShippingModuleView.view = =>
  jm_fn_7 = ->
    do
      return '__jreturn', self.commonStrings.NOT_IMPLEMENTED
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicWeightShippingModuleView, 'view', 0)
return BasicWeightShippingModuleView

