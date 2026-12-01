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
-- package org.allbinary.logic.io.file
AbFileInterface = {}
package.loaded['org.allbinary.logic.io.file.AbFileInterface'] = AbFileInterface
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
FilenameFilter = java_lazy('java.io.FilenameFilter')
IOException = java_lazy('java.io.IOException')
URI = java_lazy('java.net.URI')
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
AbFileInterface.__index = AbFileInterface
AbFileInterface.className = 'AbFileInterface'
AbFileInterface.javaClassName = 'org.allbinary.logic.io.file.AbFileInterface'
AbFileInterface.canRead = =>
  error('abstract method canRead')
  return
AbFileInterface.canWrite = =>
  error('abstract method canWrite')
  return
AbFileInterface.createNewFile = =>
  error('abstract method createNewFile')
  return
AbFileInterface.delete = =>
  error('abstract method delete')
  return
AbFileInterface.deleteOnExit = =>
  error('abstract method deleteOnExit')
  return
AbFileInterface.exists = =>
  error('abstract method exists')
  return
AbFileInterface.getAbsolutePath = =>
  error('abstract method getAbsolutePath')
  return
AbFileInterface.getCanonicalPath = =>
  error('abstract method getCanonicalPath')
  return
AbFileInterface.getParent = =>
  error('abstract method getParent')
  return
AbFileInterface.getPath = =>
  error('abstract method getPath')
  return
AbFileInterface.isAbsolute = =>
  error('abstract method isAbsolute')
  return
AbFileInterface.isDirectory = =>
  error('abstract method isDirectory')
  return
AbFileInterface.isFile = =>
  error('abstract method isFile')
  return
AbFileInterface.isHidden = =>
  error('abstract method isHidden')
  return
AbFileInterface.lastModified = =>
  error('abstract method lastModified')
  return
AbFileInterface.length = =>
  error('abstract method length')
  return
AbFileInterface.list = =>
  error('abstract method list')
  return
AbFileInterface.listWithFilter = (filter) =>
  error('abstract method listWithFilter')
  return
AbFileInterface.mkdir = =>
  error('abstract method mkdir')
  return
AbFileInterface.mkdirs = =>
  error('abstract method mkdirs')
  return
AbFileInterface.setLastModified = (time) =>
  error('abstract method setLastModified')
  return
AbFileInterface.setReadOnly = =>
  error('abstract method setReadOnly')
  return
AbFileInterface.toString = =>
  error('abstract method toString')
  return
AbFileInterface.__tostring = (self) ->
  return self\toString()
AbFileInterface.toURI = =>
  error('abstract method toURI')
  return
return AbFileInterface

