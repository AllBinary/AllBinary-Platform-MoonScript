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
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
AbFilePath = java_lazy('org.allbinary.logic.io.path.AbFilePath')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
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
PathUtil.__index = PathUtil
PathUtil.className = 'PathUtil'
PathUtil.javaClassName = 'org.allbinary.logic.io.path.PathUtil'
PathUtil._init_fields = =>
  self.abPathData_pPathUtil = AbPathData.getInstance()
  self.filePathData_pPathUtil = FilePathData.getInstance()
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
  return self.abPathData_pPathUtil\getExtension(require('allbinary_java').to_string(abFilePath))
PathUtil.getExtensionWithAbPath = (abPath) =>
  return self.abPathData_pPathUtil\getExtension(require('allbinary_java').to_string(abPath))
PathUtil.getWithoutExtensionWithAbFilePath = (abFilePath) =>
  return self\getWithoutExtension(require('allbinary_java').to_string(abFilePath))
PathUtil.getWithoutExtensionWithAbPath = (abPath) =>
  return self\getWithoutExtension(require('allbinary_java').to_string(abPath))
PathUtil.getWithoutExtension = (filePath) =>
  indexOfFileExtensionDelmiter = self.abPathData_pPathUtil\getExtensionIndex(filePath)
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
  if rawequal(string.sub(path, (0) + 1, (0) + 1), self.abPathData_pPathUtil.SEPARATORCHAR) or rawequal(string.sub(path, (0) + 1, (0) + 1), '.')
    return true
  else
    return false
  return
PathUtil.isValidEnd = (path) =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(path)
    return false
  jm_fn_3 = (java_s, java_c) ->
    return string.sub(java_s, java_c + 1, java_c + 1)
  if rawequal((jm_fn_3)(path, (#path) - 1), self.abPathData_pPathUtil.SEPARATORCHAR)
    return true
  else
    return false
  return
PathUtil.adjustStart = (path) =>
  if not (self\isValidStart(path))
    path = require('allbinary_java').to_string(self.abPathData_pPathUtil.SEPARATOR) .. require('allbinary_java').to_string(path)
  return path
PathUtil.adjustEnd = (path) =>
  if not (self\isValidEnd(path))
    path = require('allbinary_java').to_string(path) .. require('allbinary_java').to_string(self.abPathData_pPathUtil.SEPARATOR)
  return path
PathUtil.adjust = (path) =>
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(path)
    return self.abPathData_pPathUtil.SEPARATOR
  if ((string.find(path, '\\', 1, true) or 0) - 1) >= 0
    path = path\replace('\\', self.abPathData_pPathUtil.SEPARATORCHAR)
  return path
PathUtil.removeNameFromPath = (path) =>
  endIndex = path\lastIndexOf(self.abPathData_pPathUtil.SEPARATOR)
  if endIndex < 0
    endIndex = path\lastIndexOf(self.filePathData_pPathUtil.SEPARATORCHAR)
  if endIndex < 0
    return AbPath.createAbPath()
  if rawequal(#path, (((endIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000))
    return self\removeNameFromPath(string.sub(path, (0) + 1, (((endIndex - 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  else
    pathWithoutName = string.sub(path, (0) + 1, endIndex)
    return AbPath.new(pathWithoutName, StringUtil.getInstance().EMPTY_STRING)
  return
PathUtil.instance_f = PathUtil.new()
return PathUtil

