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
-- package org.allbinary.logic.io
SmallInsert = {}
package.loaded['org.allbinary.logic.io.SmallInsert'] = SmallInsert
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
DataOutputStream = java_lazy('java.io.DataOutputStream')
FileOutputStream = java_lazy('java.io.FileOutputStream')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFileSystem = java_lazy('org.allbinary.logic.io.file.AbFileSystem')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
SmallInsert.__index = SmallInsert
SmallInsert.className = 'SmallInsert'
SmallInsert.javaClassName = 'org.allbinary.logic.io.SmallInsert'
SmallInsert._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.fileName == nil
    self.fileName = nil
  if self.string_ == nil
    self.string_ = nil
  return
SmallInsert._jinit = (self, fileName) ->
  SmallInsert._init_fields(self)
  self.fileName = fileName
  self.string_ = AbFileSystem.getInstance()\readAsString(fileName)
  return self
SmallInsert.new = (...) ->
  self = setmetatable({}, SmallInsert)
  SmallInsert._jinit(self, ...)
  return self
SmallInsert.atBeginning = (text) =>
  jm_fn_3 = ->
    idFile = FileOutputStream.new(self.fileName)
    idOutData = DataOutputStream.new(idFile)
    idOutData\writeBytes(require('allbinary_java').to_string(text) .. require('allbinary_java').to_string(self.string_))
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'insertAtBeginning', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SmallInsert.after = (text, after) =>
  jm_fn_4 = ->
    index = ((string.find(self.string_, after, 1, true) or 0) - 1)
    if index < 0
      print(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string('No such start: ') .. require('allbinary_java').to_string(after)) .. require('allbinary_java').to_string(' in: ')) .. require('allbinary_java').to_string(self.string_))
      do
        return '__jreturn', false
    index = index + (#after)
    start = string.sub(self.string_, (0) + 1, index)
    end_ = string.sub(self.string_, (index + 1) + 1, #self.string_)
    idFile = FileOutputStream.new(self.fileName)
    idOutData = DataOutputStream.new(idFile)
    idOutData\writeBytes(require('allbinary_java').to_string(require('allbinary_java').to_string(start) .. require('allbinary_java').to_string(text)) .. require('allbinary_java').to_string(end_))
    idOutData\close()
    idFile\close()
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'after', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
SmallInsert.atEnd = (text) =>
  jm_fn_5 = ->
    idFile = FileOutputStream.new(self.fileName)
    idOutData = DataOutputStream.new(idFile)
    idOutData\writeBytes(require('allbinary_java').to_string(self.string_) .. require('allbinary_java').to_string(text))
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().IDLOGGING)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'insertAtEnd', e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return SmallInsert

