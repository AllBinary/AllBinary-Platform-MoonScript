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
AbFileItem = {}
package.loaded['org.allbinary.logic.communication.http.file.upload.AbFileItem'] = AbFileItem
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
File = java_lazy('java.io.File')
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
OutputStream = java_lazy('java.io.OutputStream')
UnsupportedEncodingException = java_lazy('java.io.UnsupportedEncodingException')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
FileItemHeaders = java_lazy('org.apache.commons.fileupload.FileItemHeaders')
FileItemUtil = java_lazy('org.apache.commons.fileupload.FileItemUtil')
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
AbFileItem.__index = AbFileItem
AbFileItem.className = 'AbFileItem'
AbFileItem.javaClassName = 'org.allbinary.logic.communication.http.file.upload.AbFileItem'
AbFileItem.java_implements = ' FileItem '
AbFileItem.java_interfaces = ->
  return {FileItem}
AbFileItem._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.name_f == nil
    self.name_f = nil
  if self.fieldName == nil
    self.fieldName = nil
  if self.byteArray == nil
    self.byteArray = nil
  return
AbFileItem._jinit = (self, name, fieldName, byteArray) ->
  AbFileItem._init_fields(self)
  self.name_f = name
  self.fieldName = fieldName
  self.byteArray = byteArray
  return self
AbFileItem.new = (...) ->
  self = setmetatable({}, AbFileItem)
  AbFileItem._jinit(self, ...)
  return self
AbFileItem.getInputStream = =>
  error(java_exception('IOException', self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbFileItem.getContentType = =>
  return nil
AbFileItem.getName = =>
  return self.name_f
AbFileItem.isInMemory = =>
  return true
AbFileItem.getSize = =>
  return (self.byteArray.n or (#self.byteArray))
AbFileItem.get = =>
  return self.byteArray
AbFileItem.getString_j1 = (encoding) =>
  jm_fn_4 = (value) ->
    parts = {}
    for index = 1, value.n or (#value)
      parts[index] = string.char(value[index] & 0xFF)
    return table.concat(parts)
  return (jm_fn_4)(self.byteArray, encoding)
AbFileItem.getString_j0 = =>
  jm_fn_5 = ->
    do
      return '__jreturn', FileItemUtil.getInstance()\getString(self.byteArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'getString', e)
    return StringUtil.getInstance().EMPTY_STRING
  if try_ok and try_error == '__jreturn'
    return try_value
  return
AbFileItem.getString = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getString_j1(...)
  if count == 0
    return self\getString_j0(...)
  error('No method getString takes ' .. count .. ' arguments')
  return
AbFileItem.getString__jdispatcher = AbFileItem.getString
AbFileItem.write_j1_1 = (file) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbFileItem.write_j1_2 = (file) =>
  error(require('java.lang.Exception').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbFileItem.write = (...) =>
  count = select('#', ...)
  if count == 1
    return self\write_j1(...)
  error('No method write takes ' .. count .. ' arguments')
  return
AbFileItem.write__jdispatcher = AbFileItem.write
AbFileItem.write_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'File'))
    return AbFileItem.write_j1_1(self, ...)
  return AbFileItem.write_j1_2(self, ...)
AbFileItem.delete = =>
  ForcedLogUtil.log(self.commonStrings.NOT_IMPLEMENTED, 'delete()')
  return
AbFileItem.getFieldName = =>
  return self.fieldName
AbFileItem.setFieldName = (name) =>
  self.fieldName = name
  return
AbFileItem.isFormField = =>
  if StringValidationUtil.getInstance()\isEmpty(self.fieldName)
    return false
  else
    return true
  return
AbFileItem.setFormField = (state) =>
  return
AbFileItem.getOutputStream = =>
  error(java_exception('IOException', self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbFileItem.getHeaders = =>
  error(require('java.lang.RuntimeException').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
AbFileItem.setHeaders = (fih) =>
  error(require('java.lang.RuntimeException').new(self.commonStrings.NOT_IMPLEMENTED), 0)
  return
return AbFileItem

