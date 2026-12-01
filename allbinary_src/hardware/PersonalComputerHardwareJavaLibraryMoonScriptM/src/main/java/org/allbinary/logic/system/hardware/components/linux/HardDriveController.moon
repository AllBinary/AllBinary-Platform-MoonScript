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
-- package org.allbinary.logic.system.hardware.components.linux
HardDriveController = {}
package.loaded['org.allbinary.logic.system.hardware.components.linux.HardDriveController'] = HardDriveController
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
HardDriveControllerInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface')
HardwareComponentInterface = java_lazy('org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface')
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
HardDriveController.__index = HardDriveController
HardDriveController.className = 'HardDriveController'
HardDriveController.javaClassName = 'org.allbinary.logic.system.hardware.components.linux.HardDriveController'
HardDriveController.java_implements = ' HardwareComponentInterface HardDriveControllerInterface '
HardDriveController.java_interfaces = ->
  return {HardwareComponentInterface, HardDriveControllerInterface}
HardDriveController._init_fields = =>
  if self.data == nil
    self.data = nil
  return
HardDriveController._jinit = (self, data) ->
  HardDriveController._init_fields(self)
  self.data = data
  return self
HardDriveController.new = (...) ->
  self = setmetatable({}, HardDriveController)
  HardDriveController._jinit(self, ...)
  return self
HardDriveController.compareTo = (componentInterface) =>
  return true
HardDriveController.toString = =>
  return self.data
HardDriveController.__tostring = (self) ->
  return self\toString()
return HardDriveController

