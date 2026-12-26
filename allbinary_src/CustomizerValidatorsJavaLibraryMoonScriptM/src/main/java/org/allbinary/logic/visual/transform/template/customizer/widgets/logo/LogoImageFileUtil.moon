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
-- package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
LogoImageFileUtil = {}
package.loaded['org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil'] = LogoImageFileUtil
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
ByteArrayInputStream = java_lazy('java.io.ByteArrayInputStream')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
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
LogoImageFileUtil.__index = LogoImageFileUtil
LogoImageFileUtil.className = 'LogoImageFileUtil'
LogoImageFileUtil.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil'
LogoImageFileUtil._init_fields = =>
  self.directory_pLogoImageFileUtil = Directory.getInstance()
  if self.fileName_pLogoImageFileUtil == nil
    self.fileName_pLogoImageFileUtil = nil
  if self.imageFileAbPath_pLogoImageFileUtil == nil
    self.imageFileAbPath_pLogoImageFileUtil = nil
  return
LogoImageFileUtil._jinit = (self, imageAbPath, imageFile) ->
  LogoImageFileUtil._init_fields(self)
  self.fileName_pLogoImageFileUtil = imageFile
  self.imageFileAbPath_pLogoImageFileUtil = imageAbPath
  return self
LogoImageFileUtil.new = (...) ->
  self = setmetatable({}, LogoImageFileUtil)
  LogoImageFileUtil._jinit(self, ...)
  return self
LogoImageFileUtil.saveFiles = (fileItem) =>
  if rawequal(self.fileName_pLogoImageFileUtil, nil)
    error(require('java.lang.Exception').new('Image File Name Was Null'), 0)
  if not (self.directory_pLogoImageFileUtil\create(self.imageFileAbPath_pLogoImageFileUtil))
    error(require('java.lang.Exception').new('Unable to save file to non creatable directory'), 0)
  originalImageFile = AbFile.createAbFile(require('allbinary_java').to_string(require('allbinary_java').to_string(self.imageFileAbPath_pLogoImageFileUtil)) .. require('allbinary_java').to_string(self.fileName_pLogoImageFileUtil))
  originalImageFile\createNewFile()
  FileUtil.getInstance()\write(ByteArrayInputStream.new(fileItem\get()), originalImageFile)
  return
return LogoImageFileUtil

