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
PickupLayer = {}
package.loaded['org.allbinary.game.layer.pickup.PickupLayer'] = PickupLayer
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
GL = java_lazy('javax.microedition.khronos.opengles.GL')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
Animation = java_lazy('org.allbinary.animation.Animation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
CollidableAlwaysPickupNeverCollideBehaviorFactory = java_lazy('org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory')
DestroyedLayerProcessor = java_lazy('org.allbinary.game.combat.destroy.DestroyedLayerProcessor')
BasicGroupFactory = java_lazy('org.allbinary.game.identification.BasicGroupFactory')
MultiPlayerGameLayer = require('org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
OpenGLSurfaceChangedInterface = java_lazy('org.allbinary.image.opengles.OpenGLSurfaceChangedInterface')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
PickedUpLayerInterface = require('org.allbinary.game.layer.pickup.PickedUpLayerInterface')
PickupableInterface = require('org.allbinary.game.layer.pickup.PickupableInterface')
CountedPickedUpLayerInterfaceFactory = java_lazy('org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory')
PickedUpLayerInterfaceFactoryInterface = java_lazy('org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface')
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
PickupLayer.__index = PickupLayer
PickupLayer.className = 'PickupLayer'
PickupLayer.javaClassName = 'org.allbinary.game.layer.pickup.PickupLayer'
setmetatable(PickupLayer, {__index: MultiPlayerGameLayer})
PickupLayer.java_implements = ' PickedUpLayerInterface PickupableInterface '
PickupLayer.java_interfaces = ->
  return {PickedUpLayerInterface, PickupableInterface}
PickupLayer._init_fields = =>
  self.pickedUpLayerInterfaceFactoryInterface = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY
  if self.destroyed == nil
    self.destroyed = false
  self.animationInterface = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  return
PickupLayer._jinit = (self, name, remoteInfo, total, pickedUpLayerInterfaceFactoryInterface, animationInterface, rectangle, viewPosition) ->
  java_super_init(MultiPlayerGameLayer, self, remoteInfo, BasicGroupFactory.getInstance().NONE_ARRAY, name, rectangle, viewPosition)
  PickupLayer._init_fields(self)
  self\setCollidableInferface(CollidableAlwaysPickupNeverCollideBehaviorFactory.getInstance()\createBehavior())
  self\setLayerWidth(10)
  self\setLayerHeight(10)
  self\init(pickedUpLayerInterfaceFactoryInterface, animationInterface)
  return self
PickupLayer.new = (...) ->
  self = setmetatable({}, PickupLayer)
  PickupLayer._jinit(self, ...)
  return self
PickupLayer.init = (pickedUpLayerInterfaceFactoryInterface, animationInterface) =>
  self.pickedUpLayerInterfaceFactoryInterface = pickedUpLayerInterfaceFactoryInterface
  self.animationInterface = animationInterface
  self\setDestroyed(false)
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PickedUpLayerInterfaceFactoryInterface')) and (java_a2 == nil or java_is(java_a2, 'Animation'))
  java_overload(PickupLayer, 'init', 2, jm_fn_3)
PickupLayer.initXYZ = (x, y, z) =>
  self\setPosition(x, y, z)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(PickupLayer, 'initXYZ', 3, jm_fn_4)
PickupLayer.paint = (graphics) =>
  viewPosition = self\getViewPosition()
  viewX = viewPosition\getX()
  viewY = viewPosition\getY()
  self.animationInterface\paintXY(graphics, viewX, viewY)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PickupLayer, 'paint', 1, jm_fn_5)
PickupLayer.paintThreed = (graphics) =>
  viewPosition = self\getViewPosition()
  viewX = viewPosition\getX()
  viewY = viewPosition\getY()
  self.animationInterface\paintThreedXYZ(graphics, viewX, viewY, 3)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(PickupLayer, 'paintThreed', 1, jm_fn_6)
PickupLayer.getPickedUpLayerInterfaceFactoryInterface = =>
  return self.pickedUpLayerInterfaceFactoryInterface
java_overload(PickupLayer, 'getPickedUpLayerInterfaceFactoryInterface', 0)
PickupLayer.setPickedUp = =>
  self\setDestroyed(true)
  return
java_overload(PickupLayer, 'setPickedUp', 0)
PickupLayer.isDestroyed = =>
  return self.destroyed
java_overload(PickupLayer, 'isDestroyed', 0)
PickupLayer.setDestroyed = (destroyed) =>
  self.destroyed = destroyed
  if self\isDestroyed()
    DestroyedLayerProcessor.getInstance()\add(self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(PickupLayer, 'setDestroyed', 1, jm_fn_7)
PickupLayer.damage = (damage, damageType) =>
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(PickupLayer, 'damage', 2, jm_fn_8)
PickupLayer.getDamage = (damageType) =>
  return 0
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(PickupLayer, 'getDamage', 1, jm_fn_9)
PickupLayer.set = (gl) =>
  openGLSurfaceChangedInterface = self.animationInterface
  openGLSurfaceChangedInterface\set(gl)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(PickupLayer, 'set', 1, jm_fn_10)
return PickupLayer

