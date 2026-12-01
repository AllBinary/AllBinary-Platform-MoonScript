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
TimeUtil = {}
package.loaded['org.allbinary.time.TimeUtil'] = TimeUtil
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
Calendar = java_lazy('java.util.Calendar')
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
TimeUtil.__index = TimeUtil
TimeUtil.className = 'TimeUtil'
TimeUtil.javaClassName = 'org.allbinary.time.TimeUtil'
TimeUtil._jinit = (self) ->
  return self
TimeUtil.new = ->
  return TimeUtil._jinit(setmetatable({}, TimeUtil))
TimeUtil.getInstance = ->
  return TimeUtil.instance_f
TimeUtil.setCalendar = (calendar, yearString, monthString, dayString, hourString) =>
  year = require('allbinary_java').number_value(yearString, 'intValue')
  month = require('allbinary_java').number_value(monthString, 'intValue')
  day = require('allbinary_java').number_value(dayString, 'intValue')
  hour = require('allbinary_java').number_value(hourString, 'intValue')
  calendar\set(year, month, day, hour, 0)
  return
TimeUtil.setCalendarWithTime = (calendar, yearString, monthString, dayString, hourString, minuteString, secondString) =>
  year = require('allbinary_java').number_value(yearString, 'intValue')
  month = require('allbinary_java').number_value(monthString, 'intValue')
  day = require('allbinary_java').number_value(dayString, 'intValue')
  hour = require('allbinary_java').number_value(hourString, 'intValue')
  minute = require('allbinary_java').number_value(minuteString, 'intValue')
  second = require('allbinary_java').number_value(secondString, 'intValue')
  calendar\set(year, month, day, hour, minute, second)
  return
TimeUtil.setExpirationCalendar = (calendar, yearsString, monthsString, daysString, hoursString, minutesString, secondsString) =>
  year = calendar\get(Calendar.YEAR) + require('allbinary_java').number_value(yearsString, 'intValue')
  month = calendar\get(Calendar.MONTH) + require('allbinary_java').number_value(monthsString, 'intValue')
  day = calendar\get(Calendar.DAY_OF_MONTH) + require('allbinary_java').number_value(daysString, 'intValue')
  hour = calendar\get(Calendar.HOUR) + require('allbinary_java').number_value(hoursString, 'intValue')
  minute = calendar\get(Calendar.MINUTE) + require('allbinary_java').number_value(minutesString, 'intValue')
  second = calendar\get(Calendar.SECOND) + require('allbinary_java').number_value(secondsString, 'intValue')
  calendar\set(year, month, day, hour, minute, second)
  return
TimeUtil.getTotalTime = (yearString, monthString, dayString, hourString, minuteString, secondString) =>
  time = TimeUtil.calendar\getTimeInMillis()
  self\setExpirationCalendar(TimeUtil.calendar, yearString, monthString, dayString, hourString, minuteString, secondString)
  timeDelta = TimeUtil.calendar\getTimeInMillis()
  return timeDelta - time
TimeUtil.instance_f = TimeUtil.new()
TimeUtil.calendar = Calendar.getInstance()
return TimeUtil

