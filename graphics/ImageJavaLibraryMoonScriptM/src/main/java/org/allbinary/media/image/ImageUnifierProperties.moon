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
-- package org.allbinary.media.image
ImageUnifierProperties = {}
package.loaded['org.allbinary.media.image.ImageUnifierProperties'] = ImageUnifierProperties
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
ImageUnifierCell = java_lazy('org.allbinary.media.image.ImageUnifierCell')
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
ImageUnifierProperties.__index = ImageUnifierProperties
ImageUnifierProperties.className = 'ImageUnifierProperties'
ImageUnifierProperties.javaClassName = 'org.allbinary.media.image.ImageUnifierProperties'
ImageUnifierProperties._init_fields = =>
  if self.rows == nil
    self.rows = nil
  if self.columns == nil
    self.columns = nil
  if self.imageUnifierCell == nil
    self.imageUnifierCell = nil
  return
ImageUnifierProperties._jinit = (self) ->
  ImageUnifierProperties._init_fields(self)
  return self
ImageUnifierProperties.new = (...) ->
  self = setmetatable({}, ImageUnifierProperties)
  ImageUnifierProperties._jinit(self, ...)
  return self
ImageUnifierProperties.getWidth = =>
  return require('allbinary_java').number_value(self\getColumns(), 'intValue') * require('allbinary_java').number_value(self\getImageUnifierCell()\getWidth(), 'intValue')
ImageUnifierProperties.getHeight = =>
  return require('allbinary_java').number_value(self\getRows(), 'intValue') * require('allbinary_java').number_value(self\getImageUnifierCell()\getHeight(), 'intValue')
ImageUnifierProperties.getRows = =>
  return self.rows
ImageUnifierProperties.setRows = (rows) =>
  self.rows = rows
  return
ImageUnifierProperties.getColumns = =>
  return self.columns
ImageUnifierProperties.setColumns = (columns) =>
  self.columns = columns
  return
ImageUnifierProperties.getImageUnifierCell = =>
  return self.imageUnifierCell
ImageUnifierProperties.setImageUnifierCell = (imageUnifierCell) =>
  self.imageUnifierCell = imageUnifierCell
  return
return ImageUnifierProperties

