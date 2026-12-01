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
-- package org.allbinary.business.init
InitInfoInterface = {}
package.loaded['org.allbinary.business.init.InitInfoInterface'] = InitInfoInterface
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
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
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
InitInfoInterface.__index = InitInfoInterface
InitInfoInterface.className = 'InitInfoInterface'
InitInfoInterface.javaClassName = 'org.allbinary.business.init.InitInfoInterface'
InitInfoInterface.isTesting = =>
  error('abstract method isTesting')
  return
InitInfoInterface.getTesting = =>
  error('abstract method getTesting')
  return
InitInfoInterface.getTestHtmlPath = =>
  error('abstract method getTestHtmlPath')
  return
InitInfoInterface.getMainPath = =>
  error('abstract method getMainPath')
  return
InitInfoInterface.setTesting = (value) =>
  error('abstract method setTesting')
  return
InitInfoInterface.setTestHtmlPath = (value) =>
  error('abstract method setTestHtmlPath')
  return
InitInfoInterface.setMainPath = (value) =>
  error('abstract method setMainPath')
  return
InitInfoInterface.isTestingValid = (testing) =>
  error('abstract method isTestingValid')
  return
InitInfoInterface.isTestHtmlPathValid = (value) =>
  error('abstract method isTestHtmlPathValid')
  return
InitInfoInterface.isMainPathValid = (value) =>
  error('abstract method isMainPathValid')
  return
return InitInfoInterface

