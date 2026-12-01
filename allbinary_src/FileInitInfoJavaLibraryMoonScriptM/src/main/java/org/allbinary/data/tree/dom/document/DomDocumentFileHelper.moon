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
-- package org.allbinary.data.tree.dom.document
DomDocumentFileHelper = {}
package.loaded['org.allbinary.data.tree.dom.document.DomDocumentFileHelper'] = DomDocumentFileHelper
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
Transformer = java_lazy('javax.xml.transform.Transformer')
TransformerFactory = java_lazy('javax.xml.transform.TransformerFactory')
DOMSource = java_lazy('javax.xml.transform.dom.DOMSource')
StreamResult = java_lazy('javax.xml.transform.stream.StreamResult')
AbDataOutputStream = java_lazy('org.allbinary.logic.io.AbDataOutputStream')
AbFileInputStream = java_lazy('org.allbinary.logic.io.AbFileInputStream')
DataOutputStreamFactory = java_lazy('org.allbinary.logic.io.DataOutputStreamFactory')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
Document = java_lazy('org.w3c.dom.Document')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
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
DomDocumentFileHelper.__index = DomDocumentFileHelper
DomDocumentFileHelper.className = 'DomDocumentFileHelper'
DomDocumentFileHelper.javaClassName = 'org.allbinary.data.tree.dom.document.DomDocumentFileHelper'
DomDocumentFileHelper._jinit = (self) ->
  return self
DomDocumentFileHelper.new = (...) ->
  self = setmetatable({}, DomDocumentFileHelper)
  DomDocumentFileHelper._jinit(self, ...)
  return self
DomDocumentFileHelper.createDocument = (xmlFile) ->
  jm_fn_3 = ->
    do
      return '__jreturn', DomDocumentHelper.create(AbFileInputStream.createFromAbFile(xmlFile))
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
DomDocumentFileHelper.save = (file, document) ->
  dataOutputStream = nil
  jm_fn_4 = ->
    copyTransformerFactory = TransformerFactory.newInstance()
    copyTransformer = copyTransformerFactory\newTransformer()
    domSource = DOMSource.new(document)
    if file\isFile()
      file\delete()
    file\createNewFile()
    dataOutputStream = DataOutputStreamFactory.getInstance()\getInstanceForAbFile(file)
    streamResult = StreamResult.new(dataOutputStream)
    copyTransformer\transform(domSource, streamResult)
    dataOutputStream\flush()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  do
    StreamUtil.getInstance()\close(dataOutputStream)
  return
return DomDocumentFileHelper

