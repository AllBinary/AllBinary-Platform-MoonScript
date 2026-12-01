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
-- package org.allbinary.media.image.comparison.motion
TestInputForMotionRectanglesResultsWorker = {}
package.loaded['org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker'] = TestInputForMotionRectanglesResultsWorker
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
Rectangle = java_lazy('java.awt.Rectangle')
InputEvent = java_lazy('java.awt.event.InputEvent')
KeyEvent = java_lazy('java.awt.event.KeyEvent')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
InputRobotFactory = java_lazy('org.allbinary.input.automation.robot.InputRobotFactory')
InputRobotInterface = java_lazy('org.allbinary.input.automation.robot.InputRobotInterface')
TempInputRobotNames = java_lazy('org.allbinary.input.automation.robot.TempInputRobotNames')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
MotionRectanglesResultsListener = require('org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener')
MotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangles')
MotionRectanglesResultsEvent = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent')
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
local java_sleep
java_sleep = (milliseconds) ->
  finish = os.clock() + milliseconds / 1000
  while os.clock() < finish
    nil
  return
TestInputForMotionRectanglesResultsWorker.__index = TestInputForMotionRectanglesResultsWorker
TestInputForMotionRectanglesResultsWorker.className = 'TestInputForMotionRectanglesResultsWorker'
TestInputForMotionRectanglesResultsWorker.javaClassName = 'org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker'
TestInputForMotionRectanglesResultsWorker.java_implements = ' MotionRectanglesResultsListener '
TestInputForMotionRectanglesResultsWorker.java_interfaces = ->
  return {MotionRectanglesResultsListener}
TestInputForMotionRectanglesResultsWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.index == nil
    self.index = 0
  if self.running == nil
    self.running = false
  if self.motionRectanglesVector == nil
    self.motionRectanglesVector = nil
  return
TestInputForMotionRectanglesResultsWorker._jinit = (self) ->
  TestInputForMotionRectanglesResultsWorker._init_fields(self)
  self.motionRectanglesVector = BasicArrayListD.new()
  return self
TestInputForMotionRectanglesResultsWorker.new = (...) ->
  self = setmetatable({}, TestInputForMotionRectanglesResultsWorker)
  TestInputForMotionRectanglesResultsWorker._jinit(self, ...)
  return self
TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector = =>
  return self.motionRectanglesVector
TestInputForMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent = (motionRectanglesImageComparisonResultsEvent) =>
  self\getMotionRectanglesVector()\add(motionRectanglesImageComparisonResultsEvent\getMotionRectangles())
  self\run()
  return
TestInputForMotionRectanglesResultsWorker.onEvent = (allBinaryEventObject) =>
  self\onMotionRectanglesImageComparisonResultsEvent(allBinaryEventObject)
  return
TestInputForMotionRectanglesResultsWorker.isRunning = =>
  return self.running
TestInputForMotionRectanglesResultsWorker.setRunning = (running) =>
  self.running = running
  return
TestInputForMotionRectanglesResultsWorker.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    motionRectangles = self\getMotionRectanglesVector()\get(0)
    motionRectangleVector = motionRectangles\getVector()
    if motionRectangleVector\size() > 0
      rectangle = motionRectangleVector\get(0)
      robotHashtable = InputRobotFactory.getInstance()\get()
      inputTypeNameArray = robotHashtable\keySet()\toArray()
      size = (inputTypeNameArray.n or (#inputTypeNameArray))
      for index = 0, size - 1
        inputTypeNameString = inputTypeNameArray[index + 1]
        inputRobotInterface = robotHashtable\get(inputTypeNameString)
        inputRobotInterface\mouseMoveToTarget(rectangle)
        if rawequal(inputRobotInterface\getName()\compareTo(TempInputRobotNames.DX_NAME), 0)
          inputRobotInterface\mousePress(InputEvent.BUTTON1_MASK)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\mouseRelease(InputEvent.BUTTON1_MASK)
          inputRobotInterface\mousePress(InputEvent.BUTTON2_MASK)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\mouseRelease(InputEvent.BUTTON2_MASK)
          inputRobotInterface\mousePress(InputEvent.BUTTON3_MASK)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\mouseRelease(InputEvent.BUTTON3_MASK)
          inputRobotInterface\keyPress(49)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\keyRelease(49)
          inputRobotInterface\keyPress(50)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\keyRelease(50)
          inputRobotInterface\keyPress(51)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\keyRelease(51)
          inputRobotInterface\keyPress(52)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\keyRelease(52)
          inputRobotInterface\keyPress(112)
          require('java.lang.Thread').sleep(300)
          inputRobotInterface\keyRelease(112)
    self.index = self.index + 1
    self\getMotionRectanglesVector()\remove(motionRectangles)
    self.logUtil\putF(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT(), self, self.commonStrings.RUN)
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
return TestInputForMotionRectanglesResultsWorker

