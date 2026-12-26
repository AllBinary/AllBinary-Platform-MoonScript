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
AbCrypt = {}
package.loaded['org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt'] = AbCrypt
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
Security = java_lazy('java.security.Security')
KeySpec = java_lazy('java.security.spec.KeySpec')
Cipher = java_lazy('javax.crypto.Cipher')
SecretKey = java_lazy('javax.crypto.SecretKey')
SecretKeyFactory = java_lazy('javax.crypto.SecretKeyFactory')
TsUtil = java_lazy('org.allbinary.TsUtil')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BouncyCastleProvider = java_lazy('org.bouncycastle.jce.provider.BouncyCastleProvider')
BaseSecretComposite = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.BaseSecretComposite')
KeySpecFactory = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory')
SecretComposite = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.SecretComposite')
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
AbCrypt.__index = AbCrypt
AbCrypt.className = 'AbCrypt'
AbCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt'
AbCrypt.java_implements = ' CryptInterface '
AbCrypt.java_interfaces = ->
  return {CryptInterface}
AbCrypt._init_fields = =>
  self.tsUtil_pAbCrypt = TsUtil.getInstance()
  self.secretComposite_pAbCrypt = BaseSecretComposite.NULL_SECRET_COMPOSITE
  if self.algorithm_pAbCrypt == nil
    self.algorithm_pAbCrypt = nil
  return
AbCrypt._jinit = (self, algorithm) ->
  AbCrypt._init_fields(self)
  self.algorithm_pAbCrypt = algorithm
  return self
AbCrypt.new = (...) ->
  self = setmetatable({}, AbCrypt)
  AbCrypt._jinit(self, ...)
  return self
AbCrypt.init = (keyAsString) =>
  commonStrings = CommonStrings.getInstance()
  jm_fn_3 = ->
    jm_fn_4 = ->
      Security.addProvider(BouncyCastleProvider.new())
      return
    try_ok, try_error, try_value = pcall(jm_fn_4)
    if not try_ok
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.INIT, e)
    if not try_ok
      error(try_error, 0)
    key = self.tsUtil_pAbCrypt\getByteArray(keyAsString)
    keySpec = KeySpecFactory.getInstance()\getInstance(self.algorithm_pAbCrypt, key)
    keyFactory = SecretKeyFactory.getInstance(self.algorithm_pAbCrypt)
    secretKey = keyFactory\generateSecret(keySpec)
    cipher = Cipher.getInstance(self.algorithm_pAbCrypt)
    self.secretComposite_pAbCrypt = SecretComposite.new(secretKey, cipher, key)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE('init Failed', self, commonStrings.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
AbCrypt.encrypt = (array) =>
  jm_fn_5 = ->
    do
      return '__jreturn', self.secretComposite_pAbCrypt\encrypt(array)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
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
AbCrypt.decrypt = (array) =>
  jm_fn_6 = ->
    do
      return '__jreturn', self.secretComposite_pAbCrypt\decrypt(array)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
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
return AbCrypt

