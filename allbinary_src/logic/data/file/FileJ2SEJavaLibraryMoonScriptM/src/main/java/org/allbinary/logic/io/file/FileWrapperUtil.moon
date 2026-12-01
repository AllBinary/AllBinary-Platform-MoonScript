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
FileWrapperUtil = {}
package.loaded['org.allbinary.logic.io.file.FileWrapperUtil'] = FileWrapperUtil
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
File = java_lazy('java.io.File')
PreLogUtil = java_lazy('org.allbinary.logic.communication.log.PreLogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
FileWrapperUtil.__index = FileWrapperUtil
FileWrapperUtil.className = 'FileWrapperUtil'
FileWrapperUtil.javaClassName = 'org.allbinary.logic.io.file.FileWrapperUtil'
FileWrapperUtil._jinit = (self) ->
  return self
FileWrapperUtil.new = ->
  return FileWrapperUtil._jinit(setmetatable({}, FileWrapperUtil))
FileWrapperUtil.wrapFiles = (files) ->
  jm_fn_3 = ->
    abFileArray = java_new_array(nil, (files.n or (#files)))
    for index = (files.n or (#files)) - 1, 0, -1
      abFileArray[index + 1] = AbFile.new(files[index + 1])
    do
      return '__jreturn', abFileArray
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putSE('Exception Wrapping Files', 'FileWrapperUtil', 'wrapFiles', e)
    return java_new_array(nil, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
FileWrapperUtil.wrapFile = (file) ->
  jm_fn_4 = ->
    do
      return '__jreturn', AbFile.new(file)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    PreLogUtil.putSE('Exception Wrapping File', 'FileWrapperUtil', 'wrapFile', e)
    return AbFile.NULL_FILE
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return FileWrapperUtil

