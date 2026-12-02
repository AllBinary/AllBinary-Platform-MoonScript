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
  self.parentLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER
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
  java_overload(AdvancedRTSGameLayer, 'updateWaypointBehavior', 1, jm_fn_3)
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
  java_overload(AdvancedRTSGameLayer, 'initVisibility', 1, jm_fn_4)
AdvancedRTSGameLayer.construct = (rtsPlayerLayerInterface) =>
  java_super(RTSLayer, 'construct', 1)(self, rtsPlayerLayerInterface)
  self\initVisibility(rtsPlayerLayerInterface)
  BuildingEventHandler.getInstance()\addListenerInterface(self\getWaypointBehavior()\getWaypoint())
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(AdvancedRTSGameLayer, 'construct', 1, jm_fn_5)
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
  java_overload(AdvancedRTSGameLayer, 'setDestroyed', 1, jm_fn_6)
AdvancedRTSGameLayer.getParentLayer = =>
  return self.parentLayer
java_overload(AdvancedRTSGameLayer, 'getParentLayer', 0)
AdvancedRTSGameLayer.setParentLayer = (parentLayer) =>
  self.parentLayer = parentLayer
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(AdvancedRTSGameLayer, 'setParentLayer', 1, jm_fn_7)
AdvancedRTSGameLayer.getWaypointBehavior = =>
  return self.waypointBehaviorBase
java_overload(AdvancedRTSGameLayer, 'getWaypointBehavior', 0)
AdvancedRTSGameLayer.setWaypointBehavior = (unitWaypointHelper) =>
  self.waypointBehaviorBase = unitWaypointHelper
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'WaypointBehaviorBase'))
  java_overload(AdvancedRTSGameLayer, 'setWaypointBehavior', 1, jm_fn_8)
AdvancedRTSGameLayer.getWaypointLogHelper = =>
  return self.waypointLogHelperP
java_overload(AdvancedRTSGameLayer, 'getWaypointLogHelper', 0)
AdvancedRTSGameLayer.getWaypoint2LogHelper = =>
  return self.waypoint2LogHelperP
java_overload(AdvancedRTSGameLayer, 'getWaypoint2LogHelper', 0)
AdvancedRTSGameLayer.getWaypointRunnableLogHelper = =>
  return self.waypointRunnableLogHelperP
java_overload(AdvancedRTSGameLayer, 'getWaypointRunnableLogHelper', 0)
AdvancedRTSGameLayer.shouldAddWaypointFromBuilding = =>
  if not rawequal(self.parentLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    parentAdvancedRTSGameLayer = self.parentLayer
    if not rawequal(parentAdvancedRTSGameLayer\getType(), 1)
      return true
  return false
java_overload(AdvancedRTSGameLayer, 'shouldAddWaypointFromBuilding', 0)
AdvancedRTSGameLayer.isWaypointListEmptyOrOnlyTargets = =>
  if not rawequal(self\getType(), 1)
    return true
  return false
java_overload(AdvancedRTSGameLayer, 'isWaypointListEmptyOrOnlyTargets', 0)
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
  java_overload(AdvancedRTSGameLayer, 'buildingChase', 2, jm_fn_9)
AdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList = =>
  geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  self.geographicMapCellPositionAreaBase\update(geographicMapInterface)
  return self.geographicMapCellPositionAreaBase\getSurroundingGeographicMapCellPositionList()
java_overload(AdvancedRTSGameLayer, 'getSurroundingGeographicMapCellPositionList', 0)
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
  java_overload(AdvancedRTSGameLayer, 'setSelected', 1, jm_fn_10)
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
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onDestroyed', e)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DestroyedEvent'))
  java_overload(AdvancedRTSGameLayer, 'onDestroyed', 1, jm_fn_12)
return AdvancedRTSGameLayer

