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
TsUtil = java_lazy('org.allbinary.TsUtil')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
ByteUtil = java_lazy('org.allbinary.logic.java.byteutil.ByteUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
BasicCrypt.__index = BasicCrypt
BasicCrypt.className = 'BasicCrypt'
BasicCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.BasicCrypt'
BasicCrypt.java_implements = ' CryptInterface '
BasicCrypt.java_interfaces = ->
  return {CryptInterface}
BasicCrypt._init_fields = =>
  self.byteUtil_pBasicCrypt = ByteUtil.getInstance()
  if self.key_pBasicCrypt == nil
    self.key_pBasicCrypt = nil
  return
BasicCrypt._jinit = (self, keyAsString) ->
  BasicCrypt._init_fields(self)
  key = NullUtil.getInstance().NULL_BYTE_ARRAY
  jm_fn_3 = ->
    key = TsUtil.getInstance()\getByteArray(keyAsString)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'AbCrypt(alg,key)', e)
  if not try_ok
    error(try_error, 0)
  self.key_pBasicCrypt = key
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE('Encrypt Failed', self, 'encrypt', e)
      return NullUtil.getInstance().NULL_BYTE_ARRAY
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE('decrypt Failed', self, 'decrypt', e)
      return NullUtil.getInstance().NULL_BYTE_ARRAY
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
BasicCrypt.mutilate = (array) =>
  value = 0
  for index = 0, (self.key_pBasicCrypt.n or (#self.key_pBasicCrypt)) - 1
    value = self.key_pBasicCrypt[index + 1]
    array = self.byteUtil_pBasicCrypt\xor(array, value)
  return array
return BasicCrypt

