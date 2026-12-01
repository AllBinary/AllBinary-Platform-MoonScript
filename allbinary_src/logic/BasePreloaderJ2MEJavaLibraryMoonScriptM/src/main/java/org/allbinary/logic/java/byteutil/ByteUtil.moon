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
    bytes[index + 1] = (jm_bxor(currentByte, mask))
    index = index + 1
  return bytes
ByteUtil.not_ = (array) =>
  bytes = java_typed_array('B', java_new_array(0, (array.n or (#array))))
  size = (array.n or (#array))
  index = 0
  while index < size
    bytes[index + 1] = ~array[index + 1]
    index = index + 1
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
    mask = -127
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
    stats[1] = -1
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
    stats[2] = stats[2] + 1
  return true
ByteUtil.instance_f = ByteUtil.new()
return ByteUtil

