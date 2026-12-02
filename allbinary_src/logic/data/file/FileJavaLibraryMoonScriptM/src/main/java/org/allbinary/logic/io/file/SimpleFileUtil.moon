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
SimpleFileUtil.__index = SimpleFileUtil
SimpleFileUtil.className = 'SimpleFileUtil'
SimpleFileUtil.javaClassName = 'org.allbinary.logic.io.file.SimpleFileUtil'
SimpleFileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.NULL_WRITER = SimpleFileUtil.nullWriter()
  self.NULL_READER = SimpleFileUtil.nullReader()
  self.commonStrings = CommonStrings.getInstance()
  self.nullUtil = NullUtil.getInstance()
  self.streamUtil = StreamUtil.getInstance()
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
  byteArray = self.nullUtil.NULL_BYTE_ARRAY
  jm_fn_3 = ->
    outputStream2 = require('java.io.ByteArrayOutputStream').new(max)
    byteArray = self.streamUtil\getByteArray(inputStream, outputStream2, byteArray1)
    self.streamUtil\close(inputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.streamUtil\close(inputStream)
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.ADD, e)
  if rawequal(byteArray, nil)
    return stringList
  size = (byteArray.n or (#byteArray))
  index = 0
  startIndex = 0
  returnLine = 0
  while index < size
    startIndex = index
    while index < size - 1 and (not rawequal(byteArray[index + 1], require('allbinary_java').char_code('\n')))
      index = index + 1
    if rawequal(includeReturnLine, 0)
      if index > 0 and rawequal(byteArray[index - 1 + 1], require('allbinary_java').char_code('\r'))
        returnLine = 1
      else
        returnLine = 0
    jm_fn_4 = (value) ->
      parts = {}
      for index = 1, value.n or (#value)
        parts[index] = string.char(value[index] & 0xFF)
      return table.concat(parts)
    s = (jm_fn_4)(byteArray, startIndex, (index + includeReturnLine - returnLine - startIndex))
    stringList\add(s)
    index = index + 1
  return stringList
SimpleFileUtil.createStringFromArrayOfStrings = (stringArray) =>
  stringMaker = StringMaker.new()
  size = (stringArray.n or (#stringArray))
  for index = 0, size - 1
    stringMaker\append(stringArray[index + 1])
  return tostring(stringMaker)
SimpleFileUtil.instance_f = SimpleFileUtil.new()
return SimpleFileUtil

