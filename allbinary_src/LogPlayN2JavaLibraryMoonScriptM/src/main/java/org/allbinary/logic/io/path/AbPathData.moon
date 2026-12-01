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
AbPathData = {}
package.loaded['org.allbinary.logic.io.path.AbPathData'] = AbPathData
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
JsType = java_lazy('jsinterop.annotations.JsType')
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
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
AbPathData.__index = AbPathData
AbPathData.className = 'AbPathData'
AbPathData.javaClassName = 'org.allbinary.logic.io.path.AbPathData'
AbPathData._init_fields = =>
  self.EXTENSION_SEP = CommonSeps.getInstance().PERIOD
  self.SEPARATORCHAR = '/'
  self.SEPARATOR = CommonSeps.getInstance().FORWARD_SLASH
  return
AbPathData.getInstance = ->
  return AbPathData.instance_f
AbPathData._jinit = (self) ->
  AbPathData._init_fields(self)
  return self
AbPathData.new = (...) ->
  self = setmetatable({}, AbPathData)
  AbPathData._jinit(self, ...)
  return self
AbPathData.getExtensionIndex = (filePath) =>
  indexOfFileExtensionDelmiter = filePath\lastIndexOf(self.EXTENSION_SEP)
  indexOfLatDelimiter = filePath\lastIndexOf(self.SEPARATORCHAR)
  if indexOfFileExtensionDelmiter < 0
    return -1
  if indexOfFileExtensionDelmiter < indexOfLatDelimiter
    return -1
  return indexOfFileExtensionDelmiter
AbPathData.getExtensionWithDot = (filePath) =>
  indexOfFileExtensionDelmiter = self\getExtensionIndex(filePath)
  extension = StringUtil.getInstance().EMPTY_STRING
  if indexOfFileExtensionDelmiter >= 0
    extension = string.sub(filePath, (indexOfFileExtensionDelmiter) + 1)
  return extension
AbPathData.getExtension = (filePath) =>
  indexOfFileExtensionDelmiter = self\getExtensionIndex(filePath)
  extension = StringUtil.getInstance().EMPTY_STRING
  if indexOfFileExtensionDelmiter >= 0
    extension = string.sub(filePath, (indexOfFileExtensionDelmiter + 1) + 1)
  return extension
AbPathData.getNameFromPath = (path) =>
  endIndex = path\lastIndexOf(self.SEPARATORCHAR)
  if endIndex < 0
    endIndex = path\lastIndexOf(FilePathData.getInstance().SEPARATORCHAR)
  if endIndex < 0
    return path
  if rawequal(#path, endIndex + 1)
    categoryName = string.sub(path, (0) + 1, endIndex)
    return self\getNameFromPath(categoryName)
  else
    categoryName = string.sub(path, (endIndex + 1) + 1)
    return categoryName
  return
AbPathData.removeNameFromPath = (path) =>
  endIndex = path\lastIndexOf(self.SEPARATORCHAR)
  if endIndex < 0
    endIndex = path\lastIndexOf(FilePathData.getInstance().SEPARATORCHAR)
  if endIndex < 0
    return StringUtil.getInstance().EMPTY_STRING
  if rawequal(#path, endIndex + 1)
    return self\removeNameFromPath(string.sub(path, (0) + 1, endIndex - 1))
  else
    pathWithoutName = string.sub(path, (0) + 1, endIndex)
    return pathWithoutName
  return
AbPathData.instance_f = AbPathData.new()
return AbPathData

