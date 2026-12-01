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
-- package org.allbinary.logic.visual.transform.info.objectConfig
TransformInfoObjectConfigInterface = {}
package.loaded['org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface'] = TransformInfoObjectConfigInterface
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
DomDocumentMappingInterface = require('org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
TransformInfoObjectConfigInterface.__index = TransformInfoObjectConfigInterface
TransformInfoObjectConfigInterface.className = 'TransformInfoObjectConfigInterface'
TransformInfoObjectConfigInterface.javaClassName = 'org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface'
setmetatable(TransformInfoObjectConfigInterface, {__index: DomDocumentMappingInterface})
TransformInfoObjectConfigInterface.java_interfaces = ->
  return {DomDocumentMappingInterface}
TransformInfoObjectConfigInterface.containsView = (transformInfoInterface) =>
  error('abstract method containsView')
  return
TransformInfoObjectConfigInterface.getName = =>
  error('abstract method getName')
  return
TransformInfoObjectConfigInterface.getTransformsGroup = (group) =>
  error('abstract method getTransformsGroup')
  return
TransformInfoObjectConfigInterface.getTransforms = =>
  error('abstract method getTransforms')
  return
TransformInfoObjectConfigInterface.getParentTransforms = =>
  error('abstract method getParentTransforms')
  return
TransformInfoObjectConfigInterface.getGroupTransforms = =>
  error('abstract method getGroupTransforms')
  return
TransformInfoObjectConfigInterface.getOutputTypeName = =>
  error('abstract method getOutputTypeName')
  return
TransformInfoObjectConfigInterface.setOutputTypeName = (value) =>
  error('abstract method setOutputTypeName')
  return
TransformInfoObjectConfigInterface.getInputOutputTypeName = =>
  error('abstract method getInputOutputTypeName')
  return
TransformInfoObjectConfigInterface.getInputOutputTypeFile = =>
  error('abstract method getInputOutputTypeFile')
  return
TransformInfoObjectConfigInterface.getImportUriPath = =>
  error('abstract method getImportUriPath')
  return
TransformInfoObjectConfigInterface.toString = =>
  error('abstract method toString')
  return
TransformInfoObjectConfigInterface.__tostring = (self) ->
  return self\toString()
return TransformInfoObjectConfigInterface

