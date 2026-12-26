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
SaveImageComparisonWorker.__index = SaveImageComparisonWorker
SaveImageComparisonWorker.className = 'SaveImageComparisonWorker'
SaveImageComparisonWorker.javaClassName = 'org.allbinary.media.image.comparison.SaveImageComparisonWorker'
SaveImageComparisonWorker.java_implements = ' ImageComparisonResultsListener '
SaveImageComparisonWorker.java_interfaces = ->
  return {ImageComparisonResultsListener}
SaveImageComparisonWorker._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.running_pSaveImageComparisonWorker == nil
    self.running_pSaveImageComparisonWorker = false
  self.imageComparisonInfoVector_pSaveImageComparisonWorker = BasicArrayListD.new()
  return
SaveImageComparisonWorker._jinit = (self) ->
  SaveImageComparisonWorker._init_fields(self)
  return self
SaveImageComparisonWorker.new = (...) ->
  self = setmetatable({}, SaveImageComparisonWorker)
  SaveImageComparisonWorker._jinit(self, ...)
  return self
SaveImageComparisonWorker.onImageComparisonResultsEvent = (imageComparisonResultsEvent) =>
  self.imageComparisonInfoVector_pSaveImageComparisonWorker\add(imageComparisonResultsEvent)
  self\run()
  return
SaveImageComparisonWorker.onEvent = (allBinaryEventObject) =>
  self\onImageComparisonResultsEvent(allBinaryEventObject)
  return
SaveImageComparisonWorker.isRunning = =>
  return self.running_pSaveImageComparisonWorker
SaveImageComparisonWorker.setRunning = (running) =>
  self.running_pSaveImageComparisonWorker = running
  return
SaveImageComparisonWorker.run = =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.RUN)
    self\setRunning(true)
    timeHelper = TimeDelayHelper.new(1000)
    timeHelper\setStartTimeTNT()
    imageComparisonResultsEvent = self.imageComparisonInfoVector_pSaveImageComparisonWorker\get(0)
    imageComparisonInfo = imageComparisonResultsEvent\getImageComparisonResult()
    self.logUtil\putF(require('allbinary_java').to_string(imageComparisonInfo), self, self.commonStrings.RUN)
    ComparisonImageInputOutput.new()\save(imageComparisonInfo, imageComparisonInfo\getFrameTwo())
    self.imageComparisonInfoVector_pSaveImageComparisonWorker\remove(imageComparisonInfo)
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
return SaveImageComparisonWorker

