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
TransformInfoProperties = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoProperties'] = TransformInfoProperties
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
TransformInfoProperties.__index = TransformInfoProperties
TransformInfoProperties.className = 'TransformInfoProperties'
TransformInfoProperties.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoProperties'
TransformInfoProperties._init_fields = =>
  if self.name_f == nil
    self.name_f = nil
  if self.label == nil
    self.label = nil
  if self.description == nil
    self.description = nil
  if self.objectFileName == nil
    self.objectFileName = nil
  if self.objectConfigFileName == nil
    self.objectConfigFileName = nil
  if self.templateFileName == nil
    self.templateFileName = nil
  return
TransformInfoProperties._jinit = (self, name, label, description, objectFileName, objectConfigFileName, templateFileName) ->
  TransformInfoProperties._init_fields(self)
  self.name_f = name
  self.label = label
  self.description = description
  self.objectFileName = objectFileName
  self.templateFileName = templateFileName
  self.objectConfigFileName = objectConfigFileName
  return self
TransformInfoProperties.new = (...) ->
  self = setmetatable({}, TransformInfoProperties)
  TransformInfoProperties._jinit(self, ...)
  return self
TransformInfoProperties.setName = (value) =>
  self.name_f = value
  return
TransformInfoProperties.setDescription = (value) =>
  self.description = value
  return
TransformInfoProperties.setViewFile = (value) =>
  self.objectFileName = value
  return
TransformInfoProperties.setTemplateFile = (value) =>
  self.templateFileName = value
  return
TransformInfoProperties.setObjectConfigFile = (value) =>
  self.objectConfigFileName = value
  return
TransformInfoProperties.getName = =>
  return self.name_f
TransformInfoProperties.getLabel = =>
  return self.label
TransformInfoProperties.getDescription = =>
  return self.description
TransformInfoProperties.getViewFile = =>
  return self.objectFileName
TransformInfoProperties.getTemplateFile = =>
  return self.templateFileName
TransformInfoProperties.getObjectConfigFile = =>
  return self.objectConfigFileName
return TransformInfoProperties

