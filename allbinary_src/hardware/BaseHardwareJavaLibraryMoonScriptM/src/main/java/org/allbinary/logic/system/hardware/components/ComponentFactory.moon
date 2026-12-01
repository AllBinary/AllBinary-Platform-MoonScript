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
-- package org.allbinary.logic.system.hardware.components
ComponentFactory = {}
package.loaded['org.allbinary.logic.system.hardware.components.ComponentFactory'] = ComponentFactory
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
Component = java_lazy('org.allbinary.logic.system.hardware.components.Component')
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
ComponentFactory.__index = ComponentFactory
ComponentFactory.className = 'ComponentFactory'
ComponentFactory.javaClassName = 'org.allbinary.logic.system.hardware.components.ComponentFactory'
ComponentFactory._init_fields = =>
  self.VGA = Component.new('VGA')
  self.IDE = Component.new('IDE')
  self.SCSI = Component.new('SCSI')
  self.BRIDGE = Component.new('bridge')
  self.ETHERNET = Component.new('Ethernet')
  self.USB = Component.new('USB')
  self.MULTIMEDIA = Component.new('Multimedia')
  self.PCI = Component.new('PCI')
  self.RAID = Component.new('RAID')
  self.SMBUS = Component.new('SMBus')
  self.PIC = Component.new('PIC')
  self.Class = Component.new('Class')
  self.UNKNOWN = Component.new(CommonStrings.getInstance().UNKNOWN)
  return
ComponentFactory._jinit = (self) ->
  ComponentFactory._init_fields(self)
  return self
ComponentFactory.new = ->
  return ComponentFactory._jinit(setmetatable({}, ComponentFactory))
ComponentFactory.getInstance = ->
  return ComponentFactory.instance_f
ComponentFactory.instance_f = ComponentFactory.new()
return ComponentFactory

