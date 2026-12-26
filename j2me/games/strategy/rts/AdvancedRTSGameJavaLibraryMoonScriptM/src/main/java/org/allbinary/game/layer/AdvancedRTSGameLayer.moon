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
-- package org.allbinary.game.layer
AdvancedRTSGameLayer = {}
package.loaded['org.allbinary.game.layer.AdvancedRTSGameLayer'] = AdvancedRTSGameLayer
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
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
NullIndexedAnimationFactory = java_lazy('org.allbinary.animation.NullIndexedAnimationFactory')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
ShakeAnimationListener = java_lazy('org.allbinary.animation.transition.shake.ShakeAnimationListener')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
GameTypeFactory = java_lazy('org.allbinary.game.GameTypeFactory')
DestroyedEvent = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEvent')
DestroyedEventHandler = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEventHandler')
DestroyedEventListenerInterface = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface')
Health = java_lazy('org.allbinary.game.health.Health')
Group = java_lazy('org.allbinary.game.identification.Group')
GroupFactory = java_lazy('org.allbinary.game.identification.GroupFactory')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
NullRTSFormInputFactory = java_lazy('org.allbinary.game.input.form.NullRTSFormInputFactory')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
BuildingEventHandler = java_lazy('org.allbinary.game.layer.building.event.BuildingEventHandler')
Waypoint2LogHelper = java_lazy('org.allbinary.game.layer.waypoint.Waypoint2LogHelper')
Waypoint2SelectedLogHelper = java_lazy('org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper')
WaypointBase = java_lazy('org.allbinary.game.layer.waypoint.WaypointBase')
WaypointLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointLogHelper')
WaypointRunnableLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper')
WaypointRunnableSelectedLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper')
WaypointSelectedLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
NullTickable = java_lazy('org.allbinary.game.tick.NullTickable')
TickableInterface = java_lazy('org.allbinary.game.tick.TickableInterface')
TileLayerPositionIntoViewPosition = java_lazy('org.allbinary.game.view.TileLayerPositionIntoViewPosition')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
FrameUtil = java_lazy('org.allbinary.math.FrameUtil')
AllBinaryVibrationME = java_lazy('org.allbinary.media.AllBinaryVibrationME')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
GeographicMapDirectionUtil = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
RTSLayer = require('org.allbinary.game.layer.RTSLayer')
AdvancedRTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface')
AdvancedRTSProperties = java_lazy('org.allbinary.game.layer.AdvancedRTSProperties')
NullPathFindingLayer = java_lazy('org.allbinary.game.layer.NullPathFindingLayer')
PathFindingLayerInterface = java_lazy('org.allbinary.game.layer.PathFindingLayerInterface')
RTSLayerUtil = java_lazy('org.allbinary.game.layer.RTSLayerUtil')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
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
AdvancedRTSGameLayer.__index = AdvancedRTSGameLayer
AdvancedRTSGameLayer.className = 'AdvancedRTSGameLayer'
AdvancedRTSGameLayer.javaClassName = 'org.allbinary.game.layer.AdvancedRTSGameLayer'
setmetatable(AdvancedRTSGameLayer, {__index: RTSLayer})
AdvancedRTSGameLayer.java_implements = ' DestroyedEventListenerInterface '
AdvancedRTSGameLayer.java_interfaces = ->
  return {DestroyedEventListenerInterface}
AdvancedRTSGameLayer._init_fields = =>
  if self.shakeListener == nil
    self.shakeListener = nil
  if self.vibration == nil
    self.vibration = nil
  if self.duration == nil
    self.duration = 0
  self.parentLayer_pAdvancedRTSGameLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
  self.waypointBehaviorBase = NullTickable.getInstance()
  return
AdvancedRTSGameLayer.createSimulated = ->
  nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
  nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
  return AdvancedRTSGameLayer.new(RemoteInfo.REMOTE_INFO, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, TileLayerPositionIntoViewPosition.new())
AdvancedRTSGameLayer._jinit = (self, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) ->
  java_super_init(RTSLayer, self, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
  AdvancedRTSGameLayer._init_fields(self)
  self\setVisible(false)
  self\setWaypointBehavior(WaypointBehaviorBase.new())
  self.shakeListener = advancedRTSProperties.shakeListener
  self.vibration = advancedRTSProperties.vibration
  self.duration = advancedRTSProperties.duration
  self\setParentLayer(parentLayer)
  return self
AdvancedRTSGameLayer.new = (...) ->
  self = setmetatable({}, AdvancedRTSGameLayer)
  AdvancedRTSGameLayer._jinit(self, ...)
  return self
AdvancedRTSGameLayer.updateWaypointBehavior = (geographicMapInterface) =>
  java_super(RTSLayer, 'updateWaypointBehavior', 1)(self, geographicMapInterface)
  self\getWaypointBehavior()\getWaypoint()\setAllBinaryGameLayerManager(self.allBinaryGameLayerManagerP)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap'))
  java_overload(AdvancedRTSGameLayer, 'updateWaypointBehavior', 1, jm_fn_3, 'ClassOrInterfaceType:BasicGeographicMap')
AdvancedRTSGameLayer.initVisibility = (rtsPlayerLayerInterface) =>
  advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
  if advancedRTSPlayerLayerInterface\isLocalPlayer() or rawequal(advancedRTSPlayerLayerInterface\getGameType(), GameTypeFactory.getInstance().BOT)
    self\setVisible(true)
  else
    self\setVisible(false)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(AdvancedRTSGameLayer, 'initVisibility', 1, jm_fn_4, 'ClassOrInterfaceType:RTSPlayerLayerInterface')
AdvancedRTSGameLayer.construct = (rtsPlayerLayerInterface) =>
  java_super(RTSLayer, 'construct', 1)(self, rtsPlayerLayerInterface)
  self\initVisibility(rtsPlayerLayerInterface)
  BuildingEventHandler.getInstance()\addListenerInterface(self\getWaypointBehavior()\getWaypoint())
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(AdvancedRTSGameLayer, 'construct', 1, jm_fn_5, 'ClassOrInterfaceType:RTSPlayerLayerInterface')
AdvancedRTSGameLayer.setDestroyed = (destroyed) =>
  java_super(RTSLayer, 'setDestroyed', 1)(self, destroyed)
  if self\isDestroyed()
    BuildingEventHandler.getInstance()\removeListener(self\getWaypointBehavior()\getWaypoint())
    BuildingEventHandler.getInstance()\removeListener(self)
    DestroyedEventHandler.getInstance()\addListener(self)
    RTSLayerUtil.getInstance()\destroyAndClear(self\getWaypointBehavior()\getOwnedWaypointList())
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AdvancedRTSGameLayer, 'setDestroyed', 1, jm_fn_6, 'BOOLEAN:')
AdvancedRTSGameLayer.getParentLayer = =>
  return self.parentLayer_pAdvancedRTSGameLayer
java_overload(AdvancedRTSGameLayer, 'getParentLayer', 0, nil, '')
AdvancedRTSGameLayer.setParentLayer = (parentLayer) =>
  self.parentLayer_pAdvancedRTSGameLayer = parentLayer
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(AdvancedRTSGameLayer, 'setParentLayer', 1, jm_fn_7, 'ClassOrInterfaceType:PathFindingLayerInterface')
AdvancedRTSGameLayer.getWaypointBehavior = =>
  return self.waypointBehaviorBase
java_overload(AdvancedRTSGameLayer, 'getWaypointBehavior', 0, nil, '')
AdvancedRTSGameLayer.setWaypointBehavior = (unitWaypointHelper) =>
  self.waypointBehaviorBase = unitWaypointHelper
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WaypointBehaviorBase'))
  java_overload(AdvancedRTSGameLayer, 'setWaypointBehavior', 1, jm_fn_8, 'ClassOrInterfaceType:WaypointBehaviorBase')
AdvancedRTSGameLayer.getWaypointLogHelper = =>
  return self.waypointLogHelperP
java_overload(AdvancedRTSGameLayer, 'getWaypointLogHelper', 0, nil, '')
AdvancedRTSGameLayer.getWaypoint2LogHelper = =>
  return self.waypoint2LogHelperP
java_overload(AdvancedRTSGameLayer, 'getWaypoint2LogHelper', 0, nil, '')
AdvancedRTSGameLayer.getWaypointRunnableLogHelper = =>
  return self.waypointRunnableLogHelperP
java_overload(AdvancedRTSGameLayer, 'getWaypointRunnableLogHelper', 0, nil, '')
AdvancedRTSGameLayer.shouldAddWaypointFromBuilding = =>
  if not rawequal(self.parentLayer_pAdvancedRTSGameLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    parentAdvancedRTSGameLayer = self.parentLayer_pAdvancedRTSGameLayer
    if not rawequal(parentAdvancedRTSGameLayer\getType(), 1)
      return true
  return false
java_overload(AdvancedRTSGameLayer, 'shouldAddWaypointFromBuilding', 0, nil, '')
AdvancedRTSGameLayer.isWaypointListEmptyOrOnlyTargets = =>
  if not rawequal(self\getType(), 1)
    return true
  return false
java_overload(AdvancedRTSGameLayer, 'isWaypointListEmptyOrOnlyTargets', 0, nil, '')
AdvancedRTSGameLayer.buildingChase = (allbinaryLayer, cellPosition) =>
  geographicMapCellPosition = self\getCurrentGeographicMapCellPosition()
  buildingDirection = GeographicMapDirectionUtil.getInstance()\getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition)
  angleInfo = self\getRotationAnimationInterface()\getAngleInfoP()
  angle = FrameUtil.getInstance()\adjustAngleToFrameAngle(angleInfo\getAngle() + 90)
  gameKeyEventFactory = GameKeyEventFactory.getInstance()
  if rawequal(buildingDirection, DirectionFactory.getInstance().UP)
    self.rtsLayer2LogHelper\buildingAbove(self)
    if angle > 180 and angle < 360
      self.rtsLayer2LogHelper\buildingChaseLeft(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.LEFT))
      if angle <= 190
        return true
    else
      self.rtsLayer2LogHelper\buildingChaseRight(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.RIGHT))
      if angle >= 170
        return true
  elseif rawequal(buildingDirection, DirectionFactory.getInstance().DOWN)
    self.rtsLayer2LogHelper\buildingDown(self)
    if angle > 180 and angle < 360
      self.rtsLayer2LogHelper\buildingChaseLeft(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.RIGHT))
      if angle > 315
        return true
    else
      self.rtsLayer2LogHelper\buildingChaseRight(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.LEFT))
      if angle < 45
        return true
  elseif rawequal(buildingDirection, DirectionFactory.getInstance().LEFT)
    self.rtsLayer2LogHelper\buildingLeft()
    if angle > 90 and angle < 270
      self.rtsLayer2LogHelper\buildingChaseDown(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.LEFT))
      if angle < 135
        return true
    else
      self.rtsLayer2LogHelper\buildingChaseUp(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.RIGHT))
      if angle > 45
        return true
  elseif rawequal(buildingDirection, DirectionFactory.getInstance().RIGHT)
    self.rtsLayer2LogHelper\buildingRight()
    if angle > 90 and angle < 270
      self.rtsLayer2LogHelper\buildingChaseDown(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.RIGHT))
      if angle > 225
        return true
    else
      self.rtsLayer2LogHelper\buildingChaseUp(self, angle)
      self\getGameKeyEventList()\add(gameKeyEventFactory\getInstanceForKey(self, Canvas.LEFT))
      if angle < 315 and angle > 180
        return true
  else
    return true
  return false
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(AdvancedRTSGameLayer, 'buildingChase', 2, jm_fn_9, 'ClassOrInterfaceType:AllBinaryLayer,ClassOrInterfaceType:GeographicMapCellPosition')
AdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList = =>
  geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.geographicMapCellPositionAreaBase\update(geographicMapInterface)
  return self.geographicMapCellPositionAreaBase\getSurroundingGeographicMapCellPositionList()
java_overload(AdvancedRTSGameLayer, 'getSurroundingGeographicMapCellPositionList', 0, nil, '')
AdvancedRTSGameLayer.setSelected = (selected) =>
  java_super(RTSLayer, 'setSelected', 1)(self, selected)
  if self.debug_f
    if selected
      self.waypointLogHelperP = WaypointSelectedLogHelper.getInstance()
      self.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance()
      self.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance()
    else
      self.waypointLogHelperP = WaypointLogHelper.getInstance()
      self.waypoint2LogHelperP = Waypoint2LogHelper.getInstance()
      self.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance()
  return
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(AdvancedRTSGameLayer, 'setSelected', 1, jm_fn_10, 'BOOLEAN:')
AdvancedRTSGameLayer.onDestroyed = (destroyedEvent) =>
  jm_fn_11 = ->
    layerInterface = destroyedEvent\getLayerInterface()
    if rawequal(layerInterface, self)
      DestroyedEventHandler.getInstance()\removeListener(self)
      waypoint = self\getWaypointBehavior()\getWaypoint()
      waypoint\reset()
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onDestroyed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DestroyedEvent'))
  java_overload(AdvancedRTSGameLayer, 'onDestroyed', 1, jm_fn_12, 'ClassOrInterfaceType:DestroyedEvent')
return AdvancedRTSGameLayer

