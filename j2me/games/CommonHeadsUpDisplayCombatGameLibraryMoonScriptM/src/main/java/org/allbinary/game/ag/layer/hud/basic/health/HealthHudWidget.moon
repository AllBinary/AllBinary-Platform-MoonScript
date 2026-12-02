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
-- package org.allbinary.game.ag.layer.hud.basic.health
HealthHudWidget = {}
package.loaded['org.allbinary.game.ag.layer.hud.basic.health.HealthHudWidget'] = HealthHudWidget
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
Animation = java_lazy('org.allbinary.animation.Animation')
BasicHud = require('org.allbinary.game.graphics.hud.BasicHud')
Health = java_lazy('org.allbinary.game.health.Health')
HealthListenerInterface = java_lazy('org.allbinary.game.health.HealthListenerInterface')
BasicColorFactory = java_lazy('org.allbinary.graphics.color.BasicColorFactory')
PaintableInterface = java_lazy('org.allbinary.graphics.paint.PaintableInterface')
GameTickTimeDelayHelper = java_lazy('org.allbinary.time.GameTickTimeDelayHelper')
GameTickTimeDelayHelperFactory = java_lazy('org.allbinary.time.GameTickTimeDelayHelperFactory')
NoTimeDelayHelper = java_lazy('org.allbinary.time.NoTimeDelayHelper')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
HealthHudWidget.__index = HealthHudWidget
HealthHudWidget.className = 'HealthHudWidget'
HealthHudWidget.javaClassName = 'org.allbinary.game.ag.layer.hud.basic.health.HealthHudWidget'
setmetatable(HealthHudWidget, {__index: BasicHud})
HealthHudWidget.java_implements = ' PaintableInterface HealthListenerInterface '
HealthHudWidget.java_interfaces = ->
  return {PaintableInterface, HealthListenerInterface}
HealthHudWidget._init_fields = =>
  if self.healthScale == nil
    self.healthScale = 0
  if self.animationInterface == nil
    self.animationInterface = nil
  if self.healthInterface == nil
    self.healthInterface = nil
  if self.max == nil
    self.max = 0
  if self.xArray == nil
    self.xArray = nil
  self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance()
  self.timeDelayHelper = NoTimeDelayHelper.SINGLETON
  self.slowBeatTimeDelayHelper = TimeDelayHelper.new(1280)
  self.mediumBeatTimeDelayHelper = TimeDelayHelper.new(640)
  self.fastBeatTimeDelayHelper = TimeDelayHelper.new(320)
  return
HealthHudWidget._jinit = (self, animationInterface, healthInterface, location, direction) ->
  java_super_init(BasicHud, self, location, direction, 2, BasicColorFactory.getInstance().WHITE)
  HealthHudWidget._init_fields(self)
  self.animationInterface = animationInterface
  self.healthInterface = healthInterface
  self.healthInterface\addListener(self)
  self.healthScale = (self.healthInterface\getMaxHealth() / 6) + 1
  self\onHealthChange()
  self.updateMaxWidth = healthInterface\getMaxHealth() * 16
  self.updateMaxHeight = 16
  self.xArray = java_typed_array('I', java_new_array(0, 30))
  self\update()
  return self
HealthHudWidget.new = (...) ->
  self = setmetatable({}, HealthHudWidget)
  HealthHudWidget._jinit(self, ...)
  return self
HealthHudWidget.update = =>
  if not rawequal(self.xArray, nil)
    for index = 0, (self.xArray.n or (#self.xArray)) - 1
      self.xArray[index + 1] = self\getX() + (index * 16)
  return
java_overload(HealthHudWidget, 'update', 0)
HealthHudWidget.setX = (x) =>
  java_super(BasicHud, 'setX', 1)(self, x)
  self\update()
  return
do
  jm_fn_3 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(HealthHudWidget, 'setX', 1, jm_fn_3)
HealthHudWidget.onHealthChange = =>
  self.max = (self.healthInterface\getHealth() / self.healthScale)
  self.timeDelayHelper = NoTimeDelayHelper.SINGLETON
  if self.max <= 1 and self.healthInterface\isAlive()
    self.max = 1
    if self.healthScale - self.healthInterface\getHealth() > java_idiv((self.healthScale * 2), 3)
      self.timeDelayHelper = self.slowBeatTimeDelayHelper
    elseif self.healthScale - self.healthInterface\getHealth() > java_idiv(self.healthScale, 3)
      self.timeDelayHelper = self.mediumBeatTimeDelayHelper
    else
      self.timeDelayHelper = self.fastBeatTimeDelayHelper
  return
java_overload(HealthHudWidget, 'onHealthChange', 0)
HealthHudWidget.paint = (graphics) =>
  self.myFontProcessor\process(graphics)
  for index = 0, self.max - 1
    if self.timeDelayHelper\isTime(self.gameTickTimeDelayHelper.startTime)
      self.animationInterface\paintXY(graphics, self.xArray[index + 1], self\getY())
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HealthHudWidget, 'paint', 1, jm_fn_4)
HealthHudWidget.paintThreed = (graphics) =>
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Graphics'))
  java_overload(HealthHudWidget, 'paintThreed', 1, jm_fn_5)
return HealthHudWidget

