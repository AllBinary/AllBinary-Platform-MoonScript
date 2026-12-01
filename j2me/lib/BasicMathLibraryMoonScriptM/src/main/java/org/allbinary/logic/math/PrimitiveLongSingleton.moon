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
-- package org.allbinary.logic.math
PrimitiveLongSingleton = {}
package.loaded['org.allbinary.logic.math.PrimitiveLongSingleton'] = PrimitiveLongSingleton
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
PrimitiveLongSingleton.__index = PrimitiveLongSingleton
PrimitiveLongSingleton.className = 'PrimitiveLongSingleton'
PrimitiveLongSingleton.javaClassName = 'org.allbinary.logic.math.PrimitiveLongSingleton'
PrimitiveLongSingleton._init_fields = =>
  self.UNK = {'U', 'n', 'k'}
  self.NUMBER_ARRAY = {jt: 'B', 0, 1, 2, 3, 4, 5, 6, 7, 8, 9}
  self.NUMBER_CHAR_ARRAY = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'}
  self.NUMBER_CHAR_ARRAYS = {{'0'}, {'1'}, {'2'}, {'3'}, {'4'}, {'5'}, {'6'}, {'7'}, {'8'}, {'9'}}
  self.ZERO = {self.NUMBER_CHAR_ARRAY[1]}
  return
PrimitiveLongSingleton._jinit = (self) ->
  PrimitiveLongSingleton._init_fields(self)
  return self
PrimitiveLongSingleton.new = ->
  return PrimitiveLongSingleton._jinit(setmetatable({}, PrimitiveLongSingleton))
PrimitiveLongSingleton.getInstance = ->
  return PrimitiveLongSingleton.instance_f
PrimitiveLongSingleton.getNumberFromChar = (numberAsChar) =>
  size = (self.NUMBER_CHAR_ARRAY.n or (#self.NUMBER_CHAR_ARRAY))
  for index = 0, size - 1
    if rawequal(self.NUMBER_CHAR_ARRAY[index + 1], numberAsChar)
      return self.NUMBER_ARRAY[index + 1]
  error(require('java.lang.Exception').new(tostring(StringMaker.new()\append('numberAsChar was not in array: ')\appendchar(numberAsChar))), 0)
  return
PrimitiveLongSingleton.instance_f = PrimitiveLongSingleton.new()
return PrimitiveLongSingleton

