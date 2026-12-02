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
-- package org.allbinary.game.physics.velocity
VelocityProperties = {}
package.loaded['org.allbinary.game.physics.velocity.VelocityProperties'] = VelocityProperties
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
BasicVelocityProperties = require('org.allbinary.game.physics.velocity.BasicVelocityProperties')
VelocityInterface = require('org.allbinary.game.physics.velocity.VelocityInterface')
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
VelocityProperties.__index = VelocityProperties
VelocityProperties.className = 'VelocityProperties'
VelocityProperties.javaClassName = 'org.allbinary.game.physics.velocity.VelocityProperties'
setmetatable(VelocityProperties, {__index: BasicVelocityProperties})
VelocityProperties.java_implements = ' VelocityInterface '
VelocityProperties.java_interfaces = ->
  return {VelocityInterface}
VelocityProperties._init_fields = =>
  if self.maxForwardVelocity == nil
    self.maxForwardVelocity = 0
  if self.maxReverseVelocity == nil
    self.maxReverseVelocity = 0
  return
VelocityProperties._jinit = (self, maxForwardVelocity, maxReverseVelocity) ->
  java_super_init(BasicVelocityProperties, self)
  VelocityProperties._init_fields(self)
  self\setMaxForwardVelocity(maxForwardVelocity)
  self\setMaxReverseVelocity(maxReverseVelocity)
  return self
VelocityProperties.new = (...) ->
  self = setmetatable({}, VelocityProperties)
  VelocityProperties._jinit(self, ...)
  return self
VelocityProperties.getMaxForwardVelocity = =>
  return self.maxForwardVelocity
java_overload(VelocityProperties, 'getMaxForwardVelocity', 0)
VelocityProperties.setMaxForwardVelocity = (maxForwardVelocity) =>
  self.maxForwardVelocity = maxForwardVelocity
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'setMaxForwardVelocity', 1, jm_fn_3)
VelocityProperties.getMaxReverseVelocity = =>
  return self.maxReverseVelocity
java_overload(VelocityProperties, 'getMaxReverseVelocity', 0)
VelocityProperties.setMaxReverseVelocity = (maxReverseVelocity) =>
  self.maxReverseVelocity = maxReverseVelocity
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'setMaxReverseVelocity', 1, jm_fn_4)
VelocityProperties.limitMaxXYForwardVelocity = =>
  self\limitMaxXYVelocity(self\getMaxForwardVelocity())
  return
java_overload(VelocityProperties, 'limitMaxXYForwardVelocity', 0)
VelocityProperties.limitMaxXYReverseVelocity = =>
  self\limitMaxXYVelocity(self\getMaxReverseVelocity())
  return
java_overload(VelocityProperties, 'limitMaxXYReverseVelocity', 0)
VelocityProperties.limitMaxYForwardVelocity = =>
  self\limitMaxYVelocity(self\getMaxForwardVelocity())
  return
java_overload(VelocityProperties, 'limitMaxYForwardVelocity', 0)
VelocityProperties.limitMaxYReverseVelocity = =>
  self\limitMaxYVelocity(self\getMaxReverseVelocity())
  return
java_overload(VelocityProperties, 'limitMaxYReverseVelocity', 0)
VelocityProperties.limitMaxXForwardVelocity = =>
  self\limitMaxXVelocity(self\getMaxForwardVelocity())
  return
java_overload(VelocityProperties, 'limitMaxXForwardVelocity', 0)
VelocityProperties.limitMaxXReverseVelocity = =>
  self\limitMaxXVelocity(self\getMaxReverseVelocity())
  return
java_overload(VelocityProperties, 'limitMaxXReverseVelocity', 0)
VelocityProperties.isOverXYMaxForwardVelocity = =>
  return self\isOverXYMaxVelocity(self\getMaxForwardVelocity())
java_overload(VelocityProperties, 'isOverXYMaxForwardVelocity', 0)
VelocityProperties.isOverXYMaxReverseVelocity = =>
  return self\isOverXYMaxVelocity(self\getMaxReverseVelocity())
java_overload(VelocityProperties, 'isOverXYMaxReverseVelocity', 0)
VelocityProperties.limitXYToForwardAndReverseMaxVelocity = =>
  self\limitMaxXYForwardVelocity()
  self\limitMaxXYReverseVelocity()
  return
java_overload(VelocityProperties, 'limitXYToForwardAndReverseMaxVelocity', 0)
VelocityProperties.limitMaxXYVelocity = (maxVelocity) =>
  self\limitMaxXVelocity(maxVelocity)
  self\limitMaxYVelocity(maxVelocity)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'limitMaxXYVelocity', 1, jm_fn_5)
VelocityProperties.limitMaxPositiveYVelocity = (maxVelocity) =>
  if self.velocityYBasicDecimal\getUnscaled() > maxVelocity
    self.velocityYBasicDecimal\setint(maxVelocity)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'limitMaxPositiveYVelocity', 1, jm_fn_6)
VelocityProperties.limitMaxNegativeYVelocity = (maxVelocity) =>
  if self.velocityYBasicDecimal\getUnscaled() < (-maxVelocity)
    self.velocityYBasicDecimal\setint(-maxVelocity)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'limitMaxNegativeYVelocity', 1, jm_fn_7)
VelocityProperties.limitMaxYVelocity = (maxVelocity) =>
  self\limitMaxPositiveYVelocity(maxVelocity)
  self\limitMaxNegativeYVelocity(maxVelocity)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'limitMaxYVelocity', 1, jm_fn_8)
VelocityProperties.limitMaxXVelocity = (maxVelocity) =>
  if self.velocityXBasicDecimal\getUnscaled() > maxVelocity
    self.velocityXBasicDecimal\setint(maxVelocity)
  if self.velocityXBasicDecimal\getUnscaled() < (-maxVelocity)
    self.velocityXBasicDecimal\setint(-maxVelocity)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'limitMaxXVelocity', 1, jm_fn_9)
VelocityProperties.isOverXYMaxVelocity = (maxVelocity) =>
  if self.velocityXBasicDecimal\getUnscaled() > maxVelocity
    return true
  if self.velocityXBasicDecimal\getUnscaled() < (-maxVelocity)
    return true
  if self.velocityYBasicDecimal\getUnscaled() > maxVelocity
    return true
  if self.velocityYBasicDecimal\getUnscaled() < (-maxVelocity)
    return true
  return false
do
  jm_fn_10 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityProperties, 'isOverXYMaxVelocity', 1, jm_fn_10)
VelocityProperties.setVelocityi = (magnitude, angle, otherAngle) =>
  java_super(BasicVelocityProperties, 'setVelocityi', 3)(self, magnitude, angle, otherAngle)
  self\limitXYToForwardAndReverseMaxVelocity()
  return
do
  jm_fn_11 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VelocityProperties, 'setVelocityi', 3, jm_fn_11)
VelocityProperties.addVelocityi = (magnitude, angle, otherAngle) =>
  java_super(BasicVelocityProperties, 'addVelocityi', 3)(self, magnitude, angle, otherAngle)
  self\limitXYToForwardAndReverseMaxVelocity()
  return
do
  jm_fn_12 = (java_a1, java_a2, java_a3) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(VelocityProperties, 'addVelocityi', 3, jm_fn_12)
VelocityProperties.NULL_VELOCITY_PROPERTIES = VelocityProperties.new(0, 0)
return VelocityProperties

