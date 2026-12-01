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
SimpleTransform = {}
package.loaded['org.allbinary.data.tree.dom.SimpleTransform'] = SimpleTransform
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
StringBufferInputStream = java_lazy('java.io.StringBufferInputStream')
StreamSource = java_lazy('javax.xml.transform.stream.StreamSource')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
AbFileLocalInputStream = java_lazy('org.allbinary.logic.io.AbFileLocalInputStream')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
Document = java_lazy('org.w3c.dom.Document')
XslHelper = java_lazy('org.allbinary.data.tree.dom.XslHelper')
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
SimpleTransform.__index = SimpleTransform
SimpleTransform.className = 'SimpleTransform'
SimpleTransform.javaClassName = 'org.allbinary.data.tree.dom.SimpleTransform'
SimpleTransform._init_fields = =>
  if self.xsltFilePath == nil
    self.xsltFilePath = nil
  if self.dataFilePath == nil
    self.dataFilePath = nil
  return
SimpleTransform._jinit = (self, xsltFilePath, dataFilePath) ->
  SimpleTransform._init_fields(self)
  self.xsltFilePath = xsltFilePath
  self.dataFilePath = dataFilePath
  return self
SimpleTransform.new = (...) ->
  self = setmetatable({}, SimpleTransform)
  SimpleTransform._jinit(self, ...)
  return self
SimpleTransform.transform = =>
  inputStream = AbFileLocalInputStream.new(AbFile.createAbFileFromAbPath(self.xsltFilePath))
  document = DomDocumentHelper.create(AbFileLocalInputStream.new(AbFile.createAbFileFromAbPath(self.dataFilePath)))
  result = XslHelper.getInstance()\translate(StreamSource.new(inputStream), StreamSource.new(StringBufferInputStream.new(XmlDocumentHelper.toString(document))))
  return result
return SimpleTransform

