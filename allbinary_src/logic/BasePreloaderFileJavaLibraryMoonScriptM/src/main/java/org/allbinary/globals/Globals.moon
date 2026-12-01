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
Globals = {}
package.loaded['org.allbinary.globals.Globals'] = Globals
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
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
WebappClassLoaderInfo = java_lazy('org.allbinary.logic.system.loader.WebappClassLoaderInfo')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
AppUrlGlobals = java_lazy('org.allbinary.globals.AppUrlGlobals')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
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
Globals.__index = Globals
Globals.className = 'Globals'
Globals.javaClassName = 'org.allbinary.globals.Globals'
Globals._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
Globals.getInstance = ->
  return Globals.instance_f
Globals._jinit = (self) ->
  Globals._init_fields(self)
  return self
Globals.new = (...) ->
  self = setmetatable({}, Globals)
  Globals._jinit(self, ...)
  return self
Globals.init = (classLoader, pathString) =>
  commonStrings = CommonStrings.getInstance()
  appUrlGlobals = AppUrlGlobals.new()
  appUrlGlobals\setWebappPath(pathString)
  URLGLOBALS.init(appUrlGlobals)
  WebappClassLoaderInfo.setLoader(classLoader)
  stringBuffer = StringMaker.new()
  stringBuffer\append('Setting Up AllBinary System Configuration Args: ')
  stringBuffer\append(pathString)
  stringBuffer\append(' ClassLoader: ')
  stringBuffer\append((getmetatable(classLoader).javaClassName or getmetatable(classLoader).className))
  self.logUtil\putF(tostring(stringBuffer), self, commonStrings.INIT)
  stringValidationUtil = StringValidationUtil.getInstance()
  if stringValidationUtil\isEmpty(pathString)
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append('No Path Provided. Using Process Path: ')
    stringBuffer\append(pathString)
    stringBuffer\append(CommonSeps.getInstance().SPACE)
    stringBuffer\append(CommonSeps.getInstance().EQUALS)
    stringBuffer\append(CommonSeps.getInstance().SPACE)
    stringBuffer\append(URLGLOBALS.getWebappPath())
    self.logUtil\putF(tostring(stringBuffer), self, commonStrings.INIT)
  stringBuffer\delete(0, stringBuffer\length())
  stringBuffer\append('Webapp Path Set To: ')
  stringBuffer\append(URLGLOBALS.getWebappPath())
  self.logUtil\putF(tostring(stringBuffer), self, commonStrings.INIT)
  return
Globals.instance_f = Globals.new()
return Globals

