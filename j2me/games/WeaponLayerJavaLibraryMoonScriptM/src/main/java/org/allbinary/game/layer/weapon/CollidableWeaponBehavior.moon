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
-- package org.allbinary.game.layer.weapon
CollidableWeaponBehavior = {}
package.loaded['org.allbinary.game.layer.weapon.CollidableWeaponBehavior'] = CollidableWeaponBehavior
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
CollidableHelperFactory = java_lazy('org.allbinary.game.collision.CollidableHelperFactory')
CollidableInterfaceCompositeInterface = java_lazy('org.allbinary.game.collision.CollidableInterfaceCompositeInterface')
CollisionHelper = java_lazy('org.allbinary.game.collision.CollisionHelper')
CollisionType = java_lazy('org.allbinary.game.collision.CollisionType')
CollisionTypeFactory = java_lazy('org.allbinary.game.collision.CollisionTypeFactory')
DamageableInterface = java_lazy('org.allbinary.game.combat.damage.DamageableInterface')
CollidableCompositeLayer = java_lazy('org.allbinary.game.layer.CollidableCompositeLayer')
CollidableDestroyableDamageableBehavior = require('org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
CollidableWeaponBehavior.__index = CollidableWeaponBehavior
CollidableWeaponBehavior.className = 'CollidableWeaponBehavior'
CollidableWeaponBehavior.javaClassName = 'org.allbinary.game.layer.weapon.CollidableWeaponBehavior'
setmetatable(CollidableWeaponBehavior, {__index: CollidableDestroyableDamageableBehavior})
CollidableWeaponBehavior._init_fields = =>
  if self.collided == nil
    self.collided = false
  if self.collisionHelper == nil
    self.collisionHelper = nil
  return
CollidableWeaponBehavior.getNullInstance = ->
  if rawequal(CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR, NullUtil.getInstance().NULL_OBJECT)
    CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR = CollidableWeaponBehavior.new(false)
  return CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR
CollidableWeaponBehavior._jinit = (self, collidable) ->
  java_super_init(CollidableDestroyableDamageableBehavior, self, collidable)
  CollidableWeaponBehavior._init_fields(self)
  self\setCollided(false)
  self\setCollidable(true)
  self.collisionHelper = CollidableHelperFactory.getInstance()
  return self
CollidableWeaponBehavior.new = (...) ->
  self = setmetatable({}, CollidableWeaponBehavior)
  CollidableWeaponBehavior._jinit(self, ...)
  return self
CollidableWeaponBehavior.init = (sourceLayerInterface) =>
  self\setCollided(false)
  self.collisionHelper\setOwnerLayerInterface(sourceLayerInterface)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(CollidableWeaponBehavior, 'init', 1, jm_fn_3)
CollidableWeaponBehavior.isCollision = (ownerLayer, collisionLayer) =>
  if self.collisionHelper\isCollidable(collisionLayer)
    if not rawequal(ownerLayer\getGroupInterface()[1], collisionLayer\getGroupInterface()[1])
      return java_super(CollidableDestroyableDamageableBehavior, 'isCollision', 2)(self, ownerLayer, collisionLayer)
  return false
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableCompositeLayer'))
  java_overload(CollidableWeaponBehavior, 'isCollision', 2, jm_fn_4)
CollidableWeaponBehavior.collide = (ownerLayer, collisionLayer) =>
  java_super(CollidableDestroyableDamageableBehavior, 'collide', 2)(self, ownerLayer, collisionLayer)
  self.collided = true
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableCompositeLayer'))
  java_overload(CollidableWeaponBehavior, 'collide', 2, jm_fn_5)
CollidableWeaponBehavior.isCollisionInterface = (ownerLayer, collidableInterfaceCompositeInterface) =>
  if self.collisionHelper\isCollidable(collidableInterfaceCompositeInterface)
    layerInterface = collidableInterfaceCompositeInterface
    if not rawequal(ownerLayer\getGroupInterface()[1], layerInterface\getGroupInterface()[1])
      if self.layerCollisionUtil\isCollision(ownerLayer, layerInterface)
        return true
  return false
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableInterfaceCompositeInterface'))
  java_overload(CollidableWeaponBehavior, 'isCollisionInterface', 2, jm_fn_6)
CollidableWeaponBehavior.collideInterface = (ownerLayer, collidableInterfaceCompositeInterface) =>
  ownerDamageableInterface = ownerLayer
  damageableInterface = collidableInterfaceCompositeInterface
  self.damageUtil\process(ownerDamageableInterface, damageableInterface)
  self.collided = true
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableInterfaceCompositeInterface'))
  java_overload(CollidableWeaponBehavior, 'collideInterface', 2, jm_fn_7)
CollidableWeaponBehavior.getCollisionTypeWith = (layerInterface) =>
  return CollisionTypeFactory.getInstance().COLLISION
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(CollidableWeaponBehavior, 'getCollisionTypeWith', 1, jm_fn_8)
CollidableWeaponBehavior.isCollided = =>
  return self.collided
java_overload(CollidableWeaponBehavior, 'isCollided', 0)
CollidableWeaponBehavior.setCollided = (collided) =>
  self.collided = collided
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(CollidableWeaponBehavior, 'setCollided', 1, jm_fn_9)
CollidableWeaponBehavior.NULL_COLLIDABLE_WEAPON_BEHAVIOR = NullUtil.getInstance().NULL_OBJECT
return CollidableWeaponBehavior

