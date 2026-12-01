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
-- package org.allbinary.business.init
LicenseInitInfoUtil = {}
package.loaded['org.allbinary.business.init.LicenseInitInfoUtil'] = LicenseInitInfoUtil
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
LicenseInitInfoUtil.__index = LicenseInitInfoUtil
LicenseInitInfoUtil.className = 'LicenseInitInfoUtil'
LicenseInitInfoUtil.javaClassName = 'org.allbinary.business.init.LicenseInitInfoUtil'
LicenseInitInfoUtil._init_fields = =>
  self.INITFILENAME = 'licenseinitdata.dat'
  self.ABOUT = 'about'
  self.PRIVACY_POLICY = 'privacy_policy'
  self.OFFICIAL_ALLBINARY_SERVICES_SERVER = 'https://services.allbinary.com/LicServ/serverssl.php'
  return
LicenseInitInfoUtil.getInstance = ->
  return LicenseInitInfoUtil.instance_f
LicenseInitInfoUtil.setFilePath = (filePath) =>
  return
LicenseInitInfoUtil._jinit = (self) ->
  LicenseInitInfoUtil._init_fields(self)
  return self
LicenseInitInfoUtil.new = (...) ->
  self = setmetatable({}, LicenseInitInfoUtil)
  LicenseInitInfoUtil._jinit(self, ...)
  return self
LicenseInitInfoUtil.write = (initData) =>
  return
LicenseInitInfoUtil.read = =>
  return self\readAgain(0)
LicenseInitInfoUtil.readAgain = (initializeCounter) =>
  licenseInitInfo = LicenseInitInfo.new()
  licenseInitInfo\clearServers()
  licenseInitInfo\addServer(self.OFFICIAL_ALLBINARY_SERVICES_SERVER)
  return licenseInitInfo
LicenseInitInfoUtil.instance_f = LicenseInitInfoUtil.new()
return LicenseInitInfoUtil

