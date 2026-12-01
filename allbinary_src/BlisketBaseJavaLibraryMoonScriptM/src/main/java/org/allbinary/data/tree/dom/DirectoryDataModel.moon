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
DirectoryDataModel = {}
package.loaded['org.allbinary.data.tree.dom.DirectoryDataModel'] = DirectoryDataModel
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
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
Directory = java_lazy('org.allbinary.logic.io.file.directory.Directory')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
TransformDocumentFactory = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentFactory')
TransformDocumentInterface = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
DomNodeInterface = require('org.allbinary.data.tree.dom.DomNodeInterface')
FileDomDataModel = java_lazy('org.allbinary.data.tree.dom.FileDomDataModel')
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
DirectoryDataModel.__index = DirectoryDataModel
DirectoryDataModel.className = 'DirectoryDataModel'
DirectoryDataModel.javaClassName = 'org.allbinary.data.tree.dom.DirectoryDataModel'
DirectoryDataModel.java_implements = ' DomNodeInterface TransformInterface '
DirectoryDataModel.java_interfaces = ->
  return {DomNodeInterface, TransformInterface}
DirectoryDataModel._init_fields = =>
  if self.fileBasicArrayList == nil
    self.fileBasicArrayList = nil
  if self.transformDocumentInterface == nil
    self.transformDocumentInterface = nil
  self.NO_TYPE = 0
  return
DirectoryDataModel._jinit = (self, file) ->
  DirectoryDataModel._init_fields(self)
  self.fileBasicArrayList = Directory.getInstance()\search(file)
  self.transformDocumentInterface = TransformDocumentFactory.getInstance()
  return self
DirectoryDataModel.new = (...) ->
  self = setmetatable({}, DirectoryDataModel)
  DirectoryDataModel._jinit(self, ...)
  return self
DirectoryDataModel.getTypeId = =>
  return self.NO_TYPE
DirectoryDataModel.getTransformInfoInterface = =>
  return nil
DirectoryDataModel.setTransformDocumentInterface = (transformDocumentInterface) =>
  self.transformDocumentInterface = transformDocumentInterface
  return
DirectoryDataModel.getTransformDocumentInterface = =>
  return self.transformDocumentInterface
DirectoryDataModel.toXmlNode = (document) =>
  dirNode = document\createElement('dir')
  size = self.fileBasicArrayList\size()
  nextFile = nil
  fileNode = nil
  for index = 0, size - 1
    nextFile = self.fileBasicArrayList\get(index)
    fileNode = FileDomDataModel.new(nextFile)\toXmlNode(document)
    dirNode\appendChild(fileNode)
  return dirNode
DirectoryDataModel.toXmlDoc = =>
  return self\getTransformDocumentInterface()\getDoc()
DirectoryDataModel.view = =>
  node = self\toXmlNode(self\getTransformDocumentInterface()\getDoc())
  self\getTransformDocumentInterface()\getBaseNode()\appendChild(node)
  return XmlDocumentHelper.toString(self\getTransformDocumentInterface()\getDoc())
return DirectoryDataModel

