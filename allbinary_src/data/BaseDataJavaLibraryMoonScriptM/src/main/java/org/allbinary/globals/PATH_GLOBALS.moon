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
-- package org.allbinary.globals
PATH_GLOBALS = {}
package.loaded['org.allbinary.globals.PATH_GLOBALS'] = PATH_GLOBALS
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
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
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
PATH_GLOBALS.__index = PATH_GLOBALS
PATH_GLOBALS.className = 'PATH_GLOBALS'
PATH_GLOBALS.javaClassName = 'org.allbinary.globals.PATH_GLOBALS'
PATH_GLOBALS._init_fields = =>
  if self.DATA_PATH == nil
    self.DATA_PATH = nil
  if self.INIT_PATH == nil
    self.INIT_PATH = nil
  if self.VIEWS_PATH == nil
    self.VIEWS_PATH = nil
  if self.LOG_PATH == nil
    self.LOG_PATH = nil
  if self.BACKUP_PATH == nil
    self.BACKUP_PATH = nil
  return
PATH_GLOBALS.getInstance = ->
  return PATH_GLOBALS.instance_f
PATH_GLOBALS._jinit = (self) ->
  PATH_GLOBALS._init_fields(self)
  stringBuffer = StringMaker.new()
  abPathData = AbPathData.getInstance()
  stringBuffer\append('data')
  stringBuffer\append(abPathData.SEPARATOR)
  self.DATA_PATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.DATA_PATH)
  stringBuffer\append(CommonStrings.getInstance().INIT)
  stringBuffer\append(abPathData.SEPARATOR)
  self.INIT_PATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.DATA_PATH)
  stringBuffer\append('log')
  stringBuffer\append(abPathData.SEPARATOR)
  self.LOG_PATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.DATA_PATH)
  stringBuffer\append('backup')
  stringBuffer\append(abPathData.SEPARATOR)
  self.BACKUP_PATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.INIT_PATH)
  stringBuffer\append('views')
  stringBuffer\append(abPathData.SEPARATOR)
  self.VIEWS_PATH = tostring(stringBuffer)
  return self
PATH_GLOBALS.new = (...) ->
  self = setmetatable({}, PATH_GLOBALS)
  PATH_GLOBALS._jinit(self, ...)
  return self
PATH_GLOBALS.instance_f = PATH_GLOBALS.new()
return PATH_GLOBALS

