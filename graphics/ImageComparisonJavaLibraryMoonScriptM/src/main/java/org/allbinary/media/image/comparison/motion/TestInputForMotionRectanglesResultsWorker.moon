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
  if self.index_pTestInputForMotionRectanglesResultsWorker == nil
    self.index_pTestInputForMotionRectanglesResultsWorker = 0
  if self.running_pTestInputForMotionRectanglesResultsWorker == nil
    self.running_pTestInputForMotionRectanglesResultsWorker = false
  if self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker == nil
    self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker = nil
  return
TestInputForMotionRectanglesResultsWorker._jinit = (self) ->
  TestInputForMotionRectanglesResultsWorker._init_fields(self)
  self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker = BasicArrayListD.new()
  return self
TestInputForMotionRectanglesResultsWorker.new = (...) ->
  self = setmetatable({}, TestInputForMotionRectanglesResultsWorker)
  TestInputForMotionRectanglesResultsWorker._jinit(self, ...)
  return self
TestInputForMotionRectanglesResultsWorker.getMotionRectanglesVector = =>
  return self.motionRectanglesVector_pTestInputForMotionRectanglesResultsWorker
TestInputForMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent = (motionRectanglesImageComparisonResultsEvent) =>
  self\getMotionRectanglesVector()\add(motionRectanglesImageComparisonResultsEvent\getMotionRectangles())
  self\run()
  return
TestInputForMotionRectanglesResultsWorker.onEvent = (allBinaryEventObject) =>
  self\onMotionRectanglesImageComparisonResultsEvent(allBinaryEventObject)
  return
TestInputForMotionRectanglesResultsWorker.isRunning = =>
  return self.running_pTestInputForMotionRectanglesResultsWorker
TestInputForMotionRectanglesResultsWorker.setRunning = (running) =>
  self.running_pTestInputForMotionRectanglesResultsWorker = running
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
        if rawequal(((inputRobotInterface\getName() < TempInputRobotNames.DX_NAME and (-1)) or (inputRobotInterface\getName() > TempInputRobotNames.DX_NAME and 1) or 0), 0)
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
    self.index_pTestInputForMotionRectanglesResultsWorker = self.index_pTestInputForMotionRectanglesResultsWorker + (1)
    self\getMotionRectanglesVector()\remove(motionRectangles)
    self.logUtil\putF(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT(), self, self.commonStrings.RUN)
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
return TestInputForMotionRectanglesResultsWorker

