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
FREEBLISKET_PATH_GLOBALS = {}
package.loaded['org.allbinary.globals.FREEBLISKET_PATH_GLOBALS'] = FREEBLISKET_PATH_GLOBALS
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
PATH_GLOBALS = java_lazy('org.allbinary.globals.PATH_GLOBALS')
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
FREEBLISKET_PATH_GLOBALS.__index = FREEBLISKET_PATH_GLOBALS
FREEBLISKET_PATH_GLOBALS.className = 'FREEBLISKET_PATH_GLOBALS'
FREEBLISKET_PATH_GLOBALS.javaClassName = 'org.allbinary.globals.FREEBLISKET_PATH_GLOBALS'
FREEBLISKET_PATH_GLOBALS._init_fields = =>
  if self.INSTALLPATH == nil
    self.INSTALLPATH = nil
  if self.XSLPATH == nil
    self.XSLPATH = nil
  self.TEMPLATEPATH = require('allbinary_java').to_string('template') .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.STYLEPATH = require('allbinary_java').to_string(require('allbinary_java').to_string(self.TEMPLATEPATH) .. require('allbinary_java').to_string('style')) .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.THEMEPATH = require('allbinary_java').to_string(require('allbinary_java').to_string(self.STYLEPATH) .. require('allbinary_java').to_string('theme')) .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.DBINITPATH = require('allbinary_java').to_string(require('allbinary_java').to_string(PATH_GLOBALS.getInstance().INIT_PATH) .. require('allbinary_java').to_string('db')) .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  self.LINEDATAPATH = require('allbinary_java').to_string(require('allbinary_java').to_string(PATH_GLOBALS.getInstance().INIT_PATH) .. require('allbinary_java').to_string('lineData')) .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)
  if self.CONFIGURATIONPATH == nil
    self.CONFIGURATIONPATH = nil
  if self.USERCONFIGURATIONPATH == nil
    self.USERCONFIGURATIONPATH = nil
  if self.CONTEXTCONFIGURATIONPATH == nil
    self.CONTEXTCONFIGURATIONPATH = nil
  self.LICENSEERRORPAGE = 'LicensingError.jsp'
  self.ERRORPAGE = 'Error.jsp'
  return
FREEBLISKET_PATH_GLOBALS.getInstance = ->
  return FREEBLISKET_PATH_GLOBALS.instance_f
FREEBLISKET_PATH_GLOBALS._jinit = (self) ->
  FREEBLISKET_PATH_GLOBALS._init_fields(self)
  stringBuffer = StringMaker.new()
  stringBuffer\append('install')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.INSTALLPATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(PATH_GLOBALS.getInstance().INIT_PATH)
  stringBuffer\append('views')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.XSLPATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.XSLPATH)
  stringBuffer\append('configuration')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.CONFIGURATIONPATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.CONFIGURATIONPATH)
  stringBuffer\append('user')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.USERCONFIGURATIONPATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append(self.CONFIGURATIONPATH)
  stringBuffer\append('context')
  stringBuffer\append(AbPathData.getInstance().SEPARATOR)
  self.CONTEXTCONFIGURATIONPATH = tostring(stringBuffer)
  stringBuffer\delete(0, stringBuffer\length())
  return self
FREEBLISKET_PATH_GLOBALS.new = (...) ->
  self = setmetatable({}, FREEBLISKET_PATH_GLOBALS)
  FREEBLISKET_PATH_GLOBALS._jinit(self, ...)
  return self
FREEBLISKET_PATH_GLOBALS.instance_f = FREEBLISKET_PATH_GLOBALS.new()
return FREEBLISKET_PATH_GLOBALS

