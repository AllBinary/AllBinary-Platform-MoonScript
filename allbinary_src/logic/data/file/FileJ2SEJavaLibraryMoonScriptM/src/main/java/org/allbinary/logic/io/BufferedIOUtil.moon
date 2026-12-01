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
BufferedIOUtil = {}
package.loaded['org.allbinary.logic.io.BufferedIOUtil'] = BufferedIOUtil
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
BufferedReader = java_lazy('java.io.BufferedReader')
BufferedWriter = java_lazy('java.io.BufferedWriter')
FileReader = java_lazy('java.io.FileReader')
FileWriter = java_lazy('java.io.FileWriter')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbFileNativeUtil = java_lazy('org.allbinary.logic.io.file.AbFileNativeUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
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
BufferedIOUtil.__index = BufferedIOUtil
BufferedIOUtil.className = 'BufferedIOUtil'
BufferedIOUtil.javaClassName = 'org.allbinary.logic.io.BufferedIOUtil'
BufferedIOUtil._jinit = (self) ->
  return self
BufferedIOUtil.new = ->
  return BufferedIOUtil._jinit(setmetatable({}, BufferedIOUtil))
BufferedIOUtil.copy = (backupFile, backupFileBak) ->
  line = StringUtil.getInstance().EMPTY_STRING
  tmpOut = BufferedWriter.new(FileWriter.new(AbFileNativeUtil.get(backupFileBak)))
  tmpIn = BufferedReader.new(FileReader.new(AbFileNativeUtil.get(backupFile)))
  while tmpIn\ready()
    line = tmpIn\readLine()
    tmpOut\write(line, 0, #line)
    tmpOut\newLine()
  tmpOut\flush()
  return
return BufferedIOUtil

