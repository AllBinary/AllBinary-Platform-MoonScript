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
-- package org.allbinary.game.layer
VehicleProperties = {}
package.loaded['org.allbinary.game.layer.VehicleProperties'] = VehicleProperties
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
VelocityProperties = java_lazy('org.allbinary.game.physics.velocity.VelocityProperties')
VehicleFrictionProperties = java_lazy('org.allbinary.game.layer.VehicleFrictionProperties')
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
VehicleProperties.__index = VehicleProperties
VehicleProperties.className = 'VehicleProperties'
VehicleProperties.javaClassName = 'org.allbinary.game.layer.VehicleProperties'
VehicleProperties._init_fields = =>
  if self.velocityProperties == nil
    self.velocityProperties = nil
  if self.vehicleFrictionProperties == nil
    self.vehicleFrictionProperties = nil
  return
VehicleProperties._jinit = (self, velocityProperties, vehicleFrictionProperties) ->
  VehicleProperties._init_fields(self)
  self.velocityProperties = velocityProperties
  self.vehicleFrictionProperties = vehicleFrictionProperties
  return self
VehicleProperties.new = (...) ->
  self = setmetatable({}, VehicleProperties)
  VehicleProperties._jinit(self, ...)
  return self
VehicleProperties.getVehicleFrictionProperties = =>
  return self.vehicleFrictionProperties
VehicleProperties.setVehicleFrictionProperties = (vehicleFrictionProperties) =>
  self.vehicleFrictionProperties = vehicleFrictionProperties
  return
VehicleProperties.getVelocityProperties = =>
  return self.velocityProperties
return VehicleProperties

