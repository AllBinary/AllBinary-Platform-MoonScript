-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2025 AllBinary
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
SimpleFileUtil = {}
package.loaded['org.allbinary.logic.io.file.SimpleFileUtil'] = SimpleFileUtil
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
Reader = java_lazy('java.io.Reader')
Writer = java_lazy('java.io.Writer')
NullUtil = java_lazy('org.allbinary.logic.NullUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
NullOutputStream = java_lazy('org.allbinary.logic.io.NullOutputStream')
NullReader = java_lazy('org.allbinary.logic.io.NullReader')
NullWriter = java_lazy('org.allbinary.logic.io.NullWriter')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
SimpleFileUtil.__index = SimpleFileUtil
SimpleFileUtil.className = 'SimpleFileUtil'
SimpleFileUtil.javaClassName = 'org.allbinary.logic.io.file.SimpleFileUtil'
SimpleFileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NULL_WRITER = SimpleFileUtil.nullWriter()
  self.NULL_READER = SimpleFileUtil.nullReader()
  self.commonStrings_pSimpleFileUtil = CommonStrings.getInstance()
  self.nullUtil_pSimpleFileUtil = NullUtil.getInstance()
  self.streamUtil_pSimpleFileUtil = StreamUtil.getInstance()
  return
SimpleFileUtil._jinit = (self) ->
  SimpleFileUtil._init_fields(self)
  return self
SimpleFileUtil.new = ->
  return SimpleFileUtil._jinit(setmetatable({}, SimpleFileUtil))
SimpleFileUtil.getInstance = ->
  return SimpleFileUtil.instance_f
SimpleFileUtil.nullOutputStream = ->
  return NullOutputStream.NULL_OUTPUT_STREAM
SimpleFileUtil.nullWriter = ->
  return NullWriter.NULL_WRITER
SimpleFileUtil.nullReader = ->
  return NullReader.NULL_READER
SimpleFileUtil.loadFileAsList = (inputStream, max, byteArray1) =>
  return self\loadFileAsListReturnLine(inputStream, max, byteArray1, 0)
SimpleFileUtil.loadFileAsListReturnLine = (inputStream, max, byteArray1, includeReturnLine) =>
  stringList = BasicArrayListD.new()
  if rawequal(inputStream, nil)
    return stringList
  byteArray = self.nullUtil_pSimpleFileUtil.NULL_BYTE_ARRAY
  jm_fn_3 = ->
    outputStream2 = require('java.io.ByteArrayOutputStream').new(max)
    byteArray = self.streamUtil_pSimpleFileUtil\getByteArray(inputStream, outputStream2, byteArray1)
    self.streamUtil_pSimpleFileUtil\close(inputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.streamUtil_pSimpleFileUtil\close(inputStream)
      self.logUtil\put(self.commonStrings_pSimpleFileUtil.EXCEPTION, self, self.commonStrings_pSimpleFileUtil.ADD, e)
  if not try_ok
    error(try_error, 0)
  if rawequal(byteArray, nil)
    return stringList
  size = (byteArray.n or (#byteArray))
  index = 0
  startIndex = 0
  returnLine = 0
  while index < size
    startIndex = index
    while index < size - 1 and (not rawequal(byteArray[index + 1], ((require('allbinary_java').char_code('\n') + 0x80 & 0xFF) - 0x80)))
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    if rawequal(includeReturnLine, 0)
      if index > 0 and rawequal(byteArray[index - 1 + 1], ((require('allbinary_java').char_code('\r') + 0x80 & 0xFF) - 0x80))
        returnLine = 1
      else
        returnLine = 0
    jm_fn_4 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    s = (jm_fn_4)(byteArray, startIndex, ((((index + includeReturnLine - returnLine - startIndex) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
    stringList\add(s)
    index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
  return stringList
SimpleFileUtil.createStringFromArrayOfStrings = (stringArray) =>
  stringMaker = StringMaker.new()
  size = (stringArray.n or (#stringArray))
  for index = 0, size - 1
    stringMaker\append(stringArray[index + 1])
  return require('allbinary_java').to_string(stringMaker)
SimpleFileUtil.instance_f = SimpleFileUtil.new()
return SimpleFileUtil

