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
AbPath = {}
package.loaded['org.allbinary.logic.io.path.AbPath'] = AbPath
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
FilePathUtil = java_lazy('org.allbinary.logic.io.file.FilePathUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
PathUtil = java_lazy('org.allbinary.logic.io.path.PathUtil')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
AbPath.__index = AbPath
AbPath.className = 'AbPath'
AbPath.javaClassName = 'org.allbinary.logic.io.path.AbPath'
AbPath._init_fields = =>
  self.commonSeps = CommonSeps.getInstance()
  self.abPathData = AbPathData.getInstance()
  self.abPathUtil = PathUtil.getInstance()
  self.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
  self.schema = self.EMPTY_STRING
  self.path = self.EMPTY_STRING
  self.nameP = self.EMPTY_STRING
  self.hasSchemaP = false
  self.numberOfSeps = 0
  return
AbPath.createAbPath = ->
  jm_fn_4 = ->
    EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
    do
      return '__jreturn', AbPath.new(EMPTY_STRING, EMPTY_STRING)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    ex = try_error
    if type(ex) != 'table'
      ex = require('java.lang.RuntimeException').new(tostring(ex))
    error(require('java.lang.RuntimeException').new(), 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbPath._jinit = (self, aPath, name) ->
  AbPath._init_fields(self)
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isEmpty(aPath))
    self.schema = self\getSchema(aPath)
    self.nameP = name
    self.path = self.abPathUtil\adjustEnd(self.abPathUtil\adjust(self\getPathFromPath(aPath)))
  else
    self\init()
    if not (stringValidationUtil\isEmpty(name))
      self.nameP = name
  return self
AbPath.new = (...) ->
  self = setmetatable({}, AbPath)
  AbPath._jinit(self, ...)
  return self
AbPath.init = =>
  self.schema = self.EMPTY_STRING
  self\setPath(self.abPathData.SEPARATOR)
  self.nameP = self.EMPTY_STRING
  return
AbPath.getSchema = (aPath) =>
  beginIndex = ((string.find(aPath, self.commonSeps.COLON, 1, true) or 0) - 1)
  if beginIndex >= 0
    self.hasSchemaP = true
    return string.sub(aPath, (0) + 1, beginIndex)
  self.hasSchemaP = false
  return self.EMPTY_STRING
AbPath.hasSchema = =>
  return self.hasSchemaP
AbPath.getPathFromPath = (aPath) =>
  filePathData = FilePathData.getInstance()
  tempPath = aPath
  if not (self\hasSchema())
    tempPath = self.abPathUtil\adjustStart(tempPath)
  else
    beginIndex = ((string.find(tempPath, self.commonSeps.COLON, 1, true) or 0) - 1)
    if beginIndex >= 0
      beginIndex = beginIndex + 1
      while rawequal(string.sub(tempPath, (beginIndex) + 1, (beginIndex) + 1), self.abPathData.SEPARATORCHAR) or rawequal(string.sub(tempPath, (beginIndex) + 1, (beginIndex) + 1), filePathData.SEPARATORCHAR)
        beginIndex = beginIndex + 1
        self.numberOfSeps = self.numberOfSeps + 1
        if self.numberOfSeps > 2
          error(require('java.lang.Exception').new('Should Not Have More Than Two Seps'), 0)
      tempPath = string.sub(tempPath, (beginIndex) + 1, #tempPath)
  return tempPath
AbPath.setName = (name) =>
  self.nameP = name
  return
AbPath.getName = =>
  return self.nameP
AbPath.toString = =>
  stringBuffer = StringMaker.new()
  if self\hasSchema()
    stringBuffer\append(self.schema)
    stringBuffer\append(AbPath.NETWORK_SEP)
  stringBuffer\append(self\getPath())
  stringBuffer\append(self.nameP)
  return tostring(stringBuffer)
AbPath.__tostring = (self) ->
  return self\toString()
AbPath.toFileSystemString = =>
  if self\hasSchema()
    filePathData = FilePathData.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.schema)
    stringBuffer\append(self.commonSeps.COLON)
    stringBuffer\append(filePathData.PATH_START)
    stringBuffer\append(FilePathUtil.adjust(self\getPath()))
    stringBuffer\append(self.nameP)
    return tostring(stringBuffer)
  else
    return require('allbinary_java').to_string(FilePathUtil.adjust(self\getPath())) .. require('allbinary_java').to_string(self.nameP)
  return
AbPath.getPath = =>
  return self.path
AbPath.setPath = (path) =>
  self.path = path
  return
AbPath.NETWORK_SEP = ':/'
return AbPath

