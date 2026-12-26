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
-- package org.allbinary.data.generator
UniqueIdGenerator = {}
package.loaded['org.allbinary.data.generator.UniqueIdGenerator'] = UniqueIdGenerator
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
IOException = java_lazy('java.io.IOException')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
IdGeneratorEntity = java_lazy('org.allbinary.data.tables.generator.IdGeneratorEntity')
IdGeneratorEntityFactory = java_lazy('org.allbinary.data.tables.generator.IdGeneratorEntityFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
IdGeneratorInterface = require('org.allbinary.data.generator.IdGeneratorInterface')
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
UniqueIdGenerator.__index = UniqueIdGenerator
UniqueIdGenerator.className = 'UniqueIdGenerator'
UniqueIdGenerator.javaClassName = 'org.allbinary.data.generator.UniqueIdGenerator'
UniqueIdGenerator.java_implements = ' IdGeneratorInterface '
UniqueIdGenerator.java_interfaces = ->
  return {IdGeneratorInterface}
UniqueIdGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.idGeneratorEntity_pUniqueIdGenerator == nil
    self.idGeneratorEntity_pUniqueIdGenerator = nil
  if self.name_f_pUniqueIdGenerator == nil
    self.name_f_pUniqueIdGenerator = nil
  return
UniqueIdGenerator._jinit = (self) ->
  UniqueIdGenerator._init_fields(self)
  self.idGeneratorEntity_pUniqueIdGenerator = IdGeneratorEntityFactory.getInstance()
  return self
UniqueIdGenerator.new = (...) ->
  self = setmetatable({}, UniqueIdGenerator)
  UniqueIdGenerator._jinit(self, ...)
  return self
UniqueIdGenerator.initialize = (value) =>
  jm_fn_3 = ->
    vector = BasicArrayListD.new()
    vector\add(self.name_f_pUniqueIdGenerator)
    vector\add(require('allbinary_java').to_string(require('java.lang.Long').valueOf(value)))
    self.idGeneratorEntity_pUniqueIdGenerator\insert(vector)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, 'initialize', e)
  if not try_ok
    error(try_error, 0)
  return
UniqueIdGenerator.setFile = (filePathName, name) =>
  self.name_f_pUniqueIdGenerator = name
  return
UniqueIdGenerator.getNext = =>
  jm_fn_4 = ->
    idLong = self.idGeneratorEntity_pUniqueIdGenerator\get(self.name_f_pUniqueIdGenerator)
    newValue = require('java.lang.Long').valueOf(require('allbinary_java').number_value(idLong, 'longValue') + 1)
    self.idGeneratorEntity_pUniqueIdGenerator\update(self.name_f_pUniqueIdGenerator, newValue)
    do
      return '__jreturn', require('allbinary_java').to_string(idLong)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, 'getNext', e)
      return 'Error'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueIdGenerator.EXT = '.unq'
return UniqueIdGenerator

