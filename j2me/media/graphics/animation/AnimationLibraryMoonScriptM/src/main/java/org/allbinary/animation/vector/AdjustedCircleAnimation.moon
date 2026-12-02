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
-- package org.allbinary.animation.vector
AdjustedCircleAnimation = {}
package.loaded['org.allbinary.animation.vector.AdjustedCircleAnimation'] = AdjustedCircleAnimation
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
Graphics = java_lazy('javax.microedition.lcdui.Graphics')
AndroidUtil = java_lazy('org.allbinary.AndroidUtil')
BasicColor = java_lazy('org.allbinary.graphics.color.BasicColor')
CircleAnimation = require('org.allbinary.animation.vector.CircleAnimation')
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
AdjustedCircleAnimation.__index = AdjustedCircleAnimation
AdjustedCircleAnimation.className = 'AdjustedCircleAnimation'
AdjustedCircleAnimation.javaClassName = 'org.allbinary.animation.vector.AdjustedCircleAnimation'
setmetatable(AdjustedCircleAnimation, {__index: CircleAnimation})
AdjustedCircleAnimation._init_fields = =>
  if self.xAdjustment == nil
    self.xAdjustment = 0
  if self.yAdjustment == nil
    self.yAdjustment = 0
  return
AdjustedCircleAnimation.createAnimation = (width, height, xAdjustment, yAdjustment, basicColor) ->
  adjustedCircleAnimation = AdjustedCircleAnimation.new(width, height, basicColor)
  adjustedCircleAnimation\initXY(xAdjustment, yAdjustment)
  return adjustedCircleAnimation
AdjustedCircleAnimation.createW = (width, height, innerWidth, basicColor) ->
  adjustedCircleAnimation = AdjustedCircleAnimation.new(width, height, basicColor)
  adjustedCircleAnimation\init(innerWidth)
  return adjustedCircleAnimation
AdjustedCircleAnimation._jinit = (self, width, height, basicColor) ->
  java_super_init(CircleAnimation, self, width, height, basicColor)
  AdjustedCircleAnimation._init_fields(self)
  return self
AdjustedCircleAnimation.new = (...) ->
  self = setmetatable({}, AdjustedCircleAnimation)
  AdjustedCircleAnimation._jinit(self, ...)
  return self
AdjustedCircleAnimation.initXY = (xAdjustment, yAdjustment) =>
  self.xAdjustment = xAdjustment
  self.yAdjustment = yAdjustment
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(AdjustedCircleAnimation, 'initXY', 2, jm_fn_3)
AdjustedCircleAnimation.init = (innerWidth) =>
  if AndroidUtil.isAndroid()
    widthPortion = (java_idiv(((java_idiv(innerWidth, 3)) * 10), 7))
    self.xAdjustment = (-(((self.width) // (1 << (1))))) - widthPortion
    self.yAdjustment = self.xAdjustment
  else
    self.xAdjustment = (-(((self.width) // (1 << (1))))) - innerWidth
    self.yAdjustment = self.xAdjustment
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(AdjustedCircleAnimation, 'init', 1, jm_fn_4)
AdjustedCircleAnimation.paintXY = (graphics, x, y) =>
  self.basicSetColorUtil\setBasicColorP3(graphics, self\getBasicColorP(), self\getColor())
  graphics\drawArc(x + self.xAdjustment, y + self.yAdjustment, self.width, self.height, 0, self.TOTAL_ANGLE)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics')) and type(java_a2) == 'number' and type(java_a3) == 'number'
  java_overload(AdjustedCircleAnimation, 'paintXY', 3, jm_fn_5)
return AdjustedCircleAnimation

