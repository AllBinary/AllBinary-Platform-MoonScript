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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TouchScreenType = java_lazy('org.allbinary.input.motion.button.TouchScreenType')
TouchScreenTypesFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenTypesFactory')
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
TouchScreenFactory.__index = TouchScreenFactory
TouchScreenFactory.className = 'TouchScreenFactory'
TouchScreenFactory.javaClassName = 'org.allbinary.input.motion.button.TouchScreenFactory'
TouchScreenFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.touch_pTouchScreenFactory == nil
    self.touch_pTouchScreenFactory = false
  if self.multiTouch_pTouchScreenFactory == nil
    self.multiTouch_pTouchScreenFactory = false
  if self.multiTouchDistinct_pTouchScreenFactory == nil
    self.multiTouchDistinct_pTouchScreenFactory = false
  self.touchScreenType_pTouchScreenFactory = TouchScreenTypesFactory.getInstance().NOTOUCH
  return
TouchScreenFactory._jinit = (self) ->
  TouchScreenFactory._init_fields(self)
  jm_fn_3 = ->
    self\setTouch(true)
    self\setMultiTouch(false)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, TouchScreenFactory.SINGLETON, commonStrings.GET_INSTANCE, e)
  if not try_ok
    error(try_error, 0)
  return self
TouchScreenFactory.new = (...) ->
  self = setmetatable({}, TouchScreenFactory)
  TouchScreenFactory._jinit(self, ...)
  return self
TouchScreenFactory.getInstance = ->
  return TouchScreenFactory.SINGLETON
TouchScreenFactory.setMultiTouch = (multiTouch) =>
  self.multiTouch_pTouchScreenFactory = multiTouch
  return
TouchScreenFactory.isMultiTouch = =>
  return self.multiTouch_pTouchScreenFactory
TouchScreenFactory.setTouch = (touch) =>
  self.touch_pTouchScreenFactory = touch
  return
TouchScreenFactory.isTouch = =>
  return self.touch_pTouchScreenFactory
TouchScreenFactory.setMultiTouchDistinct = (multiTouchDistinct) =>
  self.multiTouchDistinct_pTouchScreenFactory = multiTouchDistinct
  return
TouchScreenFactory.isMultiTouchDistinct = =>
  return self.multiTouchDistinct_pTouchScreenFactory
TouchScreenFactory.setTouchScreenType = (touchScreenType) =>
  self.touchScreenType_pTouchScreenFactory = touchScreenType
  return
TouchScreenFactory.getTouchScreenType = =>
  return self.touchScreenType_pTouchScreenFactory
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
  return require('allbinary_java').to_string(stringBuffer)
TouchScreenFactory.__tostring = (self) ->
  return self\toString()
TouchScreenFactory.SINGLETON = TouchScreenFactory.new()
return TouchScreenFactory

