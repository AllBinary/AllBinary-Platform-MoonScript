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
-- package org.allbinary.logic.system.security.licensing
AbeLicenseInterfaceFactory = {}
package.loaded['org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory'] = AbeLicenseInterfaceFactory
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
IOException = java_lazy('java.io.IOException')
Calendar = java_lazy('java.util.Calendar')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeLicenseClient = java_lazy('org.allbinary.logic.system.security.licensing.client.AbeLicenseClient')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AbeClientInformationData = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationData')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeLicenseInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterface')
AbeNoLicense = java_lazy('org.allbinary.logic.system.security.licensing.AbeNoLicense')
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
AbeLicenseInterfaceFactory.__index = AbeLicenseInterfaceFactory
AbeLicenseInterfaceFactory.className = 'AbeLicenseInterfaceFactory'
AbeLicenseInterfaceFactory.javaClassName = 'org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory'
AbeLicenseInterfaceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pAbeLicenseInterfaceFactory = CommonStrings.getInstance()
  self.time_pAbeLicenseInterfaceFactory = 0
  self.check_pAbeLicenseInterfaceFactory = false
  self.checkPeriod_pAbeLicenseInterfaceFactory = 36000000
  self.abeLicenseInterface_pAbeLicenseInterfaceFactory = nil
  return
AbeLicenseInterfaceFactory.getInstance = ->
  return AbeLicenseInterfaceFactory.SINGLETON
AbeLicenseInterfaceFactory._jinit = (self) ->
  AbeLicenseInterfaceFactory._init_fields(self)
  return self
AbeLicenseInterfaceFactory.new = (...) ->
  self = setmetatable({}, AbeLicenseInterfaceFactory)
  AbeLicenseInterfaceFactory._jinit(self, ...)
  return self
AbeLicenseInterfaceFactory.getLicenseInstance = (abeClientInformation) =>
  if self\isTimeToGetKey()
    return self\get(abeClientInformation)
  else
    return self.abeLicenseInterface_pAbeLicenseInterfaceFactory
  return
AbeLicenseInterfaceFactory.get = (abeClientInformation) =>
  jm_fn_3 = ->
    self.logUtil\putF('Getting Keys', self, self.commonStrings_pAbeLicenseInterfaceFactory.GET)
    self.abeLicenseInterface_pAbeLicenseInterfaceFactory = AbeNoLicense.getInstance()
    licenseClient = AbeLicenseClient.new()
    self.abeLicenseInterface_pAbeLicenseInterfaceFactory = licenseClient\get(abeClientInformation)
    if not rawequal(self.abeLicenseInterface_pAbeLicenseInterfaceFactory, nil)
      self.logUtil\putF('Default Key: ' .. require('allbinary_java').to_string(self.abeLicenseInterface_pAbeLicenseInterfaceFactory\getKey(AbeClientInformationData.getInstance().KEY)), self, self.commonStrings_pAbeLicenseInterfaceFactory.GET)
    do
      return '__jreturn', self.abeLicenseInterface_pAbeLicenseInterfaceFactory
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'IOException')
      try_ok = true
      e = try_error
      self.logUtil\put('Licensing IO Error', self, self.commonStrings_pAbeLicenseInterfaceFactory.GET, e)
      error(LicensingException.new('License Server Connection Error'), 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('Licensing Failure', self, self.commonStrings_pAbeLicenseInterfaceFactory.GET, e)
      error(LicensingException.new('Unknown License Failure: ' .. require('allbinary_java').to_string((getmetatable(self).javaClassName or getmetatable(self).className))), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbeLicenseInterfaceFactory.isTimeToGetKey = =>
  calendar = Calendar.getInstance()
  currentTime = calendar\getTimeInMillis()
  if rawequal(self.abeLicenseInterface_pAbeLicenseInterfaceFactory, nil) or rawequal(self.abeLicenseInterface_pAbeLicenseInterfaceFactory, AbeNoLicense.getInstance()) or (not (self.abeLicenseInterface_pAbeLicenseInterfaceFactory\hasKey())) or self\isCheck() or currentTime - self.checkPeriod_pAbeLicenseInterfaceFactory > self.time_pAbeLicenseInterfaceFactory
    self.abeLicenseInterface_pAbeLicenseInterfaceFactory = nil
    self.time_pAbeLicenseInterfaceFactory = currentTime
    return true
  else
    return false
  return
AbeLicenseInterfaceFactory.setCheck = (check) =>
  self.check_pAbeLicenseInterfaceFactory = check
  return
AbeLicenseInterfaceFactory.isCheck = =>
  return self.check_pAbeLicenseInterfaceFactory
AbeLicenseInterfaceFactory.SINGLETON = AbeLicenseInterfaceFactory.new()
return AbeLicenseInterfaceFactory

