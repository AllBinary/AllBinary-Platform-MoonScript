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
JvmStatistics.__index = JvmStatistics
JvmStatistics.className = 'JvmStatistics'
JvmStatistics.javaClassName = 'org.allbinary.logic.communication.java.vm.stats.JvmStatistics'
JvmStatistics._init_fields = =>
  if self.runtime_pJvmStatistics == nil
    self.runtime_pJvmStatistics = nil
  return
JvmStatistics._jinit = (self) ->
  JvmStatistics._init_fields(self)
  self.runtime_pJvmStatistics = require('java.lang.Runtime').getRuntime()
  return self
JvmStatistics.new = (...) ->
  self = setmetatable({}, JvmStatistics)
  JvmStatistics._jinit(self, ...)
  return self
JvmStatistics.getFreeMemoryBytes = =>
  return self.runtime_pJvmStatistics\freeMemory()
JvmStatistics.getFreeMemoryKilobytes = =>
  return java_ldiv(self\getFreeMemoryBytes(), 1024)
JvmStatistics.getFreeMemoryMegabytes = =>
  return java_ldiv(self\getFreeMemoryKilobytes(), 1024)
JvmStatistics.getMaxMemoryBytes = =>
  return self.runtime_pJvmStatistics\maxMemory()
JvmStatistics.getMaxMemoryKilobytes = =>
  return java_ldiv(self\getMaxMemoryBytes(), 1024)
JvmStatistics.getMaxMemoryMegabytes = =>
  return java_ldiv(self\getMaxMemoryKilobytes(), 1024)
JvmStatistics.getTotalMemoryBytes = =>
  return self.runtime_pJvmStatistics\totalMemory()
JvmStatistics.getTotalMemoryKilobytes = =>
  return java_ldiv(self\getTotalMemoryBytes(), 1024)
JvmStatistics.getTotalMemoryMegabytes = =>
  return java_ldiv(self\getTotalMemoryKilobytes(), 1024)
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
  return require('allbinary_java').to_string(self\getFreeMemoryBytesLong())
JvmStatistics.getFreeMemoryKilobytesString = =>
  return require('allbinary_java').to_string(self\getFreeMemoryKilobytesLong())
JvmStatistics.getFreeMemoryMegabytesString = =>
  return require('allbinary_java').to_string(self\getFreeMemoryMegabytesLong())
JvmStatistics.getMaxMemoryBytesString = =>
  return require('allbinary_java').to_string(self\getMaxMemoryBytesLong())
JvmStatistics.getMaxMemoryKilobytesString = =>
  return require('allbinary_java').to_string(self\getMaxMemoryKilobytesLong())
JvmStatistics.getMaxMemoryMegabytesString = =>
  return require('allbinary_java').to_string(self\getMaxMemoryMegabytesLong())
JvmStatistics.getTotalMemoryBytesString = =>
  return require('allbinary_java').to_string(self\getTotalMemoryBytesLong())
JvmStatistics.getTotalMemoryKilobytesString = =>
  return require('allbinary_java').to_string(self\getTotalMemoryKilobytesLong())
JvmStatistics.getTotalMemoryMegabytesString = =>
  return require('allbinary_java').to_string(self\getTotalMemoryMegabytesLong())
JvmStatistics.getNumberOfThreads = =>
  return require('java.lang.Thread').activeCount()
JvmStatistics.getNumberOfThreadsLong = =>
  return self\getNumberOfThreads()
JvmStatistics.getNumberOfThreadsString = =>
  return require('allbinary_java').to_string(self\getNumberOfThreadsLong())
JvmStatistics.collectGarbage = =>
  self.runtime_pJvmStatistics\gc()
  return
return JvmStatistics

