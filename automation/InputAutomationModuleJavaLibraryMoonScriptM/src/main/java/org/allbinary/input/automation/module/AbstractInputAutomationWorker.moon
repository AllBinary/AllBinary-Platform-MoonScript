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
-- package org.allbinary.input.automation.module
AbstractInputAutomationWorker = {}
package.loaded['org.allbinary.input.automation.module.AbstractInputAutomationWorker'] = AbstractInputAutomationWorker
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
CaptureWorkerInterface = java_lazy('org.allbinary.input.media.image.capture.CaptureWorkerInterface')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ImageComparisonWorker = java_lazy('org.allbinary.media.image.comparison.ImageComparisonWorker')
MotionRectanglesWorker = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesWorker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
RunnableInterface = java_lazy('org.allbinary.thread.RunnableInterface')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
InputAutomationActionInterface = java_lazy('org.allbinary.input.automation.module.InputAutomationActionInterface')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
AbstractInputAutomationWorker.__index = AbstractInputAutomationWorker
AbstractInputAutomationWorker.className = 'AbstractInputAutomationWorker'
AbstractInputAutomationWorker.javaClassName = 'org.allbinary.input.automation.module.AbstractInputAutomationWorker'
AbstractInputAutomationWorker.java_implements = ' RunnableInterface '
AbstractInputAutomationWorker.java_interfaces = ->
  return {RunnableInterface}
AbstractInputAutomationWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.index_pAbstractInputAutomationWorker == nil
    self.index_pAbstractInputAutomationWorker = 0
  if self.running_pAbstractInputAutomationWorker == nil
    self.running_pAbstractInputAutomationWorker = false
  if self.inputAutomationActionInterface_pAbstractInputAutomationWorker == nil
    self.inputAutomationActionInterface_pAbstractInputAutomationWorker = nil
  if self.captureWorkerInterface_pAbstractInputAutomationWorker == nil
    self.captureWorkerInterface_pAbstractInputAutomationWorker = nil
  if self.imageComparisonWorker_pAbstractInputAutomationWorker == nil
    self.imageComparisonWorker_pAbstractInputAutomationWorker = nil
  if self.motionRectanglesWorker_pAbstractInputAutomationWorker == nil
    self.motionRectanglesWorker_pAbstractInputAutomationWorker = nil
  if self.captureThread_pAbstractInputAutomationWorker == nil
    self.captureThread_pAbstractInputAutomationWorker = nil
  return
AbstractInputAutomationWorker._jinit = (self, inputAutomationActionInterface) ->
  AbstractInputAutomationWorker._init_fields(self)
  return self
AbstractInputAutomationWorker.new = (...) ->
  self = setmetatable({}, AbstractInputAutomationWorker)
  AbstractInputAutomationWorker._jinit(self, ...)
  return self
AbstractInputAutomationWorker.setThread = (thread) =>
  return
AbstractInputAutomationWorker.isRunning = =>
  return self.running_pAbstractInputAutomationWorker
AbstractInputAutomationWorker.setRunning = (running) =>
  self.running_pAbstractInputAutomationWorker = running
  return
AbstractInputAutomationWorker.isAnyDataWorkerRunning = =>
  if (not rawequal(self.captureThread_pAbstractInputAutomationWorker, nil)) and (self.captureThread_pAbstractInputAutomationWorker\isAlive() or self\getCaptureWorker()\isRunning() or self\getMotionRectanglesWorker()\isRunning() or self\getImageComparisonWorker()\isRunning())
    return true
  return false
AbstractInputAutomationWorker.startDataWorkers = =>
  if not (self\isAnyDataWorkerRunning())
    self.captureThread_pAbstractInputAutomationWorker = require('java.lang.Thread').new(self\getCaptureWorker())
    self.logUtil\putF('Starting CaptureWorkers - Need more images - Thread State: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(self.captureThread_pAbstractInputAutomationWorker\getState())), self, 'startCaptureWorkers')
    self.captureThread_pAbstractInputAutomationWorker\start()
  return
AbstractInputAutomationWorker.waitForDataWorkers = =>
  while self\isAnyDataWorkerRunning()
    self.logUtil\putF('Waiting', self, self.commonStrings.RUN)
    require('java.lang.Thread').sleep(250)
  return
AbstractInputAutomationWorker.stopDataWorkers = =>
  self\getCaptureWorker()\setRunning(false)
  return
AbstractInputAutomationWorker.process = =>
  error(require('java.lang.RuntimeException').new(), 0)
  return
AbstractInputAutomationWorker.run = =>
  jm_fn_4 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    while self\isRunning()
      timeHelper\setStartTimeTNT()
      self\process()
      self.index_pAbstractInputAutomationWorker = self.index_pAbstractInputAutomationWorker + (1)
      self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT()) .. ' Index: ' .. require('allbinary_java').to_string(self.index_pAbstractInputAutomationWorker), self, self.commonStrings.RUN)
    self\stopDataWorkers()
    self\waitForDataWorkers()
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  if not try_ok
    error(try_error, 0)
  return
AbstractInputAutomationWorker.getInputAutomationActionInterface = =>
  return self.inputAutomationActionInterface_pAbstractInputAutomationWorker
AbstractInputAutomationWorker.setInputAutomationActionInterface = (inputAutomationActionInterface) =>
  self.inputAutomationActionInterface_pAbstractInputAutomationWorker = inputAutomationActionInterface
  return
AbstractInputAutomationWorker.getCaptureWorker = =>
  return self.captureWorkerInterface_pAbstractInputAutomationWorker
AbstractInputAutomationWorker.setCaptureWorker = (captureWorkerInterface) =>
  self.captureWorkerInterface_pAbstractInputAutomationWorker = captureWorkerInterface
  return
AbstractInputAutomationWorker.getImageComparisonWorker = =>
  return self.imageComparisonWorker_pAbstractInputAutomationWorker
AbstractInputAutomationWorker.setImageComparisonWorker = (imageComparisonWorker) =>
  self.imageComparisonWorker_pAbstractInputAutomationWorker = imageComparisonWorker
  return
AbstractInputAutomationWorker.getMotionRectanglesWorker = =>
  return self.motionRectanglesWorker_pAbstractInputAutomationWorker
AbstractInputAutomationWorker.setMotionRectanglesWorker = (motionRectanglesWorker) =>
  self.motionRectanglesWorker_pAbstractInputAutomationWorker = motionRectanglesWorker
  return
return AbstractInputAutomationWorker

