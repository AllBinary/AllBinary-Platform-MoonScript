-- Generated Code Do Not Modify
-- package org.allbinary.physics.movement
PreciseConstantVelocityMovement = {}
package.loaded['org.allbinary.physics.movement.PreciseConstantVelocityMovement'] = PreciseConstantVelocityMovement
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
AllBinaryGameLayer = java_lazy('org.allbinary.game.layer.AllBinaryGameLayer')
BasicVelocityProperties = java_lazy('org.allbinary.game.physics.velocity.BasicVelocityProperties')
BasicDecimal = java_lazy('org.allbinary.logic.math.BasicDecimal')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
ScaleFactorFactory = java_lazy('org.allbinary.logic.math.ScaleFactorFactory')
BasicConstantVelocityMovement = require('org.allbinary.physics.movement.BasicConstantVelocityMovement')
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
PreciseConstantVelocityMovement.__index = PreciseConstantVelocityMovement
PreciseConstantVelocityMovement.className = 'PreciseConstantVelocityMovement'
PreciseConstantVelocityMovement.javaClassName = 'org.allbinary.physics.movement.PreciseConstantVelocityMovement'
setmetatable(PreciseConstantVelocityMovement, {__index: BasicConstantVelocityMovement})
PreciseConstantVelocityMovement._init_fields = =>
  if self.accumulatedX == nil
    self.accumulatedX = 0
  if self.accumulatedY == nil
    self.accumulatedY = 0
  if self.accumulatedZ == nil
    self.accumulatedZ = 0
  self.factorValue = ScaleFactorFactory.getInstance().DEFAULT_SCALE_VALUE
  return
PreciseConstantVelocityMovement._jinit = (self, basicDecimal, velocityProperties) ->
  java_super_init(BasicConstantVelocityMovement, self, basicDecimal, velocityProperties)
  PreciseConstantVelocityMovement._init_fields(self)
  return self
PreciseConstantVelocityMovement.new = (...) ->
  self = setmetatable({}, PreciseConstantVelocityMovement)
  PreciseConstantVelocityMovement._jinit(self, ...)
  return self
PreciseConstantVelocityMovement.init = (speedBasicDecimal, angle, otherAngle) =>
  return
do
  jm_fn_3 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicDecimal')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(PreciseConstantVelocityMovement, 'init', 3, jm_fn_3)
PreciseConstantVelocityMovement.process = (layer) =>
  mathUtil = MathUtil.getInstance()
  velocityProperties = self\getVelocityProperties()
  self.accumulatedX = java_int((self.accumulatedX + velocityProperties\getVelocityXBasicDecimalP()\getUnscaled()))
  self.accumulatedY = java_int((self.accumulatedY + velocityProperties\getVelocityYBasicDecimalP()\getUnscaled()))
  self.accumulatedZ = java_int((self.accumulatedZ + velocityProperties\getVelocityZBasicDecimalP()\getUnscaled()))
  layer\moveDXYZ(java_idiv(self.accumulatedX, self.factorValue), java_idiv(self.accumulatedY, self.factorValue), java_idiv(self.accumulatedZ, self.factorValue))
  if mathUtil\abs(self.accumulatedX) > self.factorValue
    self.accumulatedX = 0
  if mathUtil\abs(self.accumulatedY) > self.factorValue
    self.accumulatedY = 0
  if mathUtil\abs(self.accumulatedZ) > self.factorValue
    self.accumulatedZ = 0
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayer'))
  java_overload(PreciseConstantVelocityMovement, 'process', 1, jm_fn_4)
return PreciseConstantVelocityMovement

