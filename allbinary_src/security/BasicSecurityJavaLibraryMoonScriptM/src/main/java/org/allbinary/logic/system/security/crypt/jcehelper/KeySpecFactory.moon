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
-- package org.allbinary.logic.system.security.crypt.jcehelper
KeySpecFactory = {}
package.loaded['org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory'] = KeySpecFactory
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
KeySpec = java_lazy('java.security.spec.KeySpec')
DESKeySpec = java_lazy('javax.crypto.spec.DESKeySpec')
DESedeKeySpec = java_lazy('javax.crypto.spec.DESedeKeySpec')
TsUtil = java_lazy('org.allbinary.TsUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
KeySpecFactory.__index = KeySpecFactory
KeySpecFactory.className = 'KeySpecFactory'
KeySpecFactory.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory'
KeySpecFactory._init_fields = =>
  self.DES = 'DES'
  self.DESEDE = 'DESede'
  self.BLOWFISH = 'Blowfish'
  return
KeySpecFactory.getInstance = ->
  return KeySpecFactory.instance_f
KeySpecFactory.getInstance__static = KeySpecFactory.getInstance
KeySpecFactory._jinit = (self) ->
  KeySpecFactory._init_fields(self)
  return self
KeySpecFactory.new = (...) ->
  self = setmetatable({}, KeySpecFactory)
  KeySpecFactory._jinit(self, ...)
  return self
KeySpecFactory.getInstance = (algorithm, keyData) =>
  jm_fn_4 = ->
    tsUtil = TsUtil.getInstance()
    if rawequal(tsUtil\compareTo(algorithm, self.DES), 0)
      do
        return '__jreturn', DESKeySpec.new(keyData)
    elseif rawequal(tsUtil\compareTo(algorithm, self.DESEDE), 0)
      do
        return '__jreturn', DESedeKeySpec.new(keyData)
    else
      error(require('java.lang.RuntimeException').new(), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
KeySpecFactory.getInstance__instance = KeySpecFactory.getInstance
KeySpecFactory.getInstance = (...) ->
  if select('#', ...) == 0
    return KeySpecFactory.getInstance__static()
  return KeySpecFactory.getInstance__instance(...)
KeySpecFactory.instance_f = KeySpecFactory.new()
return KeySpecFactory

