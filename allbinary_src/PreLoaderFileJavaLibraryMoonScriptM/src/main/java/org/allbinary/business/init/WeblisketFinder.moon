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
-- package org.allbinary.business.init
WeblisketFinder = {}
package.loaded['org.allbinary.business.init.WeblisketFinder'] = WeblisketFinder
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
SubDirectory = java_lazy('org.allbinary.logic.io.file.directory.SubDirectory')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
WeblisketFinder.__index = WeblisketFinder
WeblisketFinder.className = 'WeblisketFinder'
WeblisketFinder.javaClassName = 'org.allbinary.business.init.WeblisketFinder'
WeblisketFinder._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pWeblisketFinder = CommonStrings.getInstance()
  self.subDirectory_pWeblisketFinder = SubDirectory.getInstance()
  return
WeblisketFinder.getInstance = ->
  return WeblisketFinder.instance_f
WeblisketFinder._jinit = (self) ->
  WeblisketFinder._init_fields(self)
  return self
WeblisketFinder.new = (...) ->
  self = setmetatable({}, WeblisketFinder)
  WeblisketFinder._jinit(self, ...)
  return self
WeblisketFinder.findAll = (path) =>
  jm_fn_3 = ->
    self.logUtil\putF(self.commonStrings_pWeblisketFinder.START, self, 'findAll')
    do
      return '__jreturn', self.subDirectory_pWeblisketFinder\search(WeblisketFinder.KEY, AbFile.createAbFile(path))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pWeblisketFinder.EXCEPTION, self, 'findAll', e)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        self.logUtil\put(self.commonStrings_pWeblisketFinder.EXCEPTION, self, 'findAll', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WeblisketFinder.getInstallationPath = (file) =>
  jm_fn_4 = ->
    filePath = file\getPath()
    end_ = ((string.find(filePath, WeblisketFinder.KEY, 1, true) or 0) - 1)
    if end_ < 0
      do
        return '__jreturn', nil
    do
      return '__jreturn', string.sub(filePath, (0) + 1, end_)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRELOADERERROR)
        self.logUtil\put(self.commonStrings_pWeblisketFinder.EXCEPTION, self, 'getInstallationPath', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
WeblisketFinder.main = (args) ->
  stringUtil = StringUtil.getInstance()
  vector = WeblisketFinder.getInstance()\findAll(stringUtil.EMPTY_STRING)
  print(vector\size())
  return
WeblisketFinder.instance_f = WeblisketFinder.new()
WeblisketFinder.KEY = 'installerdata.dat'
return WeblisketFinder

