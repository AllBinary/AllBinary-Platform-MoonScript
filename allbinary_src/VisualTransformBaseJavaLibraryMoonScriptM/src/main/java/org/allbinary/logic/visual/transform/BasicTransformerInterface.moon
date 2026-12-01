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
-- package org.allbinary.logic.visual.transform
BasicTransformerInterface = {}
package.loaded['org.allbinary.logic.visual.transform.BasicTransformerInterface'] = BasicTransformerInterface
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
InputStream = java_lazy('java.io.InputStream')
URIResolver = java_lazy('javax.xml.transform.URIResolver')
StreamSource = java_lazy('javax.xml.transform.stream.StreamSource')
CompositeTransformInfoInterface = require('org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface')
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
BasicTransformerInterface.__index = BasicTransformerInterface
BasicTransformerInterface.className = 'BasicTransformerInterface'
BasicTransformerInterface.javaClassName = 'org.allbinary.logic.visual.transform.BasicTransformerInterface'
setmetatable(BasicTransformerInterface, {__index: CompositeTransformInfoInterface})
BasicTransformerInterface.java_interfaces = ->
  return {CompositeTransformInfoInterface}
BasicTransformerInterface.setInputStream = (inputStream) =>
  error('abstract method setInputStream')
  return
BasicTransformerInterface.setURIResolver = (uriResolver) =>
  error('abstract method setURIResolver')
  return
BasicTransformerInterface.getStreamSource = =>
  error('abstract method getStreamSource')
  return
BasicTransformerInterface.getInputStream = =>
  error('abstract method getInputStream')
  return
BasicTransformerInterface.getURIResolver = =>
  error('abstract method getURIResolver')
  return
BasicTransformerInterface.translate = (xmlDocumentStr) =>
  error('abstract method translate')
  return
return BasicTransformerInterface

