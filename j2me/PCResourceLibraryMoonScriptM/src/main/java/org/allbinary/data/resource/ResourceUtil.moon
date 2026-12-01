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
-- package org.allbinary.data.resource
ResourceUtil = {}
package.loaded['org.allbinary.data.resource.ResourceUtil'] = ResourceUtil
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
FileInputStream = java_lazy('java.io.FileInputStream')
InputStream = java_lazy('java.io.InputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
ResourceUtil.__index = ResourceUtil
ResourceUtil.className = 'ResourceUtil'
ResourceUtil.javaClassName = 'org.allbinary.data.resource.ResourceUtil'
ResourceUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.path = StringUtil.getInstance().EMPTY_STRING
  self.ext = StringUtil.getInstance().EMPTY_STRING
  return
ResourceUtil.getInstance = ->
  return ResourceUtil.instance_f
ResourceUtil._jinit = (self) ->
  ResourceUtil._init_fields(self)
  return self
ResourceUtil.new = (...) ->
  self = setmetatable({}, ResourceUtil)
  ResourceUtil._jinit(self, ...)
  return self
ResourceUtil.setLoadingPaths = (path, ext) =>
  self.path = path
  self.ext = ext
  return
ResourceUtil.setClassLoader = (classLoader) =>
  return
ResourceUtil.getResourceAsStream = (resource) =>
  inputStream = self\getResourceAsStreamAtStart(resource, 2)
  if rawequal(inputStream, nil)
    inputStream = self\getResourceAsStreamAtStart(resource, 1)
    if rawequal(inputStream, nil)
      error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('Unable to obtain: ')\append(resource))), 0)
  return inputStream
ResourceUtil.getResourceAsStreamAtStart = (resource, startIndex) =>
  inputStream = FileInputStream.new(tostring(StringMaker.new()\append(self.path)\append(resource)\append(self.ext)))
  if not rawequal(inputStream, nil)
    byteArray = java_typed_array('B', java_new_array(0, inputStream\available()))
    StreamUtil.getInstance()\getByteArray(inputStream, require('java.io.ByteArrayOutputStream').new(), byteArray)
    return ByteArrayInputStream.new(byteArray)
  return inputStream
ResourceUtil.addResource = (resource, value) =>
  return
ResourceUtil.instance_f = ResourceUtil.new()
return ResourceUtil

