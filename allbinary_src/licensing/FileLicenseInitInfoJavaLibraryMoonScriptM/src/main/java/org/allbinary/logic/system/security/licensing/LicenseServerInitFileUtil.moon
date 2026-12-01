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
LicenseServerInitFileUtil.__index = LicenseServerInitFileUtil
LicenseServerInitFileUtil.className = 'LicenseServerInitFileUtil'
LicenseServerInitFileUtil.javaClassName = 'org.allbinary.logic.system.security.licensing.LicenseServerInitFileUtil'
LicenseServerInitFileUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.NULL_OUTPUT_STREAM = SimpleFileUtil.nullOutputStream()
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
      self.logUtil\putF('Using Existing License File', self, self.commonStrings.INIT)
    else
      self\write()
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  return
LicenseServerInitFileUtil.write = =>
  fileOutputStream = self.NULL_OUTPUT_STREAM
  jm_fn_4 = ->
    resourceUtil = ResourceUtil.getInstance()
    filePath = LicenseInitInfoUtil.getInstance().INITFILENAME
    inputStream = resourceUtil\getResourceAsStream(filePath)
    self.logUtil\putF('Writing Default License File', self, self.commonStrings.INIT)
    fileStreamFactory = FileStreamFactory.getInstance()
    fileOutputStream = fileStreamFactory\getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath)
    b = 0
    index = 0
    while true
      b = inputStream\read()
      if rawequal(b, -1)
        break
      fileOutputStream\write(b)
      index = index + 1
    self.logUtil\putF(require('allbinary_java').to_string('Wrote Bytes: ') .. require('allbinary_java').to_string(index), self, self.commonStrings.INIT)
    fileOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
  do
    StreamUtil.getInstance()\close(fileOutputStream)
  return
return LicenseServerInitFileUtil

