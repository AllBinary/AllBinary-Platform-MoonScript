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
-- package org.allbinary.logic.io
StreamUtil = {}
package.loaded['org.allbinary.logic.io.StreamUtil'] = StreamUtil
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
Closeable = java_lazy('java.io.Closeable')
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
StreamUtil.__index = StreamUtil
StreamUtil.className = 'StreamUtil'
StreamUtil.javaClassName = 'org.allbinary.logic.io.StreamUtil'
StreamUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
StreamUtil.getInstance = ->
  return StreamUtil.instance_f
StreamUtil._jinit = (self) ->
  StreamUtil._init_fields(self)
  return self
StreamUtil.new = (...) ->
  self = setmetatable({}, StreamUtil)
  StreamUtil._jinit(self, ...)
  return self
StreamUtil.get = (inputStream, outputStream, buffer) =>
  len = 0
  while true
    len = inputStream\read(buffer, 0, (buffer.n or (#buffer)))
    if not rawequal(len, -1)
      nil
    else
      break
    outputStream\write(buffer, 0, len)
  return outputStream
StreamUtil.getByteArray = (inputStream, outputStream2, byteArray) =>
  outputStream = outputStream2
  jm_fn_3 = ->
    self\get(inputStream, outputStream, byteArray)
    do
      return '__jreturn', outputStream\toByteArray()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  do
    self\close(outputStream)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StreamUtil.close = (closeable) =>
  jm_fn_4 = ->
    if not rawequal(closeable, nil)
      closeable\close()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, self, commonStrings.CLOSE, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StreamUtil.instance_f = StreamUtil.new()
return StreamUtil

