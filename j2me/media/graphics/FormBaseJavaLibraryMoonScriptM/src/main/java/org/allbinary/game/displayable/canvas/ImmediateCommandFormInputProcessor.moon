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
-- package org.allbinary.game.displayable.canvas
ImmediateCommandFormInputProcessor = {}
package.loaded['org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor'] = ImmediateCommandFormInputProcessor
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
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
CommandFormInputProcessor = require('org.allbinary.game.displayable.canvas.CommandFormInputProcessor')
GameCommandCanvas = java_lazy('org.allbinary.game.displayable.canvas.GameCommandCanvas')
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
ImmediateCommandFormInputProcessor.__index = ImmediateCommandFormInputProcessor
ImmediateCommandFormInputProcessor.className = 'ImmediateCommandFormInputProcessor'
ImmediateCommandFormInputProcessor.javaClassName = 'org.allbinary.game.displayable.canvas.ImmediateCommandFormInputProcessor'
setmetatable(ImmediateCommandFormInputProcessor, {__index: CommandFormInputProcessor})
ImmediateCommandFormInputProcessor._init_fields = =>
  self.timeHelper = TimeDelayHelper.new(25)
  if self.gameCommandCanvas == nil
    self.gameCommandCanvas = nil
  return
ImmediateCommandFormInputProcessor._jinit = (self, gameKeyEventList, playerInputId, gameCommandCanvas, form) ->
  java_super_init(CommandFormInputProcessor, self, gameKeyEventList, playerInputId, gameCommandCanvas, form)
  ImmediateCommandFormInputProcessor._init_fields(self)
  self.gameCommandCanvas = gameCommandCanvas
  return self
ImmediateCommandFormInputProcessor.new = (...) ->
  self = setmetatable({}, ImmediateCommandFormInputProcessor)
  ImmediateCommandFormInputProcessor._jinit(self, ...)
  return self
ImmediateCommandFormInputProcessor.onPressGameKeyEvent = (gameKeyEvent) =>
  jm_fn_3 = ->
    java_super(CommandFormInputProcessor, 'onPressGameKeyEvent', 1)(self, gameKeyEvent)
    if self.timeHelper\isTimeTNT()
      self\processInputList()
      self.gameCommandCanvas.repaintBehavior\onChangeRepaint(self\getCanvas())
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.ON_PRESS_GAME_KEY, e)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKeyEvent'))
  java_overload(ImmediateCommandFormInputProcessor, 'onPressGameKeyEvent', 1, jm_fn_4)
ImmediateCommandFormInputProcessor.onDownGameKeyEvent = (gameKeyEvent) =>
  jm_fn_5 = ->
    java_super(CommandFormInputProcessor, 'onDownGameKeyEvent', 1)(self, gameKeyEvent)
    if self.timeHelper\isTimeTNT()
      self\processInputList()
      self.gameCommandCanvas.repaintBehavior\onChangeRepaint(self\getCanvas())
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.ON_DOWN_GAME_KEY, e)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKeyEvent'))
  java_overload(ImmediateCommandFormInputProcessor, 'onDownGameKeyEvent', 1, jm_fn_6)
ImmediateCommandFormInputProcessor.onUpGameKeyEvent = (gameKeyEvent) =>
  jm_fn_7 = ->
    java_super(CommandFormInputProcessor, 'onUpGameKeyEvent', 1)(self, gameKeyEvent)
    if self.timeHelper\isTimeTNT()
      self\processInputList()
      self.gameCommandCanvas.repaintBehavior\onChangeRepaint(self\getCanvas())
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.gameInputStrings.ON_UP_GAME_KEY, e)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GameKeyEvent'))
  java_overload(ImmediateCommandFormInputProcessor, 'onUpGameKeyEvent', 1, jm_fn_8)
ImmediateCommandFormInputProcessor.onMotionGestureEvent = (motionGestureEvent) =>
  jm_fn_9 = ->
    java_super(CommandFormInputProcessor, 'onMotionGestureEvent', 1)(self, motionGestureEvent)
    if self.timeHelper\isTimeTNT()
      self\processInputList()
      self.gameCommandCanvas.repaintBehavior\onChangeRepaint(self\getCanvas())
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'onMotionGestureEvent', e)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MotionGestureEvent'))
  java_overload(ImmediateCommandFormInputProcessor, 'onMotionGestureEvent', 1, jm_fn_10)
return ImmediateCommandFormInputProcessor

