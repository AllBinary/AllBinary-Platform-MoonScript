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
-- package org.allbinary.logic.communication.http.file.upload
AbFileUploadFactory = {}
package.loaded['org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory'] = AbFileUploadFactory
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
ArrayList = java_lazy('java.util.ArrayList')
List = java_lazy('java.util.List')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
AbFileItemFactory = java_lazy('org.allbinary.logic.communication.http.AbFileItemFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
FileItemIterator = java_lazy('org.apache.commons.fileupload.FileItemIterator')
FileItemStream = java_lazy('org.apache.commons.fileupload.FileItemStream')
FileItemUtil = java_lazy('org.apache.commons.fileupload.FileItemUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AbFileItem = java_lazy('org.allbinary.logic.communication.http.file.upload.AbFileItem')
AbFileUpload = java_lazy('org.allbinary.logic.communication.http.file.upload.AbFileUpload')
HttpFileUploadUtil = java_lazy('org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil')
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
AbFileUploadFactory.__index = AbFileUploadFactory
AbFileUploadFactory.className = 'AbFileUploadFactory'
AbFileUploadFactory.javaClassName = 'org.allbinary.logic.communication.http.file.upload.AbFileUploadFactory'
AbFileUploadFactory._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
AbFileUploadFactory.getInstance = ->
  return AbFileUploadFactory.instance_f
AbFileUploadFactory._jinit = (self) ->
  AbFileUploadFactory._init_fields(self)
  return self
AbFileUploadFactory.new = (...) ->
  self = setmetatable({}, AbFileUploadFactory)
  AbFileUploadFactory._jinit(self, ...)
  return self
AbFileUploadFactory.getFileItemStreamList = (httpServletRequest) =>
  jm_fn_3 = ->
    fileUpload = AbFileUpload.new(AbFileItemFactory.new())
    iterator = fileUpload\getItemIterator(httpServletRequest)
    items = ArrayList.new()
    while iterator\hasNext()
      fileItemStream = iterator\next()
      HttpFileUploadUtil.log(fileItemStream)
      fileItem = AbFileItem.new(fileItemStream\getName(), fileItemStream\getFieldName(), FileItemUtil.getInstance()\getBytes(fileItemStream))
      items\add(fileItem)
    do
      return '__jreturn', items
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPERROR)
      commonStrings = CommonStrings.getInstance()
      self.logUtil\put(commonStrings.EXCEPTION, self, 'get()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbFileUploadFactory.getFileItemList = (httpServletRequest) =>
  jm_fn_4 = ->
    abFileUpload = AbFileUpload.new(AbFileItemFactory.new())
    do
      return '__jreturn', abFileUpload\parseRequest(httpServletRequest)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    commonStrings = CommonStrings.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPERROR)
      self.logUtil\put(commonStrings.EXCEPTION, self, 'get()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbFileUploadFactory.instance_f = AbFileUploadFactory.new()
return AbFileUploadFactory

