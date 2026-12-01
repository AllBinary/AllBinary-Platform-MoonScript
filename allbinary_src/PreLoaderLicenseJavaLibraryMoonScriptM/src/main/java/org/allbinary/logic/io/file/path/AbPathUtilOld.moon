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
-- package org.allbinary.logic.io.file.path
AbPathUtilOld = {}
package.loaded['org.allbinary.logic.io.file.path.AbPathUtilOld'] = AbPathUtilOld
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
FilePathData = java_lazy('org.allbinary.logic.io.file.FilePathData')
AbFilePath = java_lazy('org.allbinary.logic.io.path.AbFilePath')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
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
AbPathUtilOld.__index = AbPathUtilOld
AbPathUtilOld.className = 'AbPathUtilOld'
AbPathUtilOld.javaClassName = 'org.allbinary.logic.io.file.path.AbPathUtilOld'
AbPathUtilOld._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abPathData = AbPathData.getInstance()
  self.filePathData = FilePathData.getInstance()
  return
AbPathUtilOld.getInstance = ->
  return AbPathUtilOld.instance_f
AbPathUtilOld._jinit = (self) ->
  AbPathUtilOld._init_fields(self)
  return self
AbPathUtilOld.new = (...) ->
  self = setmetatable({}, AbPathUtilOld)
  AbPathUtilOld._jinit(self, ...)
  return self
AbPathUtilOld.getExtension_j1_1 = (abFilePath) =>
  return self\getExtension(tostring(abFilePath))
AbPathUtilOld.getExtension_j1_2 = (abPath) =>
  return self\getExtension(tostring(abPath))
AbPathUtilOld.getExtension_j1_3 = (filePath) =>
  if (#filePath) < AbPathUtilOld.MIN
    error(require('java.lang.Exception').new('Could not be a file path since its less that 4 characters'), 0)
  beginIndex = (#filePath) - AbPathUtilOld.MIN
  extension = string.sub(filePath, (beginIndex + 1) + 1)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('FileExtension: ') .. require('allbinary_java').to_string(extension), self, 'getExtension()')
  return extension
AbPathUtilOld.getExtension = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getExtension_j1(...)
  error('No method getExtension takes ' .. count .. ' arguments')
  return
AbPathUtilOld.getExtension__jdispatcher = AbPathUtilOld.getExtension
AbPathUtilOld.getExtension_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbFilePath'))
    return AbPathUtilOld.getExtension_j1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'AbPath'))
    return AbPathUtilOld.getExtension_j1_2(self, ...)
  return AbPathUtilOld.getExtension_j1_3(self, ...)
AbPathUtilOld.getWithoutExtension_j1_1 = (abFilePath) =>
  return self\getWithoutExtension(tostring(abFilePath))
AbPathUtilOld.getWithoutExtension_j1_2 = (abPath) =>
  return self\getWithoutExtension(tostring(abPath))
AbPathUtilOld.getWithoutExtension_j1_3 = (filePath) =>
  if (#filePath) < AbPathUtilOld.MIN
    error(require('java.lang.Exception').new('Could not be a file path since its less that 4 characters'), 0)
  endIndex = (#filePath) - AbPathUtilOld.MIN
  pathWithoutExtension = string.sub(filePath, (0) + 1, endIndex)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF(require('allbinary_java').to_string('FileWithoutExtension: ') .. require('allbinary_java').to_string(pathWithoutExtension), self, 'getWithoutExtension()')
  return pathWithoutExtension
AbPathUtilOld.getWithoutExtension = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getWithoutExtension_j1(...)
  error('No method getWithoutExtension takes ' .. count .. ' arguments')
  return
AbPathUtilOld.getWithoutExtension__jdispatcher = AbPathUtilOld.getWithoutExtension
AbPathUtilOld.getWithoutExtension_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or java_is(java_a1, 'AbFilePath'))
    return AbPathUtilOld.getWithoutExtension_j1_1(self, ...)
  if true and (java_a1 == nil or java_is(java_a1, 'AbPath'))
    return AbPathUtilOld.getWithoutExtension_j1_2(self, ...)
  return AbPathUtilOld.getWithoutExtension_j1_3(self, ...)
AbPathUtilOld.isValid = (path) =>
  if self\isValidStart(path)
    if self\isValidEnd(path)
      return true
  return false
AbPathUtilOld.isValidStart = (path) =>
  if rawequal(string.sub(path, (0) + 1, (0) + 1), self.abPathData.SEPARATORCHAR)
    return true
  else
    return false
  return
AbPathUtilOld.isValidEnd = (path) =>
  if StringValidationUtil.getInstance()\isEmpty(path)
    return false
  if rawequal(string.sub(path, ((#path) - 1) + 1, ((#path) - 1) + 1), self.abPathData.SEPARATORCHAR)
    return true
  else
    return false
  return
AbPathUtilOld.adjustStart = (path) =>
  if not (self\isValidStart(path))
    path = require('allbinary_java').to_string(self.abPathData.SEPARATOR) .. require('allbinary_java').to_string(path)
  return path
AbPathUtilOld.adjustEnd = (path) =>
  if not (self\isValidEnd(path))
    path = require('allbinary_java').to_string(path) .. require('allbinary_java').to_string(self.abPathData.SEPARATOR)
  return path
AbPathUtilOld.adjust = (path) =>
  if StringValidationUtil.getInstance()\isEmpty(path)
    return self.abPathData.SEPARATOR
  if ((string.find(path, '\\', 1, true) or 0) - 1) >= 0
    path = path\replace('\\', self.abPathData.SEPARATORCHAR)
  return path
AbPathUtilOld.getNameFromPath = (categoryPath) =>
  endIndex = categoryPath\lastIndexOf(self.abPathData.SEPARATOR)
  if endIndex < 0
    endIndex = categoryPath\lastIndexOf(self.filePathData.SEPARATORCHAR)
  if endIndex < 0
    return categoryPath
  if rawequal(#categoryPath, endIndex + 1)
    categoryName = string.sub(categoryPath, (0) + 1, endIndex)
    return self\getNameFromPath(categoryName)
  else
    categoryName = string.sub(categoryPath, (endIndex + 1) + 1)
    return categoryName
  return
AbPathUtilOld.removeNameFromPath = (categoryPath) =>
  endIndex = categoryPath\lastIndexOf(self.abPathData.SEPARATOR)
  if endIndex < 0
    endIndex = categoryPath\lastIndexOf(self.filePathData.SEPARATORCHAR)
  if endIndex < 0
    return AbPath.createAbPath()
  if rawequal(#categoryPath, endIndex + 1)
    return self\removeNameFromPath(string.sub(categoryPath, (0) + 1, endIndex - 1))
  else
    categoryName = string.sub(categoryPath, (0) + 1, endIndex)
    return AbPath.new(categoryName, StringUtil.getInstance().EMPTY_STRING)
  return
AbPathUtilOld.instance_f = AbPathUtilOld.new()
AbPathUtilOld.MIN = 4
return AbPathUtilOld

