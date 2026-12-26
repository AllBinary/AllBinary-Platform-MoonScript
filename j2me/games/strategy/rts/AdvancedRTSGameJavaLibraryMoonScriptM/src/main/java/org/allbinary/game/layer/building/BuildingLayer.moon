-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.layer.building
BuildingLayer = {}
package.loaded['org.allbinary.game.layer.building.BuildingLayer'] = BuildingLayer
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
ExplosionBasicSound = java_lazy('org.allbinary.ag.weapon.media.audio.ExplosionBasicSound')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
NullIndexedAnimationFactory = java_lazy('org.allbinary.animation.NullIndexedAnimationFactory')
GroupFactory = java_lazy('org.allbinary.game.identification.GroupFactory')
NullRTSFormInputFactory = java_lazy('org.allbinary.game.input.form.NullRTSFormInputFactory')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
VisibleCellPositionsSingleton = java_lazy('org.allbinary.game.input.form.VisibleCellPositionsSingleton')
AdvancedRTSGameLayer = require('org.allbinary.game.layer.AdvancedRTSGameLayer')
AdvancedRTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface')
AdvancedRTSProperties = java_lazy('org.allbinary.game.layer.AdvancedRTSProperties')
CollidableRTSBehavior = java_lazy('org.allbinary.game.layer.CollidableRTSBehavior')
RTSLayerUtil = java_lazy('org.allbinary.game.layer.RTSLayerUtil')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
SelectionHudPaintable = java_lazy('org.allbinary.game.layer.SelectionHudPaintable')
Waypoint = java_lazy('org.allbinary.game.layer.waypoint.Waypoint')
TileLayerPositionIntoViewPosition = java_lazy('org.allbinary.game.view.TileLayerPositionIntoViewPosition')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
RotationAnimationInterfaceCompositeInterface = java_lazy('org.allbinary.animation.RotationAnimationInterfaceCompositeInterface')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
DamageFloaters = java_lazy('org.allbinary.game.combat.damage.DamageFloaters')
Health = java_lazy('org.allbinary.game.health.Health')
Group = java_lazy('org.allbinary.game.identification.Group')
GeographicMapCellPositionAreaBase = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionAreaBase')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
TrackingEventHandler = java_lazy('org.allbinary.game.tracking.TrackingEventHandler')
TrackingEventListenerInterface = java_lazy('org.allbinary.game.tracking.TrackingEventListenerInterface')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
SecondaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.SecondaryPlayerQueueFactory')
SelectSound = java_lazy('org.allbinary.media.audio.SelectSound')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapDirectionUtil = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
RotationAnimation = java_lazy('org.allbinary.animation.RotationAnimation')
BuildingInfoHudPaintable = java_lazy('org.allbinary.game.layer.building.BuildingInfoHudPaintable')
BuildingPropertiesFactory = java_lazy('org.allbinary.game.layer.building.BuildingPropertiesFactory')
SimulatedBuildingPropertiesFactory = java_lazy('org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory')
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
BuildingLayer.__index = BuildingLayer
BuildingLayer.className = 'BuildingLayer'
BuildingLayer.javaClassName = 'org.allbinary.game.layer.building.BuildingLayer'
setmetatable(BuildingLayer, {__index: AdvancedRTSGameLayer})
BuildingLayer.java_implements = ' RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface '
BuildingLayer.java_interfaces = ->
  return {RotationAnimationInterfaceCompositeInterface, TrackingEventListenerInterface}
BuildingLayer._init_fields = =>
  if self.buildingLevelCost_pBuildingLayer == nil
    self.buildingLevelCost_pBuildingLayer = 0
  if self.productivity_pBuildingLayer == nil
    self.productivity_pBuildingLayer = 0
  if self.efficiency_pBuildingLayer == nil
    self.efficiency_pBuildingLayer = 0
  if self.efficiencyPerLevel_pBuildingLayer == nil
    self.efficiencyPerLevel_pBuildingLayer = 0
  if self.trackingEvent_pBuildingLayer == nil
    self.trackingEvent_pBuildingLayer = nil
  if self.damageFloaters_pBuildingLayer == nil
    self.damageFloaters_pBuildingLayer = nil
  if self.damageFloatersPaintableInterface_pBuildingLayer == nil
    self.damageFloatersPaintableInterface_pBuildingLayer = nil
  if self.healthBar_pBuildingLayer == nil
    self.healthBar_pBuildingLayer = nil
  if self.pathsHashtable_pBuildingLayer == nil
    self.pathsHashtable_pBuildingLayer = nil
  if self.local_ == nil
    self.local_ = false
  self.timeDelayHelper = TimeDelayHelper.new(3000)
  return
BuildingLayer.createSimulated = ->
  nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
  nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
  return BuildingLayer.new(RemoteInfo.REMOTE_INFO, SimulatedBuildingPropertiesFactory.getInstance(), AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0)
BuildingLayer._jinit = (self, remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) ->
  java_super_init(AdvancedRTSGameLayer, self, remoteInfo, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.new())
  BuildingLayer._init_fields(self)
  self\setCollidableInferface(CollidableRTSBehavior.new(true))
  self\getWaypointBehavior()\setWaypoint(Waypoint.new(self, SelectSound.getInstance()))
  self.damageFloaters_pBuildingLayer = buildingPropertiesFactory\getDamageFloaters(self)
  self.damageFloatersPaintableInterface_pBuildingLayer = buildingPropertiesFactory.damageFloatersPaintableInterface
  self.healthBar_pBuildingLayer = buildingPropertiesFactory\getHealthBar(self)
  self.pathsHashtable_pBuildingLayer = buildingPropertiesFactory\getHashtable()
  self\setMaxLevel(30)
  self\setProductivity(1)
  self\setEfficiency(self\calculateEfficiency())
  self.efficiencyPerLevel_pBuildingLayer = buildingPropertiesFactory\getEfficiencyPerLevel(self)
  self.efficiency_pBuildingLayer = self.efficiencyPerLevel_pBuildingLayer
  self\generateMoveOutOfBuildAreaPaths()
  self.trackingEvent_pBuildingLayer = buildingPropertiesFactory\getTrackingEvent(self)
  return self
BuildingLayer.new = (...) ->
  self = setmetatable({}, BuildingLayer)
  BuildingLayer._jinit(self, ...)
  return self
BuildingLayer.initVisibility = (rtsPlayerLayerInterface) =>
  advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
  if advancedRTSPlayerLayerInterface\isLocalPlayer()
    self.local_ = true
    self\addVisibility()
  else
    self.local_ = false
  java_super(AdvancedRTSGameLayer, 'initVisibility', 1)(self, rtsPlayerLayerInterface)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(BuildingLayer, 'initVisibility', 1, jm_fn_3, 'ClassOrInterfaceType:RTSPlayerLayerInterface')
BuildingLayer.construct = (rtsPlayerLayerInterface) =>
  java_super(AdvancedRTSGameLayer, 'construct', 1)(self, rtsPlayerLayerInterface)
  TrackingEventHandler.getInstance()\addListenerInterface(self)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(BuildingLayer, 'construct', 1, jm_fn_4, 'ClassOrInterfaceType:RTSPlayerLayerInterface')
BuildingLayer.onMovement = (trackingEvent) =>
  jm_fn_5 = ->
    layerInterface = trackingEvent\getLayerInterface()
    if not rawequal(layerInterface\getGroupInterface()[1], self\getGroupInterface()[1])
      layerInterface\onMovementFound(self.trackingEvent_pBuildingLayer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onMovement', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(BuildingLayer, 'onMovement', 1, jm_fn_6, 'ClassOrInterfaceType:TrackingEvent')
BuildingLayer.processBuiltTick = (allBinaryLayerManager) =>
  if self\getHealthInterface()\isDamaged()
    self\setAnimationInterface(self.destroyAnimationInterface)
  if not (self\getHealthInterface()\isAlive())
    if self\isReadyForExplosion()
      currentFrame = self.destroyAnimationInterface\getFrame()
      size = (((self.destroyAnimationInterface\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if rawequal(currentFrame, size) and (not (self.timeDelayHelper\isTimeTNT()))
        if not (self\getHealthInterface()\isAlive())
          self\setDestroyed(true)
      else
        self.destroyAnimationInterface\nextFrame()
    else
      self\setAnimationInterface(self.destroyAnimationInterface)
      SecondaryPlayerQueueFactory.getInstance()\add(ExplosionBasicSound.getInstance())
      self.shakeListener\onSmallShakeEvent()
      self.vibration\vibrate(self.duration, 0, 0)
      self.timeDelayHelper\setStartTimeTNT()
      self\setReadyForExplosion(true)
  else
    java_super(AdvancedRTSGameLayer, 'processBuiltTick', 1)(self, allBinaryLayerManager)
  self.indexedButShouldBeRotationAnimationInterface\nextFrame()
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(BuildingLayer, 'processBuiltTick', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryLayerManager')
BuildingLayer.calculateEfficiency = =>
  return self.efficiencyPerLevel_pBuildingLayer
java_overload(BuildingLayer, 'calculateEfficiency', 0, nil, '')
BuildingLayer.getCost = =>
  total = RTSLayerUtil.getInstance()\getCostExponential(((((self\getLevel() * self\getBuildingLevelCost()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  return (((total) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(BuildingLayer, 'getCost', 0, nil, '')
BuildingLayer.getDowngradeCost = =>
  downgradeCost = RTSLayerUtil.getInstance()\getCostExponential((((((self\getLevel() - 1) * self\getBuildingLevelCost()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  self.logUtil\putF('Cost: ' .. require('allbinary_java').to_string(downgradeCost), self, 'getDowngradeCost')
  return java_idiv(((((((downgradeCost) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) * 9) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 10)
java_overload(BuildingLayer, 'getDowngradeCost', 0, nil, '')
BuildingLayer.getUpgradeCost = =>
  upgradeCost = RTSLayerUtil.getInstance()\getCostExponential((((((self\getLevel() + 1) * self\getBuildingLevelCost()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  return (((upgradeCost) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
java_overload(BuildingLayer, 'getUpgradeCost', 0, nil, '')
BuildingLayer.downgrade = =>
  java_super(AdvancedRTSGameLayer, 'downgrade', 0)(self)
  self\setProductivity((((self\getProductivity() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\setEfficiency((((self\getEfficiency() - self\calculateEfficiency()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\getHealthInterface()\setMaxHealth((((self\getHealthInterface()\getMaxHealth() - ((self\getLevel() + 1) * 100)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
java_overload(BuildingLayer, 'downgrade', 0, nil, '')
BuildingLayer.upgrade = =>
  java_super(AdvancedRTSGameLayer, 'upgrade', 0)(self)
  self\setProductivity((((self\getProductivity() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\setEfficiency((((self\getEfficiency() + self\calculateEfficiency()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self\getHealthInterface()\setMaxHealth((((self\getHealthInterface()\getMaxHealth() + (self\getLevel() * 100)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
java_overload(BuildingLayer, 'upgrade', 0, nil, '')
BuildingLayer.getBuildingLevelCost = =>
  return self.buildingLevelCost_pBuildingLayer
java_overload(BuildingLayer, 'getBuildingLevelCost', 0, nil, '')
BuildingLayer.setBuildingLevelCost = (buildingLevelCost) =>
  self.buildingLevelCost_pBuildingLayer = buildingLevelCost
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BuildingLayer, 'setBuildingLevelCost', 1, jm_fn_8, 'INT:')
BuildingLayer.getProductivity = =>
  return self.productivity_pBuildingLayer
java_overload(BuildingLayer, 'getProductivity', 0, nil, '')
BuildingLayer.setProductivity = (productivity) =>
  self.productivity_pBuildingLayer = productivity
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BuildingLayer, 'setProductivity', 1, jm_fn_9, 'INT:')
BuildingLayer.getEfficiency = =>
  return self.efficiency_pBuildingLayer
java_overload(BuildingLayer, 'getEfficiency', 0, nil, '')
BuildingLayer.setEfficiency = (efficiency) =>
  self.efficiency_pBuildingLayer = efficiency
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BuildingLayer, 'setEfficiency', 1, jm_fn_10, 'INT:')
BuildingLayer.generateMoveOutOfBuildAreaPaths = =>
  occupyList = self.geographicMapCellPositionAreaBase\getOccupyingGeographicMapCellPositionList()
  surroundList = self.geographicMapCellPositionAreaBase\getSurroundingGeographicMapCellPositionList()
  NO_DIRECTION = DirectionFactory.getInstance().NO_DIRECTION
  geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance()
  pathsList = nil
  occupyGeographicMapCellPosition = nil
  surroundGeographicMapCellPosition = nil
  list = nil
  for index2 = occupyList\size() - 1, 0, -1
    pathsList = BasicArrayListD.new()
    occupyGeographicMapCellPosition = occupyList\get(index2)
    for index = surroundList\size() - 1, 0, -1
      surroundGeographicMapCellPosition = surroundList\get(index)
      if not rawequal(geographicMapDirectionUtil\getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition), NO_DIRECTION)
        list = BasicArrayListS.new(1)
        list\add(surroundGeographicMapCellPosition)
        pathsList\add(list)
    self.pathsHashtable_pBuildingLayer\put(occupyGeographicMapCellPosition, pathsList)
  return
java_overload(BuildingLayer, 'generateMoveOutOfBuildAreaPaths', 0, nil, '')
BuildingLayer.getMoveOutOfBuildAreaPath = (geographicMapCellPosition) =>
  pathsList = self.pathsHashtable_pBuildingLayer\get(geographicMapCellPosition)
  return pathsList
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(BuildingLayer, 'getMoveOutOfBuildAreaPath', 1, jm_fn_11, 'ClassOrInterfaceType:GeographicMapCellPosition')
BuildingLayer.getEndGeographicMapCellPositionList = =>
  return self.geographicMapCellPositionAreaBase\getSurroundingGeographicMapCellPositionList()
java_overload(BuildingLayer, 'getEndGeographicMapCellPositionList', 0, nil, '')
BuildingLayer.shouldHandleStartSameAsEnd = =>
  return false
java_overload(BuildingLayer, 'shouldHandleStartSameAsEnd', 0, nil, '')
BuildingLayer.paint = (graphics) =>
  if self\isVisible()
    java_super(AdvancedRTSGameLayer, 'paint', 1)(self, graphics)
    self.damageFloatersPaintableInterface_pBuildingLayer\paint(graphics)
    self.healthBar_pBuildingLayer\paint(graphics)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(BuildingLayer, 'paint', 1, jm_fn_12, 'ClassOrInterfaceType:Graphics')
BuildingLayer.damage = (damage, damageType) =>
  java_super(AdvancedRTSGameLayer, 'damage', 2)(self, damage, damageType)
  self.damageFloaters_pBuildingLayer\add(damage)
  if damage > 0
    self\getHealthInterface()\damage(damage)
  return
do
  jm_fn_13 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(BuildingLayer, 'damage', 2, jm_fn_13, 'INT:,INT:')
BuildingLayer.getDamage = (damageType) =>
  return 0
do
  jm_fn_14 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BuildingLayer, 'getDamage', 1, jm_fn_14, 'INT:')
BuildingLayer.addVisibility = =>
  geographicMapCellPositionArea = self.geographicMapCellPositionAreaBase
  occupyList = geographicMapCellPositionArea\getOccupyingGeographicMapCellPositionList()
  VisibleCellPositionsSingleton.getInstance()\addStationaryCellPositions(occupyList)
  surroundList = geographicMapCellPositionArea\getSurroundingGeographicMapCellPositionList()
  VisibleCellPositionsSingleton.getInstance()\addStationaryCellPositions(surroundList)
  return
java_overload(BuildingLayer, 'addVisibility', 0, nil, '')
BuildingLayer.removeVisibility = =>
  occupyList = self.geographicMapCellPositionAreaBase\getOccupyingGeographicMapCellPositionList()
  VisibleCellPositionsSingleton.getInstance()\removeStationaryCellPositions(occupyList)
  surroundList = self.geographicMapCellPositionAreaBase\getSurroundingGeographicMapCellPositionList()
  VisibleCellPositionsSingleton.getInstance()\removeStationaryCellPositions(surroundList)
  return
java_overload(BuildingLayer, 'removeVisibility', 0, nil, '')
BuildingLayer.setDestroyed = (destroyed) =>
  java_super(AdvancedRTSGameLayer, 'setDestroyed', 1)(self, destroyed)
  if self\isDestroyed()
    DropCellPositionHistory.getInstance()\removeAll(self)
    TrackingEventHandler.getInstance()\removeListener(self)
    if self.local_
      self\removeVisibility()
    if not (self\getHealthInterface()\isAlive())
      damage = self\getHealthInterface()\getMaxHealth()
      if damage > 10
        SecondaryPlayerQueueFactory.getInstance()\add(ExplosionBasicSound.getInstance())
        if damage < 100
          self.shakeListener\onSmallShakeEvent()
          self.vibration\vibrate(self.duration, 0, 0)
        elseif damage < 1000
          self.shakeListener\onMediumShakeEvent()
          self.vibration\vibrate((((self.duration * 2) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, 0)
        elseif damage < 3000
          self.shakeListener\onLargeShakeEvent()
          self.vibration\vibrate((((self.duration * 4) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, 0)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(BuildingLayer, 'setDestroyed', 1, jm_fn_15, 'BOOLEAN:')
BuildingLayer.createHudPaintable = =>
  buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance()
  buildingInfoHudPaintable\setBasicColorP(self.allBinaryGameLayerManagerP\getForegroundBasicColor())
  buildingInfoHudPaintable\setRtsLayer(self)
  return buildingInfoHudPaintable
java_overload(BuildingLayer, 'createHudPaintable', 0, nil, '')
BuildingLayer.getHudPaintable = =>
  buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance()
  return buildingInfoHudPaintable
java_overload(BuildingLayer, 'getHudPaintable', 0, nil, '')
BuildingLayer.getType = =>
  return BuildingLayer.getStaticType()
java_overload(BuildingLayer, 'getType', 0, nil, '')
BuildingLayer.getStaticType = ->
  return 2
BuildingLayer.getRotationAnimationInterface = =>
  return java_super(AdvancedRTSGameLayer, 'getRotationAnimationInterface', 0)(self)
java_overload(BuildingLayer, 'getRotationAnimationInterface', 0, nil, '')
BuildingLayer.setFrame = (index) =>
  java_super(AdvancedRTSGameLayer, 'setFrame', 1)(self, index)
  return
do
  jm_fn_16 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(BuildingLayer, 'setFrame', 1, jm_fn_16, 'INT:')
return BuildingLayer

