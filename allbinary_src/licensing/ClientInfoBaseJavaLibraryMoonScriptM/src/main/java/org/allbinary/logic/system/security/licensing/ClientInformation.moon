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
ClientInformation.__index = ClientInformation
ClientInformation.className = 'ClientInformation'
ClientInformation.javaClassName = 'org.allbinary.logic.system.security.licensing.ClientInformation'
ClientInformation.java_implements = ' AbeClientInformationInterface '
ClientInformation.java_interfaces = ->
  return {AbeClientInformationInterface}
ClientInformation._init_fields = =>
  self.operatingSystemInterface = NoOperatingSystem.NO_OPERATING_SYSTEM
  self.tsUtil = TsUtil.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.shortName == nil
    self.shortName = nil
  if self.version == nil
    self.version = nil
  if self.specialName == nil
    self.specialName = nil
  self.hardSale = true
  self.licenseId = StringUtil.getInstance().EMPTY_STRING
  self.licenseServers = BasicArrayListUtil.getInstance()\getImmutableInstance()
  return
ClientInformation._jinit = (self, name, version, specialName, shortName) ->
  ClientInformation._init_fields(self)
  self.name_f = name
  self.version = version
  self.specialName = specialName
  self.shortName = tostring(StringMaker.new()\append(shortName)\append(CommonSeps.getInstance().UNDERSCORE)\append(version))
  self\init()
  return self
ClientInformation.new = (...) ->
  self = setmetatable({}, ClientInformation)
  ClientInformation._jinit(self, ...)
  return self
ClientInformation.init = =>
  return
ClientInformation.getOperatingSystemInterface = =>
  return self.operatingSystemInterface
ClientInformation.getName = =>
  return self.name_f
ClientInformation.getSpecialName = =>
  return self.specialName
ClientInformation.getVersion = =>
  return self.version
ClientInformation.getLicenseId = =>
  return self.licenseId
ClientInformation.getLicenseServers = =>
  return self.licenseServers
ClientInformation.getLicenseServer = (index) =>
  return self.licenseServers.objectArray[index + 1]
ClientInformation.getNumberOfLicenseServers = =>
  return self.licenseServers\size()
ClientInformation.toHashtable = =>
  abeClientInformationData = AbeClientInformationData.getInstance()
  genericOperatingSystem = self\getOperatingSystemInterface()
  clientInfoHashtable = StdUtil.getInstance()\createHashtable()
  clientInfoHashtable\put(abeClientInformationData.NAME, self.name_f)
  clientInfoHashtable\put(abeClientInformationData.VERSION, self.version)
  clientInfoHashtable\put(abeClientInformationData.SPECIALNAME, self.specialName)
  clientInfoHashtable\put(abeClientInformationData.LICENSEID, self\getLicenseId())
  clientInfoHashtable\put(abeClientInformationData.OSNAME, genericOperatingSystem\getName())
  clientInfoHashtable\put(abeClientInformationData.OSARCH, genericOperatingSystem\getArch())
  clientInfoHashtable\put(abeClientInformationData.OSVERSION, genericOperatingSystem\getVersion())
  clientInfoHashtable\put(abeClientInformationData.OS, tostring(genericOperatingSystem))
  hardwareInterface = SystemHardwareFactory.getInstance()\getInstance(genericOperatingSystem)
  hardwareString = tostring(hardwareInterface)
  clientInfoHashtable\put(abeClientInformationData.HARDWARE, hardwareString)
  return clientInfoHashtable
ClientInformation.isSameId = (alicenseId) =>
  if rawequal(self.tsUtil\compareTo(self\getLicenseId(), alicenseId), 0)
    return true
  else
    return false
  return
ClientInformation.isLargerOrDifferentServerList = (list) =>
  size = list\size() - 1
  currentSize = self.licenseServers\size() - 1
  if size > currentSize
    return true
  for index = size, 0, -1
    newServerName = list.objectArray[index + 1]
    for index2 = currentSize, 0, -1
      nextOldServerName = self.licenseServers.objectArray[index + 1]
      if not rawequal(self.tsUtil\compareTo(newServerName, nextOldServerName), 0)
        return true
  return false
ClientInformation.setHardSale = (hardSale) =>
  self.hardSale = hardSale
  return
ClientInformation.isHardSale = =>
  return self.hardSale
ClientInformation.setOperatingSystemInterface = (operatingSystemInterface) =>
  self.operatingSystemInterface = operatingSystemInterface
  return
ClientInformation.setLicenseId = (licenseId) =>
  self.licenseId = licenseId
  return
ClientInformation.setLicenseServers = (licenseServers) =>
  self.licenseServers = licenseServers
  return
ClientInformation.toShortString = =>
  return self.shortName
return ClientInformation

