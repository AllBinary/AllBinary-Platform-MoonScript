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
AbeClientInformationInterface = {}
package.loaded['org.allbinary.logic.system.security.licensing.AbeClientInformationInterface'] = AbeClientInformationInterface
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
GenericOperatingSystem = java_lazy('org.allbinary.logic.system.os.GenericOperatingSystem')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
AbeClientInformationInterface.__index = AbeClientInformationInterface
AbeClientInformationInterface.className = 'AbeClientInformationInterface'
AbeClientInformationInterface.javaClassName = 'org.allbinary.logic.system.security.licensing.AbeClientInformationInterface'
AbeClientInformationInterface.init = =>
  error('abstract method init')
  return
AbeClientInformationInterface.getOperatingSystemInterface = =>
  error('abstract method getOperatingSystemInterface')
  return
AbeClientInformationInterface.getName = =>
  error('abstract method getName')
  return
AbeClientInformationInterface.getSpecialName = =>
  error('abstract method getSpecialName')
  return
AbeClientInformationInterface.getVersion = =>
  error('abstract method getVersion')
  return
AbeClientInformationInterface.getLicenseId = =>
  error('abstract method getLicenseId')
  return
AbeClientInformationInterface.getLicenseServers = =>
  error('abstract method getLicenseServers')
  return
AbeClientInformationInterface.getLicenseServer = (index) =>
  error('abstract method getLicenseServer')
  return
AbeClientInformationInterface.getNumberOfLicenseServers = =>
  error('abstract method getNumberOfLicenseServers')
  return
AbeClientInformationInterface.toHashtable = =>
  error('abstract method toHashtable')
  return
AbeClientInformationInterface.isSameId = (alicenseId) =>
  error('abstract method isSameId')
  return
AbeClientInformationInterface.isLargerOrDifferentServerList = (vector) =>
  error('abstract method isLargerOrDifferentServerList')
  return
AbeClientInformationInterface.isHardSale = =>
  error('abstract method isHardSale')
  return
AbeClientInformationInterface.toShortString = =>
  error('abstract method toShortString')
  return
return AbeClientInformationInterface

