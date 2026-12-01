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
-- package org.allbinary.logic.system.security.crypt
DatabaseEncoder = {}
package.loaded['org.allbinary.logic.system.security.crypt.DatabaseEncoder'] = DatabaseEncoder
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
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
Tokenizer = java_lazy('org.allbinary.logic.string.tokens.Tokenizer')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
DatabaseEncoder.__index = DatabaseEncoder
DatabaseEncoder.className = 'DatabaseEncoder'
DatabaseEncoder.javaClassName = 'org.allbinary.logic.system.security.crypt.DatabaseEncoder'
DatabaseEncoder._jinit = (self) ->
  return self
DatabaseEncoder.new = (...) ->
  self = setmetatable({}, DatabaseEncoder)
  DatabaseEncoder._jinit(self, ...)
  return self
DatabaseEncoder.encode = (value) ->
  jm_fn_3 = ->
    array = value
    stringBuffer = StringMaker.new()
    for index = 0, (array.n or (#array)) - 1
      stringBuffer\append(tostring(array[index + 1]))
      if index < (array.n or (#array)) - 1
        stringBuffer\append(CommonSeps.getInstance().SPACE)
    do
      return '__jreturn', tostring(stringBuffer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, 'DatabaseEncoder', 'decode', e)
    return StringUtil.getInstance().EMPTY_STRING
  if try_ok and try_error == '__jreturn'
    return try_value
  return
DatabaseEncoder.decode = (value) ->
  jm_fn_4 = ->
    tokenizer = Tokenizer.new(CommonSeps.getInstance().SPACE)
    vector = tokenizer\getTokensFromString(value, BasicArrayListD.new())
    size = vector\size()
    decode = java_typed_array('B', java_new_array(0, size))
    byteOfData = nil
    for index = 0, size - 1
      byteOfData = vector.objectArray[index + 1]
      decode[index + 1] = require('java.lang.Byte').parseByte(byteOfData)
    do
      return '__jreturn', decode
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putSE(commonStrings.EXCEPTION, 'DatabaseEncoder', 'decode', e)
    return NullUtil.getInstance().NULL_BYTE_ARRAY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return DatabaseEncoder

