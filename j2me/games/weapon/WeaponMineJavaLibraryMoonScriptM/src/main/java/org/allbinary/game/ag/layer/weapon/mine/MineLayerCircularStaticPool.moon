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
-- package org.allbinary.game.ag.layer.weapon.mine
MineLayerCircularStaticPool = {}
package.loaded['org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool'] = MineLayerCircularStaticPool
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
WeaponLayerCircularPool = java_lazy('org.allbinary.game.layer.weapon.WeaponLayerCircularPool')
ViewPositionFactoryInterface = java_lazy('org.allbinary.view.ViewPositionFactoryInterface')
MineCountedPickedUpLayerInterfaceFactory = java_lazy('org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory')
MineLayerFactory = java_lazy('org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory')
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
MineLayerCircularStaticPool.__index = MineLayerCircularStaticPool
MineLayerCircularStaticPool.className = 'MineLayerCircularStaticPool'
MineLayerCircularStaticPool.javaClassName = 'org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool'
MineLayerCircularStaticPool._jinit = (self) ->
  return self
MineLayerCircularStaticPool.new = ->
  return MineLayerCircularStaticPool._jinit(setmetatable({}, MineLayerCircularStaticPool))
MineLayerCircularStaticPool.init = (viewPositionFactoryInterface) ->
  MineCountedPickedUpLayerInterfaceFactory.init()
  MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL\initAllBinaryLayerCircularPool(MineLayerFactory.new(viewPositionFactoryInterface), 20)
  return
MineLayerCircularStaticPool.getInstance = ->
  return MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL
MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL = WeaponLayerCircularPool.new()
return MineLayerCircularStaticPool

