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
TouchButtonRecognizer.__index = TouchButtonRecognizer
TouchButtonRecognizer.className = 'TouchButtonRecognizer'
TouchButtonRecognizer.javaClassName = 'org.allbinary.input.motion.button.TouchButtonRecognizer'
TouchButtonRecognizer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
  self.upGameKeyEventHandler = UpGameKeyEventHandler.getInstance()
  self.downGameKeyEventHandler = DownGameKeyEventHandler.getInstance()
  self.lastPressedTouchButtonInput = BasicTouchInputFactory.getInstance().NONE
  self.currentlyPressedTouchButtonSingleton = CurrentlyPressedTouchButtonSingleton.getInstance()
  if self.releaseHelper == nil
    self.releaseHelper = nil
  return
TouchButtonRecognizer._jinit = (self) ->
  TouchButtonRecognizer._init_fields(self)
  if TouchScreenFactory.getInstance()\isMultiTouch()
    self.releaseHelper = MultitouchReleaseHelper.new(self)
  else
    self.releaseHelper = ReleaseHelper.new(self)
  return self
TouchButtonRecognizer.new = (...) ->
  self = setmetatable({}, TouchButtonRecognizer)
  TouchButtonRecognizer._jinit(self, ...)
  return self
TouchButtonRecognizer.processRelease = (touchButtonInput, deviceId) =>
  self.releaseHelper\release(touchButtonInput, deviceId)
  gameKeyEvent = touchButtonInput\getGameKeyEvent()
  self.upGameKeyEventHandler\fireEvent(gameKeyEvent)
  self.upGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
  self.currentlyPressedTouchButtonSingleton\remove(touchButtonInput)
  return
TouchButtonRecognizer.releaseTouchButtonInput = (x, y, deviceId) =>
  touchButtonInput = self.lastPressedTouchButtonInput
  if self.currentlyPressedTouchButtonSingleton\contains(touchButtonInput)
    self.lastPressedTouchButtonInput = BasicTouchInputFactory.getInstance().NONE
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
      if self.rectangleCollisionUtil\isInside(point\getX(), point\getY(), rectangle\getMaxX(), rectangle\getMaxY(), x, y)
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
    if self.rectangleCollisionUtil\isInside(point\getX(), point\getY(), rectangle\getMaxX(), rectangle\getMaxY(), x, y)
      touchButtonInput = touchButton\getTouchButtonInput()
      if not (self.currentlyPressedTouchButtonSingleton\contains(touchButtonInput))
        self.releaseHelper\release(touchButtonInput, deviceId)
        self.lastPressedTouchButtonInput = touchButtonInput
        self.currentlyPressedTouchButtonSingleton\add(touchButtonInput)
        gameKeyEvent = touchButtonInput\getGameKeyEvent()
        self.downGameKeyEventHandler\fireEvent(gameKeyEvent)
        self.downGameKeyEventHandler\getInstanceForDevice(deviceId)\fireEvent(gameKeyEvent)
      return true
  return false
return TouchButtonRecognizer

