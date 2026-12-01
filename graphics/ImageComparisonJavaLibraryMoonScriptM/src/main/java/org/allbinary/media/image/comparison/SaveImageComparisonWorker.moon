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
-- package org.allbinary.media.image.comparison
SaveImageComparisonWorker = {}
package.loaded['org.allbinary.media.image.comparison.SaveImageComparisonWorker'] = SaveImageComparisonWorker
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
ImageComparisonResultsListener = require('org.allbinary.media.image.comparison.ImageComparisonResultsListener')
ComparisonImageInputOutput = java_lazy('org.allbinary.media.image.comparison.ComparisonImageInputOutput')
ImageComparisonResult = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResult')
ImageComparisonResultsEvent = java_lazy('org.allbinary.media.image.comparison.ImageComparisonResultsEvent')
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
SaveImageComparisonWorker.__index = SaveImageComparisonWorker
SaveImageComparisonWorker.className = 'SaveImageComparisonWorker'
SaveImageComparisonWorker.javaClassName = 'org.allbinary.media.image.comparison.SaveImageComparisonWorker'
SaveImageComparisonWorker.java_implements = ' ImageComparisonResultsListener '
SaveImageComparisonWorker.java_interfaces = ->
  return {ImageComparisonResultsListener}
SaveImageComparisonWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.running == nil
    self.running = false
  self.imageComparisonInfoVector = BasicArrayListD.new()
  return
SaveImageComparisonWorker._jinit = (self) ->
  SaveImageComparisonWorker._init_fields(self)
  return self
SaveImageComparisonWorker.new = (...) ->
  self = setmetatable({}, SaveImageComparisonWorker)
  SaveImageComparisonWorker._jinit(self, ...)
  return self
SaveImageComparisonWorker.onImageComparisonResultsEvent = (imageComparisonResultsEvent) =>
  self.imageComparisonInfoVector\add(imageComparisonResultsEvent)
  self\run()
  return
SaveImageComparisonWorker.onEvent = (allBinaryEventObject) =>
  self\onImageComparisonResultsEvent(allBinaryEventObject)
  return
SaveImageComparisonWorker.isRunning = =>
  return self.running
SaveImageComparisonWorker.setRunning = (running) =>
  self.running = running
  return
SaveImageComparisonWorker.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    imageComparisonResultsEvent = self.imageComparisonInfoVector\get(0)
    imageComparisonInfo = imageComparisonResultsEvent\getImageComparisonResult()
    self.logUtil\putF(tostring(imageComparisonInfo), self, self.commonStrings.RUN)
    ComparisonImageInputOutput.new()\save(imageComparisonInfo, imageComparisonInfo\getFrameTwo())
    self.imageComparisonInfoVector\remove(imageComparisonInfo)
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
return SaveImageComparisonWorker

