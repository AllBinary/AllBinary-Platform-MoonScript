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
TsUtil.__index = TsUtil
TsUtil.className = 'TsUtil'
TsUtil.javaClassName = 'org.allbinary.TsUtil'
TsUtil._jinit = (self) ->
  return self
TsUtil.new = ->
  return TsUtil._jinit(setmetatable({}, TsUtil))
TsUtil.getInstance = ->
  return TsUtil.instance_f
TsUtil.hashCode = (anyType) =>
  return require('allbinary_java').hash_code(anyType)
TsUtil.waitFor = (any, timeoutMillis) =>
  anyType = any
  require('java.lang.Thread').waitOn(anyType, timeoutMillis)
  return
TsUtil.getRecord = (anyType, recordId) =>
  return java_typed_array('B', java_new_array(0, 0))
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
  return false
TsUtil.printAvailableMethods = (anyType) =>
  return
TsUtil.gc = =>
  collectgarbage()
  return
TsUtil.instance_f = TsUtil.new()
return TsUtil

