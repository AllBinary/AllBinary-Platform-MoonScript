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
-- package org.allbinary.input.motion.gesture.observer
GameMotionGestureListener = {}
package.loaded['org.allbinary.input.motion.gesture.observer.GameMotionGestureListener'] = GameMotionGestureListener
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
MotionGestureInput = java_lazy('org.allbinary.input.motion.gesture.MotionGestureInput')
TouchMotionGestureFactory = java_lazy('org.allbinary.input.motion.gesture.TouchMotionGestureFactory')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
MotionGestureEventListener = require('org.allbinary.input.motion.gesture.observer.MotionGestureEventListener')
CompleteMotionGestureListenerInterface = java_lazy('org.allbinary.input.motion.gesture.observer.CompleteMotionGestureListenerInterface')
MotionGestureEvent = java_lazy('org.allbinary.input.motion.gesture.observer.MotionGestureEvent')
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
GameMotionGestureListener.__index = GameMotionGestureListener
GameMotionGestureListener.className = 'GameMotionGestureListener'
GameMotionGestureListener.javaClassName = 'org.allbinary.input.motion.gesture.observer.GameMotionGestureListener'
GameMotionGestureListener.java_implements = ' MotionGestureEventListener '
GameMotionGestureListener.java_interfaces = ->
  return {MotionGestureEventListener}
GameMotionGestureListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pGameMotionGestureListener = CommonStrings.getInstance()
  self.motionGestureCollection_pGameMotionGestureListener = BasicArrayListD.new()
  self.touchGestureCollection_pGameMotionGestureListener = BasicArrayListD.new()
  if self.signed_pGameMotionGestureListener == nil
    self.signed_pGameMotionGestureListener = nil
  return
GameMotionGestureListener._jinit = (self, signed) ->
  GameMotionGestureListener._init_fields(self)
  self.logUtil\putF(self.commonStrings_pGameMotionGestureListener.START, self, self.commonStrings_pGameMotionGestureListener.CONSTRUCTOR)
  self.signed_pGameMotionGestureListener = signed
  return self
GameMotionGestureListener.new = (...) ->
  self = setmetatable({}, GameMotionGestureListener)
  GameMotionGestureListener._jinit(self, ...)
  return self
GameMotionGestureListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(self.commonStrings_pGameMotionGestureListener.NOT_IMPLEMENTED, self)
  return
GameMotionGestureListener.onUpMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDownMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onLeftMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onRightMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalDownRightMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalDownLeftMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalUpRightMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onDiagonalUpLeftMotionGestureEvent = (ev) =>
  self\onMotionGestureEvent(ev)
  return
GameMotionGestureListener.onPressedMotionGestureEvent = (ev) =>
  self.touchGestureCollection_pGameMotionGestureListener\add(ev\getMotionGesture())
  return
GameMotionGestureListener.released = (ev) =>
  jm_fn_3 = ->
    self.touchGestureCollection_pGameMotionGestureListener\add(ev\getMotionGesture())
    self.signed_pGameMotionGestureListener\onMotionGestureCompleted(self.touchGestureCollection_pGameMotionGestureListener)
    self.touchGestureCollection_pGameMotionGestureListener\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      stringBuffer = StringMaker.new()
      stringBuffer\append(self.commonStrings_pGameMotionGestureListener.EXCEPTION_LABEL)
      stringBuffer\append(StringUtil.getInstance()\toString(ev\getMotionGesture()))
      self.logUtil\put(require('allbinary_java').to_string(stringBuffer), self, 'release', e)
  if not try_ok
    error(try_error, 0)
  return
GameMotionGestureListener.onScrolledMotionGestureEvent = (motionGestureEvent) =>
  return
GameMotionGestureListener.onMotionGestureEvent = (ev) =>
  jm_fn_4 = ->
    motionGestureInput = ev\getMotionGesture()
    if rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().PRESSED)
      self\onPressedMotionGestureEvent(ev)
    elseif rawequal(motionGestureInput, TouchMotionGestureFactory.getInstance().RELEASED)
      self\released(ev)
    else
      self.motionGestureCollection_pGameMotionGestureListener\add(motionGestureInput)
      self.signed_pGameMotionGestureListener\onMotionGestureCompleted(self.motionGestureCollection_pGameMotionGestureListener)
      self.motionGestureCollection_pGameMotionGestureListener\clear()
      self.touchGestureCollection_pGameMotionGestureListener\clear()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      stringBuffer = StringMaker.new()
      stringBuffer\append(self.commonStrings_pGameMotionGestureListener.EXCEPTION_LABEL)
      stringBuffer\append(StringUtil.getInstance()\toString(ev\getMotionGesture()))
      self.logUtil\put(require('allbinary_java').to_string(stringBuffer), self, 'onMotionGestureEvent', e)
  if not try_ok
    error(try_error, 0)
  return
return GameMotionGestureListener

