-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
RTSLayer = {}
package.loaded['org.allbinary.game.layer.RTSLayer'] = RTSLayer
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
RTSFormInput = java_lazy('org.allbinary.game.input.form.RTSFormInput')
MultiPlayerGameLayer = require('org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer')
Animation = java_lazy('org.allbinary.animation.Animation')
AnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.AnimationInterfaceFactoryInterface')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
NullAnimationFactory = java_lazy('org.allbinary.animation.NullAnimationFactory')
NullIndexedAnimationFactory = java_lazy('org.allbinary.animation.NullIndexedAnimationFactory')
ProceduralAnimationInterfaceFactoryInterface = java_lazy('org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface')
RotationAnimation = java_lazy('org.allbinary.animation.RotationAnimation')
CaptionAnimationHelperBase = java_lazy('org.allbinary.animation.caption.CaptionAnimationHelperBase')
DestroyedLayerProcessor = java_lazy('org.allbinary.game.combat.destroy.DestroyedLayerProcessor')
Health = java_lazy('org.allbinary.game.health.Health')
Group = java_lazy('org.allbinary.game.identification.Group')
GroupFactory = java_lazy('org.allbinary.game.identification.GroupFactory')
GameInputInterface = java_lazy('org.allbinary.game.input.GameInputInterface')
GameInputProcessor = java_lazy('org.allbinary.game.input.GameInputProcessor')
GameInputProcessorUtil = java_lazy('org.allbinary.game.input.GameInputProcessorUtil')
GameKeyEventSourceInterface = java_lazy('org.allbinary.game.input.GameKeyEventSourceInterface')
InputFactory = java_lazy('org.allbinary.game.input.InputFactory')
NullRTSFormInputFactory = java_lazy('org.allbinary.game.input.form.NullRTSFormInputFactory')
Waypoint2LogHelper = java_lazy('org.allbinary.game.layer.waypoint.Waypoint2LogHelper')
WaypointLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointLogHelper')
WaypointRunnableLogHelper = java_lazy('org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper')
TickableInterface = java_lazy('org.allbinary.game.tick.TickableInterface')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
TileLayerPositionIntoViewPosition = java_lazy('org.allbinary.game.view.TileLayerPositionIntoViewPosition')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
RectangleFactory = java_lazy('org.allbinary.graphics.RectangleFactory')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ViewPositionEventHandler = java_lazy('org.allbinary.view.event.ViewPositionEventHandler')
RemoteInfo = java_lazy('org.allbinary.game.multiplayer.layer.RemoteInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LayerDistanceUtil = java_lazy('org.allbinary.math.LayerDistanceUtil')
GeographicMapCellHistory = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellHistory')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
ViewPositionBase = java_lazy('org.allbinary.view.ViewPositionBase')
RTSInterface = require('org.allbinary.game.layer.RTSInterface')
PathFindingLayerInterface = require('org.allbinary.game.layer.PathFindingLayerInterface')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
GeographicMapCellPositionArea = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionArea')
GeographicMapCellPositionAreaBase = java_lazy('org.allbinary.game.layer.GeographicMapCellPositionAreaBase')
RTSLayer2LogHelper = java_lazy('org.allbinary.game.layer.RTSLayer2LogHelper')
RTSLayerUtil = java_lazy('org.allbinary.game.layer.RTSLayerUtil')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
SelectionHudPaintable = java_lazy('org.allbinary.game.layer.SelectionHudPaintable')
WaypointBehaviorBase = java_lazy('org.allbinary.game.layer.WaypointBehaviorBase')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
RTSLayer.__index = RTSLayer
RTSLayer.className = 'RTSLayer'
RTSLayer.javaClassName = 'org.allbinary.game.layer.RTSLayer'
setmetatable(RTSLayer, {__index: MultiPlayerGameLayer})
RTSLayer.java_implements = ' TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface '
RTSLayer.java_interfaces = ->
  return {TickableInterface, GameInputInterface, GameKeyEventSourceInterface, RTSInterface, PathFindingLayerInterface}
RTSLayer._init_fields = =>
  self.debug_f = true
  self.showMoreCaptionStates = self.debug_f
  self.inputProcessorArray = java_new_array(nil, InputFactory.getInstance().MAX)
  self.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance()
  self.waypointLogHelperP = WaypointLogHelper.getInstance()
  self.waypoint2LogHelperP = Waypoint2LogHelper.getInstance()
  self.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance()
  if self.rtsFormInput == nil
    self.rtsFormInput = nil
  if self.verticleBuildAnimationInterface == nil
    self.verticleBuildAnimationInterface = nil
  if self.rangeAnimation == nil
    self.rangeAnimation = nil
  if self.initRangeAnimation == nil
    self.initRangeAnimation = nil
  if self.sensorRangeAnimation == nil
    self.sensorRangeAnimation = nil
  if self.initSensorRangeAnimation == nil
    self.initSensorRangeAnimation = nil
  if self.baseAnimationInterface == nil
    self.baseAnimationInterface = nil
  self.buildFrameTimeHelper = TimeDelayHelper.new(50)
  if self.buildAnimationInterface == nil
    self.buildAnimationInterface = nil
  if self.animationInterface == nil
    self.animationInterface = nil
  if self.initAnimationInterface == nil
    self.initAnimationInterface = nil
  if self.indexedButShouldBeRotationAnimationInterface == nil
    self.indexedButShouldBeRotationAnimationInterface = nil
  if self.emptyAnimationInterface == nil
    self.emptyAnimationInterface = nil
  if self.destroyAnimationInterface == nil
    self.destroyAnimationInterface = nil
  self.fireTimeHelper = TimeDelayHelper.new(700)
  if self.rootName == nil
    self.rootName = nil
  self.hashtable = StdUtil.getInstance()\createHashtable()
  self.BUILD_VALUE = 63
  if self.geographicMapCellPositionAreaBase == nil
    self.geographicMapCellPositionAreaBase = nil
  self.healthInterface = Health.NULL_HEALTH
  self.level = 1
  self.maxLevel = 1
  self.hackVerticleBuild = self.BUILD_VALUE
  self.slightAngle = 0
  if self.percentCompleteP == nil
    self.percentCompleteP = 0
  self.destroyed = false
  self.selected = false
  self.rtsLayerUtil = RTSLayerUtil.getInstance()
  self.layerDistanceUtil = LayerDistanceUtil.getInstance()
  return
RTSLayer.createSimulatedInstance = (remoteInfo) ->
  nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance()
  nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance()
  return RTSLayer.new(RemoteInfo.REMOTE_INFO, GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, TileLayerPositionIntoViewPosition.new())
RTSLayer._jinit = (self, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition) ->
  java_super_init(MultiPlayerGameLayer, self, remoteInfo, groupInterface, name, rectangle, viewPosition)
  RTSLayer._init_fields(self)
  self\initInputProcessors()
  self.rootName = rootName
  self.healthInterface = healthInterface
  self.rtsFormInput = rtsFormInput
  self\setPosition(x, y, self.z)
  self.verticleBuildAnimationInterface = verticleBuildAnimationInterfaceFactoryInterface\getInstance(0)
  self.buildAnimationInterface = buildAnimationInterfaceFactoryInterface\getInstance(0)
  self.baseAnimationInterface = baseAnimationInterfaceFactoryInterface\getInstance(0)
  self.emptyAnimationInterface = emptyAnimationInterfaceFactoryInterface\getInstance(0)
  self.indexedButShouldBeRotationAnimationInterface = animationInterfaceFactoryInterface\getInstance(0)
  self.initAnimationInterface = self.indexedButShouldBeRotationAnimationInterface
  self.destroyAnimationInterface = proceduralAnimationInterfaceFactoryInterface\getInstanceAnimation(self.indexedButShouldBeRotationAnimationInterface)
  animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.rangeAnimation = animation
  self.initRangeAnimation = animation
  self.sensorRangeAnimation = animation
  self.initSensorRangeAnimation = animation
  self.animationInterface = self.initAnimationInterface
  self.geographicMapCellPositionAreaBase = GeographicMapCellPositionArea.new(self)
  return self
RTSLayer.new = (...) ->
  self = setmetatable({}, RTSLayer)
  RTSLayer._jinit(self, ...)
  return self
RTSLayer.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(MultiPlayerGameLayer, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  tiledLayer = geographicMapInterface\getAllBinaryTiledLayer()
  viewPosition2 = self\getViewPosition()
  viewPosition2\setTiledLayer(tiledLayer)
  self\updateWaypointBehavior(geographicMapInterface)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(RTSLayer, 'setAllBinaryGameLayerManager', 1, jm_fn_4)
RTSLayer.updateWaypointBehavior = (geographicMapInterface) =>
  self.geographicMapCellPositionAreaBase\update(geographicMapInterface)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicGeographicMap'))
  java_overload(RTSLayer, 'updateWaypointBehavior', 1, jm_fn_5)
RTSLayer.construct = (rtsPlayerLayerInterface) =>
  ViewPositionEventHandler.getInstance()\addListener(self)
  self.animationInterface = self.buildAnimationInterface
  self.hackVerticleBuild = 0
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RTSPlayerLayerInterface'))
  java_overload(RTSLayer, 'construct', 1, jm_fn_6)
RTSLayer.select = =>
  self.rangeAnimation = self.initRangeAnimation
  self.sensorRangeAnimation = self.initSensorRangeAnimation
  self\setSelected(true)
  return
java_overload(RTSLayer, 'select', 0)
RTSLayer.deselect = =>
  animation = NullAnimationFactory.getFactoryInstance()\getInstance(0)
  self.rangeAnimation = animation
  self.sensorRangeAnimation = animation
  self\setSelected(false)
  return
java_overload(RTSLayer, 'deselect', 0)
RTSLayer.setSelected = (selected) =>
  self.selected = selected
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(RTSLayer, 'setSelected', 1, jm_fn_7)
RTSLayer.isSelected = =>
  return self.selected
java_overload(RTSLayer, 'isSelected', 0)
RTSLayer.getPercentComplete = =>
  return self.percentCompleteP
java_overload(RTSLayer, 'getPercentComplete', 0)
RTSLayer.getScrollSelectionForm = =>
  return ScrollSelectionForm.getNullScrollSelectionForm()
java_overload(RTSLayer, 'getScrollSelectionForm', 0)
RTSLayer.initInputProcessors = =>
  GameInputProcessorUtil.init(self.inputProcessorArray)
  return
java_overload(RTSLayer, 'initInputProcessors', 0)
RTSLayer.processBuiltTick = (allBinaryLayerManager) =>
  self.animationInterface = self.indexedButShouldBeRotationAnimationInterface
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSLayer, 'processBuiltTick', 1, jm_fn_8)
RTSLayer.processTick = (allBinaryLayerManager) =>
  jm_fn_9 = ->
    if self\isCompleted()
      self\processBuiltTick(allBinaryLayerManager)
    else
      self\build()
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processTick', e)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSLayer, 'processTick', 1, jm_fn_10)
RTSLayer.processInput = (layerManager) =>
  return
do
  jm_fn_11 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(RTSLayer, 'processInput', 1, jm_fn_11)
RTSLayer.reload = =>
  return
java_overload(RTSLayer, 'reload', 0)
RTSLayer.onMovement = (trackingEvent) =>
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(RTSLayer, 'onMovement', 1, jm_fn_12)
RTSLayer.onMovementFound = (trackingEvent) =>
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(RTSLayer, 'onMovementFound', 1, jm_fn_13)
RTSLayer.paint = (graphics) =>
  java_super(MultiPlayerGameLayer, 'paintFirst', 1)(self, graphics)
  viewPosition = self\getViewPosition()
  viewX = viewPosition\getX()
  viewY = viewPosition\getY()
  self\getAnimationInterface()\paintXY(graphics, viewX, viewY)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(RTSLayer, 'paint', 1, jm_fn_14)
RTSLayer.damage = (damage, damageType) =>
  return
do
  jm_fn_15 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(RTSLayer, 'damage', 2, jm_fn_15)
RTSLayer.getSourceId = =>
  return RTSLayer.id
java_overload(RTSLayer, 'getSourceId', 0)
RTSLayer.downgrade = =>
  self.rtsLayerUtil\downgrade(self)
  return
java_overload(RTSLayer, 'downgrade', 0)
RTSLayer.upgrade = =>
  self.rtsLayerUtil\upgrade(self)
  return
java_overload(RTSLayer, 'upgrade', 0)
RTSLayer.isCompleted = =>
  if self.hackVerticleBuild < self.BUILD_VALUE
    return false
  else
    return true
  return
java_overload(RTSLayer, 'isCompleted', 0)
RTSLayer.build = =>
  if self.buildFrameTimeHelper\isTimeTNT()
    self.animationInterface = self.buildAnimationInterface
    self.verticleBuildAnimationInterface\nextFrame()
    self.hackVerticleBuild = self.hackVerticleBuild + 1
  self.percentCompleteP = java_idiv(100 * self.hackVerticleBuild, self.BUILD_VALUE)
  self\getHudPaintable()\updateInfo()
  return
java_overload(RTSLayer, 'build', 0)
RTSLayer.isSelfUpgradeable = =>
  return true
java_overload(RTSLayer, 'isSelfUpgradeable', 0)
RTSLayer.getCost = =>
  return self.rtsLayerUtil\getCost(self)
java_overload(RTSLayer, 'getCost', 0)
RTSLayer.getDowngradeCost = =>
  return self.rtsLayerUtil\getDowngradeCost(self)
java_overload(RTSLayer, 'getDowngradeCost', 0)
RTSLayer.getUpgradeCost = =>
  return self.rtsLayerUtil\getUpgradeCost(self)
java_overload(RTSLayer, 'getUpgradeCost', 0)
RTSLayer.isUpgradeable = =>
  if self\getLevel() < self\getMaxLevel()
    return true
  else
    return false
  return
java_overload(RTSLayer, 'isUpgradeable', 0)
RTSLayer.isDowngradeable = =>
  if self\getLevel() > 1
    return true
  else
    return false
  return
java_overload(RTSLayer, 'isDowngradeable', 0)
RTSLayer.getLevel = =>
  return self.level
java_overload(RTSLayer, 'getLevel', 0)
RTSLayer.setLevel = (level) =>
  self.level = level
  return
do
  jm_fn_16 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RTSLayer, 'setLevel', 1, jm_fn_16)
RTSLayer.getVerticleBuildAnimationInterface = =>
  return self.verticleBuildAnimationInterface
java_overload(RTSLayer, 'getVerticleBuildAnimationInterface', 0)
RTSLayer.getAnimationInterface = =>
  return self.animationInterface
java_overload(RTSLayer, 'getAnimationInterface', 0)
RTSLayer.setAnimationInterface = (animationInterface) =>
  self.animationInterface = animationInterface
  return
do
  jm_fn_17 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Animation'))
  java_overload(RTSLayer, 'setAnimationInterface', 1, jm_fn_17)
RTSLayer.setTarget = (targetGameLayer) =>
  anotherTargetDistance = self.layerDistanceUtil\getDistance(self, targetGameLayer)
  waypointBehaviorBase = self\getWaypointBehavior()
  waypointBehaviorBase\setTargetWithDistance(targetGameLayer, anotherTargetDistance)
  return
do
  jm_fn_18 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayer, 'setTarget', 1, jm_fn_18)
RTSLayer.createHudPaintable = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'createHudPaintable', 0)
RTSLayer.getHudPaintable = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getHudPaintable', 0)
RTSLayer.getMaxLevel = =>
  return self.maxLevel
java_overload(RTSLayer, 'getMaxLevel', 0)
RTSLayer.setMaxLevel = (maxLevel) =>
  self.maxLevel = maxLevel
  return
do
  jm_fn_19 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RTSLayer, 'setMaxLevel', 1, jm_fn_19)
RTSLayer.getHealthInterface = =>
  return self.healthInterface
java_overload(RTSLayer, 'getHealthInterface', 0)
RTSLayer.setHealthInterface = (healthInterface) =>
  self.healthInterface = healthInterface
  return
do
  jm_fn_20 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Health'))
  java_overload(RTSLayer, 'setHealthInterface', 1, jm_fn_20)
RTSLayer.getRTSFormInput = =>
  return self.rtsFormInput
java_overload(RTSLayer, 'getRTSFormInput', 0)
RTSLayer.isDestroyed = =>
  return self.destroyed
java_overload(RTSLayer, 'isDestroyed', 0)
RTSLayer.setDestroyed = (destroyed) =>
  self.destroyed = destroyed
  if self\isDestroyed()
    DestroyedLayerProcessor.getInstance()\add(self)
    ViewPositionEventHandler.getInstance()\removeListener(self)
  return
do
  jm_fn_21 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(RTSLayer, 'setDestroyed', 1, jm_fn_21)
RTSLayer.getEndGeographicMapCellPositionList = =>
  return self.geographicMapCellPositionAreaBase\getOccupyingGeographicMapCellPositionList()
java_overload(RTSLayer, 'getEndGeographicMapCellPositionList', 0)
RTSLayer.getGeographicMapCellPositionArea = =>
  return self.geographicMapCellPositionAreaBase
java_overload(RTSLayer, 'getGeographicMapCellPositionArea', 0)
RTSLayer.shouldHandleStartSameAsEnd = =>
  return true
java_overload(RTSLayer, 'shouldHandleStartSameAsEnd', 0)
RTSLayer.handleCost = (ownerLayer) =>
  return
do
  jm_fn_22 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PathFindingLayerInterface'))
  java_overload(RTSLayer, 'handleCost', 1, jm_fn_22)
RTSLayer.getWaypointBehavior = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getWaypointBehavior', 0)
RTSLayer.getParentLayer = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getParentLayer', 0)
RTSLayer.getRTSLayer2LogHelper = =>
  return self.rtsLayer2LogHelper
java_overload(RTSLayer, 'getRTSLayer2LogHelper', 0)
RTSLayer.getWaypointLogHelper = =>
  return self.waypointLogHelperP
java_overload(RTSLayer, 'getWaypointLogHelper', 0)
RTSLayer.getWaypoint2LogHelper = =>
  return self.waypoint2LogHelperP
java_overload(RTSLayer, 'getWaypoint2LogHelper', 0)
RTSLayer.getWaypointRunnableLogHelper = =>
  return self.waypointRunnableLogHelperP
java_overload(RTSLayer, 'getWaypointRunnableLogHelper', 0)
RTSLayer.shouldAddWaypointFromBuilding = =>
  return false
java_overload(RTSLayer, 'shouldAddWaypointFromBuilding', 0)
RTSLayer.getCaptionAnimationHelper = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getCaptionAnimationHelper', 0)
RTSLayer.isShowMoreCaptionStates = =>
  return self.showMoreCaptionStates
java_overload(RTSLayer, 'isShowMoreCaptionStates', 0)
RTSLayer.init = (geographicMapCellHistory, geographicMapCellPositionBasicArrayList) =>
  return
do
  jm_fn_23 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellHistory')) and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(RTSLayer, 'init', 2, jm_fn_23)
RTSLayer.getCurrentGeographicMapCellPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getCurrentGeographicMapCellPosition', 0)
RTSLayer.getTopLeftGeographicMapCellPosition = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getTopLeftGeographicMapCellPosition', 0)
RTSLayer.getMoveOutOfBuildAreaPath = (geographicMapCellPosition) =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(RTSLayer, 'getMoveOutOfBuildAreaPath', 1, jm_fn_24)
RTSLayer.setClosestGeographicMapCellHistory = (pathsList) =>
  return
do
  jm_fn_25 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(RTSLayer, 'setClosestGeographicMapCellHistory', 1, jm_fn_25)
RTSLayer.teleportTo = (geographicMapCellPosition) =>
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GeographicMapCellPosition'))
  java_overload(RTSLayer, 'teleportTo', 1, jm_fn_26)
RTSLayer.setLoad = (resource) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RTSLayer, 'setLoad', 1, jm_fn_27)
RTSLayer.getSurroundingGeographicMapCellPositionList = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getSurroundingGeographicMapCellPositionList', 0)
RTSLayer.trackTo = (reason) =>
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(RTSLayer, 'trackTo', 1, jm_fn_28)
RTSLayer.trackToDXY = (dx, dy) =>
  return
do
  jm_fn_29 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(RTSLayer, 'trackToDXY', 2, jm_fn_29)
RTSLayer.isWaypointListEmptyOrOnlyTargets = =>
  return false
java_overload(RTSLayer, 'isWaypointListEmptyOrOnlyTargets', 0)
RTSLayer.getTrackingEvent = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
java_overload(RTSLayer, 'getTrackingEvent', 0)
RTSLayer.buildingChase = (allbinaryLayer, cellPosition) =>
  return false
do
  jm_fn_30 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayer')) and (java_a2 == nil or java_is(java_a2, 'GeographicMapCellPosition'))
  java_overload(RTSLayer, 'buildingChase', 2, jm_fn_30)
RTSLayer.allStop = =>
  return
java_overload(RTSLayer, 'allStop', 0)
RTSLayer.getMinStaticType = ->
  return 1
RTSLayer.getMaxStaticType = ->
  return 4
RTSLayer.isRTSLayer = (layerInterface) ->
  if layerInterface\getType() >= RTSLayer.getMinStaticType() and layerInterface\getType() <= RTSLayer.getMaxStaticType()
    return true
  return false
RTSLayer.implmentsTickableInterface = =>
  return true
java_overload(RTSLayer, 'implmentsTickableInterface', 0)
RTSLayer.implmentsGameInputInterface = =>
  return true
java_overload(RTSLayer, 'implmentsGameInputInterface', 0)
RTSLayer.getRootName = =>
  return self.rootName
java_overload(RTSLayer, 'getRootName', 0)
RTSLayer.getRotationAnimationInterface = =>
  return self.indexedButShouldBeRotationAnimationInterface
java_overload(RTSLayer, 'getRotationAnimationInterface', 0)
RTSLayer.setFrame = (index) =>
  self\getRotationAnimationInterface()\setFrame(index)
  return
do
  jm_fn_31 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(RTSLayer, 'setFrame', 1, jm_fn_31)
RTSLayer.setRotationAnimationInterface = (rotationAnimationInterface) =>
  self.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'RotationAnimation'))
  java_overload(RTSLayer, 'setRotationAnimationInterface', 1, jm_fn_32)
RTSLayer.id = 0
RTSLayer.MAIN_INDEX = 0
RTSLayer.SECONDARY_INDEX = 1
return RTSLayer

