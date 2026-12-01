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
TestInputAutomationWorker = {}
package.loaded['org.allbinary.input.automation.module.TestInputAutomationWorker'] = TestInputAutomationWorker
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
ScreenCaptureImagesWorker = java_lazy('org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker')
ImageComparisonWorker = java_lazy('org.allbinary.media.image.comparison.ImageComparisonWorker')
SaveImageComparisonWorker = java_lazy('org.allbinary.media.image.comparison.SaveImageComparisonWorker')
MotionRectanglesWorker = java_lazy('org.allbinary.media.image.comparison.motion.MotionRectanglesWorker')
SaveMotionRectanglesResultsWorker = java_lazy('org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker')
TestInputForMotionRectanglesResultsWorker = java_lazy('org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker')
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
TestInputAutomationWorker.__index = TestInputAutomationWorker
TestInputAutomationWorker.className = 'TestInputAutomationWorker'
TestInputAutomationWorker.javaClassName = 'org.allbinary.input.automation.module.TestInputAutomationWorker'
TestInputAutomationWorker._init_fields = =>
  if self.captureWorker == nil
    self.captureWorker = nil
  if self.imageComparisonWorker == nil
    self.imageComparisonWorker = nil
  if self.motionRectanglesWorker == nil
    self.motionRectanglesWorker = nil
  if self.changedPixelsImageComparisonResultsWorker == nil
    self.changedPixelsImageComparisonResultsWorker = nil
  if self.saveMotionRectanglesAsImagesWorker == nil
    self.saveMotionRectanglesAsImagesWorker = nil
  if self.moveMouseToFirstMotionRectanglesResultsWorker == nil
    self.moveMouseToFirstMotionRectanglesResultsWorker = nil
  return
TestInputAutomationWorker._jinit = (self) ->
  TestInputAutomationWorker._init_fields(self)
  self.captureWorker = ScreenCaptureImagesWorker.new()
  self.changedPixelsImageComparisonResultsWorker = SaveImageComparisonWorker.new()
  self.saveMotionRectanglesAsImagesWorker = SaveMotionRectanglesResultsWorker.new()
  self.moveMouseToFirstMotionRectanglesResultsWorker = TestInputForMotionRectanglesResultsWorker.new()
  self.motionRectanglesWorker\addListenerInterface(self.saveMotionRectanglesAsImagesWorker)
  self.motionRectanglesWorker\addListenerInterface(self.moveMouseToFirstMotionRectanglesResultsWorker)
  self.imageComparisonWorker\addListenerInterface(self.changedPixelsImageComparisonResultsWorker)
  self.imageComparisonWorker\addListenerInterface(self.motionRectanglesWorker)
  self.captureWorker\addListenerInterface(self.imageComparisonWorker)
  return self
TestInputAutomationWorker.new = (...) ->
  self = setmetatable({}, TestInputAutomationWorker)
  TestInputAutomationWorker._jinit(self, ...)
  return self
return TestInputAutomationWorker

