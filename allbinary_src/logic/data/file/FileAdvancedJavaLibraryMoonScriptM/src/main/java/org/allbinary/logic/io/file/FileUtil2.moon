-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
-- package org.allbinary.logic.io.file
FileUtil2 = {}
package.loaded['org.allbinary.logic.io.file.FileUtil2'] = FileUtil2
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
SimpleFileUtil = java_lazy('org.allbinary.logic.io.file.SimpleFileUtil')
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
FileUtil2.__index = FileUtil2
FileUtil2.className = 'FileUtil2'
FileUtil2.javaClassName = 'org.allbinary.logic.io.file.FileUtil2'
FileUtil2._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.streamUtil = StreamUtil.getInstance()
  return
FileUtil2.getInstance = ->
  return FileUtil2.instance_f
FileUtil2._jinit = (self) ->
  FileUtil2._init_fields(self)
  return self
FileUtil2.new = (...) ->
  self = setmetatable({}, FileUtil2)
  FileUtil2._jinit(self, ...)
  return self
FileUtil2.loadFileAsList = (file, max, byteArray1) =>
  inputStream = nil
  jm_fn_3 = ->
    inputStream = AbFileInputStream.createFromAbFile(file)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD, e)
  return SimpleFileUtil.getInstance()\loadFileAsList(inputStream, max, byteArray1)
FileUtil2.instance_f = FileUtil2.new()
return FileUtil2

