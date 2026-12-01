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
-- package org.allbinary.logic.string
StringUtil = {}
package.loaded['org.allbinary.logic.string.StringUtil'] = StringUtil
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
JsType = java_lazy('jsinterop.annotations.JsType')
JsMethod = java_lazy('jsinterop.annotations.JsMethod')
JsConstructor = java_lazy('jsinterop.annotations.JsConstructor')
JsProperty = java_lazy('jsinterop.annotations.JsProperty')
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
StringUtil.__index = StringUtil
StringUtil.className = 'StringUtil'
StringUtil.javaClassName = 'org.allbinary.logic.string.StringUtil'
StringUtil._init_fields = =>
  self.INIT_STRING = tostring('')
  self.NULL_STRING = 'null'
  self.EMPTY_STRING = ''
  self.ONE_EMPTY_STRING_ARRAY = {self.EMPTY_STRING}
  self.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS = java_new_array(nil, 0, 0)
  self.stringArray = java_new_array(nil, 0)
  return
StringUtil.getInstance = ->
  return StringUtil.instance_f
StringUtil._jinit = (self) ->
  StringUtil._init_fields(self)
  return self
StringUtil.new = (...) ->
  self = setmetatable({}, StringUtil)
  StringUtil._jinit(self, ...)
  return self
StringUtil.getNonNull = (string_) =>
  return string_
StringUtil.getArrayInstance = =>
  return self.stringArray
StringUtil.count = (string_, aChar) =>
  count = 0
  size = #string_
  for index = 0, size - 1
    if rawequal(string.sub(string_, (index) + 1, (index) + 1), aChar)
      count = count + 1
  return count
StringUtil.toString = (anyType) =>
  if not rawequal(anyType, nil)
    return tostring(anyType)
  else
    return self.NULL_STRING
  return
StringUtil.instance_f = StringUtil.new()
return StringUtil

