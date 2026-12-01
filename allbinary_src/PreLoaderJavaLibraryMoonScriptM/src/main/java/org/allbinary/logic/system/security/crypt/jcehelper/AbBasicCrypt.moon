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
AbBasicCrypt.__index = AbBasicCrypt
AbBasicCrypt.className = 'AbBasicCrypt'
AbBasicCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.AbBasicCrypt'
AbBasicCrypt.java_implements = ' CryptInterface '
AbBasicCrypt.java_interfaces = ->
  return {CryptInterface}
AbBasicCrypt._init_fields = =>
  if self.cipher == nil
    self.cipher = nil
  if self.secretKey == nil
    self.secretKey = nil
  if self.algorithm == nil
    self.algorithm = nil
  if self.key == nil
    self.key = nil
  return
AbBasicCrypt._jinit = (self, algorithm, key) ->
  AbBasicCrypt._init_fields(self)
  jm_fn_3 = ->
    self.algorithm = algorithm
    self.key = key\getBytes()
    self\init()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'AbCrypt(alg,key)', e)
  return self
AbBasicCrypt.new = (...) ->
  self = setmetatable({}, AbBasicCrypt)
  AbBasicCrypt._jinit(self, ...)
  return self
AbBasicCrypt.init = =>
  jm_fn_4 = ->
    sunJce = SunJCE.new()
    Security.addProvider(sunJce)
    keySpec = KeySpecFactory.getInstance()\getInstance(self.algorithm, self.key)
    keyFactory = SecretKeyFactory.getInstance(self.algorithm)
    self.secretKey = keyFactory\generateSecret(keySpec)
    self.cipher = Cipher.getInstance(self.algorithm)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE('init Failed', self, commonStrings.INIT, e)
  return
AbBasicCrypt.encrypt = (array) =>
  jm_fn_5 = ->
    self.cipher\init(Cipher.ENCRYPT_MODE, self.secretKey)
    ivArray = self.secretKey\getEncoded()
    encrypted = self.cipher\doFinal(array)
    result = java_typed_array('B', java_new_array(0, (ivArray.n or (#ivArray)) + (encrypted.n or (#encrypted))))
    PreLogUtil.put(require('allbinary_java').to_string('ivArray Length: ') .. require('allbinary_java').to_string((ivArray.n or (#ivArray))), self, 'encrypt')
    for index = 0, (ivArray.n or (#ivArray)) - 1
      result[index + 1] = ivArray[index + 1]
    for index = 0, (encrypted.n or (#encrypted)) - 1
      result[index + (ivArray.n or (#ivArray)) + 1] = encrypted[index + 1]
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('Encrypt Failed', self, 'encrypt', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbBasicCrypt.decrypt = (array) =>
  jm_fn_6 = ->
    self.cipher\init(Cipher.DECRYPT_MODE, self.secretKey)
    ivArray = java_typed_array('B', java_new_array(0, 8))
    for index = 0, 8 - 1
      ivArray[index + 1] = array[index + 1]
    PreLogUtil.put(require('allbinary_java').to_string('ivArray Length: ') .. require('allbinary_java').to_string((ivArray.n or (#ivArray))), self, 'encrypt')
    result = java_typed_array('B', java_new_array(0, (array.n or (#array)) - (ivArray.n or (#ivArray))))
    for index = (ivArray.n or (#ivArray)), (array.n or (#array)) - 1
      result[index - (ivArray.n or (#ivArray)) + 1] = array[index + 1]
    decrypted = self.cipher\doFinal(result)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('decrypt Failed', self, 'decrypt', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbBasicCrypt

