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
-- package org.allbinary.data.tree.dom
FileDomDataModel = {}
package.loaded['org.allbinary.data.tree.dom.FileDomDataModel'] = FileDomDataModel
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
TableMappingInterface = java_lazy('org.allbinary.data.tables.TableMappingInterface')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
DomNodeInterface = require('org.allbinary.data.tree.dom.DomNodeInterface')
FileTableMapping = java_lazy('org.allbinary.data.tree.dom.FileTableMapping')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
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
FileDomDataModel.__index = FileDomDataModel
FileDomDataModel.className = 'FileDomDataModel'
FileDomDataModel.javaClassName = 'org.allbinary.data.tree.dom.FileDomDataModel'
FileDomDataModel.java_implements = ' DomNodeInterface '
FileDomDataModel.java_interfaces = ->
  return {DomNodeInterface}
FileDomDataModel._init_fields = =>
  if self.file == nil
    self.file = nil
  return
FileDomDataModel._jinit = (self, file) ->
  FileDomDataModel._init_fields(self)
  self.file = file
  return self
FileDomDataModel.new = (...) ->
  self = setmetatable({}, FileDomDataModel)
  FileDomDataModel._jinit(self, ...)
  return self
FileDomDataModel.toXmlNode = (document) =>
  tableMappingInterface = FileTableMapping.new(self.file)
  hashMap = tableMappingInterface\toHashMap()
  return ModDomHelper.createNodeWithValueNodes(document, 'file', hashMap)
return FileDomDataModel

