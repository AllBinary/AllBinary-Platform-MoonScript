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
Calendar = java_lazy('java.util.Calendar')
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
  year = (((calendar\get(Calendar.YEAR) + require('allbinary_java').number_value(yearsString, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  month = (((calendar\get(Calendar.MONTH) + require('allbinary_java').number_value(monthsString, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  day = (((calendar\get(Calendar.DAY_OF_MONTH) + require('allbinary_java').number_value(daysString, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  hour = (((calendar\get(Calendar.HOUR) + require('allbinary_java').number_value(hoursString, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  minute = (((calendar\get(Calendar.MINUTE) + require('allbinary_java').number_value(minutesString, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  second = (((calendar\get(Calendar.SECOND) + require('allbinary_java').number_value(secondsString, 'intValue')) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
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

