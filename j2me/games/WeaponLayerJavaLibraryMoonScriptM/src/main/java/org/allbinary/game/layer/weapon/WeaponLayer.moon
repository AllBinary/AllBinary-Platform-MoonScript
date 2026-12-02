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
WeaponLayer = {}
package.loaded['org.allbinary.game.layer.weapon.WeaponLayer'] = WeaponLayer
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
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
CollidableBaseBehavior = java_lazy('org.allbinary.game.collision.CollidableBaseBehavior')
DestroyedLayerProcessor = java_lazy('org.allbinary.game.combat.destroy.DestroyedLayerProcessor')
WeaponProperties = java_lazy('org.allbinary.game.combat.weapon.WeaponProperties')
GameConfigurationUtil = java_lazy('org.allbinary.game.configuration.GameConfigurationUtil')
BasicGroupFactory = java_lazy('org.allbinary.game.identification.BasicGroupFactory')
MultiPlayerGameLayer = require('org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
NoScoreable = java_lazy('org.allbinary.game.score.NoScoreable')
ScoreableInterface = java_lazy('org.allbinary.game.score.ScoreableInterface')
TickableInterface = java_lazy('org.allbinary.game.tick.TickableInterface')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
Movement = java_lazy('org.allbinary.physics.movement.Movement')
ViewPosition = java_lazy('org.allbinary.view.ViewPosition')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
CollidableWeaponBehavior = java_lazy('org.allbinary.game.layer.weapon.CollidableWeaponBehavior')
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
WeaponLayer.__index = WeaponLayer
WeaponLayer.className = 'WeaponLayer'
WeaponLayer.javaClassName = 'org.allbinary.game.layer.weapon.WeaponLayer'
setmetatable(WeaponLayer, {__index: MultiPlayerGameLayer})
WeaponLayer.java_implements = ' TickableInterface '
WeaponLayer.java_interfaces = ->
  return {TickableInterface}
WeaponLayer._init_fields = =>
  self.animationInterface = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  if self.initAnimationInterface == nil
    self.initAnimationInterface = nil
  if self.destroyedAnimationInterface == nil
    self.destroyedAnimationInterface = nil
  self.sourceLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER
  if self.totalDamage == nil
    self.totalDamage = 0
  if self.initDamage == nil
    self.initDamage = 0
  self.destroyed = true
  self.scoreableInterface = NoScoreable.getInstance()
  if self.movement == nil
    self.movement = nil
  self.weaponProperties = WeaponProperties.NULL_WEAPON_PROPERTIES
  if self.multiPlayerType == nil
    self.multiPlayerType = 0
  self.collidableWeaponBehavior = CollidableWeaponBehavior.getNullInstance()
  return
WeaponLayer._jinit = (self, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition) ->
  java_super_init(MultiPlayerGameLayer, self, remoteInfo, BasicGroupFactory.getInstance().NONE_ARRAY, name, rectangle, viewPosition)
  WeaponLayer._init_fields(self)
  self.initAnimationInterface = animationInterface
  self\setAnimationInterface(animationInterface)
  self.destroyedAnimationInterface = destroyedAnimationInterface
  self.movement = movement
  self.multiPlayerType = multiPlayerType
  return self
WeaponLayer.new = (...) ->
  self = setmetatable({}, WeaponLayer)
  WeaponLayer._jinit(self, ...)
  return self
WeaponLayer.setCollidableInferface = (collidableInferface) =>
  java_super(MultiPlayerGameLayer, 'setCollidableInferface', 1)(self, collidableInferface)
  self.collidableWeaponBehavior = self\getCollidableInferface()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableBaseBehavior'))
  java_overload(WeaponLayer, 'setCollidableInferface', 1, jm_fn_3)
WeaponLayer.initXYZ = (x, y, z) =>
  self.x = x
  self.y = y
  self.z = z
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(WeaponLayer, 'initXYZ', 3, jm_fn_4)
WeaponLayer.init = (sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable) =>
  self\setWeaponPropertiesP(weaponProperties)
  self\setReadyForExplosion(false)
  self\setAnimationInterface(self\getInitAnimationInterfaceP())
  self\setOwnerLayerInterface(sourceLayerInterface)
  self.collidableWeaponBehavior\init(sourceLayerInterface)
  self\setGroupInterfaces()
  if not rawequal(scoreable, nil)
    self.scoreableInterface = scoreable
  self.totalDamage = 0
  self.initDamage = weaponProperties\getDamage()
  self\setDestroyed(false)
  self.movement\init(weaponProperties\getSpeed(), angle, otherAngle)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and type(java_a2) == 'number' and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'WeaponProperties')) and (java_a5 == nil or java_is(java_a5, 'ScoreableInterface'))
  java_overload(WeaponLayer, 'init', 5, jm_fn_5)
WeaponLayer.setGroupInterfaces = =>
  basicGroupFactory = BasicGroupFactory.getInstance()
  if rawequal(self.sourceLayerInterface\getGroupInterface()[1], basicGroupFactory.ENEMY)
    self\setGroupInterface(basicGroupFactory.ENEMY_ARRAY)
  else
    self\setGroupInterface(self.sourceLayerInterface\getGroupInterface())
  return
java_overload(WeaponLayer, 'setGroupInterfaces', 0)
WeaponLayer.processTick = (allBinaryLayerManager) =>
  if self\isExhausted() and (not (self\isDestroyed()))
    if self\isReadyForExplosion()
      indexedAnimationInterface = self\getAnimationInterface()
      currentFrame = indexedAnimationInterface\getFrame()
      if currentFrame < indexedAnimationInterface\getAnimationSize() - 1
        indexedAnimationInterface\nextFrame()
      else
        self\setDestroyed(true)
    else
      collidableWeaponBehavior = self\getCollidableInferface()
      if collidableWeaponBehavior\isCollided()
        self\setAnimationInterface(self.destroyedAnimationInterface)
        self\getMovement()\stop()
        self\setReadyForExplosion(true)
      else
        self\setDestroyed(true)
  self.movement\process(self)
  self.totalDamage = self.totalDamage + (self.weaponProperties\getDissipation())
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(WeaponLayer, 'processTick', 1, jm_fn_6)
WeaponLayer.isDestroyed = =>
  return self.destroyed
java_overload(WeaponLayer, 'isDestroyed', 0)
WeaponLayer.damage = (damage, damageType) =>
  self.totalDamage = self.totalDamage + (damage * damage)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(WeaponLayer, 'damage', 2, jm_fn_7)
WeaponLayer.givePoints = (total) =>
  self.scoreableInterface\addPoints(GameConfigurationUtil.getInstance()\getCompetitionValue() * total)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponLayer, 'givePoints', 1, jm_fn_8)
WeaponLayer.isExhausted = =>
  if self.totalDamage > self\getInitDamage() or self.totalDamage < 0
    return true
  else
    return false
  return
java_overload(WeaponLayer, 'isExhausted', 0)
WeaponLayer.getDamage = (damageType) =>
  if not (self\isExhausted())
    total = self\getInitDamage() - self.totalDamage
    self\givePoints(total)
    return total
  return 0
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponLayer, 'getDamage', 1, jm_fn_9)
WeaponLayer.setDestroyed = (destroyed) =>
  self.destroyed = destroyed
  if self\isDestroyed()
    self.scoreableInterface = NoScoreable.getInstance()
    DestroyedLayerProcessor.getInstance()\add(self)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(WeaponLayer, 'setDestroyed', 1, jm_fn_10)
WeaponLayer.getInitDamage = =>
  return self.initDamage
java_overload(WeaponLayer, 'getInitDamage', 0)
WeaponLayer.setAnimationInterface = (animationInterface) =>
  self.animationInterface = animationInterface
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(WeaponLayer, 'setAnimationInterface', 1, jm_fn_11)
WeaponLayer.getAnimationInterface = =>
  return self.animationInterface
java_overload(WeaponLayer, 'getAnimationInterface', 0)
WeaponLayer.getInitAnimationInterfaceP = =>
  return self.initAnimationInterface
java_overload(WeaponLayer, 'getInitAnimationInterfaceP', 0)
WeaponLayer.setInitAnimationInterfaceP = (initAnimationInterface) =>
  self.initAnimationInterface = initAnimationInterface
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(WeaponLayer, 'setInitAnimationInterfaceP', 1, jm_fn_12)
WeaponLayer.getDestroyedAnimationInterface = =>
  return self.destroyedAnimationInterface
java_overload(WeaponLayer, 'getDestroyedAnimationInterface', 0)
WeaponLayer.getOwnerLayerInterface = =>
  return self.sourceLayerInterface
java_overload(WeaponLayer, 'getOwnerLayerInterface', 0)
WeaponLayer.setOwnerLayerInterface = (sourceLayerInterface) =>
  self.sourceLayerInterface = sourceLayerInterface
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(WeaponLayer, 'setOwnerLayerInterface', 1, jm_fn_13)
WeaponLayer.paint = (graphics) =>
  viewPosition = self\getViewPosition()
  self.animationInterface\paintXY(graphics, viewPosition\getX() - self\getHalfWidth(), viewPosition\getY() - self\getHalfHeight())
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(WeaponLayer, 'paint', 1, jm_fn_14)
WeaponLayer.paintThreed = (graphics) =>
  viewPosition = self\getViewPosition()
  self.animationInterface\paintThreedXYZ(graphics, viewPosition\getX() - self\getHalfWidth(), viewPosition\getY() - self\getHalfHeight(), viewPosition\getZ() - self\getHalfDepth())
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(WeaponLayer, 'paintThreed', 1, jm_fn_15)
WeaponLayer.getMovement = =>
  return self.movement
java_overload(WeaponLayer, 'getMovement', 0)
WeaponLayer.setMovement = (movement) =>
  self.movement = movement
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Movement'))
  java_overload(WeaponLayer, 'setMovement', 1, jm_fn_16)
WeaponLayer.getType = =>
  return WeaponLayer.getStaticType()
java_overload(WeaponLayer, 'getType', 0)
WeaponLayer.getStaticType = ->
  return 0
WeaponLayer.getMultiPlayerType = =>
  return self.multiPlayerType
java_overload(WeaponLayer, 'getMultiPlayerType', 0)
WeaponLayer.setWeaponPropertiesP = (weaponProperties) =>
  self.weaponProperties = weaponProperties
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WeaponProperties'))
  java_overload(WeaponLayer, 'setWeaponPropertiesP', 1, jm_fn_17)
WeaponLayer.getWeaponPropertiesP = =>
  return self.weaponProperties
java_overload(WeaponLayer, 'getWeaponPropertiesP', 0)
WeaponLayer.implmentsTickableInterface = =>
  return true
java_overload(WeaponLayer, 'implmentsTickableInterface', 0)
WeaponLayer.set = (gl) =>
  self.initAnimationInterface\set(gl)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(WeaponLayer, 'set', 1, jm_fn_18)
return WeaponLayer

