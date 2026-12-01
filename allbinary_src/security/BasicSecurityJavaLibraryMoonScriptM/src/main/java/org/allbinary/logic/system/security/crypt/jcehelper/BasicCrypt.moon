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
-- package org.allbinary.logic.system.security.crypt.jcehelper
BasicCrypt = {}
package.loaded['org.allbinary.logic.system.security.crypt.jcehelper.BasicCrypt'] = BasicCrypt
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
TsUtil = java_lazy('org.allbinary.TsUtil')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
ByteUtil = java_lazy('org.allbinary.logic.java.byteutil.ByteUtil')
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
BasicCrypt.__index = BasicCrypt
BasicCrypt.className = 'BasicCrypt'
BasicCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.BasicCrypt'
BasicCrypt.java_implements = ' CryptInterface '
BasicCrypt.java_interfaces = ->
  return {CryptInterface}
BasicCrypt._init_fields = =>
  self.byteUtil = ByteUtil.getInstance()
  if self.key == nil
    self.key = nil
  return
BasicCrypt._jinit = (self, keyAsString) ->
  BasicCrypt._init_fields(self)
  key = NullUtil.getInstance().NULL_BYTE_ARRAY
  jm_fn_3 = ->
    key = TsUtil.getInstance()\getByteArray(keyAsString)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'AbCrypt(alg,key)', e)
  self.key = key
  return self
BasicCrypt.new = (...) ->
  self = setmetatable({}, BasicCrypt)
  BasicCrypt._jinit(self, ...)
  return self
BasicCrypt.encrypt = (array) =>
  jm_fn_4 = ->
    do
      return '__jreturn', self\mutilate(array)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('Encrypt Failed', self, 'encrypt', e)
    return NullUtil.getInstance().NULL_BYTE_ARRAY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicCrypt.decrypt = (array) =>
  jm_fn_5 = ->
    do
      return '__jreturn', self\mutilate(array)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('decrypt Failed', self, 'decrypt', e)
    return NullUtil.getInstance().NULL_BYTE_ARRAY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicCrypt.mutilate = (array) =>
  value = 0
  for index = 0, (self.key.n or (#self.key)) - 1
    value = self.key[index + 1]
    array = self.byteUtil\xor(array, value)
  return array
return BasicCrypt

