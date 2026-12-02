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
WeakCrypt = {}
package.loaded['org.allbinary.logic.system.security.crypt.WeakCrypt'] = WeakCrypt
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
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbCrypt = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt')
KeySpecFactory = java_lazy('org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
DatabaseEncoder = java_lazy('org.allbinary.logic.system.security.crypt.DatabaseEncoder')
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
WeakCrypt.__index = WeakCrypt
WeakCrypt.className = 'WeakCrypt'
WeakCrypt.javaClassName = 'org.allbinary.logic.system.security.crypt.WeakCrypt'
WeakCrypt._init_fields = =>
  self.tsUtil = TsUtil.getInstance()
  self.abCrypt = AbCrypt.new(KeySpecFactory.getInstance().DES)
  return
WeakCrypt._jinit = (self, key) ->
  WeakCrypt._init_fields(self)
  jm_fn_3 = ->
    self.abCrypt\init(WeakCrypt.keys[key + 1])
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.putOE(commonStrings.EXCEPTION, self, 'SuperCrypt(key)', e)
  return self
WeakCrypt.new = (...) ->
  self = setmetatable({}, WeakCrypt)
  WeakCrypt._jinit(self, ...)
  return self
WeakCrypt.encrypt = (value) =>
  jm_fn_4 = ->
    crypted = self.abCrypt\encrypt(self.tsUtil\getByteArray(value))
    do
      return '__jreturn', DatabaseEncoder.encode(crypted)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('Encrypt Failed', self, 'encrypt', e)
    return StringUtil.getInstance().EMPTY_STRING
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WeakCrypt.decrypt = (value) =>
  jm_fn_5 = ->
    decrypted = self.abCrypt\decrypt(DatabaseEncoder.decode(value))
    do
      jm_fn_6 = (value) ->
        parts = {}
        for index = 1, value.n or (#value)
          parts[index] = string.char(value[index] & 0xFF)
        return table.concat(parts)
      return '__jreturn', (jm_fn_6)(decrypted)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('decrypt Failed', self, 'decrypt', e)
    return StringUtil.getInstance().EMPTY_STRING
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WeakCrypt.keys = {'qwres6qewrupoi1132790jfahleavi89398', '143uk32lngf8675gt1tv9214uvt924ut9u9', '12kvjlvlkv11445v12951v512v9m51295v1', 'gampipoiupg4g43y5u238tu2485u20u0932', 'a93u5uu02s2d2g3259u4395u409u093u9vu', 'nlkxzj90je3mln9l8l89qjf0j3v50j23r9j', '2lk5fn5j23nr8f0233vq35n23jn58vhy843', '9q24334m598t092tkn2iv0982456n425j9g', '5m9uvmt9436243m5v34g09d43i52ki35g99', 'n123lr1iubiu2br32lv32rbu23b32ub2rlb', 'va0u0iovji2ojpvj2oij22poiu4ov2uv28v', 'bkk80gn2v9uc902340ut209pcup0u09utc9', 'mn32m32neee23c42fn32nf3mf2n3fn2m3fm', 'zcxpozo3423voizupovsijevnv3n33o33n3', 'v0345324thv93h03893893vh893v8h3vhzz', 'v8na898v8wyef9ty39yv98yaw39yeeyf8ye', '45zd36d34jg09434hfshp8uj9sy8s7cyr78', 'b098yy0908vdvh983b2lb327980a76s5e5e', 'v90y9v9p8y3r98pagsdgsagyr6y3985yhfh', 'vblkzhhzp8yvzi8u4t9856456zy3rv8a388', 'da7696023rgf28dssfa98asd879hg32hewe', 'afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf', '4gijvqo8vq984hv984hj5j3511h832hf833'}
WeakCrypt.KEYMAX = (WeakCrypt.keys.n or (#WeakCrypt.keys))
return WeakCrypt

