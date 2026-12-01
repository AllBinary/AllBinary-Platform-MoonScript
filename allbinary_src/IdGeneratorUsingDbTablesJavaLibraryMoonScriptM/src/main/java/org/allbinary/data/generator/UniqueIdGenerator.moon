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
  if self.idGeneratorEntity == nil
    self.idGeneratorEntity = nil
  if self.name_f == nil
    self.name_f = nil
  return
UniqueIdGenerator._jinit = (self) ->
  UniqueIdGenerator._init_fields(self)
  self.idGeneratorEntity = IdGeneratorEntityFactory.getInstance()
  return self
UniqueIdGenerator.new = (...) ->
  self = setmetatable({}, UniqueIdGenerator)
  UniqueIdGenerator._jinit(self, ...)
  return self
UniqueIdGenerator.initialize = (value) =>
  jm_fn_3 = ->
    vector = BasicArrayListD.new()
    vector\add(self.name_f)
    vector\add(tostring(tostring(value)))
    self.idGeneratorEntity\insert(vector)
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
  self.name_f = name
  return
UniqueIdGenerator.getNext = =>
  jm_fn_4 = ->
    idLong = self.idGeneratorEntity\get(self.name_f)
    newValue = tostring(require('allbinary_java').number_value(idLong, 'longValue') + 1)
    self.idGeneratorEntity\update(self.name_f, newValue)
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
  if try_ok and try_error == '__jreturn'
    return try_value
  return
UniqueIdGenerator.EXT = '.unq'
return UniqueIdGenerator

