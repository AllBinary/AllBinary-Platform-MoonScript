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
TouchScreenFactory = {}
package.loaded['org.allbinary.input.motion.button.TouchScreenFactory'] = TouchScreenFactory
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TouchScreenType = java_lazy('org.allbinary.input.motion.button.TouchScreenType')
TouchScreenTypesFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenTypesFactory')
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
TouchScreenFactory.__index = TouchScreenFactory
TouchScreenFactory.className = 'TouchScreenFactory'
TouchScreenFactory.javaClassName = 'org.allbinary.input.motion.button.TouchScreenFactory'
TouchScreenFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.touch == nil
    self.touch = false
  if self.multiTouch == nil
    self.multiTouch = false
  if self.multiTouchDistinct == nil
    self.multiTouchDistinct = false
  self.touchScreenType = TouchScreenTypesFactory.getInstance().NOTOUCH
  return
TouchScreenFactory._jinit = (self) ->
  TouchScreenFactory._init_fields(self)
  jm_fn_3 = ->
    self\setTouch(true)
    self\setMultiTouch(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    self.logUtil\put(commonStrings.EXCEPTION, TouchScreenFactory.SINGLETON, commonStrings.GET_INSTANCE, e)
  return self
TouchScreenFactory.new = (...) ->
  self = setmetatable({}, TouchScreenFactory)
  TouchScreenFactory._jinit(self, ...)
  return self
TouchScreenFactory.getInstance = ->
  return TouchScreenFactory.SINGLETON
TouchScreenFactory.setMultiTouch = (multiTouch) =>
  self.multiTouch = multiTouch
  return
TouchScreenFactory.isMultiTouch = =>
  return self.multiTouch
TouchScreenFactory.setTouch = (touch) =>
  self.touch = touch
  return
TouchScreenFactory.isTouch = =>
  return self.touch
TouchScreenFactory.setMultiTouchDistinct = (multiTouchDistinct) =>
  self.multiTouchDistinct = multiTouchDistinct
  return
TouchScreenFactory.isMultiTouchDistinct = =>
  return self.multiTouchDistinct
TouchScreenFactory.setTouchScreenType = (touchScreenType) =>
  self.touchScreenType = touchScreenType
  return
TouchScreenFactory.getTouchScreenType = =>
  return self.touchScreenType
TouchScreenFactory.toString = =>
  stringBuffer = StringMaker.new()
  stringBuffer\append('TouchScreen: ')
  stringBuffer\appendboolean(self\isTouch())
  stringBuffer\append(' MultiTouch: ')
  stringBuffer\appendboolean(self\isMultiTouch())
  stringBuffer\append(' Distinct MultiTouch: ')
  stringBuffer\appendboolean(self\isMultiTouchDistinct())
  stringBuffer\append(' TouchScreenType: ')
  stringBuffer\append(StringUtil.getInstance()\toString(self\getTouchScreenType()))
  return tostring(stringBuffer)
TouchScreenFactory.__tostring = (self) ->
  return self\toString()
TouchScreenFactory.SINGLETON = TouchScreenFactory.new()
return TouchScreenFactory

