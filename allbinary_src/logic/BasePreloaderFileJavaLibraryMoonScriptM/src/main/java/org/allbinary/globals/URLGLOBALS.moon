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
URLGLOBALS = {}
package.loaded['org.allbinary.globals.URLGLOBALS'] = URLGLOBALS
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
AppUrlGlobals = java_lazy('org.allbinary.globals.AppUrlGlobals')
UrlGlobalsInterface = java_lazy('org.allbinary.globals.UrlGlobalsInterface')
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
URLGLOBALS.__index = URLGLOBALS
URLGLOBALS.className = 'URLGLOBALS'
URLGLOBALS.javaClassName = 'org.allbinary.globals.URLGLOBALS'
URLGLOBALS._jinit = (self) ->
  return self
URLGLOBALS.new = ->
  return URLGLOBALS._jinit(setmetatable({}, URLGLOBALS))
URLGLOBALS.init = (urlGlobalsInterface) ->
  URLGLOBALS.urlGlobalsInterface = urlGlobalsInterface
  return
URLGLOBALS.isTestingMode = ->
  return URLGLOBALS.urlGlobalsInterface\isTestingMode()
URLGLOBALS.getWebappPath = ->
  return URLGLOBALS.urlGlobalsInterface\getWebappPath()
URLGLOBALS.getTestHtmlPath = ->
  return URLGLOBALS.urlGlobalsInterface\getTestHtmlPath()
URLGLOBALS.getMainPath = ->
  return URLGLOBALS.urlGlobalsInterface\getMainPath()
URLGLOBALS.urlGlobalsInterface = AppUrlGlobals.NULL_APP_URL_GLOBALS
return URLGLOBALS

