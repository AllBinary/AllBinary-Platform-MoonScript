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
AbBasicCrypt = {}
package.loaded['org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt'] = AbBasicCrypt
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
Provider = java_lazy('java.security.Provider')
Security = java_lazy('java.security.Security')
KeySpec = java_lazy('java.security.spec.KeySpec')
Cipher = java_lazy('javax.crypto.Cipher')
SecretKey = java_lazy('javax.crypto.SecretKey')
SecretKeyFactory = java_lazy('javax.crypto.SecretKeyFactory')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
SunJCE = java_lazy('com.sun.crypto.provider.SunJCE')
KeySpecFactory = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory')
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
AbBasicCrypt.__index = AbBasicCrypt
AbBasicCrypt.className = 'AbBasicCrypt'
AbBasicCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt'
AbBasicCrypt.java_implements = ' CryptInterface '
AbBasicCrypt.java_interfaces = ->
  return {CryptInterface}
AbBasicCrypt._init_fields = =>
  if self.cipher_pAbBasicCrypt == nil
    self.cipher_pAbBasicCrypt = nil
  if self.secretKey_pAbBasicCrypt == nil
    self.secretKey_pAbBasicCrypt = nil
  if self.algorithm_pAbBasicCrypt == nil
    self.algorithm_pAbBasicCrypt = nil
  if self.key_pAbBasicCrypt == nil
    self.key_pAbBasicCrypt = nil
  return
AbBasicCrypt._jinit = (self, algorithm, key) ->
  AbBasicCrypt._init_fields(self)
  jm_fn_3 = ->
    self.algorithm_pAbBasicCrypt = algorithm
    self.key_pAbBasicCrypt = key\getBytes()
    self\init()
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
  return self
AbBasicCrypt.new = (...) ->
  self = setmetatable({}, AbBasicCrypt)
  AbBasicCrypt._jinit(self, ...)
  return self
AbBasicCrypt.init = =>
  jm_fn_4 = ->
    sunJce = SunJCE.new()
    Security.addProvider(sunJce)
    keySpec = KeySpecFactory.getInstance()\getInstance(self.algorithm_pAbBasicCrypt, self.key_pAbBasicCrypt)
    keyFactory = SecretKeyFactory.getInstance(self.algorithm_pAbBasicCrypt)
    self.secretKey_pAbBasicCrypt = keyFactory\generateSecret(keySpec)
    self.cipher_pAbBasicCrypt = Cipher.getInstance(self.algorithm_pAbBasicCrypt)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      PreLogUtil.putOE('init Failed', self, commonStrings.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
AbBasicCrypt.encrypt = (array) =>
  jm_fn_5 = ->
    self.cipher_pAbBasicCrypt\init(Cipher.ENCRYPT_MODE, self.secretKey_pAbBasicCrypt)
    ivArray = self.secretKey_pAbBasicCrypt\getEncoded()
    encrypted = self.cipher_pAbBasicCrypt\doFinal(array)
    result = java_typed_array('B', java_new_array(0, ((((ivArray.n or (#ivArray)) + (encrypted.n or (#encrypted))) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    PreLogUtil.put('ivArray Length: ' .. require('allbinary_java').to_string((ivArray.n or (#ivArray))), self, 'encrypt')
    for index = 0, (ivArray.n or (#ivArray)) - 1
      result[index + 1] = ivArray[index + 1]
    for index = 0, (encrypted.n or (#encrypted)) - 1
      result[index + (ivArray.n or (#ivArray)) + 1] = encrypted[index + 1]
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE('Encrypt Failed', self, 'encrypt', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbBasicCrypt.decrypt = (array) =>
  jm_fn_6 = ->
    self.cipher_pAbBasicCrypt\init(Cipher.DECRYPT_MODE, self.secretKey_pAbBasicCrypt)
    ivArray = java_typed_array('B', java_new_array(0, 8))
    for index = 0, 8 - 1
      ivArray[index + 1] = array[index + 1]
    PreLogUtil.put('ivArray Length: ' .. require('allbinary_java').to_string((ivArray.n or (#ivArray))), self, 'encrypt')
    result = java_typed_array('B', java_new_array(0, (array.n or (#array)) - (ivArray.n or (#ivArray))))
    for index = (ivArray.n or (#ivArray)), (array.n or (#array)) - 1
      result[index - (ivArray.n or (#ivArray)) + 1] = array[index + 1]
    decrypted = self.cipher_pAbBasicCrypt\doFinal(result)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      PreLogUtil.putOE('decrypt Failed', self, 'decrypt', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbBasicCrypt

