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
-- package org.allbinary.logic.visual.transform.info
TransformInfoHttpInterface = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface'] = TransformInfoHttpInterface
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
HashMap = java_lazy('java.util.HashMap')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
WeblisketSessionInterface = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface')
TransformInfoInterface = require('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
TransformInfoHttpInterface.__index = TransformInfoHttpInterface
TransformInfoHttpInterface.className = 'TransformInfoHttpInterface'
TransformInfoHttpInterface.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface'
setmetatable(TransformInfoHttpInterface, {__index: TransformInfoInterface})
TransformInfoHttpInterface.java_interfaces = ->
  return {TransformInfoInterface}
TransformInfoHttpInterface.getWeblisketSession = =>
  error('abstract method getWeblisketSession')
  return
TransformInfoHttpInterface.getPageContext = =>
  error('abstract method getPageContext')
  return
TransformInfoHttpInterface.getPropertiesHashMap = =>
  error('abstract method getPropertiesHashMap')
  return
return TransformInfoHttpInterface

