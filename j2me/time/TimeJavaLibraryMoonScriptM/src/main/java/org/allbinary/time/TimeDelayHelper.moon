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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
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
TimeDelayHelper.__index = TimeDelayHelper
TimeDelayHelper.className = 'TimeDelayHelper'
TimeDelayHelper.javaClassName = 'org.allbinary.time.TimeDelayHelper'
TimeDelayHelper._init_fields = =>
  self.startTime = -1
  self.elapsedTimeAtPause = require('java.lang.Long').MIN_VALUE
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
  if currentTime - self.startTime > self.delay
    self.startTime = currentTime
    return true
  return false
TimeDelayHelper.isTimeSinceTNT = (delay) =>
  currentTime = require('java.lang.System').currentTimeMillis()
  if currentTime - self.startTime > delay
    self.startTime = currentTime
    return true
  return false
TimeDelayHelper.isTime = (currentTime) =>
  if currentTime - self.startTime > self.delay
    self.startTime = currentTime
    return true
  return false
TimeDelayHelper.isTimeWithoutReset = (currentTime) =>
  if currentTime - self.startTime > self.delay
    return true
  return false
TimeDelayHelper.isTimeSince = (delay, currentTime) =>
  if currentTime - self.startTime > self.delay
    self.startTime = currentTime
    return true
  return false
TimeDelayHelper.getElapsedTNT = =>
  return require('java.lang.System').currentTimeMillis() - self.startTime
TimeDelayHelper.getElapsed = (currentTime) =>
  return currentTime - self.startTime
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
  self.startTime = startTime
  return
TimeDelayHelper.getStartTime = =>
  return self.startTime
TimeDelayHelper.setStartTimeTNT = =>
  self.startTime = require('java.lang.System').currentTimeMillis()
  return
TimeDelayHelper.pause = =>
  self.elapsedTimeAtPause = self\getElapsedTNT()
  self.startTime = require('java.lang.Long').MAX_VALUE
  return
TimeDelayHelper.resume = =>
  if not rawequal(self.elapsedTimeAtPause, require('java.lang.Long').MIN_VALUE)
    self.startTime = require('java.lang.System').currentTimeMillis() + self.elapsedTimeAtPause
    self.elapsedTimeAtPause = require('java.lang.Long').MIN_VALUE
    self\setStartTimeTNT()
    return true
  return false
TimeDelayHelper.toStringAt = (currentTime) =>
  elapsed = self\getElapsed(currentTime)
  if elapsed > 0
    commonLabels = CommonLabels.getInstance()
    elapsedAsString = tostring(elapsed)
    return tostring(StringMaker.new()\append(commonLabels.START)\appendlong(self.startTime)\append(commonLabels.CURRENT)\appendlong(currentTime)\append(commonLabels.ELAPSED)\append(elapsedAsString))
  else
    return StringUtil.getInstance().EMPTY_STRING
  return
TimeDelayHelper.toString = =>
  currentTime = require('java.lang.System').currentTimeMillis()
  elapsed = self\getElapsed(currentTime)
  if elapsed > 0
    commonLabels = CommonLabels.getInstance()
    elapsedAsString = tostring(elapsed)
    return tostring(StringMaker.new()\append(commonLabels.START)\appendlong(self.startTime)\append(commonLabels.CURRENT)\appendlong(currentTime)\append(commonLabels.ELAPSED)\append(elapsedAsString))
  else
    return StringUtil.getInstance().EMPTY_STRING
  return
TimeDelayHelper.__tostring = (self) ->
  return self\toString()
return TimeDelayHelper

