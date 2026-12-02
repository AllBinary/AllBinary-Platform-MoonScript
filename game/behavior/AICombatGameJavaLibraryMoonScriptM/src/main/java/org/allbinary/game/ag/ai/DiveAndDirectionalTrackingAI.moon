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
-- package org.allbinary.game.ag.ai
DiveAndDirectionalTrackingAI = {}
package.loaded['org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI'] = DiveAndDirectionalTrackingAI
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
ArtificialIntelligenceInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceInterface')
Direction = java_lazy('org.allbinary.direction.Direction')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
DirectionalCompositeInterface = java_lazy('org.allbinary.direction.DirectionalCompositeInterface')
DirectionalInterface = java_lazy('org.allbinary.direction.DirectionalInterface')
BasicAI = require('org.allbinary.game.ai.BasicAI')
DestroyedEvent = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEvent')
DestroyedEventHandler = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEventHandler')
DestroyedEventListenerInterface = java_lazy('org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface')
Group = java_lazy('org.allbinary.game.identification.Group')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
BasicVelocityProperties = java_lazy('org.allbinary.game.physics.velocity.BasicVelocityProperties')
VelocityInterfaceCompositeInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface')
TrackingEvent = java_lazy('org.allbinary.game.tracking.TrackingEvent')
TrackingEventHandler = java_lazy('org.allbinary.game.tracking.TrackingEventHandler')
TrackingEventListenerInterface = java_lazy('org.allbinary.game.tracking.TrackingEventListenerInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
Visitor = java_lazy('org.allbinary.logic.util.visitor.Visitor')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
DiveAndDirectionalTrackingAI.__index = DiveAndDirectionalTrackingAI
DiveAndDirectionalTrackingAI.className = 'DiveAndDirectionalTrackingAI'
DiveAndDirectionalTrackingAI.javaClassName = 'org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI'
setmetatable(DiveAndDirectionalTrackingAI, {__index: BasicAI})
DiveAndDirectionalTrackingAI.java_implements = ' TrackingEventListenerInterface DestroyedEventListenerInterface '
DiveAndDirectionalTrackingAI.java_interfaces = ->
  return {TrackingEventListenerInterface, DestroyedEventListenerInterface}
DiveAndDirectionalTrackingAI._init_fields = =>
  self.mathUtil = MathUtil.getInstance()
  self.directionFactory = DirectionFactory.getInstance()
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.timeDelayHelper = TimeDelayHelper.new(500)
  self.list = BasicArrayListD.new()
  if self.directionalInterface == nil
    self.directionalInterface = nil
  if self.velocityInterface == nil
    self.velocityInterface = nil
  self.directionToKeyMap = {jt: 'I', Canvas.LEFT, Canvas.DOWN, Canvas.UP, Canvas.RIGHT}
  if self.initialDropped == nil
    self.initialDropped = false
  if self.diveP == nil
    self.diveP = false
  self.directionOfTarget = Direction.getInstance(0)
  self.MIN_DISTANCE = 40
  self.lastTrackingLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER
  if self.artificialIntelligenceInterface == nil
    self.artificialIntelligenceInterface = nil
  if self.aiVistor == nil
    self.aiVistor = nil
  self.lastDirection = DirectionFactory.getInstance().NO_DIRECTION
  return
DiveAndDirectionalTrackingAI._jinit = (self, ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitor) ->
  java_super_init(BasicAI, self, ownerLayerInterface, gameInput)
  DiveAndDirectionalTrackingAI._init_fields(self)
  self.aiVistor = visitor
  self.artificialIntelligenceInterface = artificialIntelligenceInterface
  directionalCompositeInterface = self\getOwnerLayerInterface()
  self.directionalInterface = directionalCompositeInterface\getDirectionalInterface()
  velocityInterfaceCompositeInterface = self\getOwnerLayerInterface()
  self.velocityInterface = velocityInterfaceCompositeInterface\getVelocityProperties()
  DestroyedEventHandler.getInstance()\addListenerInterface(self)
  self\init()
  return self
DiveAndDirectionalTrackingAI.new = (...) ->
  self = setmetatable({}, DiveAndDirectionalTrackingAI)
  DiveAndDirectionalTrackingAI._jinit(self, ...)
  return self
DiveAndDirectionalTrackingAI.processAI = (allBinaryLayerManager) =>
  if self\isBeyondTarget()
    self\init()
    self.velocityInterface\zero()
  if not (self.diveP)
    self\target(allBinaryLayerManager)
  else
    self\dive()
    self\attack()
  self.list\clear()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(DiveAndDirectionalTrackingAI, 'processAI', 1, jm_fn_3)
DiveAndDirectionalTrackingAI.init = =>
  self.diveP = false
  self.directionOfTarget = DirectionFactory.getInstance().NOT_BORDERED_WITH
  TrackingEventHandler.getInstance()\addListenerInterface(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'init', 0)
DiveAndDirectionalTrackingAI.target = (allBinaryLayerManager) =>
  if rawequal(self.list\size(), 0)
    return
  lastTrackingEvent = self.list\removeAt(0)
  self.lastTrackingLayerInterface = lastTrackingEvent\getLayerInterface()
  layerInterface = self.lastTrackingLayerInterface
  ownerLayerInterface = self\getOwnerLayerInterface()
  groupArray = layerInterface\getGroupInterface()
  ownerGroupArray = ownerLayerInterface\getGroupInterface()
  if rawequal(groupArray, ownerGroupArray)
    return
  x = self.lastTrackingLayerInterface\getXP()
  y = self.lastTrackingLayerInterface\getYP()
  yDistance = ownerLayerInterface\getYP() - y - ownerLayerInterface\getHeight()
  xDistance = ownerLayerInterface\getXP() - x - ownerLayerInterface\getWidth()
  directionFactory = DirectionFactory.getInstance()
  if self.mathUtil\abs(yDistance) > self.mathUtil\abs(xDistance)
    if yDistance > self.MIN_DISTANCE
      self.directionOfTarget = directionFactory.UP
    elseif yDistance < (-self.MIN_DISTANCE)
      self.directionOfTarget = directionFactory.DOWN
  else
    if xDistance > self.MIN_DISTANCE
      self.directionOfTarget = directionFactory.LEFT
    elseif xDistance < (-self.MIN_DISTANCE)
      self.directionOfTarget = directionFactory.RIGHT
  if (not (self.initialDropped)) and (not rawequal(self.directionOfTarget, directionFactory.NOT_BORDERED_WITH))
    self\drop()
  if self.initialDropped
    if rawequal(self.directionOfTarget, directionFactory.UP) or rawequal(self.directionOfTarget, directionFactory.DOWN)
      self\verticalTargeting(x)
    elseif rawequal(self.directionOfTarget, directionFactory.LEFT) or rawequal(self.directionOfTarget, directionFactory.RIGHT)
      self\horizontalTargeting(y)
    else
      self.artificialIntelligenceInterface\processAI(allBinaryLayerManager)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(DiveAndDirectionalTrackingAI, 'target', 1, jm_fn_4)
DiveAndDirectionalTrackingAI.verticalTargeting = (x) =>
  ownerLayerInterface = self\getOwnerLayerInterface()
  if ownerLayerInterface\getXP() < x
    self\moveRight()
  if ownerLayerInterface\getXP() > x
    self\moveLeft()
  if ownerLayerInterface\getXP() > x - 3 and ownerLayerInterface\getXP() < x + 3
    self\setDive()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DiveAndDirectionalTrackingAI, 'verticalTargeting', 1, jm_fn_5)
DiveAndDirectionalTrackingAI.horizontalTargeting = (y) =>
  ownerLayerInterface = self\getOwnerLayerInterface()
  if ownerLayerInterface\getYP() < y
    self\moveDown()
  if ownerLayerInterface\getYP() > y
    self\moveUp()
  if ownerLayerInterface\getYP() > y - 3 and ownerLayerInterface\getYP() < y + 3
    self\setDive()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DiveAndDirectionalTrackingAI, 'horizontalTargeting', 1, jm_fn_6)
DiveAndDirectionalTrackingAI.setDive = =>
  self.diveP = true
  self.velocityInterface\zero()
  TrackingEventHandler.getInstance()\removeListener(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'setDive', 0)
DiveAndDirectionalTrackingAI.moveRight = =>
  self\setLastDirection(self.directionFactory.RIGHT)
  self.directionalInterface\setFrameByDirection(self.lastDirection)
  self.aiVistor\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveRight', 0)
DiveAndDirectionalTrackingAI.moveLeft = =>
  self\setLastDirection(self.directionFactory.LEFT)
  self.directionalInterface\setFrameByDirection(self.lastDirection)
  self.aiVistor\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveLeft', 0)
DiveAndDirectionalTrackingAI.moveDown = =>
  self\setLastDirection(self.directionFactory.DOWN)
  self.directionalInterface\setFrameByDirection(self.lastDirection)
  self.aiVistor\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveDown', 0)
DiveAndDirectionalTrackingAI.moveUp = =>
  self\setLastDirection(self.directionFactory.UP)
  self.directionalInterface\setFrameByDirection(self.lastDirection)
  self.aiVistor\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveUp', 0)
DiveAndDirectionalTrackingAI.dive = =>
  self.directionalInterface\setFrameByDirection(self.directionOfTarget)
  self.aiVistor\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'dive', 0)
DiveAndDirectionalTrackingAI.attack = =>
  java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.KEY_NUM1)
  return
java_overload(DiveAndDirectionalTrackingAI, 'attack', 0)
DiveAndDirectionalTrackingAI.drop = =>
  if self.timeDelayHelper\isTime(self.gameTickTimeDelayHelper.startTime)
    self.initialDropped = true
    self.aiVistor\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'drop', 0)
DiveAndDirectionalTrackingAI.isBeyondTarget = =>
  if rawequal(self.directionOfTarget, self.directionFactory.DOWN)
    if self\getOwnerLayerInterface()\getYP() > self.lastTrackingLayerInterface\getYP() + self.MIN_DISTANCE
      return true
    else
      return false
  elseif rawequal(self.directionOfTarget, self.directionFactory.UP)
    if self\getOwnerLayerInterface()\getYP() < self.lastTrackingLayerInterface\getYP() + self.MIN_DISTANCE
      return true
    else
      return false
  elseif rawequal(self.directionOfTarget, self.directionFactory.RIGHT)
    if self\getOwnerLayerInterface()\getXP() > self.lastTrackingLayerInterface\getXP() + self.MIN_DISTANCE
      return true
    else
      return false
  elseif rawequal(self.directionOfTarget, self.directionFactory.LEFT)
    if self\getOwnerLayerInterface()\getXP() < self.lastTrackingLayerInterface\getXP() + self.MIN_DISTANCE
      return true
    else
      return false
  else
    return false
  return
java_overload(DiveAndDirectionalTrackingAI, 'isBeyondTarget', 0)
DiveAndDirectionalTrackingAI.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(DiveAndDirectionalTrackingAI, 'onEvent', 1, jm_fn_7)
DiveAndDirectionalTrackingAI.onMovement = (trackingEvent) =>
  self.list\add(trackingEvent)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(DiveAndDirectionalTrackingAI, 'onMovement', 1, jm_fn_8)
DiveAndDirectionalTrackingAI.onDestroyed = (destroyedEvent) =>
  if rawequal(self\getOwnerLayerInterface(), destroyedEvent\getLayerInterface())
    TrackingEventHandler.getInstance()\removeListener(self)
    DestroyedEventHandler.getInstance()\removeListener(self)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DestroyedEvent'))
  java_overload(DiveAndDirectionalTrackingAI, 'onDestroyed', 1, jm_fn_9)
DiveAndDirectionalTrackingAI.setLastDirection = (lastDirection) =>
  self.lastDirection = lastDirection
  value = self\getLastDirection()\getValue()
  if value < 4
    java_super(BasicAI, 'setLastKey', 1)(self, self.directionToKeyMap[value + 1])
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Direction'))
  java_overload(DiveAndDirectionalTrackingAI, 'setLastDirection', 1, jm_fn_10)
DiveAndDirectionalTrackingAI.setLastKey = (lastKey) =>
  java_super(BasicAI, 'setLastKey', 1)(self, lastKey)
  if rawequal(self\getLastKey(), Canvas.LEFT)
    self.lastDirection = DirectionFactory.getInstance().LEFT
  elseif rawequal(self\getLastKey(), Canvas.DOWN)
    self.lastDirection = DirectionFactory.getInstance().DOWN
  elseif rawequal(self\getLastKey(), Canvas.UP)
    self.lastDirection = DirectionFactory.getInstance().UP
  elseif rawequal(self\getLastKey(), Canvas.RIGHT)
    self.lastDirection = DirectionFactory.getInstance().RIGHT
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DiveAndDirectionalTrackingAI, 'setLastKey', 1, jm_fn_11)
DiveAndDirectionalTrackingAI.getLastDirection = =>
  return self.lastDirection
java_overload(DiveAndDirectionalTrackingAI, 'getLastDirection', 0)
DiveAndDirectionalTrackingAI.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(BasicAI))
  stringBuffer\append(' LastDirection: ')
  stringBuffer\append(StringUtil.getInstance()\toString(self\getLastDirection()))
  return tostring(stringBuffer)
java_overload(DiveAndDirectionalTrackingAI, 'toString', 0)
DiveAndDirectionalTrackingAI.__tostring = (self) ->
  return self\toString()
return DiveAndDirectionalTrackingAI

