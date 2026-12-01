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
-- package org.allbinary.logic.visual.transform.data
TransformDocument = {}
package.loaded['org.allbinary.logic.visual.transform.data.TransformDocument'] = TransformDocument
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
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformDocumentInterface = require('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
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
TransformDocument.__index = TransformDocument
TransformDocument.className = 'TransformDocument'
TransformDocument.javaClassName = 'org.allbinary.logic.visual.transform.data.TransformDocument'
TransformDocument.java_implements = ' TransformDocumentInterface '
TransformDocument.java_interfaces = ->
  return {TransformDocumentInterface}
TransformDocument._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.baseNode == nil
    self.baseNode = nil
  if self.document == nil
    self.document = nil
  return
TransformDocument._jinit = (self) ->
  TransformDocument._init_fields(self)
  jm_fn_3 = ->
    self.document = DomDocumentHelper.create()
    allbinaryNode = self.document\createElement('allbinary')
    self.baseNode = allbinaryNode
    self.document\appendChild(self.baseNode)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\putF(self\log(), self, self.commonStrings.CONSTRUCTOR)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
    error(e, 0)
  return self
TransformDocument.new = (...) ->
  self = setmetatable({}, TransformDocument)
  TransformDocument._jinit(self, ...)
  return self
TransformDocument.getBaseNode = =>
  return self.baseNode
TransformDocument.getDoc = =>
  return self.document
TransformDocument.log = =>
  stringBuffer = StringMaker.new()
  if not rawequal(self.baseNode, nil)
    stringBuffer\append('BaseNode: ')
    stringBuffer\append(self.baseNode\getNodeName())
  else
    stringBuffer\append('Log-Error: BaseNode is Null')
  stringBuffer\append('\nDocument: ')
  stringBuffer\append(XmlDocumentHelper.toString(self.document))
  return tostring(stringBuffer)
return TransformDocument

