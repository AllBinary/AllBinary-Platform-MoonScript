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
TransformInfoData = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoData'] = TransformInfoData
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
TransformInfoData.__index = TransformInfoData
TransformInfoData.className = 'TransformInfoData'
TransformInfoData.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoData'
TransformInfoData._init_fields = =>
  self.PARENT = 'TRANSFORM_INFO_PARENT'
  self.MAPPED = 'TRANSFORM_INFO_MAPPED'
  self.NAME = 'TRANSFORM_INFO_NAME'
  self.DESCRIPTION = 'TRANSFORM_INFO_DESCRIPTION'
  self.CATEGORY = 'TRANSFORM_INFO_CATEGORY'
  self.OBJECTFILENAME = 'TRANSFORM_INFO_OBJECTFILENAME'
  self.OBJECT = 'TRANSFORM_INFO_OBJECT'
  self.OBJECTCONFIGFILENAME = 'TRANSFORM_INFO_OBJECTCONFIGFILENAME'
  self.OBJECTCONFIG = 'TRANSFORM_INFO_OBJECTCONFIG'
  self.TEMPLATEFILENAME = 'TRANSFORM_INFO_TEMPLATEFILENAME'
  self.TEMPLATE = 'TRANSFORM_INFO_TEMPLATE'
  self.DATAFILENAME = 'TRANSFORM_INFO_DATAFILENAME'
  self.DATA = 'TRANSFORM_INFO_DATA'
  self.LABEL = 'TRANSFORM_INFO_LABEL'
  self.OWNER = require('allbinary_java').to_string('OWNER_') .. require('allbinary_java').to_string(self.NAME)
  self.PARTIAL = require('allbinary_java').to_string('PARTIAL_') .. require('allbinary_java').to_string(self.NAME)
  return
TransformInfoData.getInstance = ->
  return TransformInfoData.instance_f
TransformInfoData._jinit = (self) ->
  TransformInfoData._init_fields(self)
  return self
TransformInfoData.new = (...) ->
  self = setmetatable({}, TransformInfoData)
  TransformInfoData._jinit(self, ...)
  return self
TransformInfoData.instance_f = TransformInfoData.new()
return TransformInfoData

