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
AbCrypt.__index = AbCrypt
AbCrypt.className = 'AbCrypt'
AbCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt'
AbCrypt.java_implements = ' CryptInterface '
AbCrypt.java_interfaces = ->
  return {CryptInterface}
AbCrypt._init_fields = =>
  self.tsUtil = TsUtil.getInstance()
  self.secretComposite = BaseSecretComposite.NULL_SECRET_COMPOSITE
  if self.algorithm == nil
    self.algorithm = nil
  return
AbCrypt._jinit = (self, algorithm) ->
  AbCrypt._init_fields(self)
  self.algorithm = algorithm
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
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      PreLogUtil.putOE(commonStrings.EXCEPTION, self, commonStrings.INIT, e)
    key = self.tsUtil\getByteArray(keyAsString)
    keySpec = KeySpecFactory.getInstance()\getInstance(self.algorithm, key)
    keyFactory = SecretKeyFactory.getInstance(self.algorithm)
    secretKey = keyFactory\generateSecret(keySpec)
    cipher = Cipher.getInstance(self.algorithm)
    self.secretComposite = SecretComposite.new(secretKey, cipher, key)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('init Failed', self, commonStrings.INIT, e)
  return
AbCrypt.encrypt = (array) =>
  jm_fn_5 = ->
    do
      return '__jreturn', self.secretComposite\encrypt(array)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('Encrypt Failed', self, 'encrypt', e)
    return NullUtil.getInstance().NULL_BYTE_ARRAY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbCrypt.decrypt = (array) =>
  jm_fn_6 = ->
    do
      return '__jreturn', self.secretComposite\decrypt(array)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('decrypt Failed', self, 'decrypt', e)
    return NullUtil.getInstance().NULL_BYTE_ARRAY
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbCrypt

