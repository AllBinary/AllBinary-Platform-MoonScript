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
AbeLicenseInterfaceFactory.__index = AbeLicenseInterfaceFactory
AbeLicenseInterfaceFactory.className = 'AbeLicenseInterfaceFactory'
AbeLicenseInterfaceFactory.javaClassName = 'org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory'
AbeLicenseInterfaceFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.time = 0
  self.check = false
  self.checkPeriod = 36000000
  self.abeLicenseInterface = nil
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
    return self.abeLicenseInterface
  return
AbeLicenseInterfaceFactory.get = (abeClientInformation) =>
  jm_fn_3 = ->
    self.logUtil\putF('Getting Keys', self, self.commonStrings.GET)
    self.abeLicenseInterface = AbeNoLicense.getInstance()
    licenseClient = AbeLicenseClient.new()
    self.abeLicenseInterface = licenseClient\get(abeClientInformation)
    if not rawequal(self.abeLicenseInterface, nil)
      self.logUtil\putF(require('allbinary_java').to_string('Default Key: ') .. require('allbinary_java').to_string(self.abeLicenseInterface\getKey(AbeClientInformationData.getInstance().KEY)), self, self.commonStrings.GET)
    do
      return '__jreturn', self.abeLicenseInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put('Licensing IO Error', self, self.commonStrings.GET, e)
    error(LicensingException.new('License Server Connection Error'), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbeLicenseInterfaceFactory.isTimeToGetKey = =>
  calendar = Calendar.getInstance()
  currentTime = calendar\getTimeInMillis()
  if rawequal(self.abeLicenseInterface, nil) or rawequal(self.abeLicenseInterface, AbeNoLicense.getInstance()) or (not (self.abeLicenseInterface\hasKey())) or self\isCheck() or currentTime - self.checkPeriod > self.time
    self.abeLicenseInterface = nil
    self.time = currentTime
    return true
  else
    return false
  return
AbeLicenseInterfaceFactory.setCheck = (check) =>
  self.check = check
  return
AbeLicenseInterfaceFactory.isCheck = =>
  return self.check
AbeLicenseInterfaceFactory.SINGLETON = AbeLicenseInterfaceFactory.new()
return AbeLicenseInterfaceFactory

