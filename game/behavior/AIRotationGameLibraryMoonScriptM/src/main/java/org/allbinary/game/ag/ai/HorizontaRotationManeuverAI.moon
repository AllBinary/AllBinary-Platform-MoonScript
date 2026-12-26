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
HorizontaRotationManeuverAI.__index = HorizontaRotationManeuverAI
HorizontaRotationManeuverAI.className = 'HorizontaRotationManeuverAI'
HorizontaRotationManeuverAI.javaClassName = 'org.allbinary.game.ag.ai.HorizontaRotationManeuverAI'
setmetatable(HorizontaRotationManeuverAI, {__index: BasicAI})
HorizontaRotationManeuverAI.java_implements = ' ArtificialIntelligenceTransitionInterface '
HorizontaRotationManeuverAI.java_interfaces = ->
  return {ArtificialIntelligenceTransitionInterface}
HorizontaRotationManeuverAI._init_fields = =>
  self.circularIndexUtil_pHorizontaRotationManeuverAI = CircularIndexUtil.createInstanceAt(10, require('java.lang.Integer').MAX_VALUE)
  self.currentSpeedDivisor_pHorizontaRotationManeuverAI = 5
  if self.rotationAnimationInterface_pHorizontaRotationManeuverAI == nil
    self.rotationAnimationInterface_pHorizontaRotationManeuverAI = nil
  if self.baseVelocityInterface_pHorizontaRotationManeuverAI == nil
    self.baseVelocityInterface_pHorizontaRotationManeuverAI = nil
  if self.velocityInterface_pHorizontaRotationManeuverAI == nil
    self.velocityInterface_pHorizontaRotationManeuverAI = nil
  return
HorizontaRotationManeuverAI._jinit = (self, ownerLayerInterface, gameInput) ->
  java_super_init(BasicAI, self, ownerLayerInterface, gameInput)
  HorizontaRotationManeuverAI._init_fields(self)
  rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
  self.rotationAnimationInterface_pHorizontaRotationManeuverAI = rotationAnimationInterfaceCompositeInterface\getRotationAnimationInterface()
  velocityInterfaceCompositeInterface = self\getOwnerLayerInterface()
  self.baseVelocityInterface_pHorizontaRotationManeuverAI = velocityInterfaceCompositeInterface\getVelocityProperties()
  self.velocityInterface_pHorizontaRotationManeuverAI = self.baseVelocityInterface_pHorizontaRotationManeuverAI
  rotationAnimationInterface = self.rotationAnimationInterface_pHorizontaRotationManeuverAI
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
  return self
HorizontaRotationManeuverAI.new = (...) ->
  self = setmetatable({}, HorizontaRotationManeuverAI)
  HorizontaRotationManeuverAI._jinit(self, ...)
  return self
HorizontaRotationManeuverAI.transition = =>
  rotationAnimationInterface = self.rotationAnimationInterface_pHorizontaRotationManeuverAI
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
  rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
  allbinaryLayer = self\getOwnerLayerInterface()
  allbinaryLayer\setPosition(allbinaryLayer\getXP(), 1, allbinaryLayer\getZP())
  return
java_overload(HorizontaRotationManeuverAI, 'transition', 0, nil, '')
HorizontaRotationManeuverAI.processAI = (allBinaryLayerManager) =>
  rotationAnimationInterface = (self.rotationAnimationInterface_pHorizontaRotationManeuverAI)
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  frame = self.rotationAnimationInterface_pHorizontaRotationManeuverAI\getFrame()
  ownerLayerInterface = self\getOwnerLayerInterface()
  if (((ownerLayerInterface\getXP() - ownerLayerInterface\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) <= 0 and rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    self\reverse()
    self\drop()
  displayInfo = DisplayInfoSingleton.getInstance()
  if (((ownerLayerInterface\getX2() + ownerLayerInterface\getWidth()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > displayInfo\getLastWidth() and rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    self\reverse()
    self\accelerate()
    self\drop()
  index = self.circularIndexUtil_pHorizontaRotationManeuverAI\getIndex()
  if rawequal(java_irem(index, self.currentSpeedDivisor_pHorizontaRotationManeuverAI), 0) and rawequal(java_fmod(index, 2), 0)
    java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.UP)
    self.velocityInterface_pHorizontaRotationManeuverAI\limitMaxXYVelocity(java_idiv(self.velocityInterface_pHorizontaRotationManeuverAI\getMaxForwardVelocity(), self.currentSpeedDivisor_pHorizontaRotationManeuverAI))
  self.circularIndexUtil_pHorizontaRotationManeuverAI\next()
  if rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.KEY_NUM0)
  elseif rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    java_super(BasicAI, 'processKeyAI', 1)(self, Canvas.KEY_POUND)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryLayerManager'))
  java_overload(HorizontaRotationManeuverAI, 'processAI', 1, jm_fn_3, 'ClassOrInterfaceType:AllBinaryLayerManager')
HorizontaRotationManeuverAI.reverse = =>
  rotationAnimationInterface = self.rotationAnimationInterface_pHorizontaRotationManeuverAI
  angleIncrementInfo = rotationAnimationInterface\getAngleInfoP()\getAngleIncrementInfo()
  frame = self.rotationAnimationInterface_pHorizontaRotationManeuverAI\getFrame()
  if rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
    rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    self.baseVelocityInterface_pHorizontaRotationManeuverAI\zero()
  elseif rawequal(frame, require('allbinary_java').number_value(angleIncrementInfo.RIGHT_FRAME, 'intValue'))
    rotationAnimationInterfaceCompositeInterface = self\getOwnerLayerInterface()
    rotationAnimationInterfaceCompositeInterface\setFrame(require('allbinary_java').number_value(angleIncrementInfo.LEFT_FRAME, 'intValue'))
    self.baseVelocityInterface_pHorizontaRotationManeuverAI\zero()
  return
java_overload(HorizontaRotationManeuverAI, 'reverse', 0, nil, '')
HorizontaRotationManeuverAI.accelerate = =>
  if self.currentSpeedDivisor_pHorizontaRotationManeuverAI > 1
    self.currentSpeedDivisor_pHorizontaRotationManeuverAI = (((self.currentSpeedDivisor_pHorizontaRotationManeuverAI - (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return
java_overload(HorizontaRotationManeuverAI, 'accelerate', 0, nil, '')
HorizontaRotationManeuverAI.drop = =>
  displayInfo = DisplayInfoSingleton.getInstance()
  ownerLayerInterface = self\getOwnerLayerInterface()
  y = ownerLayerInterface\getYP()
  if (((ownerLayerInterface\getY2() + ownerLayerInterface\getHeight()) + 0x80000000 & 0xFFFFFFFF) - 0x80000000) > displayInfo\getLastHeight()
    y = 0
  else
    y = (((y + (ownerLayerInterface\getHeight() + 1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  ownerLayerInterface\setPosition(ownerLayerInterface\getXP(), y, ownerLayerInterface\getZP())
  return
java_overload(HorizontaRotationManeuverAI, 'drop', 0, nil, '')
HorizontaRotationManeuverAI.getId = =>
  return ArtificialIntelligence.AI_ID
java_overload(HorizontaRotationManeuverAI, 'getId', 0, nil, '')
return HorizontaRotationManeuverAI

