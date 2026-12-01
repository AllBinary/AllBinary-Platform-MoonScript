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
-- package org.allbinary.logic.communication.java.vm.stats
JvmStatisticsData = {}
package.loaded['org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData'] = JvmStatisticsData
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
JvmStatisticsData.__index = JvmStatisticsData
JvmStatisticsData.className = 'JvmStatisticsData'
JvmStatisticsData.javaClassName = 'org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData'
JvmStatisticsData._jinit = (self) ->
  return self
JvmStatisticsData.new = (...) ->
  self = setmetatable({}, JvmStatisticsData)
  JvmStatisticsData._jinit(self, ...)
  return self
JvmStatisticsData.JVM_STATISTICS = 'JVM_STATISTICS_'
JvmStatisticsData.NAME = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('NAME')
JvmStatisticsData.TOTAL_MEMORY_BYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('TOTAL_MEMORY_BYTES')
JvmStatisticsData.TOTAL_MEMORY_KILOBYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('TOTAL_MEMORY_KILOBYTES')
JvmStatisticsData.TOTAL_MEMORY_MEGABYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('TOTAL_MEMORY_MEGABYTES')
JvmStatisticsData.FREE_MEMORY_BYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('FREE_MEMORY_BYTES')
JvmStatisticsData.FREE_MEMORY_KILOBYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('FREE_MEMORY_KILOBYTES')
JvmStatisticsData.FREE_MEMORY_MEGABYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('FREE_MEMORY_MEGABYTES')
JvmStatisticsData.MAX_MEMORY_BYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('MAX_MEMORY_BYTES')
JvmStatisticsData.MAX_MEMORY_KILOBYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('MAX_MEMORY_KILOBYTES')
JvmStatisticsData.MAX_MEMORY_MEGABYTES = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('MAX_MEMORY_MEGABYTES')
JvmStatisticsData.NUMBER_OF_THREADS = require('allbinary_java').to_string(JvmStatisticsData.JVM_STATISTICS) .. require('allbinary_java').to_string('NUMBER_OF_THREADS')
return JvmStatisticsData

