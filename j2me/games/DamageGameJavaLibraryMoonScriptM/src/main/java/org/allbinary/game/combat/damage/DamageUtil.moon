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
-- package org.allbinary.game.combat.damage
DamageUtil = {}
package.loaded['org.allbinary.game.combat.damage.DamageUtil'] = DamageUtil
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
CollidableCompositeLayer = java_lazy('org.allbinary.game.layer.CollidableCompositeLayer')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
DamageableInterface = java_lazy('org.allbinary.game.combat.damage.DamageableInterface')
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
DamageUtil.__index = DamageUtil
DamageUtil.className = 'DamageUtil'
DamageUtil.javaClassName = 'org.allbinary.game.combat.damage.DamageUtil'
DamageUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.COLLIDE = 'collide'
  return
DamageUtil.getInstance = ->
  return DamageUtil.instance_f
DamageUtil._jinit = (self) ->
  DamageUtil._init_fields(self)
  return self
DamageUtil.new = (...) ->
  self = setmetatable({}, DamageUtil)
  DamageUtil._jinit(self, ...)
  return self
DamageUtil.process = (damageableInterface, damageableInterface2) =>
  damageableInterface\damage(damageableInterface2\getDamage(0), 0)
  return
DamageUtil.debugDamage = (collidableInterfaceCompositeInterface1, collidableInterfaceCompositeInterface) =>
  collidableDestroyableDamageableLayer = collidableInterfaceCompositeInterface
  damage = collidableDestroyableDamageableLayer\getDamage(0)
  if damage > 20000
    stringBuffer = StringMaker.new()
    stringBuffer\append('Collision ')
    stringBuffer\append(tostring(collidableInterfaceCompositeInterface1))
    stringBuffer\append(' with: ')
    stringBuffer\append(tostring(collidableInterfaceCompositeInterface))
    stringBuffer\append(' damage: ')
    stringBuffer\appendint(damage)
    self.logUtil\putF(tostring(stringBuffer), collidableInterfaceCompositeInterface1, self.COLLIDE)
  return
DamageUtil.instance_f = DamageUtil.new()
return DamageUtil

