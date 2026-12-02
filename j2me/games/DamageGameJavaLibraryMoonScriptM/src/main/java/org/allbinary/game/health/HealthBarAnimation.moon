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
-- package org.allbinary.game.health
HealthBarAnimation = {}
package.loaded['org.allbinary.game.health.HealthBarAnimation'] = HealthBarAnimation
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
Animation = require('org.allbinary.animation.Animation')
BasicHudFactory = java_lazy('org.allbinary.game.graphics.hud.BasicHudFactory')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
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
HealthBarAnimation.__index = HealthBarAnimation
HealthBarAnimation.className = 'HealthBarAnimation'
HealthBarAnimation.javaClassName = 'org.allbinary.game.health.HealthBarAnimation'
setmetatable(HealthBarAnimation, {__index: Animation})
HealthBarAnimation._init_fields = =>
  self.basicColorFactory = BasicColorFactory.getInstance()
  if self.x2 == nil
    self.x2 = 0
  if self.thickness == nil
    self.thickness = 0
  if self.location == nil
    self.location = 0
  if self.allbinaryLayer == nil
    self.allbinaryLayer = nil
  return
HealthBarAnimation._jinit = (self, layerInterface, location) ->
  java_super_init(Animation, self)
  HealthBarAnimation._init_fields(self)
  self.allbinaryLayer = layerInterface
  self.location = location
  basicHudFactory = BasicHudFactory.getInstance()
  if (not rawequal(self.location, basicHudFactory.TOPLEFT)) and (not rawequal(self.location, basicHudFactory.BOTTOMLEFT))
    error(require('java.lang.Exception').new('Location Not Valid'), 0)
  if layerInterface\getWidth() > 40
    self.thickness = 3
  elseif layerInterface\getWidth() > 20
    self.thickness = 2
  else
    self.thickness = 1
  return self
HealthBarAnimation.new = (...) ->
  self = setmetatable({}, HealthBarAnimation)
  HealthBarAnimation._jinit(self, ...)
  return self
HealthBarAnimation.onHealthChange = (newX2) =>
  self.x2 = newX2
  quarter = (((self.allbinaryLayer\getWidth()) // (1 << (2))))
  if self.x2 > quarter * 3
    self.basicColor = self.basicColorFactory.GREEN
    self.colorP = require('allbinary_java').number_value(self.basicColor, 'intValue')
  elseif self.x2 > quarter * 2
    self.basicColor = self.basicColorFactory.YELLOW
    self.colorP = require('allbinary_java').number_value(self.basicColor, 'intValue')
  elseif self.x2 > quarter
    self.basicColor = self.basicColorFactory.ORANGE
    self.colorP = require('allbinary_java').number_value(self.basicColor, 'intValue')
  else
    self.basicColor = self.basicColorFactory.RED
    self.colorP = require('allbinary_java').number_value(self.basicColor, 'intValue')
  return
do
  jm_fn_4 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(HealthBarAnimation, 'onHealthChange', 1, jm_fn_4)
HealthBarAnimation.getY = =>
  basicHudFactory = BasicHudFactory.getInstance()
  if rawequal(self.location, basicHudFactory.TOPLEFT)
    return self.allbinaryLayer\getViewPosition()\getY() - 4
  elseif rawequal(self.location, basicHudFactory.BOTTOMLEFT)
    return self.allbinaryLayer\getViewPosition()\getY2() + 4
  return -1
java_overload(HealthBarAnimation, 'getY', 0)
return HealthBarAnimation

