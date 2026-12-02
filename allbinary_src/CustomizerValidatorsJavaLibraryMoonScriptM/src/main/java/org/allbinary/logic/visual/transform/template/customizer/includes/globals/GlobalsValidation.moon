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
-- package org.allbinary.logic.visual.transform.template.customizer.includes.globals
GlobalsValidation = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation'] = GlobalsValidation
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
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
StoreFrontView = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontView')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
Validation = require('org.allbinary.logic.control.validate.Validation')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
GlobalsData = java_lazy('org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsData')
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
GlobalsValidation.__index = GlobalsValidation
GlobalsValidation.className = 'GlobalsValidation'
GlobalsValidation.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.includes.globals.GlobalsValidation'
setmetatable(GlobalsValidation, {__index: Validation})
GlobalsValidation.java_implements = ' DomNodeInterface '
GlobalsValidation.java_interfaces = ->
  return {DomNodeInterface}
GlobalsValidation._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  return
GlobalsValidation._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return GlobalsValidation._new1(self, ...)
  error('No constructor of GlobalsValidation takes ' .. count .. ' arguments')
  return
GlobalsValidation.new = (...) ->
  self = setmetatable({}, GlobalsValidation)
  GlobalsValidation._jinit(self, ...)
  return self
GlobalsValidation._new1 = (self, ...) ->
  java_a1 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string')
    return GlobalsValidation._new1_1(self, ...)
  return GlobalsValidation._new1_2(self, ...)
GlobalsValidation._new1_1 = (self, storeName) ->
  java_super_init(Validation, self)
  GlobalsValidation._init_fields(self)
  self.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
  return self
GlobalsValidation._new1_2 = (self, document) ->
  java_super_init(Validation, self)
  GlobalsValidation._init_fields(self)
  error(require('java.lang.Exception').new(CommonStrings.getInstance().NOT_IMPLEMENTED), 0)
  return self
GlobalsValidation.isValid = =>
  jm_fn_4 = ->
    valid = true
    do
      return '__jreturn', valid
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to validate form', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(GlobalsValidation, 'isValid', 0)
GlobalsValidation.validationInfo = =>
  jm_fn_5 = ->
    stringBuffer = StringMaker.new()
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Validating Form'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(GlobalsValidation, 'validationInfo', 0)
GlobalsValidation.toValidationInfoDoc = =>
  return nil
java_overload(GlobalsValidation, 'toValidationInfoDoc', 0)
GlobalsValidation.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(GlobalsValidation, 'toValidationInfoNode', 1, jm_fn_6)
GlobalsValidation.toXmlNode = (document) =>
  node = document\createElement(GlobalsData.NAME)
  node\appendChild(StoreFrontView.new(self.storeFrontInterface)\toXmlNode(document))
  return node
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(GlobalsValidation, 'toXmlNode', 1, jm_fn_7)
return GlobalsValidation

