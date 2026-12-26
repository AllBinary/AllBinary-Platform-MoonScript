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
-- package org.allbinary.business.user
UserInterface = {}
package.loaded['org.allbinary.business.user.UserInterface'] = UserInterface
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
HashMap = java_lazy('java.util.HashMap')
UserConfigurationInterface = java_lazy('org.allbinary.business.user.modules.configuration.UserConfigurationInterface')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
TableMappingInterface = require('org.allbinary.data.tables.TableMappingInterface')
WeblisketSessionInterface = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
ValidationInterface = require('org.allbinary.logic.control.validate.ValidationInterface')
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
UserInterface.__index = UserInterface
UserInterface.className = 'UserInterface'
UserInterface.javaClassName = 'org.allbinary.business.user.UserInterface'
setmetatable(UserInterface, {__index: TableMappingInterface})
UserInterface.java_interfaces = ->
  return {TableMappingInterface, ValidationInterface}
UserInterface.setUserName = (value) =>
  error('abstract method setUserName')
  return
UserInterface.setPrefixName = (value) =>
  error('abstract method setPrefixName')
  return
UserInterface.setFirstName = (value) =>
  error('abstract method setFirstName')
  return
UserInterface.setLastName = (value) =>
  error('abstract method setLastName')
  return
UserInterface.setMiddleName = (value) =>
  error('abstract method setMiddleName')
  return
UserInterface.setSuffixName = (value) =>
  error('abstract method setSuffixName')
  return
UserInterface.setCompany = (value) =>
  error('abstract method setCompany')
  return
UserInterface.setPositionAtCompany = (value) =>
  error('abstract method setPositionAtCompany')
  return
UserInterface.setMainEmail = (value) =>
  error('abstract method setMainEmail')
  return
UserInterface.setSecondaryEmail = (value) =>
  error('abstract method setSecondaryEmail')
  return
UserInterface.setHomePhone = (value) =>
  error('abstract method setHomePhone')
  return
UserInterface.setCellPhone = (value) =>
  error('abstract method setCellPhone')
  return
UserInterface.setWorkPhone = (value) =>
  error('abstract method setWorkPhone')
  return
UserInterface.setOtherContact = (value) =>
  error('abstract method setOtherContact')
  return
UserInterface.setElectronicContact = (value) =>
  error('abstract method setElectronicContact')
  return
UserInterface.setFax = (value) =>
  error('abstract method setFax')
  return
UserInterface.setRole = (aRole) =>
  error('abstract method setRole')
  return
UserInterface.setEncryption = (value) =>
  error('abstract method setEncryption')
  return
UserInterface.setSecret = (value) =>
  error('abstract method setSecret')
  return
UserInterface.setPassword = (value) =>
  error('abstract method setPassword')
  return
UserInterface.setPermissions = (value) =>
  error('abstract method setPermissions')
  return
UserInterface.enable = =>
  error('abstract method enable')
  return
UserInterface.setEnable = (enable) =>
  error('abstract method setEnable')
  return
UserInterface.getUserName = =>
  error('abstract method getUserName')
  return
UserInterface.getPrefixName = =>
  error('abstract method getPrefixName')
  return
UserInterface.getFirstName = =>
  error('abstract method getFirstName')
  return
UserInterface.getLastName = =>
  error('abstract method getLastName')
  return
UserInterface.getMiddleName = =>
  error('abstract method getMiddleName')
  return
UserInterface.getSuffixName = =>
  error('abstract method getSuffixName')
  return
UserInterface.getCompany = =>
  error('abstract method getCompany')
  return
UserInterface.getPositionAtCompany = =>
  error('abstract method getPositionAtCompany')
  return
UserInterface.getMainEmail = =>
  error('abstract method getMainEmail')
  return
UserInterface.getSecondaryEmail = =>
  error('abstract method getSecondaryEmail')
  return
UserInterface.getHomePhone = =>
  error('abstract method getHomePhone')
  return
UserInterface.getCellPhone = =>
  error('abstract method getCellPhone')
  return
UserInterface.getWorkPhone = =>
  error('abstract method getWorkPhone')
  return
UserInterface.getOtherContact = =>
  error('abstract method getOtherContact')
  return
UserInterface.getElectronicContact = =>
  error('abstract method getElectronicContact')
  return
UserInterface.getFax = =>
  error('abstract method getFax')
  return
UserInterface.getRole = =>
  error('abstract method getRole')
  return
UserInterface.getEncryption = =>
  error('abstract method getEncryption')
  return
UserInterface.getSecret = =>
  error('abstract method getSecret')
  return
UserInterface.getPassword = =>
  error('abstract method getPassword')
  return
UserInterface.getPermissions = =>
  error('abstract method getPermissions')
  return
UserInterface.getUserConfigurationInterface = =>
  error('abstract method getUserConfigurationInterface')
  return
UserInterface.setUserConfigurationInterface = (userConfigurationInterface) =>
  error('abstract method setUserConfigurationInterface')
  return
UserInterface.toPasswordHashMap = =>
  error('abstract method toPasswordHashMap')
  return
UserInterface.validateSession = (weblisketSession) =>
  error('abstract method validateSession')
  return
UserInterface.updateSession = (weblisketSession) =>
  error('abstract method updateSession')
  return
UserInterface.isSessionValid = =>
  error('abstract method isSessionValid')
  return
return UserInterface

