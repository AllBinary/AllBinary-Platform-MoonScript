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
LicenseInitInfo = {}
package.loaded['org.allbinary.business.init.LicenseInitInfo'] = LicenseInitInfo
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
DebugFactory = java_lazy('org.allbinary.debug.DebugFactory')
NoDebug = java_lazy('org.allbinary.debug.NoDebug')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
LicenseInitInfo.__index = LicenseInitInfo
LicenseInitInfo.className = 'LicenseInitInfo'
LicenseInitInfo.javaClassName = 'org.allbinary.business.init.LicenseInitInfo'
LicenseInitInfo._init_fields = =>
  self.id = StringUtil.getInstance().EMPTY_STRING
  self.serverVector = BasicArrayListD.new()
  return
LicenseInitInfo._jinit = (self) ->
  LicenseInitInfo._init_fields(self)
  return self
LicenseInitInfo.new = (...) ->
  self = setmetatable({}, LicenseInitInfo)
  LicenseInitInfo._jinit(self, ...)
  return self
LicenseInitInfo.getLicenseId = =>
  return self.id
LicenseInitInfo.getServer = (index) =>
  return self.serverVector.objectArray[index + 1]
LicenseInitInfo.getNumberOfServers = =>
  return self.serverVector\size()
LicenseInitInfo.setLicenseId = (value) =>
  self.id = value
  return
LicenseInitInfo.clearServers = =>
  self.serverVector = BasicArrayListD.new()
  return
LicenseInitInfo.setServer = (value, index) =>
  self.serverVector\addAt(index, value)
  return
LicenseInitInfo.addServer = (value) =>
  self.serverVector\add(value)
  return
LicenseInitInfo.getServerList = =>
  return self.serverVector
LicenseInitInfo.setServerList = (servers) =>
  if rawequal(DebugFactory.getInstance(), NoDebug.getInstance())
    self.serverVector = servers
  return
return LicenseInitInfo

