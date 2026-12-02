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
-- package org.allbinary.game.layer.hud.basic
VelocityWidget = {}
package.loaded['org.allbinary.game.layer.hud.basic.VelocityWidget'] = VelocityWidget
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
Font = java_lazy('javax.microedition.lcdui.Font')
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
OpenGLFeatureUtil = java_lazy('org.allbinary.graphics.opengles.OpenGLFeatureUtil')
BasicHud = require('org.allbinary.game.graphics.hud.BasicHud')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
MyFontProcessor = java_lazy('org.allbinary.graphics.font.MyFontProcessor')
MathUtil = java_lazy('org.allbinary.logic.math.MathUtil')
PrimitiveLongSingleton = java_lazy('org.allbinary.logic.math.PrimitiveLongSingleton')
PrimitiveLongUtil = java_lazy('org.allbinary.logic.math.PrimitiveLongUtil')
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
VelocityWidget.__index = VelocityWidget
VelocityWidget.className = 'VelocityWidget'
VelocityWidget.javaClassName = 'org.allbinary.game.layer.hud.basic.VelocityWidget'
setmetatable(VelocityWidget, {__index: BasicHud})
VelocityWidget._init_fields = =>
  self.KILOMETERS_PER_HOUR_STR = {' ', 'k', 'm', '/', 'h'}
  self.totalChars = (self.KILOMETERS_PER_HOUR_STR.n or (#self.KILOMETERS_PER_HOUR_STR))
  if self.velocity == nil
    self.velocity = 0
  if self.maxVelocity == nil
    self.maxVelocity = 0
  self.string_ = PrimitiveLongSingleton.getInstance().ZERO
  self.totalDigits = 1
  if self.powerOfTenVelocity == nil
    self.powerOfTenVelocity = 0
  if self.primitiveLongUtil == nil
    self.primitiveLongUtil = nil
  self.offset = 0
  self.offset2 = 0
  return
VelocityWidget._jinit = (self, powerOfTenVelocity, location, direction, basicColor) ->
  java_super_init(BasicHud, self, location, direction, 2, basicColor)
  VelocityWidget._init_fields(self)
  self.powerOfTenVelocity = powerOfTenVelocity
  self.maxVelocity = powerOfTenVelocity
  self.velocity = 0
  self.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(powerOfTenVelocity)
  self.updateMaxHeight = 14
  return self
VelocityWidget.new = (...) ->
  self = setmetatable({}, VelocityWidget)
  VelocityWidget._jinit(self, ...)
  return self
VelocityWidget.updateMeasurement = (graphics) =>
  font = graphics\getFont()
  self.updateMaxWidth = font\getSize() * (5 + MathUtil.getInstance()\getTotalDigits(self.powerOfTenVelocity) + 1)
  java_super(BasicHud, 'updateMeasurement', 1)(self, graphics)
  self.offset = MyFontProcessor.defaultStringWidth(font, self.primitiveLongUtil\getMaxDigits()) + MyFontProcessor.defaultStringWidth(font, 2)
  self.offset2 = self.offset - MyFontProcessor.defaultStringWidth(font, self.totalDigits) - MyFontProcessor.defaultStringWidth(font, 2)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(VelocityWidget, 'updateMeasurement', 1, jm_fn_3)
VelocityWidget.get = =>
  return self.velocity
java_overload(VelocityWidget, 'get', 0)
VelocityWidget.add = (value) =>
  self\set(self.velocity + value)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityWidget, 'add', 1, jm_fn_4)
VelocityWidget.set = (value) =>
  lastVelocity = self.velocity
  self.velocity = value
  if self.velocity > self.maxVelocity
    self.velocity = 0
  if not rawequal(lastVelocity, self.velocity)
    self.string_ = self.primitiveLongUtil\getCharArray(self.velocity * 18)
    if OpenGLFeatureUtil.getInstance()\isAnyThreed()
      self.totalDigits = self.primitiveLongUtil\getCurrentTotalDigits() + 1
    else
      self.totalDigits = self.primitiveLongUtil\getCurrentTotalDigits()
    self.myFontProcessor = self.updateMyFontProcessor
  return
do
  jm_fn_5 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityWidget, 'set', 1, jm_fn_5)
VelocityWidget.reduce = (value) =>
  self\set(self.velocity - value)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(VelocityWidget, 'reduce', 1, jm_fn_6)
VelocityWidget.paint = (graphics) =>
  java_super(BasicHud, 'paintDXY', 9)(self, graphics, self.string_, 0, self.totalDigits, self.KILOMETERS_PER_HOUR_STR, 0, self.totalChars, self.offset2, self.offset)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(VelocityWidget, 'paint', 1, jm_fn_7)
return VelocityWidget

