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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
WeaponLayer.__index = WeaponLayer
WeaponLayer.className = 'WeaponLayer'
WeaponLayer.javaClassName = 'org.allbinary.game.layer.weapon.WeaponLayer'
setmetatable(WeaponLayer, {__index: MultiPlayerGameLayer})
WeaponLayer.java_implements = ' TickableInterface '
WeaponLayer.java_interfaces = ->
  return {TickableInterface}
WeaponLayer._init_fields = =>
  self.animationInterface_pWeaponLayer = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  if self.initAnimationInterface == nil
    self.initAnimationInterface = nil
  if self.destroyedAnimationInterface_pWeaponLayer == nil
    self.destroyedAnimationInterface_pWeaponLayer = nil
  self.sourceLayerInterface_pWeaponLayer = AllBinaryLayer.NULL_ALLBINARY_LAYER
  if self.totalDamage == nil
    self.totalDamage = 0
  if self.initDamage_pWeaponLayer == nil
    self.initDamage_pWeaponLayer = 0
  self.destroyed_pWeaponLayer = true
  self.scoreableInterface = NoScoreable.getInstance()
  if self.movement_pWeaponLayer == nil
    self.movement_pWeaponLayer = nil
  self.weaponProperties_pWeaponLayer = WeaponProperties.NULL_WEAPON_PROPERTIES
  if self.multiPlayerType_pWeaponLayer == nil
    self.multiPlayerType_pWeaponLayer = 0
  self.collidableWeaponBehavior_pWeaponLayer = CollidableWeaponBehavior.getNullInstance()
  return
WeaponLayer._jinit = (self, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition) ->
  java_super_init(MultiPlayerGameLayer, self, remoteInfo, BasicGroupFactory.getInstance().NONE_ARRAY, name, rectangle, viewPosition)
  WeaponLayer._init_fields(self)
  self.initAnimationInterface = animationInterface
  self\setAnimationInterface(animationInterface)
  self.destroyedAnimationInterface_pWeaponLayer = destroyedAnimationInterface
  self.movement_pWeaponLayer = movement
  self.multiPlayerType_pWeaponLayer = multiPlayerType
  return self
WeaponLayer.new = (...) ->
  self = setmetatable({}, WeaponLayer)
  WeaponLayer._jinit(self, ...)
  return self
WeaponLayer.setCollidableInferface = (collidableInferface) =>
  java_super(MultiPlayerGameLayer, 'setCollidableInferface', 1)(self, collidableInferface)
  self.collidableWeaponBehavior_pWeaponLayer = self\getCollidableInferface()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableBaseBehavior'))
  java_overload(WeaponLayer, 'setCollidableInferface', 1, jm_fn_3, 'ClassOrInterfaceType:CollidableBaseBehavior')
WeaponLayer.initXYZ = (x, y, z) =>
  self.x = x
  self.y = y
  self.z = z
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(WeaponLayer, 'initXYZ', 3, jm_fn_4, 'INT:,INT:,INT:')
WeaponLayer.init = (sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable) =>
  self\setWeaponPropertiesP(weaponProperties)
  self\setReadyForExplosion(false)
  self\setAnimationInterface(self\getInitAnimationInterfaceP())
  self\setOwnerLayerInterface(sourceLayerInterface)
  self.collidableWeaponBehavior_pWeaponLayer\init(sourceLayerInterface)
  self\setGroupInterfaces()
  if not rawequal(scoreable, nil)
    self.scoreableInterface = scoreable
  self.totalDamage = 0
  self.initDamage_pWeaponLayer = weaponProperties\getDamage()
  self\setDestroyed(false)
  self.movement_pWeaponLayer\init(weaponProperties\getSpeed(), angle, otherAngle)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and type(java_a2) == 'number' and type(java_a3) == 'number' and (java_a4 == nil or java_is(java_a4, 'WeaponProperties')) and (java_a5 == nil or java_is(java_a5, 'ScoreableInterface'))
  java_overload(WeaponLayer, 'init', 5, jm_fn_5, 'ClassOrInterfaceType:AllBinaryLayer,INT:,INT:,ClassOrInterfaceType:WeaponProperties,ClassOrInterfaceType:ScoreableInterface')
WeaponLayer.setGroupInterfaces = =>
  basicGroupFactory = BasicGroupFactory.getInstance()
  if rawequal(self.sourceLayerInterface_pWeaponLayer\getGroupInterface()[1], basicGroupFactory.ENEMY)
    self\setGroupInterface(basicGroupFactory.ENEMY_ARRAY)
  else
    self\setGroupInterface(self.sourceLayerInterface_pWeaponLayer\getGroupInterface())
  return
java_overload(WeaponLayer, 'setGroupInterfaces', 0, nil, '')
WeaponLayer.processTick = (allBinaryLayerManager) =>
  if self\isExhausted() and (not (self\isDestroyed()))
    if self\isReadyForExplosion()
      indexedAnimationInterface = self\getAnimationInterface()
      currentFrame = indexedAnimationInterface\getFrame()
      if currentFrame < (((indexedAnimationInterface\getAnimationSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        indexedAnimationInterface\nextFrame()
      else
        self\setDestroyed(true)
    else
      collidableWeaponBehavior = self\getCollidableInferface()
      if collidableWeaponBehavior\isCollided()
        self\setAnimationInterface(self.destroyedAnimationInterface_pWeaponLayer)
        self\getMovement()\stop()
        self\setReadyForExplosion(true)
      else
        self\setDestroyed(true)
  self.movement_pWeaponLayer\process(self)
  self.totalDamage = (((self.totalDamage + (self.weaponProperties_pWeaponLayer\getDissipation())) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(WeaponLayer, 'processTick', 1, jm_fn_6, 'ClassOrInterfaceType:AllBinaryLayerManager')
WeaponLayer.isDestroyed = =>
  return self.destroyed_pWeaponLayer
java_overload(WeaponLayer, 'isDestroyed', 0, nil, '')
WeaponLayer.damage = (damage, damageType) =>
  self.totalDamage = (((self.totalDamage + (damage * damage)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(WeaponLayer, 'damage', 2, jm_fn_7, 'INT:,INT:')
WeaponLayer.givePoints = (total) =>
  self.scoreableInterface\addPoints((((GameConfigurationUtil.getInstance()\getCompetitionValue() * total) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponLayer, 'givePoints', 1, jm_fn_8, 'INT:')
WeaponLayer.isExhausted = =>
  if self.totalDamage > self\getInitDamage() or self.totalDamage < 0
    return true
  else
    return false
  return
java_overload(WeaponLayer, 'isExhausted', 0, nil, '')
WeaponLayer.getDamage = (damageType) =>
  if not (self\isExhausted())
    total = (((self\getInitDamage() - self.totalDamage) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self\givePoints(total)
    return total
  return 0
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(WeaponLayer, 'getDamage', 1, jm_fn_9, 'INT:')
WeaponLayer.setDestroyed = (destroyed) =>
  self.destroyed_pWeaponLayer = destroyed
  if self\isDestroyed()
    self.scoreableInterface = NoScoreable.getInstance()
    DestroyedLayerProcessor.getInstance()\add(self)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(WeaponLayer, 'setDestroyed', 1, jm_fn_10, 'BOOLEAN:')
WeaponLayer.getInitDamage = =>
  return self.initDamage_pWeaponLayer
java_overload(WeaponLayer, 'getInitDamage', 0, nil, '')
WeaponLayer.setAnimationInterface = (animationInterface) =>
  self.animationInterface_pWeaponLayer = animationInterface
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(WeaponLayer, 'setAnimationInterface', 1, jm_fn_11, 'ClassOrInterfaceType:Animation')
WeaponLayer.getAnimationInterface = =>
  return self.animationInterface_pWeaponLayer
java_overload(WeaponLayer, 'getAnimationInterface', 0, nil, '')
WeaponLayer.getInitAnimationInterfaceP = =>
  return self.initAnimationInterface
java_overload(WeaponLayer, 'getInitAnimationInterfaceP', 0, nil, '')
WeaponLayer.setInitAnimationInterfaceP = (initAnimationInterface) =>
  self.initAnimationInterface = initAnimationInterface
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(WeaponLayer, 'setInitAnimationInterfaceP', 1, jm_fn_12, 'ClassOrInterfaceType:Animation')
WeaponLayer.getDestroyedAnimationInterface = =>
  return self.destroyedAnimationInterface_pWeaponLayer
java_overload(WeaponLayer, 'getDestroyedAnimationInterface', 0, nil, '')
WeaponLayer.getOwnerLayerInterface = =>
  return self.sourceLayerInterface_pWeaponLayer
java_overload(WeaponLayer, 'getOwnerLayerInterface', 0, nil, '')
WeaponLayer.setOwnerLayerInterface = (sourceLayerInterface) =>
  self.sourceLayerInterface_pWeaponLayer = sourceLayerInterface
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer'))
  java_overload(WeaponLayer, 'setOwnerLayerInterface', 1, jm_fn_13, 'ClassOrInterfaceType:AllBinaryLayer')
WeaponLayer.paint = (graphics) =>
  viewPosition = self\getViewPosition()
  self.animationInterface_pWeaponLayer\paintXY(graphics, (((viewPosition\getX() - self\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((viewPosition\getY() - self\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(WeaponLayer, 'paint', 1, jm_fn_14, 'ClassOrInterfaceType:Graphics')
WeaponLayer.paintThreed = (graphics) =>
  viewPosition = self\getViewPosition()
  self.animationInterface_pWeaponLayer\paintThreedXYZ(graphics, (((viewPosition\getX() - self\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((viewPosition\getY() - self\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((viewPosition\getZ() - self\getHalfDepth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(WeaponLayer, 'paintThreed', 1, jm_fn_15, 'ClassOrInterfaceType:Graphics')
WeaponLayer.getMovement = =>
  return self.movement_pWeaponLayer
java_overload(WeaponLayer, 'getMovement', 0, nil, '')
WeaponLayer.setMovement = (movement) =>
  self.movement_pWeaponLayer = movement
  return
do
  jm_fn_16 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Movement'))
  java_overload(WeaponLayer, 'setMovement', 1, jm_fn_16, 'ClassOrInterfaceType:Movement')
WeaponLayer.getType = =>
  return WeaponLayer.getStaticType()
java_overload(WeaponLayer, 'getType', 0, nil, '')
WeaponLayer.getStaticType = ->
  return 0
WeaponLayer.getMultiPlayerType = =>
  return self.multiPlayerType_pWeaponLayer
java_overload(WeaponLayer, 'getMultiPlayerType', 0, nil, '')
WeaponLayer.setWeaponPropertiesP = (weaponProperties) =>
  self.weaponProperties_pWeaponLayer = weaponProperties
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WeaponProperties'))
  java_overload(WeaponLayer, 'setWeaponPropertiesP', 1, jm_fn_17, 'ClassOrInterfaceType:WeaponProperties')
WeaponLayer.getWeaponPropertiesP = =>
  return self.weaponProperties_pWeaponLayer
java_overload(WeaponLayer, 'getWeaponPropertiesP', 0, nil, '')
WeaponLayer.implmentsTickableInterface = =>
  return true
java_overload(WeaponLayer, 'implmentsTickableInterface', 0, nil, '')
WeaponLayer.set = (gl) =>
  self.initAnimationInterface\set(gl)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GL'))
  java_overload(WeaponLayer, 'set', 1, jm_fn_18, 'ClassOrInterfaceType:GL')
return WeaponLayer

