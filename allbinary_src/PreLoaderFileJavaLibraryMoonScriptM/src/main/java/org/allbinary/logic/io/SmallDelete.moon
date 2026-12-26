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
SmallDelete = {}
package.loaded['org.allbinary.logic.io.SmallDelete'] = SmallDelete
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
DataOutputStream = java_lazy('java.io.DataOutputStream')
FileOutputStream = java_lazy('java.io.FileOutputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFileSystem = java_lazy('org.allbinary.logic.io.file.AbFileSystem')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
SmallDelete.__index = SmallDelete
SmallDelete.className = 'SmallDelete'
SmallDelete.javaClassName = 'org.allbinary.logic.io.SmallDelete'
SmallDelete._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pSmallDelete = CommonStrings.getInstance()
  if self.fileName_pSmallDelete == nil
    self.fileName_pSmallDelete = nil
  if self.string__pSmallDelete == nil
    self.string__pSmallDelete = nil
  return
SmallDelete._jinit = (self, fileName) ->
  SmallDelete._init_fields(self)
  self.fileName_pSmallDelete = fileName
  self.string__pSmallDelete = AbFileSystem.getInstance()\readAsString(fileName)
  return self
SmallDelete.new = (...) ->
  self = setmetatable({}, SmallDelete)
  SmallDelete._jinit(self, ...)
  return self
SmallDelete.deleteAtStart = (start, end_) =>
  jm_fn_3 = ->
    beginIndex = 0
    endIndex = 0
    beginIndex = ((string.find(self.string__pSmallDelete, start, 1, true) or 0) - 1)
    endIndex = ((string.find(self.string__pSmallDelete, end_, 1, true) or 0) - 1)
    if endIndex > beginIndex and beginIndex >= 0 and endIndex >= 0 and beginIndex < 10 and endIndex < 525
      text = string.sub(self.string__pSmallDelete, (endIndex) + 1, #self.string__pSmallDelete)
      idFile = FileOutputStream.new(self.fileName_pSmallDelete)
      idOutData = DataOutputStream.new(idFile)
      idOutData\writeBytes(text)
      do
        return '__jreturn', true
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
        self.logUtil\put(self.commonStrings_pSmallDelete.EXCEPTION, self, 'deleteAtStart', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SmallDelete.deleteBetween = (start, end_, newText) =>
  jm_fn_4 = ->
    beginIndex = 0
    endIndex = 0
    beginIndex = ((string.find(self.string__pSmallDelete, start, 1, true) or 0) - 1)
    endIndex = ((string.find(self.string__pSmallDelete, end_, 1, true) or 0) - 1)
    if endIndex > beginIndex and beginIndex >= 0 and endIndex >= 0 and beginIndex < 50 and endIndex < 425
      newStart = string.sub(self.string__pSmallDelete, (0) + 1, beginIndex)
      text = string.sub(self.string__pSmallDelete, ((((endIndex + (#end_)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)) + 1, #self.string__pSmallDelete)
      idFile = FileOutputStream.new(self.fileName_pSmallDelete)
      idOutData = DataOutputStream.new(idFile)
      idOutData\writeBytes(require('allbinary_java').to_string(newStart) .. require('allbinary_java').to_string(newText) .. require('allbinary_java').to_string(text))
      do
        return '__jreturn', true
    do
      return '__jreturn', false
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
        self.logUtil\put(self.commonStrings_pSmallDelete.EXCEPTION, self, 'deleteAtStart', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return SmallDelete

