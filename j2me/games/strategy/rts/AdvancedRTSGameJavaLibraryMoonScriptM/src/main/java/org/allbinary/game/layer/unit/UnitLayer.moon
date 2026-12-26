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
-- package org.allbinary.game.layer.unit
UnitLayer = {}
package.loaded['org.allbinary.game.layer.unit.UnitLayer'] = UnitLayer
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
Canvas = java_lazy('javax.microedition.lcdui.Canvas')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
J2MEUtil = java_lazy('org.allbinary.J2MEUtil')
ExplosionBasicSound = java_lazy('org.allbinary.ag.weapon.media.audio.ExplosionBasicSound')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
FeaturedAnimationInterfaceFactoryInterfaceFactory = java_lazy('org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
NullIndexedAnimationFactory = java_lazy('org.allbinary.animation.NullIndexedAnimationFactory')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
RotationAnimation = java_lazy('org.allbinary.animation.RotationAnimation')
CaptionAnimationHelper = java_lazy('org.allbinary.animation.caption.CaptionAnimationHelper')
CaptionAnimationHelperBase = java_lazy('org.allbinary.animation.caption.CaptionAnimationHelperBase')
AdjustedCircleAnimation = java_lazy('org.allbinary.animation.vector.AdjustedCircleAnimation')
Direction = java_lazy('org.allbinary.direction.Direction')
DamageFloaters = java_lazy('org.allbinary.game.combat.damage.DamageFloaters')
PtsDamageFloaters = java_lazy('org.allbinary.game.combat.damage.PtsDamageFloaters')
WeaponProperties = java_lazy('org.allbinary.game.combat.weapon.WeaponProperties')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureFactory = java_lazy('org.allbinary.game.configuration.feature.GameFeatureFactory')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
Health = java_lazy('org.allbinary.game.health.Health')
HealthBar = java_lazy('org.allbinary.game.health.HealthBar')
HealthBarTwodAnimation = java_lazy('org.allbinary.game.health.HealthBarTwodAnimation')
Group = java_lazy('org.allbinary.game.identification.Group')
GroupCommonFactory = java_lazy('org.allbinary.game.identification.GroupCommonFactory')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
GameKeyEventUtil = java_lazy('org.allbinary.game.input.event.GameKeyEventUtil')
VisibleCellPositionsSingleton = java_lazy('org.allbinary.game.input.form.VisibleCellPositionsSingleton')
WaypointRTSFormInput = java_lazy('org.allbinary.game.input.form.WaypointRTSFormInput')
AdvancedRTSGameLayer = require('org.allbinary.game.layer.AdvancedRTSGameLayer')
AdvancedRTSProperties = java_lazy('org.allbinary.game.layer.AdvancedRTSProperties')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
LayerCaptionResources = java_lazy('org.allbinary.game.layer.LayerCaptionResources')
LinePathRelativeAnimation = java_lazy('org.allbinary.game.layer.LinePathRelativeAnimation')
PathAnimation = java_lazy('org.allbinary.game.layer.PathAnimation')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
RTSLayer2LogHelper = java_lazy('org.allbinary.game.layer.RTSLayer2LogHelper')
RTSLayer2SelectedLogHelper = java_lazy('org.allbinary.game.layer.RTSLayer2SelectedLogHelper')
RTSLayerEvent = java_lazy('org.allbinary.game.layer.RTSLayerEvent')
RTSLayerHudPaintable = java_lazy('org.allbinary.game.layer.RTSLayerHudPaintable')
RTSLayerLogHelper = java_lazy('org.allbinary.game.layer.RTSLayerLogHelper')
RTSLayerSelectedLogHelper = java_lazy('org.allbinary.game.layer.RTSLayerSelectedLogHelper')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
SelectionHudPaintable = java_lazy('org.allbinary.game.layer.SelectionHudPaintable')
SensorActionFactory = java_lazy('org.allbinary.game.layer.SensorActionFactory')
SteeringVisitor = java_lazy('org.allbinary.game.layer.SteeringVisitor')
TiledLayerUtil = java_lazy('org.allbinary.game.layer.TiledLayerUtil')
VehicleFrictionProperties = java_lazy('org.allbinary.game.layer.VehicleFrictionProperties')
VehicleProperties = java_lazy('org.allbinary.game.layer.VehicleProperties')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
BuildingLayer = java_lazy('org.allbinary.game.layer.building.BuildingLayer')
BuildingEventHandler = java_lazy('org.allbinary.game.layer.building.event.BuildingEventHandler')
BuildingEventListenerInterface = java_lazy('org.allbinary.game.layer.building.event.BuildingEventListenerInterface')
CapitalEvent = java_lazy('org.allbinary.game.layer.capital.event.CapitalEvent')
CapitalEventHandlerFactory = java_lazy('org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory')
LayerPartialCellPositionsUtil = java_lazy('org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil')
SpecialDownGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialDownGameInputProcessor')
SpecialFireGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialFireGameInputProcessor')
SpecialLeftGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialLeftGameInputProcessor')
SpecialRightGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialRightGameInputProcessor')
SpecialUpGameInputProcessor = java_lazy('org.allbinary.game.layer.special.SpecialUpGameInputProcessor')
MultipassNoCacheWaypoint = java_lazy('org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint')
NoCacheWaypoint = java_lazy('org.allbinary.game.layer.waypoint.NoCacheWaypoint')
WaypointBase = java_lazy('org.allbinary.game.layer.waypoint.WaypointBase')
WaypointEventHandlerFactory = java_lazy('org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
BasicWeaponPart = java_lazy('org.allbinary.game.part.weapon.BasicWeaponPart')
SalvoInterface = java_lazy('org.allbinary.game.part.weapon.SalvoInterface')
VelocityProperties = java_lazy('org.allbinary.game.physics.velocity.VelocityProperties')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
TrackingEventHandler = java_lazy('org.allbinary.game.tracking.TrackingEventHandler')
TrackingEventListenerInterface = java_lazy('org.allbinary.game.tracking.TrackingEventListenerInterface')
CellPositionFactory = java_lazy('org.allbinary.graphics.CellPositionFactory')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
NullPaintable = java_lazy('org.allbinary.graphics.paint.NullPaintable')
Paintable = java_lazy('org.allbinary.graphics.paint.Paintable')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
Layer = java_lazy('org.allbinary.layer.Layer')
LayerInterfaceFactoryInterface = java_lazy('org.allbinary.layer.LayerInterfaceFactoryInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
SmallIntegerSingletonFactory = java_lazy('org.allbinary.logic.math.SmallIntegerSingletonFactory')
AngleFactory = java_lazy('org.allbinary.math.AngleFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
FrameUtil = java_lazy('org.allbinary.math.FrameUtil')
LayerDistanceUtil = java_lazy('org.allbinary.math.LayerDistanceUtil')
NamedAngle = java_lazy('org.allbinary.math.NamedAngle')
AttackSound = java_lazy('org.allbinary.media.audio.AttackSound')
SecondaryPlayerQueueFactory = java_lazy('org.allbinary.media.audio.SecondaryPlayerQueueFactory')
Sound = java_lazy('org.allbinary.media.audio.Sound')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
BasicGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
RaceTrackGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicArrayListS = java_lazy('org.allbinary.util.BasicArrayListS')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
CollidableUnitBehavior = java_lazy('org.allbinary.game.layer.unit.CollidableUnitBehavior')
UnitWaypointBehavior = java_lazy('org.allbinary.game.layer.unit.UnitWaypointBehavior')
UnitWaypointBehavior2 = java_lazy('org.allbinary.game.layer.unit.UnitWaypointBehavior2')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
UnitLayer.__index = UnitLayer
UnitLayer.className = 'UnitLayer'
UnitLayer.javaClassName = 'org.allbinary.game.layer.unit.UnitLayer'
setmetatable(UnitLayer, {__index: AdvancedRTSGameLayer})
UnitLayer.java_implements = ' BuildingEventListenerInterface TrackingEventListenerInterface '
UnitLayer.java_interfaces = ->
  return {BuildingEventListenerInterface, TrackingEventListenerInterface}
UnitLayer._init_fields = =>
  self.basicColorFactory_pUnitLayer = BasicColorFactory.getInstance()
  self.groupCommonFactory_pUnitLayer = GroupCommonFactory.getInstance()
  self.layerPartialCellPositionsUtil_pUnitLayer = LayerPartialCellPositionsUtil.getInstance()
  self.layerDistanceUtil_pUnitLayer = LayerDistanceUtil.getInstance()
  self.angleFactory_pUnitLayer = AngleFactory.getInstance()
  self.cellPositionFactory_pUnitLayer = CellPositionFactory.getInstance()
  if self.maxResourceLoad_pUnitLayer == nil
    self.maxResourceLoad_pUnitLayer = 0
  if self.vehicleProperties_pUnitLayer == nil
    self.vehicleProperties_pUnitLayer = nil
  self.accelerationBasicDecimal = BasicDecimal.new(1600)
  self.decelerationBasicDecimal = BasicDecimal.new(-(1000))
  if self.trackingEvent_pUnitLayer == nil
    self.trackingEvent_pUnitLayer = nil
  if self.damageFloaters_pUnitLayer == nil
    self.damageFloaters_pUnitLayer = nil
  if self.damageFloatersPaintableInterface_pUnitLayer == nil
    self.damageFloatersPaintableInterface_pUnitLayer = nil
  if self.healthBar_pUnitLayer == nil
    self.healthBar_pUnitLayer = nil
  if self.moveSoundInterface_pUnitLayer == nil
    self.moveSoundInterface_pUnitLayer = nil
  if self.initResourceAnimation_pUnitLayer == nil
    self.initResourceAnimation_pUnitLayer = nil
  self.resourceAnimation_pUnitLayer = NullIndexedAnimationFactory.getFactoryInstance()\getInstance(0)
  if self.initPathAnimation_pUnitLayer == nil
    self.initPathAnimation_pUnitLayer = nil
  self.pathAnimation_pUnitLayer = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.captionAnimationHelper_pUnitLayer = CaptionAnimationHelper.new(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance()\get(LayerCaptionResources.getInstance().RESOURCE)\getInstance(0), -(23), -(25), 6, 0)
  if self.decalAnimation_pUnitLayer == nil
    self.decalAnimation_pUnitLayer = nil
  if self.waypointLayerInterfaceFactoryInterface_pUnitLayer == nil
    self.waypointLayerInterfaceFactoryInterface_pUnitLayer = nil
  self.resourceLoad_pUnitLayer = 0
  if self.weaponRange_pUnitLayer == nil
    self.weaponRange_pUnitLayer = 0
  self.rtsLogHelper = RTSLayerLogHelper.getInstance()
  if self.rotationAnimationInterfaceP == nil
    self.rotationAnimationInterfaceP = nil
  self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.NOT_ANGLE
  self.steeringInsideGeographicMapCellPosition_pUnitLayer = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  self.sensorGeographicMapCellPositionList_pUnitLayer = BasicArrayListD.new()
  self.CAPITAL_EVENT_pUnitLayer = CapitalEvent.new(self)
  return
UnitLayer._jinit = (self, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition) ->
  java_super_init(AdvancedRTSGameLayer, self, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, WaypointRTSFormInput.new(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
  UnitLayer._init_fields(self)
  self\setCollidableInferface(CollidableUnitBehavior.new(true))
  self.waypointLayerInterfaceFactoryInterface_pUnitLayer = waypointLayerInterfaceFactoryInterface
  self.maxResourceLoad_pUnitLayer = require('allbinary_java').number_value(maxResourceLoad, 'shortValue')
  self.moveSoundInterface_pUnitLayer = moveSoundInterface
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS)
    self.damageFloaters_pUnitLayer = PtsDamageFloaters.new(self)
    self.damageFloatersPaintableInterface_pUnitLayer = self.damageFloaters_pUnitLayer
  else
    self.damageFloatersPaintableInterface_pUnitLayer = NullPaintable.getInstance()
    self.damageFloaters_pUnitLayer = DamageFloaters.new()
  if Features.getInstance()\isFeature(GameFeatureFactory.getInstance().HEALTH_BARS)
    self.healthBar_pUnitLayer = HealthBar.new(self, self\getHealthInterface(), HealthBarTwodAnimation.new(self, BasicHudFactory.getInstance().BOTTOMLEFT), -(1))
  else
    self.healthBar_pUnitLayer = NullPaintable.getInstance()
  self.decalAnimation_pUnitLayer = decalAnimationInterfaceFactoryInterface\getInstance(0)
  self.initResourceAnimation_pUnitLayer = resourceAnimationInterfaceFactoryInterface\getInstance(0)
  self.initResourceAnimation_pUnitLayer\setFrameByDirection(direction)
  self.decalAnimation_pUnitLayer\setFrameByDirection(direction)
  self.rotationAnimationInterfaceP = self.indexedButShouldBeRotationAnimationInterface
  self.rotationAnimationInterfaceP\setFrameByDirection(direction)
  self\setMaxLevel(12)
  self.vehicleProperties_pUnitLayer = vehicleProperties
  self.trackingEvent_pUnitLayer = TrackingEvent.new(self)
  self.initPathAnimation_pUnitLayer = PathAnimation.new(self, LinePathRelativeAnimation.getInstance())
  return self
UnitLayer.new = (...) ->
  self = setmetatable({}, UnitLayer)
  UnitLayer._jinit(self, ...)
  return self
UnitLayer.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(AdvancedRTSGameLayer, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  self.initPathAnimation_pUnitLayer\setAllBinaryGameLayerManager(allBinaryGameLayerManager)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(UnitLayer, 'setAllBinaryGameLayerManager', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryGameLayerManager')
UnitLayer.updateWaypointBehavior = (geographicMapInterface) =>
  hashtable = StdUtil.getInstance()\createHashtable()
  hashtable\put(self.groupCommonFactory_pUnitLayer.ID, self\getGroupInterface())
  hashtable\put(Layer.ID, self)
  hashtable\put(AllBinaryGameLayerManager.ID, self.allBinaryGameLayerManagerP)
  self\setWaypointBehavior(UnitWaypointBehavior2.new(self, self.waypointLayerInterfaceFactoryInterface_pUnitLayer\getNextInstance(hashtable, self.x, self.y, self.z)))
  features = Features.getInstance()
  jm_fn_5 = ->
    if J2MEUtil.isHTML()
      return MultipassNoCacheWaypoint.new(self, AttackSound.getInstance())
    else
      return NoCacheWaypoint.new(self, AttackSound.getInstance())
    return
  waypoint = (jm_fn_5)()
  self\getWaypointBehavior()\setWaypoint(waypoint)
  java_super(AdvancedRTSGameLayer, 'updateWaypointBehavior', 1)(self, geographicMapInterface)
  self\initRangeHack()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap'))
  java_overload(UnitLayer, 'updateWaypointBehavior', 1, jm_fn_6, 'ClassOrInterfaceType:BasicGeographicMap')
UnitLayer.construct = (rtsPlayerLayerInterface) =>
  java_super(AdvancedRTSGameLayer, 'construct', 1)(self, rtsPlayerLayerInterface)
  TrackingEventHandler.getInstance()\addListenerInterface(self)
  WaypointEventHandlerFactory.getInstance(self\getGroupInterface()[1])\addListenerInterface(self\getUnitWaypointBehavior())
  BuildingEventHandler.getInstance()\addListenerInterface(self)
  self\getUnitWaypointBehavior()\setCurrentPathGeographicMapCellPosition(self\getCurrentGeographicMapCellPosition())
  self\updateSensorGeographicMapCellPositionList()
  self\getUnitWaypointBehavior()\setLastPathGeographicMapCellPosition(self\getUnitWaypointBehavior()\getCurrentPathGeographicMapCellPosition())
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(UnitLayer, 'construct', 1, jm_fn_7, 'ClassOrInterfaceType:RTSPlayerLayerInterface')
UnitLayer.updateSensorGeographicMapCellPositionList = =>
  if VisibleCellPositionsSingleton.getInstance()\shouldProcess()
    currentGeographicMapCellPosition = self\getCurrentGeographicMapCellPosition()
    self.sensorGeographicMapCellPositionList_pUnitLayer\clear()
    self.sensorGeographicMapCellPositionList_pUnitLayer\add(currentGeographicMapCellPosition)
    sensorRange = (((self.weaponRange_pUnitLayer * UnitLayer.SENSOR_RANGE_MULTIPLIER) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
    tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
    totalCells = java_idiv((java_idiv(sensorRange, tiledLayer\getCellHeight())), 2)
    geographicMapCellPositionFactory = geographicMapInterface\getGeographicMapCellPositionFactory()
    column = currentGeographicMapCellPosition\getColumn()
    row = currentGeographicMapCellPosition\getRow()
    lastColumn = (((column + totalCells) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    lastRow = (((row + totalCells) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if lastColumn > tiledLayer\getColumns()
      lastColumn = tiledLayer\getColumns()
    if lastRow > tiledLayer\getRows()
      lastRow = tiledLayer\getRows()
    firstColumn = (((column - totalCells) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    firstRow = (((row - totalCells) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if firstColumn < 0
      firstColumn = 0
    if firstRow < 0
      firstRow = 0
    for index = (((lastColumn - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), firstColumn, -1
      for index2 = (((lastRow - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), firstRow, -1
        geographicMapCellPosition = geographicMapCellPositionFactory\getAt(index, index2)
        if not (self.sensorGeographicMapCellPositionList_pUnitLayer\contains(geographicMapCellPosition))
          self.sensorGeographicMapCellPositionList_pUnitLayer\add(geographicMapCellPosition)
  return
java_overload(UnitLayer, 'updateSensorGeographicMapCellPositionList', 0, nil, '')
UnitLayer.getSensorGeographicMapCellPositionList = =>
  return self.sensorGeographicMapCellPositionList_pUnitLayer
java_overload(UnitLayer, 'getSensorGeographicMapCellPositionList', 0, nil, '')
UnitLayer.select = =>
  self.pathAnimation_pUnitLayer = self.initPathAnimation_pUnitLayer
  java_super(AdvancedRTSGameLayer, 'select', 0)(self)
  return
java_overload(UnitLayer, 'select', 0, nil, '')
UnitLayer.deselect = =>
  self.pathAnimation_pUnitLayer = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  java_super(AdvancedRTSGameLayer, 'deselect', 0)(self)
  return
java_overload(UnitLayer, 'deselect', 0, nil, '')
UnitLayer.setSelected = (selected) =>
  java_super(AdvancedRTSGameLayer, 'setSelected', 1)(self, selected)
  if selected
    if self.debug_f
      self.rtsLogHelper = RTSLayerSelectedLogHelper.getInstance()
    self.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance()
  else
    if self.debug_f
      self.rtsLogHelper = RTSLayerLogHelper.getInstance()
    self.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance()
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitLayer, 'setSelected', 1, jm_fn_8, 'BOOLEAN:')
UnitLayer.setClosestGeographicMapCellHistory = (pathsList) =>
  self.rtsLogHelper\setClosestGeographicMapCellHistory(self, pathsList)
  closestIndex = -(1)
  shortestDistance = require('java.lang.Integer').MAX_VALUE
  currentDistance = require('java.lang.Integer').MAX_VALUE
  for index = pathsList\size() - 1, 0, -1
    geographicMapCellPositionBasicArrayList = pathsList\get(index)
    geographicMapCellPosition = geographicMapCellPositionBasicArrayList\get(geographicMapCellPositionBasicArrayList\size() - 1)
    currentDistance = self.layerDistanceUtil_pUnitLayer\getDistanceAt(self, geographicMapCellPosition\getMidPoint())
    if currentDistance < shortestDistance
      shortestDistance = currentDistance
      closestIndex = index
  if closestIndex >= 0
    geographicMapCellPositionBasicArrayList = pathsList\get(closestIndex)
    geographicMapCellPosition = geographicMapCellPositionBasicArrayList\get(0)
    self\teleportTo(geographicMapCellPosition)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(UnitLayer, 'setClosestGeographicMapCellHistory', 1, jm_fn_9, 'ClassOrInterfaceType:BasicArrayList')
UnitLayer.init = (geographicMapCellHistory, geographicMapCellPositionBasicArrayList) =>
  geographicMapCellHistory\trackAll(geographicMapCellPositionBasicArrayList)
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellHistory')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(UnitLayer, 'init', 2, jm_fn_10, 'ClassOrInterfaceType:GeographicMapCellHistory,ClassOrInterfaceType:BasicArrayList')
UnitLayer.onMovement = (trackingEvent) =>
  jm_fn_11 = ->
    layerInterface = trackingEvent\getLayerInterface()
    if not rawequal(layerInterface\getGroupInterface()[1], self\getGroupInterface()[1])
      self\getUnitWaypointBehavior()\getPossibleTargetList()\add(layerInterface)
      layerInterface\onMovementFound(self\getTrackingEvent())
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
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
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(UnitLayer, 'onMovement', 1, jm_fn_12, 'ClassOrInterfaceType:TrackingEvent')
UnitLayer.onMovementFound = (trackingEvent) =>
  layerInterface = trackingEvent\getLayerInterface()
  if not rawequal(layerInterface\getGroupInterface()[1], self\getGroupInterface()[1])
    self\getUnitWaypointBehavior()\getPossibleTargetList()\add(layerInterface)
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(UnitLayer, 'onMovementFound', 1, jm_fn_13, 'ClassOrInterfaceType:TrackingEvent')
UnitLayer.initRangeHack = =>
  basicWeaponPart = self\getPartInterfaceArray()[1]
  weaponProperties = basicWeaponPart\getWeaponProperties()
  self.weaponRange_pUnitLayer = weaponProperties\getRange()
  self.initRangeAnimation = AdjustedCircleAnimation.createW(self.weaponRange_pUnitLayer, self.weaponRange_pUnitLayer, self\getWidth(), self.basicColorFactory_pUnitLayer.GREEN)
  sensorRange = (((self.weaponRange_pUnitLayer * UnitLayer.SENSOR_RANGE_MULTIPLIER) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.initSensorRangeAnimation = AdjustedCircleAnimation.createW(sensorRange, sensorRange, self\getWidth(), self.basicColorFactory_pUnitLayer.RED)
  self\getUnitWaypointBehavior()\initRange(self.weaponRange_pUnitLayer)
  self.fireTimeHelper.delay = ((((weaponProperties\getReloadTime()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  return
java_overload(UnitLayer, 'initRangeHack', 0, nil, '')
UnitLayer.processBuiltTick = (allBinaryLayerManager) =>
  if not (self\getHealthInterface()\isAlive())
    if self\isReadyForExplosion()
      currentFrame = self.destroyAnimationInterface\getFrame()
      size = (((self.destroyAnimationInterface\getSize() - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if rawequal(currentFrame, size)
        if not (self\getHealthInterface()\isAlive())
          self\setDestroyed(true)
      else
        self.destroyAnimationInterface\nextFrame()
    else
      self\setAnimationInterface(self.destroyAnimationInterface)
      SecondaryPlayerQueueFactory.getInstance()\add(ExplosionBasicSound.getInstance())
      self.shakeListener\onSmallShakeEvent()
      self.vibration\vibrate(self.duration, 0, 0)
      self\setReadyForExplosion(true)
  else
    java_super(AdvancedRTSGameLayer, 'processBuiltTick', 1)(self, allBinaryLayerManager)
  self.captionAnimationHelper_pUnitLayer\tick()
  self\getUnitWaypointBehavior()\processTick(allBinaryLayerManager)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(UnitLayer, 'processBuiltTick', 1, jm_fn_14, 'ClassOrInterfaceType:AllBinaryLayerManager')
UnitLayer.teleportTo = (geographicMapCellPosition) =>
  point = geographicMapCellPosition\getMidPoint()
  self\setPosition((((point\getX() - self\getHalfWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((point\getY() - self\getHalfHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), self.z)
  return
do
  jm_fn_15 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(UnitLayer, 'teleportTo', 1, jm_fn_15, 'ClassOrInterfaceType:GeographicMapCellPosition')
UnitLayer.getCurrentGeographicMapCellPosition = =>
  geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  geographicMapCellPosition = geographicMapInterface\getCellPositionAtXY(self.x + self\getHalfWidth(), self.y + self\getHalfHeight())
  raceTrackGeographicMap = geographicMapInterface
  if not (raceTrackGeographicMap\isValid(geographicMapCellPosition))
    error(require('java.lang.Exception').new('Position is not really on the map: ' .. require('allbinary_java').to_string(geographicMapCellPosition)), 0)
  return geographicMapCellPosition
java_overload(UnitLayer, 'getCurrentGeographicMapCellPosition', 0, nil, '')
UnitLayer.fire = (layerManager, gameKeyEvent) =>
  if self.fireTimeHelper\isTimeTNT()
    self\fireAll(layerManager)
  else
    self\reload()
  return
do
  jm_fn_16 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager')) and (java_a2 == nil or java_is(java_a2, 'GameKeyEvent'))
  java_overload(UnitLayer, 'fire', 2, jm_fn_16, 'ClassOrInterfaceType:AllBinaryLayerManager,ClassOrInterfaceType:GameKeyEvent')
UnitLayer.left = =>
  self.initResourceAnimation_pUnitLayer\previousRotation()
  self.decalAnimation_pUnitLayer\previousRotation()
  self.rotationAnimationInterfaceP\previousRotation()
  return
java_overload(UnitLayer, 'left', 0, nil, '')
UnitLayer.right = =>
  self.initResourceAnimation_pUnitLayer\nextRotation()
  self.decalAnimation_pUnitLayer\nextRotation()
  self.rotationAnimationInterfaceP\nextRotation()
  return
java_overload(UnitLayer, 'right', 0, nil, '')
UnitLayer.down = =>
  velocityProperties = self\getVehicleProperties()\getVelocityProperties()
  if not (velocityProperties\isOverXYMaxForwardVelocity())
    self\accelerate(self.decelerationBasicDecimal)
  return
java_overload(UnitLayer, 'down', 0, nil, '')
UnitLayer.up = =>
  velocityProperties = self\getVehicleProperties()\getVelocityProperties()
  if not (velocityProperties\isOverXYMaxForwardVelocity())
    self\accelerate(self.accelerationBasicDecimal)
  return
java_overload(UnitLayer, 'up', 0, nil, '')
UnitLayer.initInputProcessors = =>
  self.inputProcessorArray[Canvas.RIGHT + 1] = SpecialRightGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.LEFT + 1] = SpecialLeftGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_NUM0 + 1] = SpecialFireGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.KEY_POUND + 1] = self.inputProcessorArray[Canvas.KEY_NUM0 + 1]
  self.inputProcessorArray[Canvas.DOWN + 1] = SpecialDownGameInputProcessor.new(self)
  self.inputProcessorArray[Canvas.UP + 1] = SpecialUpGameInputProcessor.new(self)
  java_super(AdvancedRTSGameLayer, 'initInputProcessors', 0)(self)
  return
java_overload(UnitLayer, 'initInputProcessors', 0, nil, '')
UnitLayer.processInput = (layerManager) =>
  list = self\getGameKeyEventList()
  size = list\size()
  for index = 0, size - 1
    anyType = list\get(index)
    key = GameKeyEventUtil.getKey(anyType)
    self.inputProcessorArray[key + 1]\processEvent(layerManager, GameKeyEvent.NONE)
  list\clear()
  self\groundFriction()
  self\move()
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(UnitLayer, 'processInput', 1, jm_fn_17, 'ClassOrInterfaceType:AllBinaryLayerManager')
UnitLayer.accelerate = (accelerate) =>
  self\getVehicleProperties()\getVelocityProperties()\addVelocityi(accelerate\getUnscaled(), self.rotationAnimationInterfaceP\getAngleInfoP()\getAngle(), 90)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicDecimal'))
  java_overload(UnitLayer, 'accelerate', 1, jm_fn_18, 'ClassOrInterfaceType:BasicDecimal')
UnitLayer.fireAll = (layerManager) =>
  angleInfo = self.rotationAnimationInterfaceP\getAngleInfoP()
  angle = ((((angleInfo\getAngle() + self.slightAngle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
  self.hashtable\put(SmallIntegerSingletonFactory.getInstance()\getAt(1), SmallIntegerSingletonFactory.getInstance()\getAt(AngleFactory.getInstance()\getAt(angle)\getValue()))
  salvoInterface = self\getPartInterfaceArray()[1]
  salvoInterface\process(layerManager, (((angle) + 0x8000 & 0xFFFF) - 0x8000), (((90) + 0x8000 & 0xFFFF) - 0x8000))
  return
do
  jm_fn_19 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(UnitLayer, 'fireAll', 1, jm_fn_19, 'ClassOrInterfaceType:AllBinaryLayerManager')
UnitLayer.downgrade = =>
  if self\getLevel() > 1
    java_super(AdvancedRTSGameLayer, 'downgrade', 0)(self)
  return
java_overload(UnitLayer, 'downgrade', 0, nil, '')
UnitLayer.upgrade = =>
  java_super(AdvancedRTSGameLayer, 'upgrade', 0)(self)
  self\initRangeHack()
  return
java_overload(UnitLayer, 'upgrade', 0, nil, '')
UnitLayer.groundFriction = =>
  vehicleFrictionProperties = self\getVehicleProperties()\getVehicleFrictionProperties()
  self\getVehicleProperties()\getVehicleFrictionProperties()\friction(self\getVehicleProperties()\getVelocityProperties(), vehicleFrictionProperties\getTireFrictionNominator())
  return
java_overload(UnitLayer, 'groundFriction', 0, nil, '')
UnitLayer.trackTo = (reason) =>
  waypointBehaviorBase = self.waypointBehaviorBase
  nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase\getNextUnvisitedPathGeographicMapCellPosition()
  point = nextUnvisitedPathGeographicMapCellPosition\getMidPoint()
  dx = ((((self\getXP() + self\getHalfWidth()) - point\getX()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  dy = ((((self\getYP() + self\getHalfHeight()) - point\getY()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  self.rtsLogHelper\trackTo(self, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
  self\trackToDXY(dx, dy)
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(UnitLayer, 'trackTo', 1, jm_fn_20, 'ClassOrInterfaceType:String')
UnitLayer.trackToDXY = (dx, dy) =>
  angleOfTarget = 0
  self\trackToDXYTargetAngle(dx, dy, angleOfTarget)
  return
do
  jm_fn_21 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(UnitLayer, 'trackToDXY', 2, jm_fn_21, 'INT:,INT:')
UnitLayer.turnTo = (dx, dy, targetAngle) =>
  waypointBehaviorBase = self.waypointBehaviorBase
  nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase\getNextUnvisitedPathGeographicMapCellPosition()
  evading = false
  if rawequal(self\getUnitWaypointBehavior()\getSensorAction(), SensorActionFactory.getInstance().EVADE)
    self.rtsLogHelper\evade(self)
    evading = true
    targetAngle = (((targetAngle + (180)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  angleInfo = self.rotationAnimationInterfaceP\getAngleInfoP()
  angle = FrameUtil.getInstance()\adjustAngleToFrameAngle(angleInfo\getAngle() - 270)
  self.rtsLogHelper\turnTo(self, dx, dy, angleInfo, angle, self.movementAngle_pUnitLayer, evading, targetAngle)
  gameKeyEventFactory = GameKeyEventFactory.getInstance()
  if rawequal(dx, 0) and rawequal(dy, 0)
    self.rtsLogHelper\doneMoving(self)
    return true
  elseif rawequal((self.movementAngle_pUnitLayer\getValue()), angle)
    if dx > 0 and rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.LEFT)
      self.rtsLogHelper\movingLeft(self)
      return false
    if dx < 0 and rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.RIGHT)
      self.rtsLogHelper\movingRight(self)
      return false
    if dy > 0 and rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.UP)
      self.rtsLogHelper\movingUp(self)
      return false
    if dy < 0 and rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.DOWN)
      self.rtsLogHelper\movingDown(self)
      return false
    self.rtsLogHelper\currentMoveEnded(self)
    if rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.LEFT) or rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.RIGHT)
      self\handleDeltalY(dx, dy)
    elseif rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.UP) or rawequal(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.DOWN)
      self\handleDeltalX(dx, dy)
    return true
  else
    if not rawequal(nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      if not rawequal(self.steeringInsideGeographicMapCellPosition_pUnitLayer, nextUnvisitedPathGeographicMapCellPosition)
        if (((math.abs(dx)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > (((math.abs(dy)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and (not rawequal(dy, 0))
          self\handleDeltalY(dx, dy)
        elseif not rawequal(dx, 0)
          self\handleDeltalX(dx, dy)
        else
          self\handleDeltalY(dx, dy)
      deltaAngle2 = (((self.movementAngle_pUnitLayer\getValue() - angle) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      if deltaAngle2 > 0
        self.rtsLogHelper\rotateRight(self)
        self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.RIGHT))
      else
        self.rtsLogHelper\rotateLeft(self)
        self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.LEFT))
      return true
    else
      self.rtsLogHelper\noRotation(self)
    return false
  return
do
  jm_fn_22 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(UnitLayer, 'turnTo', 3, jm_fn_22, 'INT:,INT:,INT:')
UnitLayer.handleDeltalX = (dx, dy) =>
  waypointBehaviorBase = self.waypointBehaviorBase
  nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase\getNextUnvisitedPathGeographicMapCellPosition()
  if dx > 0
    self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.LEFT
    self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
  else
    self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.RIGHT
    self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
  self.rtsLogHelper\handle(self, self.movementAngle_pUnitLayer)
  return
do
  jm_fn_23 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(UnitLayer, 'handleDeltalX', 2, jm_fn_23, 'INT:,INT:')
UnitLayer.handleDeltalY = (dx, dy) =>
  waypointBehaviorBase = self.waypointBehaviorBase
  nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase\getNextUnvisitedPathGeographicMapCellPosition()
  if dy > 0
    self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.UP
    self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
  else
    self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.DOWN
    self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
  self.rtsLogHelper\handle(self, self.movementAngle_pUnitLayer)
  return
do
  jm_fn_24 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(UnitLayer, 'handleDeltalY', 2, jm_fn_24, 'INT:,INT:')
UnitLayer.trackToDXYTargetAngle = (dx, dy, targetAngle) =>
  list = self\getUnitWaypointBehavior()\getSteeringVisitorList()
  if list\size() > 0
    for index = list\size() - 1, 0, -1
      steeringVisitor = list\get(index)
      anyType = steeringVisitor\visit(self)
      if rawequal(anyType, nil)
        list\removeAt(index)
    self\fireOrMove()
  elseif not (self\turnTo(dx, dy, targetAngle))
    self\fireOrMove()
  return
do
  jm_fn_25 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(UnitLayer, 'trackToDXYTargetAngle', 3, jm_fn_25, 'INT:,INT:,INT:')
UnitLayer.fireOrMove = =>
  gameKeyEventFactory = GameKeyEventFactory.getInstance()
  if self\getUnitWaypointBehavior()\needToMove()
    self.rtsLayer2LogHelper\steeringUp(self)
    if self.showMoreCaptionStates and (not (self.captionAnimationHelper_pUnitLayer\isShowing()))
      self.captionAnimationHelper_pUnitLayer\update(UnitLayer.MOVE, self.basicColorFactory_pUnitLayer.GREEN)
    self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.UP))
  else
    self.captionAnimationHelper_pUnitLayer\update(CommonPhoneStrings.getInstance().FIRE, self.basicColorFactory_pUnitLayer.RED)
    self.rtsLayer2LogHelper\steeringFireOrStop(self)
    self\allStop()
    self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.KEY_NUM0))
    TrackingEventHandler.getInstance()\fireEvent(self\getTrackingEvent())
  return
java_overload(UnitLayer, 'fireOrMove', 0, nil, '')
UnitLayer.move = =>
  jm_fn_26 = ->
    velocityProperties = self\getVehicleProperties()\getVelocityProperties()
    velocityXScaled = velocityProperties\getVelocityXBasicDecimalP()\getScaled()
    velocityYScaled = velocityProperties\getVelocityYBasicDecimalP()\getScaled()
    self\getUnitWaypointBehavior()\move()
    if (not rawequal(velocityXScaled, 0)) or (not rawequal(velocityYScaled, 0))
      self\getUnitWaypointBehavior()\setMoving(true)
      geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
      geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
      self.layerPartialCellPositionsUtil_pUnitLayer\getAllDXY(geographicMapInterface, self, (((velocityXScaled) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), (((velocityYScaled) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), UnitLayer.getPartialpositionlist())
      cellPosition = DropCellPositionHistory.getInstance()\getCellPositionWithDrop(UnitLayer.getPartialpositionlist())
      if rawequal(cellPosition, self.cellPositionFactory_pUnitLayer.NONE)
        tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
        tiledLayerUtil = TiledLayerUtil.getInstance()
        x = (((self.x + (((velocityXScaled) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        y = (((self.y + (((velocityYScaled) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        x = tiledLayerUtil\keepOnMapX(tiledLayer, x, self\getWidth())
        y = tiledLayerUtil\keepOnMapY(tiledLayer, y, self\getHeight())
        self\setPosition(x, y, self.z)
      else
        allbinaryLayer = DropCellPositionHistory.getInstance()\getLayerInterface(cellPosition)
        self\getUnitWaypointBehavior()\setMovingFromStopped(false)
        self\getUnitWaypointBehavior()\addBuildingChase(allbinaryLayer, cellPosition)
    if self\getUnitWaypointBehavior()\isMoving()
      TrackingEventHandler.getInstance()\fireEvent(self\getTrackingEvent())
    else
      self\getUnitWaypointBehavior()\setMovingFromStopped(false)
    if self\getUnitWaypointBehavior()\isMovingFromStopped() and self\isVisible()
      SecondaryPlayerQueueFactory.getInstance()\add(self.moveSoundInterface_pUnitLayer)
    return
  try_ok, try_error, try_value = pcall(jm_fn_26)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'move', e)
  if not try_ok
    error(try_error, 0)
  return
java_overload(UnitLayer, 'move', 0, nil, '')
UnitLayer.allStop = =>
  velocityProperties = self\getVehicleProperties()\getVelocityProperties()
  velocityProperties\getVelocityXBasicDecimalP()\setint(0)
  velocityProperties\getVelocityYBasicDecimalP()\setint(0)
  return
java_overload(UnitLayer, 'allStop', 0, nil, '')
UnitLayer.paint = (graphics) =>
  if self\isVisible()
    java_super(AdvancedRTSGameLayer, 'paint', 1)(self, graphics)
    viewPosition = self\getViewPosition()
    viewX = viewPosition\getX()
    viewY = viewPosition\getY()
    self.decalAnimation_pUnitLayer\paintXY(graphics, viewX, viewY)
    self.rangeAnimation\paintXY(graphics, viewX, viewY)
    self.sensorRangeAnimation\paintXY(graphics, viewX, viewY)
    self.damageFloatersPaintableInterface_pUnitLayer\paint(graphics)
    self.healthBar_pUnitLayer\paint(graphics)
    self.captionAnimationHelper_pUnitLayer\paintXY(graphics, viewX, viewY)
    self.pathAnimation_pUnitLayer\paintXY(graphics, viewX, viewY)
    self.resourceAnimation_pUnitLayer\paintXY(graphics, viewX, viewY)
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(UnitLayer, 'paint', 1, jm_fn_27, 'ClassOrInterfaceType:Graphics')
UnitLayer.onBuildingEvent = (event) =>
  buildingLayer = event\getRtsLayer()
  self\getUnitWaypointBehavior()\moveAwayFromBuilding(buildingLayer)
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSLayerEvent'))
  java_overload(UnitLayer, 'onBuildingEvent', 1, jm_fn_28, 'ClassOrInterfaceType:RTSLayerEvent')
UnitLayer.getVehicleProperties = =>
  return self.vehicleProperties_pUnitLayer
java_overload(UnitLayer, 'getVehicleProperties', 0, nil, '')
UnitLayer.damage = (damage, damageType) =>
  java_super(AdvancedRTSGameLayer, 'damage', 2)(self, damage, damageType)
  self.damageFloaters_pUnitLayer\add(damage)
  if damage > 0
    self\getHealthInterface()\damage(damage)
  return
do
  jm_fn_29 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(UnitLayer, 'damage', 2, jm_fn_29, 'INT:,INT:')
UnitLayer.getDamage = (damageType) =>
  return 0
do
  jm_fn_30 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitLayer, 'getDamage', 1, jm_fn_30, 'INT:')
UnitLayer.setDestroyed = (destroyed) =>
  self.logUtil\putF(self.commonStrings.START, self, 'setDestroyed')
  java_super(AdvancedRTSGameLayer, 'setDestroyed', 1)(self, destroyed)
  if self\isDestroyed()
    WaypointEventHandlerFactory.getInstance(self\getGroupInterface()[1])\removeListener(self\getUnitWaypointBehavior())
    TrackingEventHandler.getInstance()\removeListener(self)
    BuildingEventHandler.getInstance()\removeListener(self)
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
  jm_fn_31 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(UnitLayer, 'setDestroyed', 1, jm_fn_31, 'BOOLEAN:')
UnitLayer.getLoad = =>
  return self.resourceLoad_pUnitLayer
java_overload(UnitLayer, 'getLoad', 0, nil, '')
UnitLayer.clearResourceAnimation = =>
  self.resourceAnimation_pUnitLayer = NullIndexedAnimationFactory.getFactoryInstance()\getInstance(0)
  return
java_overload(UnitLayer, 'clearResourceAnimation', 0, nil, '')
UnitLayer.setLoad = (resource) =>
  if resource > 0
    self.resourceAnimation_pUnitLayer = self.initResourceAnimation_pUnitLayer
  else
    self\clearResourceAnimation()
  self.resourceLoad_pUnitLayer = resource
  return
do
  jm_fn_32 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitLayer, 'setLoad', 1, jm_fn_32, 'INT:')
UnitLayer.addLoad = (resource) =>
  self.resourceLoad_pUnitLayer = (((self.resourceLoad_pUnitLayer + (resource)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
do
  jm_fn_33 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(UnitLayer, 'addLoad', 1, jm_fn_33, 'INT:')
UnitLayer.handleCost = (ownerLayer) =>
  if self\getLoad() > 0
    self.CAPITAL_EVENT_pUnitLayer\setValue(self\getLoad())
    CapitalEventHandlerFactory.getInstance(ownerLayer\getGroupInterface()[1])\fireEvent(self.CAPITAL_EVENT_pUnitLayer)
    self\setLoad(0)
  return
do
  jm_fn_34 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(UnitLayer, 'handleCost', 1, jm_fn_34, 'ClassOrInterfaceType:PathFindingLayerInterface')
UnitLayer.createHudPaintable = =>
  rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance()
  rtsLayerHudPaintable\setBasicColorP(self.allBinaryGameLayerManagerP\getForegroundBasicColor())
  rtsLayerHudPaintable\setRtsLayer(self)
  return rtsLayerHudPaintable
java_overload(UnitLayer, 'createHudPaintable', 0, nil, '')
UnitLayer.getHudPaintable = =>
  rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance()
  return rtsLayerHudPaintable
java_overload(UnitLayer, 'getHudPaintable', 0, nil, '')
UnitLayer.getType = =>
  return 1
java_overload(UnitLayer, 'getType', 0, nil, '')
UnitLayer.getStaticType = ->
  return 1
UnitLayer.getUnitWaypointBehavior = =>
  return self\getWaypointBehavior()
java_overload(UnitLayer, 'getUnitWaypointBehavior', 0, nil, '')
UnitLayer.getTrackingEvent = =>
  return self.trackingEvent_pUnitLayer
java_overload(UnitLayer, 'getTrackingEvent', 0, nil, '')
UnitLayer.getCaptionAnimationHelper = =>
  return self.captionAnimationHelper_pUnitLayer
java_overload(UnitLayer, 'getCaptionAnimationHelper', 0, nil, '')
UnitLayer.isSelfUpgradeable = =>
  return false
java_overload(UnitLayer, 'isSelfUpgradeable', 0, nil, '')
UnitLayer.getMaxResourceLoad = =>
  return self.maxResourceLoad_pUnitLayer
java_overload(UnitLayer, 'getMaxResourceLoad', 0, nil, '')
UnitLayer.getPartialpositionlist = ->
  return UnitLayer.partialPositionList
UnitLayer.partialPositionList = BasicArrayListS.new(4)
UnitLayer.SENSOR_RANGE_MULTIPLIER = 6
UnitLayer.MOVE = 'Moving'
return UnitLayer

