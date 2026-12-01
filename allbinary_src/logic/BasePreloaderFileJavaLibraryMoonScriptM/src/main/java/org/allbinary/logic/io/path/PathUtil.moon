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
-- package org.allbinary.logic.io.path
PathUtil = {}
package.loaded['org.allbinary.logic.io.path.PathUtil'] = PathUtil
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
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
AbFilePath = java_lazy('org.allbinary.logic.io.path.AbFilePath')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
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
PathUtil.__index = PathUtil
PathUtil.className = 'PathUtil'
PathUtil.javaClassName = 'org.allbinary.logic.io.path.PathUtil'
PathUtil._init_fields = =>
  self.abPathData = AbPathData.getInstance()
  self.filePathData = FilePathData.getInstance()
  return
PathUtil.getInstance = ->
  return PathUtil.instance_f
PathUtil._jinit = (self) ->
  PathUtil._init_fields(self)
  return self
PathUtil.new = (...) ->
  self = setmetatable({}, PathUtil)
  PathUtil._jinit(self, ...)
  return self
PathUtil.getExtensionWithAbFilePath = (abFilePath) =>
  return self.abPathData\getExtension(tostring(abFilePath))
PathUtil.getExtensionWithAbPath = (abPath) =>
  return self.abPathData\getExtension(tostring(abPath))
PathUtil.getWithoutExtensionWithAbFilePath = (abFilePath) =>
  return self\getWithoutExtension(tostring(abFilePath))
PathUtil.getWithoutExtensionWithAbPath = (abPath) =>
  return self\getWithoutExtension(tostring(abPath))
PathUtil.getWithoutExtension = (filePath) =>
  indexOfFileExtensionDelmiter = self.abPathData\getExtensionIndex(filePath)
  pathWithoutExtension = filePath
  if indexOfFileExtensionDelmiter >= 0
    pathWithoutExtension = string.sub(filePath, (0) + 1, indexOfFileExtensionDelmiter)
  return pathWithoutExtension
PathUtil.isValid = (path) =>
  if self\isValidStart(path)
    if self\isValidEnd(path)
      return true
  return false
PathUtil.isValidStart = (path) =>
  if rawequal(string.sub(path, (0) + 1, (0) + 1), self.abPathData.SEPARATORCHAR) or rawequal(string.sub(path, (0) + 1, (0) + 1), '.')
    return true
  else
    return false
  return
PathUtil.isValidEnd = (path) =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(path)
    return false
  if rawequal(string.sub(path, ((#path) - 1) + 1, ((#path) - 1) + 1), self.abPathData.SEPARATORCHAR)
    return true
  else
    return false
  return
PathUtil.adjustStart = (path) =>
  if not (self\isValidStart(path))
    path = require('allbinary_java').to_string(self.abPathData.SEPARATOR) .. require('allbinary_java').to_string(path)
  return path
PathUtil.adjustEnd = (path) =>
  if not (self\isValidEnd(path))
    path = require('allbinary_java').to_string(path) .. require('allbinary_java').to_string(self.abPathData.SEPARATOR)
  return path
PathUtil.adjust = (path) =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(path)
    return self.abPathData.SEPARATOR
  if ((string.find(path, '\\', 1, true) or 0) - 1) >= 0
    path = path\replace('\\', self.abPathData.SEPARATORCHAR)
  return path
PathUtil.removeNameFromPath = (path) =>
  endIndex = path\lastIndexOf(self.abPathData.SEPARATOR)
  if endIndex < 0
    endIndex = path\lastIndexOf(self.filePathData.SEPARATORCHAR)
  if endIndex < 0
    return AbPath.createAbPath()
  if rawequal(#path, endIndex + 1)
    return self\removeNameFromPath(string.sub(path, (0) + 1, endIndex - 1))
  else
    pathWithoutName = string.sub(path, (0) + 1, endIndex)
    return AbPath.new(pathWithoutName, StringUtil.getInstance().EMPTY_STRING)
  return
PathUtil.instance_f = PathUtil.new()
return PathUtil

