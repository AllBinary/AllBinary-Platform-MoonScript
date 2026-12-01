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
-- package org.allbinary.game.layer.pickup
PickedUpLayerTypeFactory = {}
package.loaded['org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory'] = PickedUpLayerTypeFactory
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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
PickedUpLayerType = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerType')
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
PickedUpLayerTypeFactory.__index = PickedUpLayerTypeFactory
PickedUpLayerTypeFactory.className = 'PickedUpLayerTypeFactory'
PickedUpLayerTypeFactory.javaClassName = 'org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory'
PickedUpLayerTypeFactory._init_fields = =>
  self.NONE = PickedUpLayerType.new(StringUtil.getInstance().NULL_STRING)
  self.BEAM = PickedUpLayerType.new('BEAM')
  self.MINE = PickedUpLayerType.new('MINE')
  self.PROJECTILE = PickedUpLayerType.new('PROJECTILE')
  self.ENHANCEMENT = PickedUpLayerType.new('Enhancement')
  self.MORPH = PickedUpLayerType.new('Morph')
  self.PART = PickedUpLayerType.new('Part')
  self.HEAL = PickedUpLayerType.new('Heal')
  self.LIFE = PickedUpLayerType.new('Life')
  self.POINTS = PickedUpLayerType.new('Points')
  return
PickedUpLayerTypeFactory._jinit = (self) ->
  PickedUpLayerTypeFactory._init_fields(self)
  return self
PickedUpLayerTypeFactory.new = ->
  return PickedUpLayerTypeFactory._jinit(setmetatable({}, PickedUpLayerTypeFactory))
PickedUpLayerTypeFactory.getInstance = ->
  return PickedUpLayerTypeFactory.instance_f
PickedUpLayerTypeFactory.instance_f = PickedUpLayerTypeFactory.new()
return PickedUpLayerTypeFactory

