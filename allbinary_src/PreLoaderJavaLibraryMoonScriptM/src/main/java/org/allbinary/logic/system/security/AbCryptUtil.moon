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
-- package org.allbinary.logic.system.security
AbCryptUtil = {}
package.loaded['org.allbinary.logic.system.security.AbCryptUtil'] = AbCryptUtil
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
InputStream = java_lazy('java.io.InputStream')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbCrypt = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt')
KeySpecFactory = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory')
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
AbCryptUtil.__index = AbCryptUtil
AbCryptUtil.className = 'AbCryptUtil'
AbCryptUtil.javaClassName = 'org.allbinary.logic.system.security.AbCryptUtil'
AbCryptUtil._init_fields = =>
  self.streamUtil = StreamUtil.getInstance()
  return
AbCryptUtil.getInstance = ->
  return AbCryptUtil.instance_f
AbCryptUtil._jinit = (self) ->
  AbCryptUtil._init_fields(self)
  return self
AbCryptUtil.new = (...) ->
  self = setmetatable({}, AbCryptUtil)
  AbCryptUtil._jinit(self, ...)
  return self
AbCryptUtil.decrypt = (inputStream, key) =>
  outputStream = nil
  jm_fn_3 = ->
    outputStream = self.streamUtil\get(inputStream, require('java.io.ByteArrayOutputStream').new(), java_typed_array('B', java_new_array(0, 16384)))
    abCrypt = AbCrypt.new(KeySpecFactory.getInstance().DESEDE)
    abCrypt\init(key)
    do
      return '__jreturn', abCrypt\decrypt(outputStream\toByteArray())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  do
    self.streamUtil\close(outputStream)
    self.streamUtil\close(inputStream)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbCryptUtil.instance_f = AbCryptUtil.new()
return AbCryptUtil

