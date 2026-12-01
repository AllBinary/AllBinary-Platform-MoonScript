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
LogoImageFileUtil.__index = LogoImageFileUtil
LogoImageFileUtil.className = 'LogoImageFileUtil'
LogoImageFileUtil.javaClassName = 'org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil'
LogoImageFileUtil._init_fields = =>
  self.directory = Directory.getInstance()
  if self.fileName == nil
    self.fileName = nil
  if self.imageFileAbPath == nil
    self.imageFileAbPath = nil
  return
LogoImageFileUtil._jinit = (self, imageAbPath, imageFile) ->
  LogoImageFileUtil._init_fields(self)
  self.fileName = imageFile
  self.imageFileAbPath = imageAbPath
  return self
LogoImageFileUtil.new = (...) ->
  self = setmetatable({}, LogoImageFileUtil)
  LogoImageFileUtil._jinit(self, ...)
  return self
LogoImageFileUtil.saveFiles = (fileItem) =>
  if rawequal(self.fileName, nil)
    error(require('java.lang.Exception').new('Image File Name Was Null'), 0)
  if not (self.directory\create(self.imageFileAbPath))
    error(require('java.lang.Exception').new('Unable to save file to non creatable directory'), 0)
  originalImageFile = AbFile.createAbFile(require('allbinary_java').to_string(tostring(self.imageFileAbPath)) .. require('allbinary_java').to_string(self.fileName))
  originalImageFile\createNewFile()
  FileUtil.getInstance()\write(ByteArrayInputStream.new(fileItem\get()), originalImageFile)
  return
return LogoImageFileUtil

