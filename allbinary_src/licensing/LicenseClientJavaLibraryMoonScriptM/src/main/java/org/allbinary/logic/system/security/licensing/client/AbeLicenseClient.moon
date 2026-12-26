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
AbeLicenseClient.__index = AbeLicenseClient
AbeLicenseClient.className = 'AbeLicenseClient'
AbeLicenseClient.javaClassName = 'org.allbinary.logic.system.security.licensing.client.AbeLicenseClient'
AbeLicenseClient._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pAbeLicenseClient = CommonStrings.getInstance()
  self.MINSERVERS_pAbeLicenseClient = 3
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
    self.logUtil\putF(self.commonStrings_pAbeLicenseClient.START, self, self.commonStrings_pAbeLicenseClient.GET)
    xmlRpcAbeLicenseClient = XmlRpcAbeLicenseRetrievalClient.new(abeClientInformation)
    abeLicenseInterface = xmlRpcAbeLicenseClient\get(nil)
    licenseId = abeLicenseInterface\getLicenseId()
    servers = abeLicenseInterface\getServers()
    isNewLicenseId = false
    isBetterServerList = false
    stringValidationUtil = StringValidationUtil.getInstance()
    if stringValidationUtil\isEmpty(abeClientInformation\getLicenseId()) and (not (abeClientInformation\isSameId(licenseId)))
      isNewLicenseId = true
    if servers\size() >= self.MINSERVERS_pAbeLicenseClient and abeClientInformation\isLargerOrDifferentServerList(servers)
      isBetterServerList = true
    if isBetterServerList or isNewLicenseId
      initInfo = LicenseInitInfoUtil.getInstance()\read()
      initInfo\setLicenseId(licenseId)
      initInfo\setServerList(servers)
      LicenseInitInfoUtil.getInstance()\write(initInfo)
      abeClientInformation\init()
    self.logUtil\putF(self.commonStrings_pAbeLicenseClient.END, self, self.commonStrings_pAbeLicenseClient.GET)
    do
      return '__jreturn', abeLicenseInterface
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbeLicenseClient

