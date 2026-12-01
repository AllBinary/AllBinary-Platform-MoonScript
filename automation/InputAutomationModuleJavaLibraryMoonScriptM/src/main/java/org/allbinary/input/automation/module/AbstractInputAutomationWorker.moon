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
AbstractInputAutomationWorker.__index = AbstractInputAutomationWorker
AbstractInputAutomationWorker.className = 'AbstractInputAutomationWorker'
AbstractInputAutomationWorker.javaClassName = 'org.allbinary.input.automation.module.AbstractInputAutomationWorker'
AbstractInputAutomationWorker.java_implements = ' RunnableInterface '
AbstractInputAutomationWorker.java_interfaces = ->
  return {RunnableInterface}
AbstractInputAutomationWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.index == nil
    self.index = 0
  if self.running == nil
    self.running = false
  if self.inputAutomationActionInterface == nil
    self.inputAutomationActionInterface = nil
  if self.captureWorkerInterface == nil
    self.captureWorkerInterface = nil
  if self.imageComparisonWorker == nil
    self.imageComparisonWorker = nil
  if self.motionRectanglesWorker == nil
    self.motionRectanglesWorker = nil
  if self.captureThread == nil
    self.captureThread = nil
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
  return self.running
AbstractInputAutomationWorker.setRunning = (running) =>
  self.running = running
  return
AbstractInputAutomationWorker.isAnyDataWorkerRunning = =>
  if (not rawequal(self.captureThread, nil)) and (self.captureThread\isAlive() or self\getCaptureWorker()\isRunning() or self\getMotionRectanglesWorker()\isRunning() or self\getImageComparisonWorker()\isRunning())
    return true
  return false
AbstractInputAutomationWorker.startDataWorkers = =>
  if not (self\isAnyDataWorkerRunning())
    self.captureThread = require('java.lang.Thread').new(self\getCaptureWorker())
    self.logUtil\putF(require('allbinary_java').to_string('Starting CaptureWorkers - Need more images - Thread State: ') .. require('allbinary_java').to_string(tostring(self.captureThread\getState())), self, 'startCaptureWorkers')
    self.captureThread\start()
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
      self.index = self.index + 1
      self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(CommonLabels.getInstance().ELAPSED + timeHelper\getElapsedTNT()) .. require('allbinary_java').to_string(' Index: ')) .. require('allbinary_java').to_string(self.index), self, self.commonStrings.RUN)
    self\stopDataWorkers()
    self\waitForDataWorkers()
    self.logUtil\putF(self.commonStrings.END, self, self.commonStrings.RUN)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
  return
AbstractInputAutomationWorker.getInputAutomationActionInterface = =>
  return self.inputAutomationActionInterface
AbstractInputAutomationWorker.setInputAutomationActionInterface = (inputAutomationActionInterface) =>
  self.inputAutomationActionInterface = inputAutomationActionInterface
  return
AbstractInputAutomationWorker.getCaptureWorker = =>
  return self.captureWorkerInterface
AbstractInputAutomationWorker.setCaptureWorker = (captureWorkerInterface) =>
  self.captureWorkerInterface = captureWorkerInterface
  return
AbstractInputAutomationWorker.getImageComparisonWorker = =>
  return self.imageComparisonWorker
AbstractInputAutomationWorker.setImageComparisonWorker = (imageComparisonWorker) =>
  self.imageComparisonWorker = imageComparisonWorker
  return
AbstractInputAutomationWorker.getMotionRectanglesWorker = =>
  return self.motionRectanglesWorker
AbstractInputAutomationWorker.setMotionRectanglesWorker = (motionRectanglesWorker) =>
  self.motionRectanglesWorker = motionRectanglesWorker
  return
return AbstractInputAutomationWorker

