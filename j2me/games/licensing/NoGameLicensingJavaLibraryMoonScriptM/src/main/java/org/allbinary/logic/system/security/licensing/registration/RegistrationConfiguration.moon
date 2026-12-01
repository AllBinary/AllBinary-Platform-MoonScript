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
RegistrationConfiguration = {}
package.loaded['org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration'] = RegistrationConfiguration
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
RegistrationConfiguration.__index = RegistrationConfiguration
RegistrationConfiguration.className = 'RegistrationConfiguration'
RegistrationConfiguration.javaClassName = 'org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration'
RegistrationConfiguration._init_fields = =>
  self.registrationCode = 'No Registration Code'
  self.NAME = 'registrationid'
  return
RegistrationConfiguration._jinit = (self) ->
  RegistrationConfiguration._init_fields(self)
  return self
RegistrationConfiguration.new = (...) ->
  self = setmetatable({}, RegistrationConfiguration)
  RegistrationConfiguration._jinit(self, ...)
  return self
RegistrationConfiguration.getInstance = ->
  return RegistrationConfiguration.SINGLETON
RegistrationConfiguration.read = =>
  return
RegistrationConfiguration.write = =>
  return
RegistrationConfiguration.toString = =>
  return tostring(StringMaker.new()\append('Registration Code: ')\append(self\getRegistrationCode()))
RegistrationConfiguration.__tostring = (self) ->
  return self\toString()
RegistrationConfiguration.setRegistrationCode = (registrationCode) =>
  self.registrationCode = registrationCode
  return
RegistrationConfiguration.getRegistrationCode = =>
  return self.registrationCode
RegistrationConfiguration.SINGLETON = RegistrationConfiguration.new()
return RegistrationConfiguration

