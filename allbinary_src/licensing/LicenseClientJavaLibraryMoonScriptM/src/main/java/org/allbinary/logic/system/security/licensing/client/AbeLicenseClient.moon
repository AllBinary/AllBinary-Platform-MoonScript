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
-- package org.allbinary.logic.system.security.licensing.client
AbeLicenseClient = {}
package.loaded['org.allbinary.logic.system.security.licensing.client.AbeLicenseClient'] = AbeLicenseClient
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
LicenseInitInfo = java_lazy('org.allbinary.business.init.LicenseInitInfo')
LicenseInitInfoUtil = java_lazy('org.allbinary.business.init.LicenseInitInfoUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
XmlRpcAbeClient = java_lazy('org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
AbeLicenseInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeLicenseInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
XmlRpcAbeLicenseRetrievalClient = java_lazy('org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient')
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
AbeLicenseClient.__index = AbeLicenseClient
AbeLicenseClient.className = 'AbeLicenseClient'
AbeLicenseClient.javaClassName = 'org.allbinary.logic.system.security.licensing.client.AbeLicenseClient'
AbeLicenseClient._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.MINSERVERS = 3
  return
AbeLicenseClient._jinit = (self) ->
  AbeLicenseClient._init_fields(self)
  return self
AbeLicenseClient.new = (...) ->
  self = setmetatable({}, AbeLicenseClient)
  AbeLicenseClient._jinit(self, ...)
  return self
AbeLicenseClient.get = (abeClientInformation) =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.GET)
    xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.new(abeClientInformation)
    abeLicenseInterface = xmlRpcAbeLicenseClient\get(nil)
    licenseId = abeLicenseInterface\getLicenseId()
    servers = abeLicenseInterface\getServers()
    isNewLicenseId = false
    isBetterServerList = false
    stringValidationUtil = StringValidationUtil.getInstance()
    if stringValidationUtil\isEmpty(abeClientInformation\getLicenseId()) and (not (abeClientInformation\isSameId(licenseId)))
      isNewLicenseId = true
    if servers\size() >= self.MINSERVERS and abeClientInformation\isLargerOrDifferentServerList(servers)
      isBetterServerList = true
    if isBetterServerList or isNewLicenseId
      initInfo = LicenseInitInfoUtil.getInstance()\read()
      initInfo\setLicenseId(licenseId)
      initInfo\setServerList(servers)
      LicenseInitInfoUtil.getInstance()\write(initInfo)
      abeClientInformation\init()
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.GET)
    do
      return '__jreturn', abeLicenseInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbeLicenseClient

