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
CollidableUnitBehavior = {}
package.loaded['org.allbinary.game.layer.unit.CollidableUnitBehavior'] = CollidableUnitBehavior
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
SteeringVisitor = require('org.allbinary.game.layer.SteeringVisitor')
AdvancedRTSGameLayer = java_lazy('org.allbinary.game.layer.AdvancedRTSGameLayer')
CollidableCompositeLayer = java_lazy('org.allbinary.game.layer.CollidableCompositeLayer')
CollidableRTSBehavior = require('org.allbinary.game.layer.CollidableRTSBehavior')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
GameKeyEventFactory = java_lazy('org.allbinary.game.input.event.GameKeyEventFactory')
AllBinaryTiledLayer = java_lazy('org.allbinary.game.layer.AllBinaryTiledLayer')
TiledLayerUtil = java_lazy('org.allbinary.game.layer.TiledLayerUtil')
LayerPartialCellPositionsUtil = java_lazy('org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
AngleInfo = java_lazy('org.allbinary.math.AngleInfo')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
DropCellPositionHistory = java_lazy('org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
UnitLayer = java_lazy('org.allbinary.game.layer.unit.UnitLayer')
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
CollidableUnitBehavior.__index = CollidableUnitBehavior
CollidableUnitBehavior.className = 'CollidableUnitBehavior'
CollidableUnitBehavior.javaClassName = 'org.allbinary.game.layer.unit.CollidableUnitBehavior'
setmetatable(CollidableUnitBehavior, {__index: CollidableRTSBehavior})
SimpleSteeringVisitor = {}
SimpleSteeringVisitor.__index = SimpleSteeringVisitor
SimpleSteeringVisitor.className = 'SimpleSteeringVisitor'
SimpleSteeringVisitor.javaClassName = 'org.allbinary.game.layer.unit.CollidableUnitBehavior$SimpleSteeringVisitor'
setmetatable(SimpleSteeringVisitor, {__index: SteeringVisitor})
CollidableUnitBehavior.SimpleSteeringVisitor = SimpleSteeringVisitor
SimpleSteeringVisitor._jinit = (self) ->
  java_super_init(SteeringVisitor, self)
  return self
SimpleSteeringVisitor.new = ->
  return SimpleSteeringVisitor._jinit(setmetatable({}, SimpleSteeringVisitor))
SimpleSteeringVisitor.newEnclosed = (outer) ->
  return SimpleSteeringVisitor._jinit(setmetatable({__javaOuter: outer}, SimpleSteeringVisitor))
SimpleSteeringVisitor.visit = (anyType) =>
  logUtil = LogUtil.getInstance()
  jm_fn_4 = ->
    ownerLayer = anyType
    if self\getList()\size() > 0
      allbinaryLayer = self\getList()\get(0)
      clear = self.__javaOuter\steer(ownerLayer, allbinaryLayer)
      if clear
        self\getList()\clear()
        do
          return '__jreturn', NullUtil.getInstance().NULL_OBJECT
      do
        return '__jreturn', BooleanFactory.getInstance().TRUE
    do
      return '__jreturn', NullUtil.getInstance().NULL_OBJECT
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    logUtil\put(commonStrings.EXCEPTION, self, 'visit', e)
    return NullUtil.getInstance().NULL_OBJECT
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(SimpleSteeringVisitor, 'visit', 1)
CollidableUnitBehavior._init_fields = =>
  self.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance()
  self.simpleSteeringVisitor = SimpleSteeringVisitor.newEnclosed(self)
  return
CollidableUnitBehavior._jinit = (self, collidable) ->
  java_super_init(CollidableRTSBehavior, self, collidable)
  CollidableUnitBehavior._init_fields(self)
  return self
CollidableUnitBehavior.new = (...) ->
  self = setmetatable({}, CollidableUnitBehavior)
  CollidableUnitBehavior._jinit(self, ...)
  return self
CollidableUnitBehavior.collideNone = (ownerLayer, collidableInterfaceCompositeInterface) =>
  self\chase(ownerLayer, collidableInterfaceCompositeInterface)
  rtsLayer = collidableInterfaceCompositeInterface
  if rawequal(rtsLayer\getType(), UnitLayer.getStaticType())
    self\collideUnit(ownerLayer, rtsLayer)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableCompositeLayer'))
  java_overload(CollidableUnitBehavior, 'collideNone', 2, jm_fn_5)
CollidableUnitBehavior.steer = (ownerLayer, collidableInterfaceCompositeInterface) =>
  ownerUnitLayer = ownerLayer
  unitLayer = collidableInterfaceCompositeInterface
  angleInfo2 = unitLayer\getRotationAnimationInterface()\getAngleInfoP()
  angleInfo = ownerUnitLayer\getRotationAnimationInterface()\getAngleInfoP()
  angle = angleInfo\getAngle() - angleInfo2\getAngle()
  if angle < 90 or angle > 270
    return true
  elseif angle >= 90 or angle <= 270
    ownerUnitLayer\getGameKeyEventList()\add(GameKeyEventFactory.getInstance()\getInstanceForKey(ownerUnitLayer, Canvas.RIGHT))
    return false
  error(require('java.lang.Exception').new('Error'), 0)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableCompositeLayer'))
  java_overload(CollidableUnitBehavior, 'steer', 2, jm_fn_6)
CollidableUnitBehavior.chase = (ownerLayer, collidableInterfaceCompositeInterface) =>
  rtsLayer = collidableInterfaceCompositeInterface
  if rawequal(rtsLayer\getType(), UnitLayer.getStaticType())
    if not (self.simpleSteeringVisitor\getList()\contains(collidableInterfaceCompositeInterface))
      self.simpleSteeringVisitor\getList()\add(collidableInterfaceCompositeInterface)
    ownerUnitLayer = ownerLayer
    list = ownerUnitLayer\getUnitWaypointBehavior()\getSteeringVisitorList()
    if not (list\contains(self.simpleSteeringVisitor))
      list\add(self.simpleSteeringVisitor)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableCompositeLayer'))
  java_overload(CollidableUnitBehavior, 'chase', 2, jm_fn_7)
CollidableUnitBehavior.collideUnit = (ownerLayer, unitLayer) =>
  ownerUnitLayer = ownerLayer
  partialPositionList = UnitLayer.getPartialpositionlist()
  geographicMapCompositeInterface = ownerUnitLayer.allBinaryGameLayerManagerP
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  basicGeographicMap = geographicMapInterface
  dropCellPositionHistory = DropCellPositionHistory.getInstance()
  tiledLayerUtil = TiledLayerUtil.getInstance()
  tiledLayer = basicGeographicMap\getAllBinaryTiledLayer()
  if ownerLayer\getXP() < unitLayer\getXP() and ownerLayer\getX2() > unitLayer\getXP()
    diff = ownerLayer\getWidth() + 1
    self.layerPartialCellPositionsUtil\getAllDXY(basicGeographicMap, ownerLayer, -diff, 0, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = unitLayer\getXP() - diff
      y = ownerLayer\getYP()
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, ownerLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, ownerLayer\getHeight())
      ownerLayer\setPosition(x, y, ownerLayer\getZP())
    self.layerPartialCellPositionsUtil\getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = unitLayer\getXP() + diff
      y = unitLayer\getYP()
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, unitLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, unitLayer\getHeight())
      unitLayer\setPosition(x, y, unitLayer\getZP())
  if ownerLayer\getYP() < unitLayer\getYP() and ownerLayer\getY2() > unitLayer\getYP()
    diff = ownerLayer\getHeight() + 1
    self.layerPartialCellPositionsUtil\getAllDXY(basicGeographicMap, ownerLayer, 0, -diff, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = ownerLayer\getXP()
      y = unitLayer\getYP() - diff
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, ownerLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, ownerLayer\getHeight())
      ownerLayer\setPosition(x, y, ownerLayer\getZP())
    self.layerPartialCellPositionsUtil\getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = unitLayer\getXP()
      y = unitLayer\getYP() + diff
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, unitLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, unitLayer\getHeight())
      unitLayer\setPosition(x, y, unitLayer\getZP())
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'UnitLayer'))
  java_overload(CollidableUnitBehavior, 'collideUnit', 2, jm_fn_8)
return CollidableUnitBehavior

