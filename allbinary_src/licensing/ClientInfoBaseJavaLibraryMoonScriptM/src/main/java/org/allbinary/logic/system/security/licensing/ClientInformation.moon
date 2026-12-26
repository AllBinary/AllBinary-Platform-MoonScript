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
ClientInformation = {}
package.loaded['org.allbinary.logic.system.security.licensing.ClientInformation'] = ClientInformation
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
HardwareInterface = java_lazy('org.allbinary.logic.system.hardware.HardwareInterface')
SystemHardwareFactory = java_lazy('org.allbinary.logic.system.hardware.SystemHardwareFactory')
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
NoOperatingSystem = java_lazy('org.allbinary.logic.system.os.NoOperatingSystem')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListUtil = java_lazy('org.allbinary.util.BasicArrayListUtil')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
AbeClientInformationInterface = require('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeClientInformationData = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationData')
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
ClientInformation.__index = ClientInformation
ClientInformation.className = 'ClientInformation'
ClientInformation.javaClassName = 'org.allbinary.logic.system.security.licensing.ClientInformation'
ClientInformation.java_implements = ' AbeClientInformationInterface '
ClientInformation.java_interfaces = ->
  return {AbeClientInformationInterface}
ClientInformation._init_fields = =>
  self.operatingSystemInterface_pClientInformation = NoOperatingSystem.NO_OPERATING_SYSTEM
  self.tsUtil_pClientInformation = TsUtil.getInstance()
  if self.name_f_pClientInformation == nil
    self.name_f_pClientInformation = nil
  if self.shortName_pClientInformation == nil
    self.shortName_pClientInformation = nil
  if self.version_pClientInformation == nil
    self.version_pClientInformation = nil
  if self.specialName_pClientInformation == nil
    self.specialName_pClientInformation = nil
  self.hardSale_pClientInformation = true
  self.licenseId_pClientInformation = StringUtil.getInstance().EMPTY_STRING
  self.licenseServers_pClientInformation = BasicArrayListUtil.getInstance()\getImmutableInstance()
  return
ClientInformation._jinit = (self, name, version, specialName, shortName) ->
  ClientInformation._init_fields(self)
  self.name_f_pClientInformation = name
  self.version_pClientInformation = version
  self.specialName_pClientInformation = specialName
  self.shortName_pClientInformation = require('allbinary_java').to_string(StringMaker.new()\append(shortName)\append(CommonSeps.getInstance().UNDERSCORE)\append(version))
  self\init()
  return self
ClientInformation.new = (...) ->
  self = setmetatable({}, ClientInformation)
  ClientInformation._jinit(self, ...)
  return self
ClientInformation.init = =>
  return
ClientInformation.getOperatingSystemInterface = =>
  return self.operatingSystemInterface_pClientInformation
ClientInformation.getName = =>
  return self.name_f_pClientInformation
ClientInformation.getSpecialName = =>
  return self.specialName_pClientInformation
ClientInformation.getVersion = =>
  return self.version_pClientInformation
ClientInformation.getLicenseId = =>
  return self.licenseId_pClientInformation
ClientInformation.getLicenseServers = =>
  return self.licenseServers_pClientInformation
ClientInformation.getLicenseServer = (index) =>
  return self.licenseServers_pClientInformation.objectArray[index + 1]
ClientInformation.getNumberOfLicenseServers = =>
  return self.licenseServers_pClientInformation\size()
ClientInformation.toHashtable = =>
  abeClientInformationData = AbeClientInformationData.getInstance()
  genericOperatingSystem = self\getOperatingSystemInterface()
  clientInfoHashtable = StdUtil.getInstance()\createHashtable()
  clientInfoHashtable\put(abeClientInformationData.NAME, self.name_f_pClientInformation)
  clientInfoHashtable\put(abeClientInformationData.VERSION, self.version_pClientInformation)
  clientInfoHashtable\put(abeClientInformationData.SPECIALNAME, self.specialName_pClientInformation)
  clientInfoHashtable\put(abeClientInformationData.LICENSEID, self\getLicenseId())
  clientInfoHashtable\put(abeClientInformationData.OSNAME, genericOperatingSystem\getName())
  clientInfoHashtable\put(abeClientInformationData.OSARCH, genericOperatingSystem\getArch())
  clientInfoHashtable\put(abeClientInformationData.OSVERSION, genericOperatingSystem\getVersion())
  clientInfoHashtable\put(abeClientInformationData.OS, require('allbinary_java').to_string(genericOperatingSystem))
  hardwareInterface = SystemHardwareFactory.getInstance()\getInstance(genericOperatingSystem)
  hardwareString = require('allbinary_java').to_string(hardwareInterface)
  clientInfoHashtable\put(abeClientInformationData.HARDWARE, hardwareString)
  return clientInfoHashtable
ClientInformation.isSameId = (alicenseId) =>
  if rawequal(self.tsUtil_pClientInformation\compareTo(self\getLicenseId(), alicenseId), 0)
    return true
  else
    return false
  return
ClientInformation.isLargerOrDifferentServerList = (list) =>
  size = list\size() - 1
  currentSize = self.licenseServers_pClientInformation\size() - 1
  if size > currentSize
    return true
  for index = size, 0, -1
    newServerName = list.objectArray[index + 1]
    for index2 = currentSize, 0, -1
      nextOldServerName = self.licenseServers_pClientInformation.objectArray[index + 1]
      if not rawequal(self.tsUtil_pClientInformation\compareTo(newServerName, nextOldServerName), 0)
        return true
  return false
ClientInformation.setHardSale = (hardSale) =>
  self.hardSale_pClientInformation = hardSale
  return
ClientInformation.isHardSale = =>
  return self.hardSale_pClientInformation
ClientInformation.setOperatingSystemInterface = (operatingSystemInterface) =>
  self.operatingSystemInterface_pClientInformation = operatingSystemInterface
  return
ClientInformation.setLicenseId = (licenseId) =>
  self.licenseId_pClientInformation = licenseId
  return
ClientInformation.setLicenseServers = (licenseServers) =>
  self.licenseServers_pClientInformation = licenseServers
  return
ClientInformation.toShortString = =>
  return self.shortName_pClientInformation
return ClientInformation

