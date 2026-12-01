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
-- package org.allbinary.servlet
BlisketServletUtil = {}
package.loaded['org.allbinary.servlet.BlisketServletUtil'] = BlisketServletUtil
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
AppUrlGlobals = java_lazy('org.allbinary.globals.AppUrlGlobals')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
WebappClassLoaderInfo = java_lazy('org.allbinary.logic.system.loader.WebappClassLoaderInfo')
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
BlisketServletUtil.__index = BlisketServletUtil
BlisketServletUtil.className = 'BlisketServletUtil'
BlisketServletUtil.javaClassName = 'org.allbinary.servlet.BlisketServletUtil'
BlisketServletUtil._jinit = (self) ->
  return self
BlisketServletUtil.new = ->
  return BlisketServletUtil._jinit(setmetatable({}, BlisketServletUtil))
BlisketServletUtil.getInstance = ->
  return BlisketServletUtil.instance_f
BlisketServletUtil.init = (request) =>
  urlGlobals = AppUrlGlobals.new()
  urlGlobals\setWebappPath(request\getServletContext()\getRealPath(AbPathData.getInstance().SEPARATOR))
  URLGLOBALS.init(urlGlobals)
  WebappClassLoaderInfo.setLoader(require('java.lang.ClassLoader').getSystemClassLoader())
  return
BlisketServletUtil.instance_f = BlisketServletUtil.new()
return BlisketServletUtil

