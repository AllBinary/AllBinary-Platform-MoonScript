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
-- package org.allbinary.init.crypt.jcehelper
BasicCryptUtil = {}
package.loaded['org.allbinary.init.crypt.jcehelper.BasicCryptUtil'] = BasicCryptUtil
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
InputStream = java_lazy('java.io.InputStream')
TsUtil = java_lazy('org.allbinary.TsUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptInterface = java_lazy('org.allbinary.init.crypt.jcehelper.CryptInterface')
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
BasicCryptUtil.__index = BasicCryptUtil
BasicCryptUtil.className = 'BasicCryptUtil'
BasicCryptUtil.javaClassName = 'org.allbinary.init.crypt.jcehelper.BasicCryptUtil'
BasicCryptUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tsUtil = TsUtil.getInstance()
  self.XML_START = '<?xml'
  return
BasicCryptUtil._jinit = (self) ->
  BasicCryptUtil._init_fields(self)
  return self
BasicCryptUtil.new = ->
  return BasicCryptUtil._jinit(setmetatable({}, BasicCryptUtil))
BasicCryptUtil.getInstance = ->
  return BasicCryptUtil.instance_f
BasicCryptUtil.getDecryptedInputStream = (inputStream, cryptInterface) =>
  buffer = require('java.io.ByteArrayOutputStream').new()
  ch = 0
  while true
    ch = inputStream\read()
    if rawequal(ch, -1)
      break
    buffer\write(ch)
  decrypted = cryptInterface\decrypt(buffer\toByteArray())
  jm_fn_3 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  decryptedString = (jm_fn_3)(decrypted)
  index = ((string.find(decryptedString, self.XML_START, 1, true) or 0) - 1)
  if index > 0
    decryptedString = string.sub(decryptedString, (index) + 1)
  return ByteArrayInputStream.new(self.tsUtil\getByteArray(decryptedString))
BasicCryptUtil.instance_f = BasicCryptUtil.new()
return BasicCryptUtil

