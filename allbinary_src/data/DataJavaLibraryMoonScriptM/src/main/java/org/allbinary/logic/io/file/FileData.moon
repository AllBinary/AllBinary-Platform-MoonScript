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
FileData = {}
package.loaded['org.allbinary.logic.io.file.FileData'] = FileData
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
FileData.__index = FileData
FileData.className = 'FileData'
FileData.javaClassName = 'org.allbinary.logic.io.file.FileData'
FileData._init_fields = =>
  self.NAME = 'FILE_NAME'
  self.ISFILE = 'FILE_ISFILE'
  self.ISDIRECTORY = 'FILE_ISDIRECTORY'
  self.ISHIDDEN = 'FILE_ISHIDDEN'
  self.ISABSOLUTE = 'FILE_ISABSOLUTE'
  self.ROOT_NAME = 'FILE_ROOT_NAME'
  self.PATH = 'FILE_PATH'
  self.ABSOLUTE_PATH = 'FILE_ABSOLUTE_PATH'
  self.CANONICAL_PATH = 'FILE_CANONICAL_PATH'
  self.PARENT = 'FILE_PARENT'
  self.MINLEN = 1
  self.MAXLEN = 120
  self.MAXIMAGEFILESIZE = 1048576
  self.MINIMAGEFILESIZE = 32
  self.MAXDOWNLOADABLEFILESIZE = 1048576 * 20
  self.MINDOWNLOADABLEFILESIZE = 1
  return
FileData.getInstance = ->
  return FileData.instance_f
FileData._jinit = (self) ->
  FileData._init_fields(self)
  return self
FileData.new = (...) ->
  self = setmetatable({}, FileData)
  FileData._jinit(self, ...)
  return self
FileData.instance_f = FileData.new()
return FileData

