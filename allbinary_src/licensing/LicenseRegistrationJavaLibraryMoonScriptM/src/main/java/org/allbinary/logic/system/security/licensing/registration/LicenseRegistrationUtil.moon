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
-- package org.allbinary.logic.system.security.licensing.registration
LicenseRegistrationUtil = {}
package.loaded['org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil'] = LicenseRegistrationUtil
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
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
SpecialMessageUtil = java_lazy('org.allbinary.canvas.SpecialMessageUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
RegistrationConfiguration = java_lazy('org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration')
XmlRpcRemoteLicenseRegistrationClient = java_lazy('org.allbinary.logic.system.security.licensing.registration.XmlRpcRemoteLicenseRegistrationClient')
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
LicenseRegistrationUtil.__index = LicenseRegistrationUtil
LicenseRegistrationUtil.className = 'LicenseRegistrationUtil'
LicenseRegistrationUtil.javaClassName = 'org.allbinary.logic.system.security.licensing.registration.LicenseRegistrationUtil'
LicenseRegistrationUtil._jinit = (self) ->
  return self
LicenseRegistrationUtil.new = (...) ->
  self = setmetatable({}, LicenseRegistrationUtil)
  LicenseRegistrationUtil._jinit(self, ...)
  return self
LicenseRegistrationUtil.process = (abeClientInformation, registrationId) ->
  jm_fn_3 = ->
    commonStrings = CommonStrings.getInstance()
    PreLogUtil.put(require('allbinary_java').to_string(CommonLabels.getInstance().START_LABEL) .. require('allbinary_java').to_string('License Registration'), 'LicenseRegistrationUtil', commonStrings.PROCESS)
    registrationConfiguration = RegistrationConfiguration.getInstance()
    registrationConfiguration\setRegistrationCode(registrationId)
    registrationConfiguration\write()
    hashtable = abeClientInformation\toHashtable()
    hashtable\put(RegistrationConfiguration.getInstance().NAME, registrationId)
    hashtable\put('message', SpecialMessageUtil.getInstance()\get())
    XmlRpcRemoteLicenseRegistrationClient.new(abeClientInformation)\get(hashtable)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putOE('License Registration Exception', 'LicenseRegistrationUtil', 'License Registration', e)
  return
return LicenseRegistrationUtil

