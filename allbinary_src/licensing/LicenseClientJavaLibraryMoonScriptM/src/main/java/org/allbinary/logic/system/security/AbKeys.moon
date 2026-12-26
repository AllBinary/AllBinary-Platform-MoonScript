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
-- package org.allbinary.logic.system.security
AbKeys = {}
package.loaded['org.allbinary.logic.system.security.AbKeys'] = AbKeys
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeLicenseInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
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
AbKeys.__index = AbKeys
AbKeys.className = 'AbKeys'
AbKeys.javaClassName = 'org.allbinary.logic.system.security.AbKeys'
AbKeys._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
AbKeys.getInstance = ->
  return AbKeys.instance_f
AbKeys._jinit = (self) ->
  AbKeys._init_fields(self)
  return self
AbKeys.new = (...) ->
  self = setmetatable({}, AbKeys)
  AbKeys._jinit(self, ...)
  return self
AbKeys.getKey = (abeClientInformation, keyName) =>
  jm_fn_3 = ->
    self.logUtil\putF('Getting Key: ' .. require('allbinary_java').to_string(keyName), self, 'getKey')
    if rawequal(((keyName < 'DirectX 8' and (-1)) or (keyName > 'DirectX 8' and 1) or 0), 0) or rawequal(((keyName < 'DirectX' and (-1)) or (keyName > 'DirectX' and 1) or 0), 0) or rawequal(((keyName < 'Low Level' and (-1)) or (keyName > 'Low Level' and 1) or 0), 0) or rawequal(((keyName < 'System Drivers' and (-1)) or (keyName > 'System Drivers' and 1) or 0), 0)
      do
        return '__jreturn', 'Temp For Input Library'
    do
      return '__jreturn', AbeLicenseInterfaceFactory.getInstance()\getLicenseInstance(abeClientInformation)\getKey(keyName)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Licensing Failure', self, 'getKey()', e)
      error(LicensingException.new('Unknown License Failure'), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbKeys.instance_f = AbKeys.new()
return AbKeys

