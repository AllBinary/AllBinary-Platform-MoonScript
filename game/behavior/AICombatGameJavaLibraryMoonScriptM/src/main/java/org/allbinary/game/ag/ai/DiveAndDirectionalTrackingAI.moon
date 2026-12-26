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
DiveAndDirectionalTrackingAI.__index = DiveAndDirectionalTrackingAI
DiveAndDirectionalTrackingAI.className = 'DiveAndDirectionalTrackingAI'
DiveAndDirectionalTrackingAI.javaClassName = 'org.allbinary.game.ag.ai.DiveAndDirectionalTrackingAI'
setmetatable(DiveAndDirectionalTrackingAI, {__index: BasicAI})
DiveAndDirectionalTrackingAI.java_implements = ' TrackingEventListenerInterface DestroyedEventListenerInterface '
DiveAndDirectionalTrackingAI.java_interfaces = ->
  return {TrackingEventListenerInterface, DestroyedEventListenerInterface}
DiveAndDirectionalTrackingAI._init_fields = =>
  self.mathUtil_pDiveAndDirectionalTrackingAI = MathUtil.getInstance()
  self.directionFactory_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance()
  self.gameTickTimeDelayHelper_pDiveAndDirectionalTrackingAI = GameTickTimeDelayHelperFactory.getInstance()
  self.timeDelayHelper_pDiveAndDirectionalTrackingAI = TimeDelayHelper.new(500)
  self.list_pDiveAndDirectionalTrackingAI = BasicArrayListD.new()
  if self.directionalInterface_pDiveAndDirectionalTrackingAI == nil
    self.directionalInterface_pDiveAndDirectionalTrackingAI = nil
  if self.velocityInterface_pDiveAndDirectionalTrackingAI == nil
    self.velocityInterface_pDiveAndDirectionalTrackingAI = nil
  self.directionToKeyMap_pDiveAndDirectionalTrackingAI = {jt: 'I', Canvas.LEFT, Canvas.DOWN, Canvas.UP, Canvas.RIGHT}
  if self.initialDropped_pDiveAndDirectionalTrackingAI == nil
    self.initialDropped_pDiveAndDirectionalTrackingAI = false
  if self.diveP_pDiveAndDirectionalTrackingAI == nil
    self.diveP_pDiveAndDirectionalTrackingAI = false
  self.directionOfTarget_pDiveAndDirectionalTrackingAI = Direction.getInstance(0)
  self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI = 40
  self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI = AllBinaryLayer.NULL_ALLBINARY_LAYER
  if self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI == nil
    self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI = nil
  if self.aiVistor_pDiveAndDirectionalTrackingAI == nil
    self.aiVistor_pDiveAndDirectionalTrackingAI = nil
  self.lastDirection_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance().NO_DIRECTION
  return
DiveAndDirectionalTrackingAI._jinit = (self, ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitor) ->
  java_super_init(BasicAI, self, ownerLayerInterface, gameInput)
  DiveAndDirectionalTrackingAI._init_fields(self)
  self.aiVistor_pDiveAndDirectionalTrackingAI = visitor
  self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI = artificialIntelligenceInterface
  directionalCompositeInterface = self\getOwnerLayerInterface()
  self.directionalInterface_pDiveAndDirectionalTrackingAI = directionalCompositeInterface\getDirectionalInterface()
  velocityInterfaceCompositeInterface = self\getOwnerLayerInterface()
  self.velocityInterface_pDiveAndDirectionalTrackingAI = velocityInterfaceCompositeInterface\getVelocityProperties()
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
    self.velocityInterface_pDiveAndDirectionalTrackingAI\zero()
  if not (self.diveP_pDiveAndDirectionalTrackingAI)
    self\target(allBinaryLayerManager)
  else
    self\dive()
    self\attack()
  self.list_pDiveAndDirectionalTrackingAI\clear()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(DiveAndDirectionalTrackingAI, 'processAI', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryLayerManager')
DiveAndDirectionalTrackingAI.init = =>
  self.diveP_pDiveAndDirectionalTrackingAI = false
  self.directionOfTarget_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance().NOT_BORDERED_WITH
  TrackingEventHandler.getInstance()\addListenerInterface(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'init', 0, nil, '')
DiveAndDirectionalTrackingAI.target = (allBinaryLayerManager) =>
  if rawequal(self.list_pDiveAndDirectionalTrackingAI\size(), 0)
    return
  lastTrackingEvent = self.list_pDiveAndDirectionalTrackingAI\removeAt(0)
  self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI = lastTrackingEvent\getLayerInterface()
  layerInterface = self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI
  ownerLayerInterface = self\getOwnerLayerInterface()
  groupArray = layerInterface\getGroupInterface()
  ownerGroupArray = ownerLayerInterface\getGroupInterface()
  if rawequal(groupArray, ownerGroupArray)
    return
  x = self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI\getXP()
  y = self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI\getYP()
  yDistance = (((ownerLayerInterface\getYP() - y - ownerLayerInterface\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  xDistance = (((ownerLayerInterface\getXP() - x - ownerLayerInterface\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  directionFactory = DirectionFactory.getInstance()
  if self.mathUtil_pDiveAndDirectionalTrackingAI\abs(yDistance) > self.mathUtil_pDiveAndDirectionalTrackingAI\abs(xDistance)
    if yDistance > self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI
      self.directionOfTarget_pDiveAndDirectionalTrackingAI = directionFactory.UP
    elseif yDistance < (((-(self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.directionOfTarget_pDiveAndDirectionalTrackingAI = directionFactory.DOWN
  else
    if xDistance > self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI
      self.directionOfTarget_pDiveAndDirectionalTrackingAI = directionFactory.LEFT
    elseif xDistance < (((-(self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      self.directionOfTarget_pDiveAndDirectionalTrackingAI = directionFactory.RIGHT
  if (not (self.initialDropped_pDiveAndDirectionalTrackingAI)) and (not rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, directionFactory.NOT_BORDERED_WITH))
    self\drop()
  if self.initialDropped_pDiveAndDirectionalTrackingAI
    if rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, directionFactory.UP) or rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, directionFactory.DOWN)
      self\verticalTargeting(x)
    elseif rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, directionFactory.LEFT) or rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, directionFactory.RIGHT)
      self\horizontalTargeting(y)
    else
      self.artificialIntelligenceInterface_pDiveAndDirectionalTrackingAI\processAI(allBinaryLayerManager)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(DiveAndDirectionalTrackingAI, 'target', 1, jm_fn_4, 'ClassOrInterfaceType:AllBinaryLayerManager')
DiveAndDirectionalTrackingAI.verticalTargeting = (x) =>
  ownerLayerInterface = self\getOwnerLayerInterface()
  if ownerLayerInterface\getXP() < x
    self\moveRight()
  if ownerLayerInterface\getXP() > x
    self\moveLeft()
  if ownerLayerInterface\getXP() > (((x - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and ownerLayerInterface\getXP() < (((x + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self\setDive()
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DiveAndDirectionalTrackingAI, 'verticalTargeting', 1, jm_fn_5, 'INT:')
DiveAndDirectionalTrackingAI.horizontalTargeting = (y) =>
  ownerLayerInterface = self\getOwnerLayerInterface()
  if ownerLayerInterface\getYP() < y
    self\moveDown()
  if ownerLayerInterface\getYP() > y
    self\moveUp()
  if ownerLayerInterface\getYP() > (((y - 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) and ownerLayerInterface\getYP() < (((y + 3) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self\setDive()
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DiveAndDirectionalTrackingAI, 'horizontalTargeting', 1, jm_fn_6, 'INT:')
DiveAndDirectionalTrackingAI.setDive = =>
  self.diveP_pDiveAndDirectionalTrackingAI = true
  self.velocityInterface_pDiveAndDirectionalTrackingAI\zero()
  TrackingEventHandler.getInstance()\removeListener(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'setDive', 0, nil, '')
DiveAndDirectionalTrackingAI.moveRight = =>
  self\setLastDirection(self.directionFactory_pDiveAndDirectionalTrackingAI.RIGHT)
  self.directionalInterface_pDiveAndDirectionalTrackingAI\setFrameByDirection(self.lastDirection_pDiveAndDirectionalTrackingAI)
  self.aiVistor_pDiveAndDirectionalTrackingAI\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveRight', 0, nil, '')
DiveAndDirectionalTrackingAI.moveLeft = =>
  self\setLastDirection(self.directionFactory_pDiveAndDirectionalTrackingAI.LEFT)
  self.directionalInterface_pDiveAndDirectionalTrackingAI\setFrameByDirection(self.lastDirection_pDiveAndDirectionalTrackingAI)
  self.aiVistor_pDiveAndDirectionalTrackingAI\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveLeft', 0, nil, '')
DiveAndDirectionalTrackingAI.moveDown = =>
  self\setLastDirection(self.directionFactory_pDiveAndDirectionalTrackingAI.DOWN)
  self.directionalInterface_pDiveAndDirectionalTrackingAI\setFrameByDirection(self.lastDirection_pDiveAndDirectionalTrackingAI)
  self.aiVistor_pDiveAndDirectionalTrackingAI\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveDown', 0, nil, '')
DiveAndDirectionalTrackingAI.moveUp = =>
  self\setLastDirection(self.directionFactory_pDiveAndDirectionalTrackingAI.UP)
  self.directionalInterface_pDiveAndDirectionalTrackingAI\setFrameByDirection(self.lastDirection_pDiveAndDirectionalTrackingAI)
  self.aiVistor_pDiveAndDirectionalTrackingAI\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'moveUp', 0, nil, '')
DiveAndDirectionalTrackingAI.dive = =>
  self.directionalInterface_pDiveAndDirectionalTrackingAI\setFrameByDirection(self.directionOfTarget_pDiveAndDirectionalTrackingAI)
  self.aiVistor_pDiveAndDirectionalTrackingAI\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'dive', 0, nil, '')
DiveAndDirectionalTrackingAI.attack = =>
  java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.KEY_NUM1)
  return
java_overload(DiveAndDirectionalTrackingAI, 'attack', 0, nil, '')
DiveAndDirectionalTrackingAI.drop = =>
  if self.timeDelayHelper_pDiveAndDirectionalTrackingAI\isTime(self.gameTickTimeDelayHelper_pDiveAndDirectionalTrackingAI.startTime)
    self.initialDropped_pDiveAndDirectionalTrackingAI = true
    self.aiVistor_pDiveAndDirectionalTrackingAI\visit(self)
  return
java_overload(DiveAndDirectionalTrackingAI, 'drop', 0, nil, '')
DiveAndDirectionalTrackingAI.isBeyondTarget = =>
  if rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, self.directionFactory_pDiveAndDirectionalTrackingAI.DOWN)
    if self\getOwnerLayerInterface()\getYP() > (((self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI\getYP() + self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return true
    else
      return false
  elseif rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, self.directionFactory_pDiveAndDirectionalTrackingAI.UP)
    if self\getOwnerLayerInterface()\getYP() < (((self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI\getYP() + self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return true
    else
      return false
  elseif rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, self.directionFactory_pDiveAndDirectionalTrackingAI.RIGHT)
    if self\getOwnerLayerInterface()\getXP() > (((self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI\getXP() + self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return true
    else
      return false
  elseif rawequal(self.directionOfTarget_pDiveAndDirectionalTrackingAI, self.directionFactory_pDiveAndDirectionalTrackingAI.LEFT)
    if self\getOwnerLayerInterface()\getXP() < (((self.lastTrackingLayerInterface_pDiveAndDirectionalTrackingAI\getXP() + self.MIN_DISTANCE_pDiveAndDirectionalTrackingAI) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      return true
    else
      return false
  else
    return false
  return
java_overload(DiveAndDirectionalTrackingAI, 'isBeyondTarget', 0, nil, '')
DiveAndDirectionalTrackingAI.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(DiveAndDirectionalTrackingAI, 'onEvent', 1, jm_fn_7, 'ClassOrInterfaceType:AllBinaryEventObject')
DiveAndDirectionalTrackingAI.onMovement = (trackingEvent) =>
  self.list_pDiveAndDirectionalTrackingAI\add(trackingEvent)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TrackingEvent'))
  java_overload(DiveAndDirectionalTrackingAI, 'onMovement', 1, jm_fn_8, 'ClassOrInterfaceType:TrackingEvent')
DiveAndDirectionalTrackingAI.onDestroyed = (destroyedEvent) =>
  if rawequal(self\getOwnerLayerInterface(), destroyedEvent\getLayerInterface())
    TrackingEventHandler.getInstance()\removeListener(self)
    DestroyedEventHandler.getInstance()\removeListener(self)
    self.list_pDiveAndDirectionalTrackingAI\clear()
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DestroyedEvent'))
  java_overload(DiveAndDirectionalTrackingAI, 'onDestroyed', 1, jm_fn_9, 'ClassOrInterfaceType:DestroyedEvent')
DiveAndDirectionalTrackingAI.setLastDirection = (lastDirection) =>
  self.lastDirection_pDiveAndDirectionalTrackingAI = lastDirection
  value = self\getLastDirection()\getValue()
  if value < 4
    java_super(BasicAI, 'setLastKey', 1)(self, self.directionToKeyMap_pDiveAndDirectionalTrackingAI[value + 1])
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Direction'))
  java_overload(DiveAndDirectionalTrackingAI, 'setLastDirection', 1, jm_fn_10, 'ClassOrInterfaceType:Direction')
DiveAndDirectionalTrackingAI.setLastKey = (lastKey) =>
  java_super(BasicAI, 'setLastKey', 1)(self, lastKey)
  if rawequal(self\getLastKey(), Canvas.LEFT)
    self.lastDirection_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance().LEFT
  elseif rawequal(self\getLastKey(), Canvas.DOWN)
    self.lastDirection_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance().DOWN
  elseif rawequal(self\getLastKey(), Canvas.UP)
    self.lastDirection_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance().UP
  elseif rawequal(self\getLastKey(), Canvas.RIGHT)
    self.lastDirection_pDiveAndDirectionalTrackingAI = DirectionFactory.getInstance().RIGHT
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(DiveAndDirectionalTrackingAI, 'setLastKey', 1, jm_fn_11, 'INT:')
DiveAndDirectionalTrackingAI.getLastDirection = =>
  return self.lastDirection_pDiveAndDirectionalTrackingAI
java_overload(DiveAndDirectionalTrackingAI, 'getLastDirection', 0, nil, '')
DiveAndDirectionalTrackingAI.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(BasicAI))
  stringBuffer\append(' LastDirection: ')
  stringBuffer\append(StringUtil.getInstance()\toString(self\getLastDirection()))
  return require('allbinary_java').to_string(stringBuffer)
java_overload(DiveAndDirectionalTrackingAI, 'toString', 0, nil, '')
DiveAndDirectionalTrackingAI.__tostring = (self) ->
  return self\toString()
return DiveAndDirectionalTrackingAI

