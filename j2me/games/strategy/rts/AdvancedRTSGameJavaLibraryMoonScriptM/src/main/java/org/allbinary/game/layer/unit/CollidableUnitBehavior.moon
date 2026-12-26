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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, self, 'visit', e)
      return NullUtil.getInstance().NULL_OBJECT
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(SimpleSteeringVisitor, 'visit', 1, nil, 'ClassOrInterfaceType:Any')
CollidableUnitBehavior._init_fields = =>
  self.layerPartialCellPositionsUtil_pCollidableUnitBehavior = LayerPartialCellPositionsUtil.getInstance()
  self.simpleSteeringVisitor_pCollidableUnitBehavior = SimpleSteeringVisitor.newEnclosed(self)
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
  java_overload(CollidableUnitBehavior, 'collideNone', 2, jm_fn_5, 'ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer')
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
  java_overload(CollidableUnitBehavior, 'steer', 2, jm_fn_6, 'ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer')
CollidableUnitBehavior.chase = (ownerLayer, collidableInterfaceCompositeInterface) =>
  rtsLayer = collidableInterfaceCompositeInterface
  if rawequal(rtsLayer\getType(), UnitLayer.getStaticType())
    if not (self.simpleSteeringVisitor_pCollidableUnitBehavior\getList()\contains(collidableInterfaceCompositeInterface))
      self.simpleSteeringVisitor_pCollidableUnitBehavior\getList()\add(collidableInterfaceCompositeInterface)
    ownerUnitLayer = ownerLayer
    list = ownerUnitLayer\getUnitWaypointBehavior()\getSteeringVisitorList()
    if not (list\contains(self.simpleSteeringVisitor_pCollidableUnitBehavior))
      list\add(self.simpleSteeringVisitor_pCollidableUnitBehavior)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'CollidableCompositeLayer'))
  java_overload(CollidableUnitBehavior, 'chase', 2, jm_fn_7, 'ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:CollidableCompositeLayer')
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
    diff = (((ownerLayer\getWidth() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.layerPartialCellPositionsUtil_pCollidableUnitBehavior\getAllDXY(basicGeographicMap, ownerLayer, (((-(diff)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), 0, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = (((unitLayer\getXP() - diff) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      y = ownerLayer\getYP()
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, ownerLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, ownerLayer\getHeight())
      ownerLayer\setPosition(x, y, ownerLayer\getZP())
    self.layerPartialCellPositionsUtil_pCollidableUnitBehavior\getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = (((unitLayer\getXP() + diff) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      y = unitLayer\getYP()
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, unitLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, unitLayer\getHeight())
      unitLayer\setPosition(x, y, unitLayer\getZP())
  if ownerLayer\getYP() < unitLayer\getYP() and ownerLayer\getY2() > unitLayer\getYP()
    diff = (((ownerLayer\getHeight() + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.layerPartialCellPositionsUtil_pCollidableUnitBehavior\getAllDXY(basicGeographicMap, ownerLayer, 0, (((-(diff)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000), partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = ownerLayer\getXP()
      y = (((unitLayer\getYP() - diff) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, ownerLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, ownerLayer\getHeight())
      ownerLayer\setPosition(x, y, ownerLayer\getZP())
    self.layerPartialCellPositionsUtil_pCollidableUnitBehavior\getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList)
    if not (dropCellPositionHistory\anyCellPositionWithDrop(partialPositionList))
      x = unitLayer\getXP()
      y = (((unitLayer\getYP() + diff) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      x = tiledLayerUtil\keepOnMapX(tiledLayer, x, unitLayer\getWidth())
      y = tiledLayerUtil\keepOnMapY(tiledLayer, y, unitLayer\getHeight())
      unitLayer\setPosition(x, y, unitLayer\getZP())
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableCompositeLayer')) and (java_a2 == nil or java_is(java_a2, 'UnitLayer'))
  java_overload(CollidableUnitBehavior, 'collideUnit', 2, jm_fn_8, 'ClassOrInterfaceType:CollidableCompositeLayer,ClassOrInterfaceType:UnitLayer')
return CollidableUnitBehavior

