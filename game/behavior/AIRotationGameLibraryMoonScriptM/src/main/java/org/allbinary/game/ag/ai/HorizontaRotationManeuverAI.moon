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
HorizontaRotationManeuverAI = {}
package.loaded['org.allbinary.game.ag.ai.HorizontaRotationManeuverAI'] = HorizontaRotationManeuverAI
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
ArtificialIntelligence = java_lazy('org.allbinary.ai.ArtificialIntelligence')
ArtificialIntelligenceTransitionInterface = java_lazy('org.allbinary.ai.ArtificialIntelligenceTransitionInterface')
IndexedAnimation = java_lazy('org.allbinary.animation.IndexedAnimation')
RotationAnimationInterface = java_lazy('org.allbinary.animation.RotationAnimationInterface')
RotationAnimationInterfaceCompositeInterface = java_lazy('org.allbinary.animation.RotationAnimationInterfaceCompositeInterface')
BasicAI = require('org.allbinary.game.ai.BasicAI')
GameInput = java_lazy('org.allbinary.game.input.GameInput')
BasicVelocityProperties = java_lazy('org.allbinary.game.physics.velocity.BasicVelocityProperties')
VelocityInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterface')
VelocityInterfaceCompositeInterface = java_lazy('org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface')
DisplayInfoSingleton = java_lazy('org.allbinary.graphics.displayable.DisplayInfoSingleton')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
AngleIncrementInfo = java_lazy('org.allbinary.math.AngleIncrementInfo')
CircularIndexUtil = java_lazy('org.allbinary.util.CircularIndexUtil')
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
HorizontaRotationManeuverAI.__index = HorizontaRotationManeuverAI
HorizontaRotationManeuverAI.className = 'HorizontaRotationManeuverAI'
HorizontaRotationManeuverAI.javaClassName = 'org.allbinary.game.ag.ai.HorizontaRotationManeuverAI'
setmetatable(HorizontaRotationManeuverAI, {__index: BasicAI})
HorizontaRotationManeuverAI.java_implements = ' ArtificialIntelligenceTransitionInterface '
HorizontaRotationManeuverAI.java_interfaces = ->
  return {ArtificialIntelligenceTransitionInterface}
HorizontaRotationManeuverAI._init_fields = =>
  self.circularIndexUtil = CircularIndexUtil.createInstanceAt(10, require('java.lang.Integer').MAX_VALUE)
  self.currentSpeedDivisor = 5
  if self.rotationAnimationInterface == nil
    self.rotationAnimationInterface = nil
  if self.baseVelocityInterface == nil
    self.baseVelocityInterface = nil
  if self.velocityInterface == nil
    self.velocityInterface = nil
  return
HorizontaRotationManeuverAI._jinit = (self, ownerLayerInterface, gameInput) ->
  java_super_init(BasicAI, self, ownerLayerInterface, gameInput)
  HorizontaRotationManeuverAI._init_fields(self)
  rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
  self.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface\getRotationAnimationInterface()
  velocityInterfaceCompositeInterface = self\getOwnerLayerInterface()
  self.baseVelocityInterface = velocityInterfaceCompositeInterface\getVelocityProperties()
  self.velocityInterface = self.baseVelocityInterface
  rotationAnimationInterface = self.rotationAnimationInterface
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
  return self
HorizontaRotationManeuverAI.new = (...) ->
  self = setmetatable({}, HorizontaRotationManeuverAI)
  HorizontaRotationManeuverAI._jinit(self, ...)
  return self
HorizontaRotationManeuverAI.transition = =>
  rotationAnimationInterface = self.rotationAnimationInterface
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
  rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
  allbinaryLayer = self\getOwnerLayerInterface()
  allbinaryLayer\setPosition(allbinaryLayer\getXP(), 1, allbinaryLayer\getZP())
  return
java_overload(HorizontaRotationManeuverAI, 'transition', 0)
HorizontaRotationManeuverAI.processAI = (allBinaryLayerManager) =>
  rotationAnimationInterface = (self.rotationAnimationInterface)
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  frame = self.rotationAnimationInterface\getFrame()
  ownerLayerInterface = self\getOwnerLayerInterface()
  if ownerLayerInterface\getXP() - ownerLayerInterface\getWidth() <= 0 and rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    self\reverse()
    self\drop()
  displayInfo = DisplayInfoSingleton.getInstance()
  if ownerLayerInterface\getX2() + ownerLayerInterface\getWidth() > displayInfo\getLastWidth() and rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    self\reverse()
    self\accelerate()
    self\drop()
  index = self.circularIndexUtil\getIndex()
  if rawequal(math.fmod(index, self.currentSpeedDivisor), 0) and rawequal(math.fmod(index, 2), 0)
    java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.UP)
    self.velocityInterface\limitMaxXYVelocity(self.velocityInterface\getMaxForwardVelocity() / self.currentSpeedDivisor)
  self.circularIndexUtil\next()
  if rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.KEY_NUM0)
  elseif rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.KEY_POUND)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(HorizontaRotationManeuverAI, 'processAI', 1, jm_fn_3)
HorizontaRotationManeuverAI.reverse = =>
  rotationAnimationInterface = self.rotationAnimationInterface
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  frame = self.rotationAnimationInterface\getFrame()
  if rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
    rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    self.baseVelocityInterface\zero()
  elseif rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
    rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    self.baseVelocityInterface\zero()
  return
java_overload(HorizontaRotationManeuverAI, 'reverse', 0)
HorizontaRotationManeuverAI.accelerate = =>
  if self.currentSpeedDivisor > 1
    self.currentSpeedDivisor = self.currentSpeedDivisor - 1
  return
java_overload(HorizontaRotationManeuverAI, 'accelerate', 0)
HorizontaRotationManeuverAI.drop = =>
  displayInfo = DisplayInfoSingleton.getInstance()
  ownerLayerInterface = self\getOwnerLayerInterface()
  y = ownerLayerInterface\getYP()
  if ownerLayerInterface\getY2() + ownerLayerInterface\getHeight() > displayInfo\getLastHeight()
    y = 0
  else
    y = y + (ownerLayerInterface\getHeight() + 1)
  ownerLayerInterface\setPosition(ownerLayerInterface\getXP(), y, ownerLayerInterface\getZP())
  return
java_overload(HorizontaRotationManeuverAI, 'drop', 0)
HorizontaRotationManeuverAI.getId = =>
  return ArtificialIntelligence.AI_ID
java_overload(HorizontaRotationManeuverAI, 'getId', 0)
return HorizontaRotationManeuverAI

