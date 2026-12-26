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
TouchButtonRecognizer = {}
package.loaded['org.allbinary.input.motion.button.TouchButtonRecognizer'] = TouchButtonRecognizer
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
DownGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.DownGameKeyEventHandler')
GameKeyEvent = java_lazy('org.allbinary.game.input.event.GameKeyEvent')
UpGameKeyEventHandler = java_lazy('org.allbinary.game.input.event.UpGameKeyEventHandler')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
Rectangle = java_lazy('org.allbinary.graphics.Rectangle')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
RectangleCollisionUtil = java_lazy('org.allbinary.math.RectangleCollisionUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicTouchInputFactory = java_lazy('org.allbinary.input.motion.button.BasicTouchInputFactory')
CurrentlyPressedTouchButtonSingleton = java_lazy('org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton')
MultitouchReleaseHelper = java_lazy('org.allbinary.input.motion.button.MultitouchReleaseHelper')
ReleaseHelper = java_lazy('org.allbinary.input.motion.button.ReleaseHelper')
TouchButton = java_lazy('org.allbinary.input.motion.button.TouchButton')
TouchButtonFactory = java_lazy('org.allbinary.input.motion.button.TouchButtonFactory')
TouchButtonInput = java_lazy('org.allbinary.input.motion.button.TouchButtonInput')
TouchScreenFactory = java_lazy('org.allbinary.input.motion.button.TouchScreenFactory')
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
TouchButtonRecognizer.__index = TouchButtonRecognizer
TouchButtonRecognizer.className = 'TouchButtonRecognizer'
TouchButtonRecognizer.javaClassName = 'org.allbinary.input.motion.button.TouchButtonRecognizer'
TouchButtonRecognizer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.rectangleCollisionUtil_pTouchButtonRecognizer = RectangleCollisionUtil.getInstance()
  self.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance()
  self.downGameKeyEventHandler_pTouchButtonRecognizer = DownGameKeyEventHandler.getInstance()
  self.lastPressedTouchButtonInput_pTouchButtonRecognizer = BasicTouchInputFactory.getInstance().NONE
  self.currentlyPressedTouchButtonSingleton = CurrentlyPressedTouchButtonSingleton.getInstance()
  if self.releaseHelper_pTouchButtonRecognizer == nil
    self.releaseHelper_pTouchButtonRecognizer = nil
  return
TouchButtonRecognizer._jinit = (self) ->
  TouchButtonRecognizer._init_fields(self)
  if TouchScreenFactory.getInstance()\isMultiTouch()
    self.releaseHelper_pTouchButtonRecognizer = MultitouchReleaseHelper.new(self)
  else
    self.releaseHelper_pTouchButtonRecognizer = ReleaseHelper.new(self)
  return self
TouchButtonRecognizer.new = (...) ->
  self = setmetatable({}, TouchButtonRecognizer)
  TouchButtonRecognizer._jinit(self, ...)
  return self
TouchButtonRecognizer.processRelease = (touchButtonInput, deviceId) =>
  self.releaseHelper_pTouchButtonRecognizer\release(touchButtonInput, deviceId)
  gameKeyEvent = touchButtonInput\getGameKeyEvent()
  self.upGameKeyEventHandler\fireEvent(gameKeyEvent)
  self.upGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
  self.currentlyPressedTouchButtonSingleton\remove(touchButtonInput)
  return
TouchButtonRecognizer.releaseTouchButtonInput = (x, y, deviceId) =>
  touchButtonInput = self.lastPressedTouchButtonInput_pTouchButtonRecognizer
  if self.currentlyPressedTouchButtonSingleton\contains(touchButtonInput)
    self.lastPressedTouchButtonInput_pTouchButtonRecognizer = BasicTouchInputFactory.getInstance().NONE
    self\processRelease(touchButtonInput, deviceId)
    return true
  else
    list = TouchButtonFactory.getInstance()\getList()
    rectangle = nil
    point = nil
    touchButton = nil
    for index = list\size() - 1, 0, -1
      touchButton = list.objectArray[index + 1]
      rectangle = touchButton\getRectangle()
      point = rectangle\getPoint()
      if self.rectangleCollisionUtil_pTouchButtonRecognizer\isInside(point\getX(), point\getY(), rectangle\getMaxX(), rectangle\getMaxY(), x, y)
        touchButtonInput = touchButton\getTouchButtonInput()
        self\processRelease(touchButtonInput, deviceId)
        return true
  return false
TouchButtonRecognizer.pressTouchButtonInput = (x, y, deviceId) =>
  list = TouchButtonFactory.getInstance()\getList()
  rectangle = nil
  point = nil
  touchButton = nil
  touchButtonInput = nil
  gameKeyEvent = nil
  for index = list\size() - 1, 0, -1
    touchButton = list.objectArray[index + 1]
    rectangle = touchButton\getRectangle()
    point = rectangle\getPoint()
    if self.rectangleCollisionUtil_pTouchButtonRecognizer\isInside(point\getX(), point\getY(), rectangle\getMaxX(), rectangle\getMaxY(), x, y)
      touchButtonInput = touchButton\getTouchButtonInput()
      if not (self.currentlyPressedTouchButtonSingleton\contains(touchButtonInput))
        self.releaseHelper_pTouchButtonRecognizer\release(touchButtonInput, deviceId)
        self.lastPressedTouchButtonInput_pTouchButtonRecognizer = touchButtonInput
        self.currentlyPressedTouchButtonSingleton\add(touchButtonInput)
        gameKeyEvent = touchButtonInput\getGameKeyEvent()
        self.downGameKeyEventHandler_pTouchButtonRecognizer\fireEvent(gameKeyEvent)
        self.downGameKeyEventHandler_pTouchButtonRecognizer\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
      return true
  return false
return TouchButtonRecognizer

