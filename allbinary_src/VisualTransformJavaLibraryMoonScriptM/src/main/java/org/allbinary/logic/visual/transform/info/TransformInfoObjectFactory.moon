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
-- package org.allbinary.logic.visual.transform.info
TransformInfoObjectFactory = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory'] = TransformInfoObjectFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeFactory = java_lazy('org.allbinary.logic.system.loader.AbeFactory')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
TransformInfoObjectFactory.__index = TransformInfoObjectFactory
TransformInfoObjectFactory.className = 'TransformInfoObjectFactory'
TransformInfoObjectFactory.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory'
TransformInfoObjectFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
TransformInfoObjectFactory.getInstance = ->
  return TransformInfoObjectFactory.instance_f
TransformInfoObjectFactory.getInstance__static = TransformInfoObjectFactory.getInstance
TransformInfoObjectFactory._jinit = (self) ->
  TransformInfoObjectFactory._init_fields(self)
  return self
TransformInfoObjectFactory.new = (...) ->
  self = setmetatable({}, TransformInfoObjectFactory)
  TransformInfoObjectFactory._jinit(self, ...)
  return self
TransformInfoObjectFactory.getInstance = (abeClientInformation, transformInfoInterface) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\putF(require('allbinary_java').to_string('Creating View: ') .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, commonStrings.GET_INSTANCE)
    params = java_new_array(nil, 1)
    classes = java_new_array(nil, 1)
    classes[1] = TransformInfoInterface
    params[1] = transformInfoInterface
    anyType = AbeFactory.getInstance()\getInstance(abeClientInformation, transformInfoInterface\getObjectFile(), classes, params)
    if rawequal(anyType, nil)
      if not rawequal(transformInfoInterface, nil)
        stringBuffer = StringMaker.new()
        stringBuffer\append('\nNo Such View Name: ')
        stringBuffer\append(transformInfoInterface\getName())
        stringBuffer\append('\nNo Such View Object: ')
        stringBuffer\append(transformInfoInterface\getObjectFile())
        error(require('java.lang.Exception').new(tostring(stringBuffer)), 0)
      else
        error(require('java.lang.Exception').new('No Such View Object since transformInfo is null'), 0)
    do
      return '__jreturn', anyType
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed To Get Instance: '
    if not rawequal(transformInfoInterface, nil)
      error = require('allbinary_java').to_string(error) .. require('allbinary_java').to_string(transformInfoInterface\getName())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(error, self, commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
TransformInfoObjectFactory.getInstance__instance = TransformInfoObjectFactory.getInstance
TransformInfoObjectFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return TransformInfoObjectFactory.getInstance__static()
  return TransformInfoObjectFactory.getInstance__instance(...)
TransformInfoObjectFactory.instance_f = TransformInfoObjectFactory.new()
return TransformInfoObjectFactory

