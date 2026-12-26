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
  local module
  jm_fn_1 = (_, key) ->
    module = module or require(name)
    return module[key]
  jm_fn_2 = (_, key, value) ->
    module = module or require(name)
    module[key] = value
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
java_fmod = math.fmod
local java_div_zero
java_div_zero = ->
  error(require('java.lang.ArithmeticException').new('/ by zero'), 0)
  return
local java_idiv
java_idiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  if q == 0x80000000
    return -0x80000000
  return q | 0
local java_ldiv
java_ldiv = (a, b) ->
  if b == 0
    java_div_zero()
  q = a // b
  if q < 0 and q * b != a
    q = q + 1
  return q | 0
local java_irem
java_irem = (a, b) ->
  if b == 0
    java_div_zero()
  return java_fmod(a, b)
local java_div
java_div = (a, b) ->
  if math.type(a) == 'integer' and math.type(b) == 'integer'
    if b == 0
      java_div_zero()
    q = a // b
    if q < 0 and q * b != a
      q = q + 1
    return q
  return a / b
local java_rem
java_rem = (a, b) ->
  if b == 0 and math.type(a) == 'integer' and math.type(b) == 'integer'
    java_div_zero()
  return java_fmod(a, b)
local java_lsar
java_lsar = (a, n) ->
  n = n & 63
  if n == 63
    if a < 0
      return -1
    return 0
  return a // (1 << n)
local java_int
java_int = (value) ->
  if math.type(value) == 'integer'
    return (value + 0x80000000 & 0xFFFFFFFF) - 0x80000000
  if type(value) == 'string'
    ok, code = pcall(utf8.codepoint, value)
    if ok and code != nil
      return code
    return string.byte(value) or 0
  if value != value
    return 0
  if value >= 2147483647
    return 2147483647
  if value <= (-2147483648)
    return -2147483648
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
local java_long
java_long = (value) ->
  if math.type(value) == 'integer'
    return value
  if type(value) == 'string'
    return java_int(value)
  if value != value
    return 0
  if value >= 9.2233720368547758e18
    return math.maxinteger
  if value <= (-9.2233720368547758e18)
    return math.mininteger
  if value < 0
    return (-((-value) // 1)) | 0
  return (value // 1) | 0
DirectoryDataModel.__index = DirectoryDataModel
DirectoryDataModel.className = 'DirectoryDataModel'
DirectoryDataModel.javaClassName = 'org.allbinary.data.tree.dom.DirectoryDataModel'
DirectoryDataModel.java_implements = ' DomNodeInterface TransformInterface '
DirectoryDataModel.java_interfaces = ->
  return {DomNodeInterface, TransformInterface}
DirectoryDataModel._init_fields = =>
  if self.fileBasicArrayList_pDirectoryDataModel == nil
    self.fileBasicArrayList_pDirectoryDataModel = nil
  if self.transformDocumentInterface_pDirectoryDataModel == nil
    self.transformDocumentInterface_pDirectoryDataModel = nil
  self.NO_TYPE = 0
  return
DirectoryDataModel._jinit = (self, file) ->
  DirectoryDataModel._init_fields(self)
  self.fileBasicArrayList_pDirectoryDataModel = Directory.getInstance()\search(file)
  self.transformDocumentInterface_pDirectoryDataModel = TransformDocumentFactory.getInstance()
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
  self.transformDocumentInterface_pDirectoryDataModel = transformDocumentInterface
  return
DirectoryDataModel.getTransformDocumentInterface = =>
  return self.transformDocumentInterface_pDirectoryDataModel
DirectoryDataModel.toXmlNode = (document) =>
  dirNode = document\createElement('dir')
  size = self.fileBasicArrayList_pDirectoryDataModel\size()
  nextFile = nil
  fileNode = nil
  for index = 0, size - 1
    nextFile = self.fileBasicArrayList_pDirectoryDataModel\get(index)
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

