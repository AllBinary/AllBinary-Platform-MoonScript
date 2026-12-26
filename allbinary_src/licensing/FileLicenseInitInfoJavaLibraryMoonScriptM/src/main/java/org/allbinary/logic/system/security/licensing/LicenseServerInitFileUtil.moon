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
-- package org.allbinary.logic.system.security.licensing
LicenseServerInitFileUtil = {}
package.loaded['org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil'] = LicenseServerInitFileUtil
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
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
LicenseInitInfoUtil = java_lazy('org.allbinary.business.init.LicenseInitInfoUtil')
ResourceUtil = java_lazy('org.allbinary.data.resource.ResourceUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
FileStreamFactory = java_lazy('org.allbinary.logic.io.FileStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
FileFactory = java_lazy('org.allbinary.logic.io.file.FileFactory')
SimpleFileUtil = java_lazy('org.allbinary.logic.io.file.SimpleFileUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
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
LicenseServerInitFileUtil.__index = LicenseServerInitFileUtil
LicenseServerInitFileUtil.className = 'LicenseServerInitFileUtil'
LicenseServerInitFileUtil.javaClassName = 'org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil'
LicenseServerInitFileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pLicenseServerInitFileUtil = CommonStrings.getInstance()
  self.NULL_OUTPUT_STREAM_pLicenseServerInitFileUtil = SimpleFileUtil.nullOutputStream()
  return
LicenseServerInitFileUtil._jinit = (self) ->
  LicenseServerInitFileUtil._init_fields(self)
  return self
LicenseServerInitFileUtil.new = ->
  return LicenseServerInitFileUtil._jinit(setmetatable({}, LicenseServerInitFileUtil))
LicenseServerInitFileUtil.init = =>
  jm_fn_3 = ->
    filePath = LicenseInitInfoUtil.getInstance().INITFILENAME
    LicenseInitInfoUtil.getInstance()\setFilePath(StringUtil.getInstance().EMPTY_STRING)
    if FileFactory.getInstance()\isFile(filePath)
      self.logUtil\putF('Using Existing License File', self, self.commonStrings_pLicenseServerInitFileUtil.INIT)
    else
      self\write()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pLicenseServerInitFileUtil.EXCEPTION, self, self.commonStrings_pLicenseServerInitFileUtil.INIT, e)
  if not try_ok
    error(try_error, 0)
  return
LicenseServerInitFileUtil.write = =>
  fileOutputStream = self.NULL_OUTPUT_STREAM_pLicenseServerInitFileUtil
  jm_fn_4 = ->
    resourceUtil = ResourceUtil.getInstance()
    filePath = LicenseInitInfoUtil.getInstance().INITFILENAME
    inputStream = resourceUtil\getResourceAsStream(filePath)
    self.logUtil\putF('Writing Default License File', self, self.commonStrings_pLicenseServerInitFileUtil.INIT)
    fileStreamFactory = FileStreamFactory.getInstance()
    fileOutputStream = fileStreamFactory\getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath)
    b = 0
    index = 0
    while true
      b = inputStream\read()
      if rawequal(b, -(1))
        break
      fileOutputStream\write(b)
      index = (((index + (1)) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.logUtil\putF('Wrote Bytes: ' .. require('allbinary_java').to_string(index), self, self.commonStrings_pLicenseServerInitFileUtil.INIT)
    fileOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_5 = (e) ->
        self.logUtil\put(self.commonStrings_pLicenseServerInitFileUtil.EXCEPTION, self, self.commonStrings_pLicenseServerInitFileUtil.INIT, e)
        return
      try_ok, try_error, try_value = pcall(jm_fn_5, try_error)
  do
    StreamUtil.getInstance()\close(fileOutputStream)
  if not try_ok
    error(try_error, 0)
  return
return LicenseServerInitFileUtil

