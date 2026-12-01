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
-- package org.allbinary.logic.control.workflow
NewWorkFlowFactory = {}
package.loaded['org.allbinary.logic.control.workflow.NewWorkFlowFactory'] = NewWorkFlowFactory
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
PageContext = java_lazy('javax.servlet.jsp.PageContext')
DynamicObjectData = java_lazy('org.allbinary.business.DynamicObjectData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeFactory = java_lazy('org.allbinary.logic.system.loader.AbeFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
WorkFlowInterface = java_lazy('org.allbinary.logic.control.workflow.WorkFlowInterface')
WorkFlowWrapper = java_lazy('org.allbinary.logic.control.workflow.WorkFlowWrapper')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
NewWorkFlowFactory.__index = NewWorkFlowFactory
NewWorkFlowFactory.className = 'NewWorkFlowFactory'
NewWorkFlowFactory.javaClassName = 'org.allbinary.logic.control.workflow.NewWorkFlowFactory'
NewWorkFlowFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
NewWorkFlowFactory.getInstance = ->
  return NewWorkFlowFactory.instance_f
NewWorkFlowFactory.getInstance__static = NewWorkFlowFactory.getInstance
NewWorkFlowFactory._jinit = (self) ->
  NewWorkFlowFactory._init_fields(self)
  return self
NewWorkFlowFactory.new = (...) ->
  self = setmetatable({}, NewWorkFlowFactory)
  NewWorkFlowFactory._jinit(self, ...)
  return self
NewWorkFlowFactory.getInstance_j3 = (abeClientInformation, hashMap, pageContext) =>
  jm_fn_4 = ->
    className = hashMap\get(DynamicObjectData.NAME)
    params = java_new_array(nil, 2)
    classes = java_new_array(nil, 2)
    classes[1] = getmetatable(hashMap)
    classes[2] = AbeFactory.getInstance()\getClass(abeClientInformation, 'javax.servlet.jsp.PageContext')
    params[1] = hashMap
    params[2] = pageContext
    anyType = AbeFactory.getInstance()\getInstance(abeClientInformation, className, classes, params)
    do
      return '__jreturn', WorkFlowWrapper.new(anyType)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'getInstance(HashMap)', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
NewWorkFlowFactory.getInstance_j2 = (abeClientInformation, className) =>
  jm_fn_5 = ->
    stringUtil = StringUtil.getInstance()
    if (not rawequal(className, nil)) and (not rawequal(((className < stringUtil.EMPTY_STRING and (-1)) or (className > stringUtil.EMPTY_STRING and 1) or 0), 0))
      anyType = AbeFactory.getInstance()\getInstance(abeClientInformation, className, nil, nil)
      do
        return '__jreturn', WorkFlowWrapper.new(anyType)
    else
      error(require('java.lang.Exception').new('No WorkFlow ClassName'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
NewWorkFlowFactory.getInstance = (...) =>
  count = select('#', ...)
  if count == 3
    return self\getInstance_j3(...)
  if count == 2
    return self\getInstance_j2(...)
  error('No method getInstance takes ' .. count .. ' arguments')
  return
NewWorkFlowFactory.getInstance__jdispatcher = NewWorkFlowFactory.getInstance
NewWorkFlowFactory.getInstance__instance = NewWorkFlowFactory.getInstance
NewWorkFlowFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return NewWorkFlowFactory.getInstance__static()
  return NewWorkFlowFactory.getInstance__instance(...)
NewWorkFlowFactory.instance_f = NewWorkFlowFactory.new()
return NewWorkFlowFactory

