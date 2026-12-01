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
HttpFileUploadUtil = {}
package.loaded['org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil'] = HttpFileUploadUtil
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
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ClassUtil = java_lazy('org.allbinary.logic.java.anyType.clazz.ClassUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
FileItemStream = java_lazy('org.apache.commons.fileupload.FileItemStream')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
HttpFileUploadUtil.__index = HttpFileUploadUtil
HttpFileUploadUtil.className = 'HttpFileUploadUtil'
HttpFileUploadUtil.javaClassName = 'org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil'
HttpFileUploadUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
HttpFileUploadUtil.getInstance = ->
  return HttpFileUploadUtil.instance_f
HttpFileUploadUtil._jinit = (self) ->
  HttpFileUploadUtil._init_fields(self)
  return self
HttpFileUploadUtil.new = (...) ->
  self = setmetatable({}, HttpFileUploadUtil)
  HttpFileUploadUtil._jinit(self, ...)
  return self
HttpFileUploadUtil.isValid = (anyType) =>
  if (not rawequal(anyType, nil)) and (not (java_instanceof(anyType, String)))
    if java_instanceof(anyType, FileItem)
      return true
    else
      error(require('java.lang.Exception').new(require('allbinary_java').to_string('Object Not Instance Of FileItem but is: ') .. require('allbinary_java').to_string(ClassUtil.viewAll(anyType, CommonSeps.getInstance().NEW_LINE))), 0)
  return false
HttpFileUploadUtil.log_j1_1 = (fileItem) ->
  logUtil = LogUtil.getInstance()
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  stringBuffer\append('FileItem Log:')
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Content Type:')
  stringBuffer\append(fileItem\getContentType())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Field Name:')
  stringBuffer\append(fileItem\getFieldName())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Name:')
  stringBuffer\append(fileItem\getName())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Size:')
  stringBuffer\append(' Not Calculated Yet')
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTP)
    logUtil\putF(tostring(stringBuffer), HttpFileUploadUtil.getInstance(), 'log()')
  return
HttpFileUploadUtil.log_j1_2 = (fileItem) ->
  logUtil = LogUtil.getInstance()
  stringBuffer = StringMaker.new()
  commonSeps = CommonSeps.getInstance()
  stringBuffer\append('FileItem Log:')
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Content Type:')
  stringBuffer\append(fileItem\getContentType())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Field Name:')
  stringBuffer\append(fileItem\getFieldName())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Name:')
  stringBuffer\append(fileItem\getName())
  stringBuffer\append(commonSeps.NEW_LINE)
  stringBuffer\append('Size:')
  stringBuffer\appendlong(java_int(fileItem\getSize()))
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
    logUtil\putF(tostring(stringBuffer), HttpFileUploadUtil.getInstance(), 'log()')
  return
HttpFileUploadUtil.log = (...) ->
  count = select('#', ...)
  if count == 1
    return HttpFileUploadUtil.log_j1(...)
  error('No method log takes ' .. count .. ' arguments')
  return
HttpFileUploadUtil.log__jdispatcher = HttpFileUploadUtil.log
HttpFileUploadUtil.log_j1 = (...) ->
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'FileItemStream'))
    return HttpFileUploadUtil.log_j1_1(...)
  return HttpFileUploadUtil.log_j1_2(...)
HttpFileUploadUtil.instance_f = HttpFileUploadUtil.new()
return HttpFileUploadUtil

