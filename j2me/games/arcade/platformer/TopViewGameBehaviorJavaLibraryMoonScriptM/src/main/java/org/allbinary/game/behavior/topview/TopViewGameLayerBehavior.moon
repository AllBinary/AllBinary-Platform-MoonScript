-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.game.behavior.topview
TopViewGameLayerBehavior = {}
package.loaded['org.allbinary.game.behavior.topview.TopViewGameLayerBehavior'] = TopViewGameLayerBehavior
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
GameLayerBehavior = require('org.allbinary.game.layer.behavior.GameLayerBehavior')
BasicAccelerationProperties = java_lazy('org.allbinary.game.physics.acceleration.BasicAccelerationProperties')
VelocityProperties = java_lazy('org.allbinary.game.physics.velocity.VelocityProperties')
InitialJumpBehavior = java_lazy('org.allbinary.game.behavior.topview.InitialJumpBehavior')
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
TopViewGameLayerBehavior.__index = TopViewGameLayerBehavior
TopViewGameLayerBehavior.className = 'TopViewGameLayerBehavior'
TopViewGameLayerBehavior.javaClassName = 'org.allbinary.game.behavior.topview.TopViewGameLayerBehavior'
setmetatable(TopViewGameLayerBehavior, {__index: GameLayerBehavior})
TopViewGameLayerBehavior._init_fields = =>
  if self.maxGravityActionIndex == nil
    self.maxGravityActionIndex = 0
  self.isJumpAction = true
  self.isJumpOver = false
  self.isFallingWithoutJumpAttempt = false
  self.gravityActionIndex = 0
  return
TopViewGameLayerBehavior._jinit = (self, maxGravityActionIndex) ->
  java_super_init(GameLayerBehavior, self)
  TopViewGameLayerBehavior._init_fields(self)
  self.maxGravityActionIndex = maxGravityActionIndex
  return self
TopViewGameLayerBehavior.new = (...) ->
  self = setmetatable({}, TopViewGameLayerBehavior)
  TopViewGameLayerBehavior._jinit(self, ...)
  return self
TopViewGameLayerBehavior.gravity = =>
  if rawequal(self.gravityActionIndex, 0)
    self.gravityActionIndex = (((self.gravityActionIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.isFallingWithoutJumpAttempt = true
  return
java_overload(TopViewGameLayerBehavior, 'gravity', 0, nil, '')
TopViewGameLayerBehavior.land = (velocityProperties) =>
  velocityProperties\getVelocityYBasicDecimalP()\setint(0)
  self\landReset()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'VelocityProperties'))
  java_overload(TopViewGameLayerBehavior, 'land', 1, jm_fn_3, 'ClassOrInterfaceType:VelocityProperties')
TopViewGameLayerBehavior.landReset = =>
  self.gravityActionIndex = 0
  self.isFallingWithoutJumpAttempt = false
  self.isJumpAction = true
  self.isJumpOver = false
  return
java_overload(TopViewGameLayerBehavior, 'landReset', 0, nil, '')
TopViewGameLayerBehavior.up = (velocityProperties, acceleration, jumpBehavior, accelerationMultiplier) =>
  if not (self.isJumpOver)
    if self.gravityActionIndex < self.maxGravityActionIndex
      acceleration2 = ((((-(acceleration\getForward())) * accelerationMultiplier) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      velocityProperties\getVelocityYBasicDecimalP()\addint(acceleration2)
      velocityProperties\limitXYToForwardAndReverseMaxVelocity()
      self.gravityActionIndex = (((self.gravityActionIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    else
      nil
  else
    nil
  if self.isJumpAction
    jumpBehavior\process()
    self.isJumpAction = false
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'VelocityProperties')) and (java_a2 == nil or java_is(java_a2, 'BasicAccelerationProperties')) and (java_a3 == nil or java_is(java_a3, 'InitialJumpBehavior')) and type(java_a4) == 'number'
  java_overload(TopViewGameLayerBehavior, 'up', 4, jm_fn_4, 'ClassOrInterfaceType:VelocityProperties,ClassOrInterfaceType:BasicAccelerationProperties,ClassOrInterfaceType:InitialJumpBehavior,INT:')
TopViewGameLayerBehavior.inputFrames = (velocityProperties) =>
  if self.gravityActionIndex > 0 and velocityProperties\getVelocityYBasicDecimalP()\getUnscaled() > 0
    self.isJumpOver = true
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'VelocityProperties'))
  java_overload(TopViewGameLayerBehavior, 'inputFrames', 1, jm_fn_5, 'ClassOrInterfaceType:VelocityProperties')
return TopViewGameLayerBehavior

