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
UniqueIdGenerator.__index = UniqueIdGenerator
UniqueIdGenerator.className = 'UniqueIdGenerator'
UniqueIdGenerator.javaClassName = 'org.allbinary.data.generator.UniqueIdGenerator'
UniqueIdGenerator.java_implements = ' IdGeneratorInterface '
UniqueIdGenerator.java_interfaces = ->
  return {IdGeneratorInterface}
UniqueIdGenerator._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.newFile == nil
    self.newFile = nil
  self.id = 0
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
    self.newFile\createNewFile()
    idData = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(self.newFile)
    idData\writeLong(value)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'initialize', e)
  return
UniqueIdGenerator.setFile = (filePathName, name) =>
  self.newFile = AbFile.createAbFile(filePathName)
  return
UniqueIdGenerator.getNext = =>
  idData = nil
  idOutData = nil
  jm_fn_4 = ->
    idFile = AbFileInputStream.createFromAbFile(self.newFile)
    idData = AbDataInputStream.new(idFile)
    self.id = idData\readLong()
    idOutFile = AbFileOutputStream.createFromAbFile(self.newFile)
    idOutData = AbDataOutputStream.new(idOutFile)
    idOutData\writeLong(self.id + 1)
    idLong = self.id
    do
      return '__jreturn', tostring(idLong)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'getNext', e)
    return 'Error'
  do
    StreamUtil.getInstance()\close(idData)
    StreamUtil.getInstance()\close(idOutData)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueIdGenerator.EXT = '.unq'
return UniqueIdGenerator

