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
-- package org.allbinary.logic.io.file.zip
ZipFileUtil = {}
package.loaded['org.allbinary.logic.io.file.zip.ZipFileUtil'] = ZipFileUtil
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
ZipEntry = java_lazy('java.util.zip.ZipEntry')
ZipInputStream = java_lazy('java.util.zip.ZipInputStream')
ZipOutputStream = java_lazy('java.util.zip.ZipOutputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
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
ZipFileUtil.__index = ZipFileUtil
ZipFileUtil.className = 'ZipFileUtil'
ZipFileUtil.javaClassName = 'org.allbinary.logic.io.file.zip.ZipFileUtil'
ZipFileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pZipFileUtil = CommonStrings.getInstance()
  return
ZipFileUtil._jinit = (self) ->
  ZipFileUtil._init_fields(self)
  return self
ZipFileUtil.new = ->
  return ZipFileUtil._jinit(setmetatable({}, ZipFileUtil))
ZipFileUtil.getInstance = ->
  return ZipFileUtil.instance_f
ZipFileUtil.create = (outFilename, fileBasicArrayList) =>
  jm_fn_3 = ->
    zipFile = AbFile.createAbFile(outFilename)
    if zipFile\exists()
      zipFile\delete()
    zipFile\createNewFile()
    outputStream = ZipOutputStream.new(AbFileOutputStream.createFromAbFile(zipFile))
    streamUtil = StreamUtil.getInstance()
    stringBuffer = StringMaker.new()
    byteArray = java_typed_array('B', java_new_array(0, 16384))
    fileInputStream = nil
    size = fileBasicArrayList\size()
    current = 0
    for i = 0, size - 1
      file = fileBasicArrayList\get(i)
      if file\isDirectory()
        nil
      elseif file\isFile()
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\appendint(current)
        stringBuffer\append(' Creating Zip File Entry: ')
        stringBuffer\append(file\getPath())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'create()')
        jm_fn_4 = ->
          fileInputStream = AbFileInputStream.createFromAbFile(file)
          outputStream\putNextEntry(ZipEntry.new(file\getPath()))
          streamUtil\get(fileInputStream, outputStream, byteArray)
          outputStream\closeEntry()
          streamUtil\close(fileInputStream)
          return
        try_ok, try_error, try_value = pcall(jm_fn_4)
        if not try_ok
          try_error = require('allbinary_java').throwable(try_error)
          if require('allbinary_java').catches(try_error, 'Exception')
            try_ok = true
            e = try_error
            self.logUtil\putF('Skipping File (Probably Local): ' .. require('allbinary_java').to_string(file\getPath()), self, 'create()')
        if not try_ok
          error(try_error, 0)
      current = (((current + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    streamUtil\close(outputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pZipFileUtil.EXCEPTION, self, 'create', e)
  if not try_ok
    error(try_error, 0)
  return
ZipFileUtil.unzip = (path, zipFile, fileName) =>
  buffer = java_typed_array('B', java_new_array(0, 16384))
  inputStream = nil
  jm_fn_5 = ->
    inputStream = ZipInputStream.new(AbFileInputStream.createFromAbFile(zipFile))
    zipEntry = nil
    stringBuffer = StringMaker.new()
    fileUtil = FileUtil.getInstance()
    jm_fn_6 = ->
      java_v = inputStream\getNextEntry()
      zipEntry = java_v
      return java_v
    while not rawequal(((jm_fn_6)()), nil)
      entryName = zipEntry\getName()
      if zipEntry\isDirectory()
        nil
      else
        entryFile = AbFile.createAbFile(require('allbinary_java').to_string(path) .. require('allbinary_java').to_string(entryName))
        stringBuffer\delete(0, stringBuffer\length())
        stringBuffer\append('ZipEntry Name: ')
        stringBuffer\append(entryName)
        stringBuffer\append(' isFile: ')
        stringBuffer\appendboolean(entryFile\isFile())
        stringBuffer\append(' isDirectory: ')
        stringBuffer\appendboolean(entryFile\isDirectory())
        stringBuffer\append(' getParent: ')
        stringBuffer\append(entryFile\getParent())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'unzip')
        dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(entryFile)
        fileUtil\write(inputStream, dataOutputStream, buffer)
      inputStream\closeEntry()
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  do
    StreamUtil.getInstance()\close(inputStream)
  if not try_ok
    error(try_error, 0)
  return
ZipFileUtil.instance_f = ZipFileUtil.new()
return ZipFileUtil

