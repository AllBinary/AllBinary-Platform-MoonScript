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
-- package org.allbinary.logic.system.hardware.components.linux
CpuInfo = {}
package.loaded['org.allbinary.logic.system.hardware.components.linux.CpuInfo'] = CpuInfo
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
CpuInfo.__index = CpuInfo
CpuInfo.className = 'CpuInfo'
CpuInfo.javaClassName = 'org.allbinary.logic.system.hardware.components.linux.CpuInfo'
CpuInfo._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  return
CpuInfo._jinit = (self, name) ->
  CpuInfo._init_fields(self)
  self.name_f = name
  return self
CpuInfo.new = (...) ->
  self = setmetatable({}, CpuInfo)
  CpuInfo._jinit(self, ...)
  return self
CpuInfo.toString = =>
  return self.name_f
CpuInfo.__tostring = (self) ->
  return self\toString()
CpuInfo.PROCESSOR = CpuInfo.new('processor')
CpuInfo.VENDORID = CpuInfo.new('vendor_id')
CpuInfo.CPUFAMILY = CpuInfo.new('cpu family')
CpuInfo.MODEL = CpuInfo.new('model')
CpuInfo.MODELNAME = CpuInfo.new('model name')
CpuInfo.STEPPING = CpuInfo.new('stepping')
CpuInfo.CPUMHZ = CpuInfo.new('cpu MHz')
CpuInfo.CACHESIZE = CpuInfo.new('cache size')
CpuInfo.FDIVBUG = CpuInfo.new('fdiv_bug')
CpuInfo.HLTBUG = CpuInfo.new('hlt_bug')
CpuInfo.F00FBUG = CpuInfo.new('f00f_bug')
CpuInfo.COMABUG = CpuInfo.new('coma_bug')
CpuInfo.FPU = CpuInfo.new('fpu')
CpuInfo.FPUEXCEPTION = CpuInfo.new('fpu_exception')
CpuInfo.CPUIDLEVEL = CpuInfo.new('cache size')
CpuInfo.WP = CpuInfo.new('yes')
CpuInfo.FLAGS = CpuInfo.new('flags')
CpuInfo.BOGOMIPS = CpuInfo.new('bogomips')
return CpuInfo

