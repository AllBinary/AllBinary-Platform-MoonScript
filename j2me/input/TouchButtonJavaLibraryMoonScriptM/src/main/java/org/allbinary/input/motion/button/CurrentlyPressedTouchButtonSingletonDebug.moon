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
-- package org.allbinary.input.motion.button
CurrentlyPressedTouchButtonSingletonDebug = {}
package.loaded['org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug'] = CurrentlyPressedTouchButtonSingletonDebug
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
GPoint = java_lazy('org.allbinary.graphics.GPoint')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CurrentlyPressedTouchButtonSingleton = require('org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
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
CurrentlyPressedTouchButtonSingletonDebug.__index = CurrentlyPressedTouchButtonSingletonDebug
CurrentlyPressedTouchButtonSingletonDebug.className = 'CurrentlyPressedTouchButtonSingletonDebug'
CurrentlyPressedTouchButtonSingletonDebug.javaClassName = 'org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug'
setmetatable(CurrentlyPressedTouchButtonSingletonDebug, {__index: CurrentlyPressedTouchButtonSingleton})
CurrentlyPressedTouchButtonSingletonDebug._init_fields = =>
  self.string_ = StringUtil.getInstance().EMPTY_STRING
  self.listString = StringUtil.getInstance().EMPTY_STRING
  self.appendText = StringUtil.getInstance().EMPTY_STRING
  self.PRESSED_AND_FIRED = 'pressed & fired'
  self.PRESSED_AND_NOT_FIRED = 'pressed in button but not fired'
  self.ASSOCIATED_RELEASED_AND_FIRED = 'assoc. rel & fired'
  self.RELEASED_AND_FIRED = 'rel & fired 1'
  self.RELEASED_AND_FIRED_2 = 'rel & fired 2'
  self.RELEASED_AND_NOT_FIRED = 'rel & not fired'
  return
CurrentlyPressedTouchButtonSingletonDebug._jinit = (self) ->
  java_super_init(CurrentlyPressedTouchButtonSingleton, self)
  CurrentlyPressedTouchButtonSingletonDebug._init_fields(self)
  return self
CurrentlyPressedTouchButtonSingletonDebug.new = ->
  return CurrentlyPressedTouchButtonSingletonDebug._jinit(setmetatable({}, CurrentlyPressedTouchButtonSingletonDebug))
CurrentlyPressedTouchButtonSingletonDebug.getInstance = ->
  return CurrentlyPressedTouchButtonSingletonDebug.instanceC
CurrentlyPressedTouchButtonSingletonDebug.appendTouchButtonInput = (append, touchButtonInput) =>
  stringBuffer = StringMaker.new()
  stringBuffer\append(tostring(touchButtonInput))
  stringBuffer\append(CommonSeps.getInstance().SPACE)
  stringBuffer\append(append)
  self.appendText = tostring(stringBuffer)
  self.string_ = tostring(StringMaker.new()\append(self.listString)\append(self.appendText))
  return
do
  jm_fn_3 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'appendTouchButtonInput', 2, jm_fn_3)
CurrentlyPressedTouchButtonSingletonDebug.append = (append) =>
  self.appendText = tostring(StringMaker.new()\append(self.appendText)\append(append))
  self.string_ = tostring(StringMaker.new()\append(self.listString)\append(self.appendText))
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'append', 1, jm_fn_4)
CurrentlyPressedTouchButtonSingletonDebug.clearLog = (x, y) =>
  self.appendText = tostring(StringMaker.new()\append(GPoint.toStringStatic(x, y, 0))\append(CommonSeps.getInstance().SPACE))
  self.string_ = tostring(StringMaker.new()\append(self.listString)\append(self.appendText))
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and type(java_a2) == 'number'
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'clearLog', 2, jm_fn_5)
CurrentlyPressedTouchButtonSingletonDebug.releaseAndNotFired = =>
  self\append(self.RELEASED_AND_NOT_FIRED)
  return
java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'releaseAndNotFired', 0)
CurrentlyPressedTouchButtonSingletonDebug.releaseAndFired = (touchButtonInput) =>
  self\appendTouchButtonInput(self.RELEASED_AND_FIRED, touchButtonInput)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'releaseAndFired', 1, jm_fn_6)
CurrentlyPressedTouchButtonSingletonDebug.releaseAndFired2 = (touchButtonInput) =>
  self\appendTouchButtonInput(self.RELEASED_AND_FIRED_2, touchButtonInput)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'releaseAndFired2', 1, jm_fn_7)
CurrentlyPressedTouchButtonSingletonDebug.releaseAndFiredAssociated = (touchButtonInput) =>
  self\appendTouchButtonInput(self.ASSOCIATED_RELEASED_AND_FIRED, touchButtonInput)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'releaseAndFiredAssociated', 1, jm_fn_8)
CurrentlyPressedTouchButtonSingletonDebug.pressedAndFired = (touchButtonInput) =>
  self\appendTouchButtonInput(self.PRESSED_AND_FIRED, touchButtonInput)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'pressedAndFired', 1, jm_fn_9)
CurrentlyPressedTouchButtonSingletonDebug.pressedAndNotFired = (touchButtonInput) =>
  self\appendTouchButtonInput(self.PRESSED_AND_NOT_FIRED, touchButtonInput)
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'pressedAndNotFired', 1, jm_fn_10)
CurrentlyPressedTouchButtonSingletonDebug.removeAt = (index) =>
  touchButtonInput = java_super(CurrentlyPressedTouchButtonSingleton, 'removeAt', 1)(self, index)
  self.listString = tostring(self.list)
  self.string_ = tostring(StringMaker.new()\append(self.listString)\append(self.appendText))
  return touchButtonInput
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'removeAt', 1, jm_fn_11)
CurrentlyPressedTouchButtonSingletonDebug.remove = (touchButtonInput) =>
  isRemoved = java_super(CurrentlyPressedTouchButtonSingleton, 'remove', 1)(self, touchButtonInput)
  self.listString = tostring(self.list)
  self.string_ = tostring(StringMaker.new()\append(self.listString)\append(self.appendText))
  return isRemoved
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'remove', 1, jm_fn_12)
CurrentlyPressedTouchButtonSingletonDebug.add = (touchButtonInput) =>
  java_super(CurrentlyPressedTouchButtonSingleton, 'add', 1)(self, touchButtonInput)
  self.listString = tostring(self.list)
  self.string_ = tostring(StringMaker.new()\append(self.listString)\append(self.appendText))
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TouchButtonInput'))
  java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'add', 1, jm_fn_13)
CurrentlyPressedTouchButtonSingletonDebug.toString = =>
  return self.string_
java_overload(CurrentlyPressedTouchButtonSingletonDebug, 'toString', 0)
CurrentlyPressedTouchButtonSingletonDebug.__tostring = (self) ->
  return self\toString()
CurrentlyPressedTouchButtonSingletonDebug.instanceC = CurrentlyPressedTouchButtonSingletonDebug.new()
return CurrentlyPressedTouchButtonSingletonDebug

