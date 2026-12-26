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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
  return false
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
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
  return (require('java.lang.Double').longBitsToDouble(bits) + 0.0)
TsUtil.intBitsToFloat = (bits) =>
  return (require('java.lang.Float').intBitsToFloat(bits) + 0.0)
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

