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
LineReader = {}
package.loaded['org.allbinary.logic.io.LineReader'] = LineReader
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
DataInputStream = java_lazy('java.io.DataInputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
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
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
LineReader.__index = LineReader
LineReader.className = 'LineReader'
LineReader.javaClassName = 'org.allbinary.logic.io.LineReader'
LineReader._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pLineReader = CommonStrings.getInstance()
  if self.fileName_pLineReader == nil
    self.fileName_pLineReader = nil
  if self.string__pLineReader == nil
    self.string__pLineReader = nil
  self.index_pLineReader = 0
  if self.idFile_pLineReader == nil
    self.idFile_pLineReader = nil
  if self.idData_pLineReader == nil
    self.idData_pLineReader = nil
  return
LineReader._jinit = (self, fileName) ->
  LineReader._init_fields(self)
  jm_fn_4 = ->
    bytes = java_typed_array('B', java_new_array(0, 100000))
    self.fileName_pLineReader = fileName
    self.idFile_pLineReader = AbFileInputStream.new(fileName)
    self.idFile_pLineReader\read(bytes)
    jm_fn_5 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    self.string__pLineReader = (jm_fn_5)(bytes)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put('File: ' .. require('allbinary_java').to_string(fileName), self, 'LineReader', e)
      do
        nil
  if not try_ok
    error(try_error, 0)
  return self
LineReader.new = (...) ->
  self = setmetatable({}, LineReader)
  LineReader._jinit(self, ...)
  return self
LineReader.hasNext = =>
  jm_fn_6 = ->
    nextIndex = ((string.find(self.string__pLineReader, CommonSeps.getInstance().NEW_LINE, (self.index_pLineReader) + 1, true) or 0) - 1)
    if rawequal(nextIndex, -(1))
      do
        return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLineReader.EXCEPTION, self, 'hasNext', e)
      do
        nil
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
LineReader.next = =>
  jm_fn_7 = ->
    nextIndex = ((string.find(self.string__pLineReader, CommonSeps.getInstance().NEW_LINE, (self.index_pLineReader) + 1, true) or 0) - 1)
    if rawequal(nextIndex, -(1))
      error(require('java.lang.Exception').new('next() should have been called first'), 0)
    temp = string.sub(self.string__pLineReader, (self.index_pLineReader) + 1, nextIndex)
    self.index_pLineReader = (((nextIndex + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    do
      return '__jreturn', temp
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLineReader.EXCEPTION, self, 'next', e)
      do
        nil
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return LineReader

