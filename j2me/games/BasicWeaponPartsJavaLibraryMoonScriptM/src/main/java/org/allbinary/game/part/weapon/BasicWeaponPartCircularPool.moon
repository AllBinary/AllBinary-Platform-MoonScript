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
-- package org.allbinary.game.part.weapon
BasicWeaponPartCircularPool = {}
package.loaded['org.allbinary.game.part.weapon.BasicWeaponPartCircularPool'] = BasicWeaponPartCircularPool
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
WeaponProperties = java_lazy('org.allbinary.game.combat.weapon.WeaponProperties')
ScoreableInterface = java_lazy('org.allbinary.game.score.ScoreableInterface')
RelativeRelationship = java_lazy('org.allbinary.graphics.RelativeRelationship')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
BasicWeaponPart = java_lazy('org.allbinary.game.part.weapon.BasicWeaponPart')
BasicWeaponPartFactoryInterface = java_lazy('org.allbinary.game.part.weapon.BasicWeaponPartFactoryInterface')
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
BasicWeaponPartCircularPool.__index = BasicWeaponPartCircularPool
BasicWeaponPartCircularPool.className = 'BasicWeaponPartCircularPool'
BasicWeaponPartCircularPool.javaClassName = 'org.allbinary.game.part.weapon.BasicWeaponPartCircularPool'
BasicWeaponPartCircularPool._init_fields = =>
  self.basicWeaponPart = BasicWeaponPart.NULL_BASIC_WEAPON_PART
  return
BasicWeaponPartCircularPool._jinit = (self) ->
  BasicWeaponPartCircularPool._init_fields(self)
  return self
BasicWeaponPartCircularPool.new = ->
  return BasicWeaponPartCircularPool._jinit(setmetatable({}, BasicWeaponPartCircularPool))
BasicWeaponPartCircularPool.init = (basicWeaponPartFactoryInterface) =>
  self.basicWeaponPart = basicWeaponPartFactoryInterface\getInstance()
  return
BasicWeaponPartCircularPool.getInstance = (sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) =>
  self.basicWeaponPart\init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
  return self.basicWeaponPart
BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = BasicWeaponPartCircularPool.new()
return BasicWeaponPartCircularPool

