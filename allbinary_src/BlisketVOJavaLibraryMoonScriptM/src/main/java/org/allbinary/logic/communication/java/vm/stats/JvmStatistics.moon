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
JvmStatistics = {}
package.loaded['org.allbinary.logic.communication.java.vm.stats.JvmStatistics'] = JvmStatistics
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
JvmStatistics.__index = JvmStatistics
JvmStatistics.className = 'JvmStatistics'
JvmStatistics.javaClassName = 'org.allbinary.logic.communication.java.vm.stats.JvmStatistics'
JvmStatistics._init_fields = =>
  if self.runtime == nil
    self.runtime = nil
  return
JvmStatistics._jinit = (self) ->
  JvmStatistics._init_fields(self)
  self.runtime = require('java.lang.Runtime').getRuntime()
  return self
JvmStatistics.new = (...) ->
  self = setmetatable({}, JvmStatistics)
  JvmStatistics._jinit(self, ...)
  return self
JvmStatistics.getFreeMemoryBytes = =>
  return self.runtime\freeMemory()
JvmStatistics.getFreeMemoryKilobytes = =>
  return java_idiv(self\getFreeMemoryBytes(), 1024)
JvmStatistics.getFreeMemoryMegabytes = =>
  return java_idiv(self\getFreeMemoryKilobytes(), 1024)
JvmStatistics.getMaxMemoryBytes = =>
  return self.runtime\maxMemory()
JvmStatistics.getMaxMemoryKilobytes = =>
  return java_idiv(self\getMaxMemoryBytes(), 1024)
JvmStatistics.getMaxMemoryMegabytes = =>
  return java_idiv(self\getMaxMemoryKilobytes(), 1024)
JvmStatistics.getTotalMemoryBytes = =>
  return self.runtime\totalMemory()
JvmStatistics.getTotalMemoryKilobytes = =>
  return java_idiv(self\getTotalMemoryBytes(), 1024)
JvmStatistics.getTotalMemoryMegabytes = =>
  return java_idiv(self\getTotalMemoryKilobytes(), 1024)
JvmStatistics.getFreeMemoryBytesLong = =>
  return self\getFreeMemoryBytes()
JvmStatistics.getFreeMemoryKilobytesLong = =>
  return self\getFreeMemoryKilobytes()
JvmStatistics.getFreeMemoryMegabytesLong = =>
  return self\getFreeMemoryMegabytes()
JvmStatistics.getMaxMemoryBytesLong = =>
  return self\getMaxMemoryBytes()
JvmStatistics.getMaxMemoryKilobytesLong = =>
  return self\getMaxMemoryKilobytes()
JvmStatistics.getMaxMemoryMegabytesLong = =>
  return self\getMaxMemoryMegabytes()
JvmStatistics.getTotalMemoryBytesLong = =>
  return self\getTotalMemoryBytes()
JvmStatistics.getTotalMemoryKilobytesLong = =>
  return self\getTotalMemoryKilobytes()
JvmStatistics.getTotalMemoryMegabytesLong = =>
  return self\getTotalMemoryMegabytes()
JvmStatistics.getFreeMemoryBytesString = =>
  return tostring(self\getFreeMemoryBytesLong())
JvmStatistics.getFreeMemoryKilobytesString = =>
  return tostring(self\getFreeMemoryKilobytesLong())
JvmStatistics.getFreeMemoryMegabytesString = =>
  return tostring(self\getFreeMemoryMegabytesLong())
JvmStatistics.getMaxMemoryBytesString = =>
  return tostring(self\getMaxMemoryBytesLong())
JvmStatistics.getMaxMemoryKilobytesString = =>
  return tostring(self\getMaxMemoryKilobytesLong())
JvmStatistics.getMaxMemoryMegabytesString = =>
  return tostring(self\getMaxMemoryMegabytesLong())
JvmStatistics.getTotalMemoryBytesString = =>
  return tostring(self\getTotalMemoryBytesLong())
JvmStatistics.getTotalMemoryKilobytesString = =>
  return tostring(self\getTotalMemoryKilobytesLong())
JvmStatistics.getTotalMemoryMegabytesString = =>
  return tostring(self\getTotalMemoryMegabytesLong())
JvmStatistics.getNumberOfThreads = =>
  return require('java.lang.Thread').activeCount()
JvmStatistics.getNumberOfThreadsLong = =>
  return self\getNumberOfThreads()
JvmStatistics.getNumberOfThreadsString = =>
  return tostring(self\getNumberOfThreadsLong())
JvmStatistics.collectGarbage = =>
  self.runtime\gc()
  return
return JvmStatistics

