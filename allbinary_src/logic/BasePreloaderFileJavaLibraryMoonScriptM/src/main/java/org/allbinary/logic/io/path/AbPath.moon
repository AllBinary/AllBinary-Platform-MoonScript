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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
AbPath.__index = AbPath
AbPath.className = 'AbPath'
AbPath.javaClassName = 'org.allbinary.logic.io.path.AbPath'
AbPath._init_fields = =>
  self.commonSeps_pAbPath = CommonSeps.getInstance()
  self.abPathData_pAbPath = AbPathData.getInstance()
  self.abPathUtil_pAbPath = PathUtil.getInstance()
  self.EMPTY_STRING_pAbPath = StringUtil.getInstance().EMPTY_STRING
  self.schema = self.EMPTY_STRING_pAbPath
  self.path_pAbPath = self.EMPTY_STRING_pAbPath
  self.nameP = self.EMPTY_STRING_pAbPath
  self.hasSchemaP_pAbPath = false
  self.numberOfSeps_pAbPath = 0
  return
AbPath.createAbPath = ->
  jm_fn_4 = ->
    EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
    do
      return '__jreturn', AbPath.new(EMPTY_STRING, EMPTY_STRING)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      ex = try_error
      error(require('java.lang.RuntimeException').new(), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbPath._jinit = (self, aPath, name) ->
  AbPath._init_fields(self)
  stringValidationUtil = StringValidationUtil.getInstance()
  if not (stringValidationUtil\isEmpty(aPath))
    self.schema = self\getSchema(aPath)
    self.nameP = name
    self.path_pAbPath = self.abPathUtil_pAbPath\adjustEnd(self.abPathUtil_pAbPath\adjust(self\getPathFromPath(aPath)))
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
  self.schema = self.EMPTY_STRING_pAbPath
  self\setPath(self.abPathData_pAbPath.SEPARATOR)
  self.nameP = self.EMPTY_STRING_pAbPath
  return
AbPath.getSchema = (aPath) =>
  beginIndex = ((string.find(aPath, self.commonSeps_pAbPath.COLON, 1, true) or 0) - 1)
  if beginIndex >= 0
    self.hasSchemaP_pAbPath = true
    return string.sub(aPath, (0) + 1, beginIndex)
  self.hasSchemaP_pAbPath = false
  return self.EMPTY_STRING_pAbPath
AbPath.hasSchema = =>
  return self.hasSchemaP_pAbPath
AbPath.getPathFromPath = (aPath) =>
  filePathData = FilePathData.getInstance()
  tempPath = aPath
  if not (self\hasSchema())
    tempPath = self.abPathUtil_pAbPath\adjustStart(tempPath)
  else
    beginIndex = ((string.find(tempPath, self.commonSeps_pAbPath.COLON, 1, true) or 0) - 1)
    if beginIndex >= 0
      beginIndex = (((beginIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
      while rawequal(string.sub(tempPath, (beginIndex) + 1, (beginIndex) + 1), self.abPathData_pAbPath.SEPARATORCHAR) or rawequal(string.sub(tempPath, (beginIndex) + 1, (beginIndex) + 1), filePathData.SEPARATORCHAR)
        beginIndex = (((beginIndex + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        self.numberOfSeps_pAbPath = (((self.numberOfSeps_pAbPath + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
        if self.numberOfSeps_pAbPath > 2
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
  return require('allbinary_java').to_string(stringBuffer)
AbPath.__tostring = (self) ->
  return self\toString()
AbPath.toFileSystemString = =>
  if self\hasSchema()
    filePathData = FilePathData.getInstance()
    stringBuffer = StringMaker.new()
    stringBuffer\append(self.schema)
    stringBuffer\append(self.commonSeps_pAbPath.COLON)
    stringBuffer\append(filePathData.PATH_START)
    stringBuffer\append(FilePathUtil.adjust(self\getPath()))
    stringBuffer\append(self.nameP)
    return require('allbinary_java').to_string(stringBuffer)
  else
    return require('allbinary_java').to_string(FilePathUtil.adjust(self\getPath())) .. require('allbinary_java').to_string(self.nameP)
  return
AbPath.getPath = =>
  return self.path_pAbPath
AbPath.setPath = (path) =>
  self.path_pAbPath = path
  return
AbPath.NETWORK_SEP = ':/'
return AbPath

