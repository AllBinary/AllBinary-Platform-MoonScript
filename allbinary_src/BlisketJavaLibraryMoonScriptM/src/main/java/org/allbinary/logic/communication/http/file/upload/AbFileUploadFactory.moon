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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPERROR)
        commonStrings = CommonStrings.getInstance()
        self.logUtil\put(commonStrings.EXCEPTION, self, 'get()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      commonStrings = CommonStrings.getInstance()
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPERROR)
        self.logUtil\put(commonStrings.EXCEPTION, self, 'get()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbFileUploadFactory.instance_f = AbFileUploadFactory.new()
return AbFileUploadFactory

