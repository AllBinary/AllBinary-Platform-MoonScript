-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
-- package org.allbinary
TsUtil = {}
package.loaded['org.allbinary.TsUtil'] = TsUtil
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
Displayable = java_lazy('javax.microedition.lcdui.Displayable')
Form = java_lazy('javax.microedition.lcdui.Form')
InvalidRecordIDException = java_lazy('javax.microedition.rms.InvalidRecordIDException')
RecordStore = java_lazy('javax.microedition.rms.RecordStore')
RecordStoreException = java_lazy('javax.microedition.rms.RecordStoreException')
RecordStoreNotOpenException = java_lazy('javax.microedition.rms.RecordStoreNotOpenException')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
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
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
TsUtil.__index = TsUtil
TsUtil.className = 'TsUtil'
TsUtil.javaClassName = 'org.allbinary.TsUtil'
TsUtil._jinit = (self) ->
  return self
TsUtil.new = ->
  return TsUtil._jinit(setmetatable({}, TsUtil))
TsUtil.getInstance = ->
  return TsUtil.instance_f
TsUtil.longBitsToDouble = (bits) =>
  return require('java.lang.Double').longBitsToDouble(bits)
TsUtil.intBitsToFloat = (bits) =>
  return require('java.lang.Float').intBitsToFloat(bits)
TsUtil.hashCode = (anyType) =>
  return require('allbinary_java').hash_code(anyType)
TsUtil.waitFor = (any, timeoutMillis) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
TsUtil.getRecord = (anyType, recordId) =>
  recordStore = anyType
  data = nil
  do
    data = java_typed_array('B', java_new_array(0, recordStore\getRecordSize(recordId)))
    recordStore\getRecord(recordId, data, 0)
  jm_fn_4 = ->
    if (data.n or (#data)) < 1
      return NullUtil.getInstance().NULL_BYTE_ARRAY
    else
      return data
    return
  return (jm_fn_4)()
TsUtil.compareTo = (a, b) =>
  return ((a < b and (-1)) or (a > b and 1) or 0)
TsUtil.equalIgnoreCase = (a, b) =>
  return (string.lower(a) == string.lower(b))
TsUtil.equalsNotstring = (anyType, object2) =>
  return require('allbinary_java').equals(anyType, object2)
TsUtil.toNumberFromChar = (value) =>
  return require('allbinary_java').char_code(value)
TsUtil.toNumber = (value) =>
  return value
TsUtil.getByteArray = (string_) =>
  return {string.byte(string_, 1, -1)}
TsUtil.isItemListener = (owner) =>
  if java_instanceof(owner, Form)
    return true
  else
    return false
  return
TsUtil.gc = =>
  return
TsUtil.instance_f = TsUtil.new()
return TsUtil

