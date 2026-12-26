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
-- package org.allbinary.time
TimeDelayHelper = {}
package.loaded['org.allbinary.time.TimeDelayHelper'] = TimeDelayHelper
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
TimeDelayHelper.__index = TimeDelayHelper
TimeDelayHelper.className = 'TimeDelayHelper'
TimeDelayHelper.javaClassName = 'org.allbinary.time.TimeDelayHelper'
TimeDelayHelper._init_fields = =>
  self.startTime_pTimeDelayHelper = -(1)
  self.elapsedTimeAtPause_pTimeDelayHelper = require('java.lang.Long').MIN_VALUE
  if self.delay == nil
    self.delay = 0
  return
TimeDelayHelper._jinit = (self, delay) ->
  TimeDelayHelper._init_fields(self)
  self.delay = delay
  self\setStartTimeTNT()
  return self
TimeDelayHelper.new = (...) ->
  self = setmetatable({}, TimeDelayHelper)
  TimeDelayHelper._jinit(self, ...)
  return self
TimeDelayHelper.isTimeTNT = =>
  currentTime = require('java.lang.System').currentTimeMillis()
  if currentTime - self.startTime_pTimeDelayHelper > self.delay
    self.startTime_pTimeDelayHelper = currentTime
    return true
  return false
TimeDelayHelper.isTimeSinceTNT = (delay) =>
  currentTime = require('java.lang.System').currentTimeMillis()
  if currentTime - self.startTime_pTimeDelayHelper > delay
    self.startTime_pTimeDelayHelper = currentTime
    return true
  return false
TimeDelayHelper.isTime = (currentTime) =>
  if currentTime - self.startTime_pTimeDelayHelper > self.delay
    self.startTime_pTimeDelayHelper = currentTime
    return true
  return false
TimeDelayHelper.isTimeWithoutReset = (currentTime) =>
  if currentTime - self.startTime_pTimeDelayHelper > self.delay
    return true
  return false
TimeDelayHelper.isTimeSince = (delay, currentTime) =>
  if currentTime - self.startTime_pTimeDelayHelper > self.delay
    self.startTime_pTimeDelayHelper = currentTime
    return true
  return false
TimeDelayHelper.getElapsedTNT = =>
  return require('java.lang.System').currentTimeMillis() - self.startTime_pTimeDelayHelper
TimeDelayHelper.getElapsed = (currentTime) =>
  return currentTime - self.startTime_pTimeDelayHelper
TimeDelayHelper.isElapsed = (currentTime, time) =>
  if self\getElapsed(currentTime) > time
    return true
  else
    return false
  return
TimeDelayHelper.isElapsedTNT = (time) =>
  if self\getElapsedTNT() > time
    return true
  else
    return false
  return
TimeDelayHelper.setStartTime = (startTime) =>
  self.startTime_pTimeDelayHelper = startTime
  return
TimeDelayHelper.getStartTime = =>
  return self.startTime_pTimeDelayHelper
TimeDelayHelper.setStartTimeTNT = =>
  self.startTime_pTimeDelayHelper = require('java.lang.System').currentTimeMillis()
  return
TimeDelayHelper.pause = =>
  self.elapsedTimeAtPause_pTimeDelayHelper = self\getElapsedTNT()
  self.startTime_pTimeDelayHelper = require('java.lang.Long').MAX_VALUE
  return
TimeDelayHelper.resume = =>
  if not rawequal(self.elapsedTimeAtPause_pTimeDelayHelper, require('java.lang.Long').MIN_VALUE)
    self.startTime_pTimeDelayHelper = require('java.lang.System').currentTimeMillis() + self.elapsedTimeAtPause_pTimeDelayHelper
    self.elapsedTimeAtPause_pTimeDelayHelper = require('java.lang.Long').MIN_VALUE
    self\setStartTimeTNT()
    return true
  return false
TimeDelayHelper.toStringAt = (currentTime) =>
  elapsed = self\getElapsed(currentTime)
  if elapsed > 0
    commonLabels = CommonLabels.getInstance()
    elapsedAsString = require('java.lang.Long').toString(elapsed)
    return require('allbinary_java').to_string(StringMaker.new()\append(commonLabels.START)\appendlong(self.startTime_pTimeDelayHelper)\append(commonLabels.CURRENT)\appendlong(currentTime)\append(commonLabels.ELAPSED)\append(elapsedAsString))
  else
    return StringUtil.getInstance().EMPTY_STRING
  return
TimeDelayHelper.toString = =>
  currentTime = require('java.lang.System').currentTimeMillis()
  elapsed = self\getElapsed(currentTime)
  if elapsed > 0
    commonLabels = CommonLabels.getInstance()
    elapsedAsString = require('java.lang.Long').toString(elapsed)
    return require('allbinary_java').to_string(StringMaker.new()\append(commonLabels.START)\appendlong(self.startTime_pTimeDelayHelper)\append(commonLabels.CURRENT)\appendlong(currentTime)\append(commonLabels.ELAPSED)\append(elapsedAsString))
  else
    return StringUtil.getInstance().EMPTY_STRING
  return
TimeDelayHelper.__tostring = (self) ->
  return self\toString()
return TimeDelayHelper

