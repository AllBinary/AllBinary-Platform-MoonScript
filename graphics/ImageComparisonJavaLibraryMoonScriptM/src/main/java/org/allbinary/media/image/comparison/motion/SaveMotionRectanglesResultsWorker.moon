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
SaveMotionRectanglesResultsWorker = {}
package.loaded['org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker'] = SaveMotionRectanglesResultsWorker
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
TimeDelayHelper = java_lazy('org.allbinary.time.TimeDelayHelper')
MotionRectanglesResultsListener = require('org.allbinary.media.image.comparison.motion.MotionRectanglesResultsListener')
MotionRectangles = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectangles')
MotionRectanglesImageInputOutput = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesImageInputOutput')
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
SaveMotionRectanglesResultsWorker.__index = SaveMotionRectanglesResultsWorker
SaveMotionRectanglesResultsWorker.className = 'SaveMotionRectanglesResultsWorker'
SaveMotionRectanglesResultsWorker.javaClassName = 'org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker'
SaveMotionRectanglesResultsWorker.java_implements = ' MotionRectanglesResultsListener '
SaveMotionRectanglesResultsWorker.java_interfaces = ->
  return {MotionRectanglesResultsListener}
SaveMotionRectanglesResultsWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.running == nil
    self.running = false
  if self.motionRectanglesVector == nil
    self.motionRectanglesVector = nil
  return
SaveMotionRectanglesResultsWorker._jinit = (self) ->
  SaveMotionRectanglesResultsWorker._init_fields(self)
  self.motionRectanglesVector = BasicArrayListD.new()
  return self
SaveMotionRectanglesResultsWorker.new = (...) ->
  self = setmetatable({}, SaveMotionRectanglesResultsWorker)
  SaveMotionRectanglesResultsWorker._jinit(self, ...)
  return self
SaveMotionRectanglesResultsWorker.getMotionRectanglesVector = =>
  return self.motionRectanglesVector
SaveMotionRectanglesResultsWorker.onMotionRectanglesImageComparisonResultsEvent = (motionRectanglesResultsEvent) =>
  self\getMotionRectanglesVector()\add(motionRectanglesResultsEvent)
  self\run()
  return
SaveMotionRectanglesResultsWorker.onEvent = (allBinaryEventObject) =>
  self\onMotionRectanglesImageComparisonResultsEvent(allBinaryEventObject)
  return
SaveMotionRectanglesResultsWorker.isRunning = =>
  return self.running
SaveMotionRectanglesResultsWorker.setRunning = (running) =>
  self.running = running
  return
SaveMotionRectanglesResultsWorker.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    motionRectanglesResultsEvent = self\getMotionRectanglesVector()\get(0)
    motionRectangles = motionRectanglesResultsEvent\getMotionRectangles()
    MotionRectanglesImageInputOutput.new()\save(motionRectangles, motionRectanglesResultsEvent\getFrame())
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
return SaveMotionRectanglesResultsWorker

