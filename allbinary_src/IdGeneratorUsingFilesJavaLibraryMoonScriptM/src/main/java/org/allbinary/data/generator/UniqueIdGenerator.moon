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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbDataInputStream = java_lazy('org.allbinary.logic.io.AbDataInputStream')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
  if self.newFile_pUniqueIdGenerator == nil
    self.newFile_pUniqueIdGenerator = nil
  self.id_pUniqueIdGenerator = 0
  return
UniqueIdGenerator._jinit = (self) ->
  UniqueIdGenerator._init_fields(self)
  return self
UniqueIdGenerator.new = (...) ->
  self = setmetatable({}, UniqueIdGenerator)
  UniqueIdGenerator._jinit(self, ...)
  return self
UniqueIdGenerator.initialize = (value) =>
  jm_fn_3 = ->
    self.newFile_pUniqueIdGenerator\createNewFile()
    idData = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(self.newFile_pUniqueIdGenerator)
    idData\writeLong(value)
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
  self.newFile_pUniqueIdGenerator = AbFile.createAbFile(filePathName)
  return
UniqueIdGenerator.getNext = =>
  idData = nil
  idOutData = nil
  jm_fn_4 = ->
    idFile = AbFileInputStream.createFromAbFile(self.newFile_pUniqueIdGenerator)
    idData = AbDataInputStream.new(idFile)
    self.id_pUniqueIdGenerator = idData\readLong()
    idOutFile = AbFileOutputStream.createFromAbFile(self.newFile_pUniqueIdGenerator)
    idOutData = AbDataOutputStream.new(idOutFile)
    idOutData\writeLong(self.id_pUniqueIdGenerator + 1)
    idLong = self.id_pUniqueIdGenerator
    do
      return '__jreturn', require('allbinary_java').to_string(idLong)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_5 = (e) ->
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
          commonStrings = CommonStrings.getInstance()
          self.logUtil\put(commonStrings.EXCEPTION, self, 'getNext', e)
        do
          return '__jreturn', 'Error'
        return
      try_ok, try_error, try_value = pcall(jm_fn_5, try_error)
  do
    StreamUtil.getInstance()\close(idData)
    StreamUtil.getInstance()\close(idOutData)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueIdGenerator.EXT = '.unq'
return UniqueIdGenerator

