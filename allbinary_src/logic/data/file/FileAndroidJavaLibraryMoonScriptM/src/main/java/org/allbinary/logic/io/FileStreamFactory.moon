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
-- package org.allbinary.logic.io
FileStreamFactory = {}
package.loaded['org.allbinary.logic.io.FileStreamFactory'] = FileStreamFactory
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
Context = java_lazy('android.content.Context')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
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
FileStreamFactory.__index = FileStreamFactory
FileStreamFactory.className = 'FileStreamFactory'
FileStreamFactory.javaClassName = 'org.allbinary.logic.io.FileStreamFactory'
FileStreamFactory._init_fields = =>
  if self.context == nil
    self.context = nil
  return
FileStreamFactory.getInstance = ->
  if rawequal(FileStreamFactory.SINGLETON, NullUtil.getInstance().NULL_OBJECT)
    FileStreamFactory.SINGLETON = FileStreamFactory.new(ResourceUtil.getInstance()\getContext())
  return FileStreamFactory.SINGLETON
FileStreamFactory._jinit = (self, context) ->
  FileStreamFactory._init_fields(self)
  self.context = context
  return self
FileStreamFactory.new = (...) ->
  self = setmetatable({}, FileStreamFactory)
  FileStreamFactory._jinit(self, ...)
  return self
FileStreamFactory.getFileInputStreamInstance = (path, fileName) =>
  return AbFileInputStream.new(self\getContext()\openFileInput(fileName))
FileStreamFactory.getFileOutputStreamInstance = (path, fileName) =>
  context = self\getContext()
  context\deleteFile(fileName)
  return AbFileOutputStream.new(context\openFileOutput(fileName, 0))
FileStreamFactory.delete = (path, fileName) =>
  self\getContext()\deleteFile(fileName)
  return
FileStreamFactory.getContext = =>
  return self.context
FileStreamFactory.SINGLETON = NullUtil.getInstance().NULL_OBJECT
return FileStreamFactory

