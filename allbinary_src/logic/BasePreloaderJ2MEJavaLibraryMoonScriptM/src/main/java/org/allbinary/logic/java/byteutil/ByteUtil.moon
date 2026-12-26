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
-- package org.allbinary.logic.java.byteutil
-- Lua's binary ~ (xor): MoonScript has no such operator
jm_bxor = (a, b) -> (a | b) & ~(a & b)
ByteUtil = {}
package.loaded['org.allbinary.logic.java.byteutil.ByteUtil'] = ByteUtil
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
ByteUtil.__index = ByteUtil
ByteUtil.className = 'ByteUtil'
ByteUtil.javaClassName = 'org.allbinary.logic.java.byteutil.ByteUtil'
ByteUtil.getInstance = ->
  return ByteUtil.instance_f
ByteUtil._jinit = (self) ->
  return self
ByteUtil.new = (...) ->
  self = setmetatable({}, ByteUtil)
  ByteUtil._jinit(self, ...)
  return self
ByteUtil.xor = (array, mask) =>
  bytes = java_typed_array('B', java_new_array(0, (array.n or (#array))))
  size = (array.n or (#array))
  index = 0
  currentByte = 0
  while index < size
    currentByte = array[index + 1]
    bytes[index + 1] = ((((jm_bxor(currentByte, mask))) + 0x80 & 0xFF) - 0x80)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return bytes
ByteUtil.not_ = (array) =>
  bytes = java_typed_array('B', java_new_array(0, (array.n or (#array))))
  size = (array.n or (#array))
  index = 0
  while index < size
    bytes[index + 1] = (((~(array[index + 1])) + 0x80 & 0xFF) - 0x80)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return bytes
ByteUtil.xorByte = (array, index) =>
  mask = 0
  if rawequal(index, 0)
    mask = 1
  if rawequal(index, 1)
    mask = 2
  if rawequal(index, 2)
    mask = 4
  if rawequal(index, 3)
    mask = 8
  if rawequal(index, 4)
    mask = 16
  if rawequal(index, 5)
    mask = 32
  if rawequal(index, 6)
    mask = 64
  if rawequal(index, 7)
    mask = (((-(127)) + 0x80 & 0xFF) - 0x80)
  return self\xor(array, mask)
ByteUtil.compare = (newByteArray, oldByteArray) =>
  if not rawequal((newByteArray.n or (#newByteArray)), (oldByteArray.n or (#oldByteArray)))
    return false
  else
    nil
  size = (newByteArray.n or (#newByteArray))
  for index = 0, size - 1
    if not rawequal(newByteArray[index + 1], oldByteArray[index + 1])
      return false
  return true
ByteUtil.compareWithStats = (newByteArray, newSize, oldByteArray, stats) =>
  if not rawequal(newSize, (oldByteArray.n or (#oldByteArray)))
    stats[1] = -(1)
    stats[3] = newSize
    stats[4] = (oldByteArray.n or (#oldByteArray))
    return false
  else
    stats[1] = newSize
  stats[2] = 0
  size = newSize
  for index = 0, size - 1
    if not rawequal(newByteArray[index + 1], oldByteArray[index + 1])
      return false
    stats[2] = (((stats[2] + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return true
ByteUtil.instance_f = ByteUtil.new()
return ByteUtil

