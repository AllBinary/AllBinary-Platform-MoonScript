-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2022 AllBinary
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
XmlDocumentHelper = {}
package.loaded['org.allbinary.data.tree.dom.document.XmlDocumentHelper'] = XmlDocumentHelper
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
ByteArrayOutputStream = java_lazy('java.io.ByteArrayOutputStream')
StringReader = java_lazy('java.io.StringReader')
StringWriter = java_lazy('java.io.StringWriter')
Writer = java_lazy('java.io.Writer')
DocumentBuilderFactory = java_lazy('javax.xml.parsers.DocumentBuilderFactory')
OutputKeys = java_lazy('javax.xml.transform.OutputKeys')
Transformer = java_lazy('javax.xml.transform.Transformer')
TransformerConfigurationException = java_lazy('javax.xml.transform.TransformerConfigurationException')
TransformerFactory = java_lazy('javax.xml.transform.TransformerFactory')
DOMSource = java_lazy('javax.xml.transform.dom.DOMSource')
StreamResult = java_lazy('javax.xml.transform.stream.StreamResult')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BooleanFactory = java_lazy('org.allbinary.logic.java.bool.BooleanFactory')
CharacterSetData = java_lazy('org.allbinary.logic.java.characters.CharacterSetData')
XslHelper = java_lazy('org.allbinary.data.tree.dom.XslHelper')
Document = java_lazy('org.w3c.dom.Document')
InputSource = java_lazy('org.xml.sax.InputSource')
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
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
XmlDocumentHelper.__index = XmlDocumentHelper
XmlDocumentHelper.className = 'XmlDocumentHelper'
XmlDocumentHelper.javaClassName = 'org.allbinary.data.tree.dom.document.XmlDocumentHelper'
XmlDocumentHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.INDENT_NUMBER = 'indent-number'
  if self.indent == nil
    self.indent = 0
  if self.ignoreDeclaration == nil
    self.ignoreDeclaration = false
  return
XmlDocumentHelper.getInstance = ->
  return XmlDocumentHelper.instance_f
XmlDocumentHelper._jinit = (self) ->
  XmlDocumentHelper._init_fields(self)
  self\init(4, true)
  return self
XmlDocumentHelper.new = (...) ->
  self = setmetatable({}, XmlDocumentHelper)
  XmlDocumentHelper._jinit(self, ...)
  return self
XmlDocumentHelper.init = (indent, ignoreDeclaration) =>
  self.indent = indent
  self.ignoreDeclaration = ignoreDeclaration
  return
XmlDocumentHelper.createTransformer_j2 = (indent, ignoreDeclaration) =>
  booleanFactory = BooleanFactory.getInstance()
  transformerFactory = XslHelper.getInstance()\newTransformerFactory()
  jm_fn_3 = ->
    transformerFactory\setAttribute(self.INDENT_NUMBER, indent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
  transformer = transformerFactory\newTransformer()
  transformer\setOutputProperty(OutputKeys.ENCODING, CharacterSetData.getInstance().UTF_8)
  jm_fn_4 = ->
    if ignoreDeclaration
      return booleanFactory.YES
    else
      return booleanFactory.NO
    return
  transformer\setOutputProperty(OutputKeys.OMIT_XML_DECLARATION, (jm_fn_4)())
  transformer\setOutputProperty(OutputKeys.INDENT, booleanFactory.YES)
  return transformer
XmlDocumentHelper.createTransformer_j0 = =>
  currentIndent = 0
  currentIgnoreDeclaration = false
  do
    currentIndent = self.indent
    currentIgnoreDeclaration = self.ignoreDeclaration
  return self\createTransformer(currentIndent, currentIgnoreDeclaration)
XmlDocumentHelper.createTransformer = (...) =>
  count = select('#', ...)
  if count == 2
    return self\createTransformer_j2(...)
  if count == 0
    return self\createTransformer_j0(...)
  error('No method createTransformer takes ' .. count .. ' arguments')
  return
XmlDocumentHelper.createTransformer__jdispatcher = XmlDocumentHelper.createTransformer
XmlDocumentHelper.format = (xmlString) =>
  return self\formatWithTransformer(xmlString, self\createTransformer())
XmlDocumentHelper.formatWithTransformer = (xmlString, transformer) =>
  src = InputSource.new(StringReader.new(xmlString))
  document = DocumentBuilderFactory.newInstance()\newDocumentBuilder()\parse(src)
  out = StringWriter.new()
  transformer\transform(DOMSource.new(document), StreamResult.new(out))
  return tostring(out)
XmlDocumentHelper.toString = (document) ->
  jm_fn_5 = ->
    domSource = DOMSource.new(document)
    byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
    streamResult = StreamResult.new(byteArrayOutputStream)
    copyTransformerFactory = XslHelper.getInstance()\newTransformerFactory()
    copyTransformer = copyTransformerFactory\newTransformer()
    copyTransformer\transform(domSource, streamResult)
    do
      return '__jreturn', tostring(byteArrayOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
XmlDocumentHelper.instance_f = XmlDocumentHelper.new()
return XmlDocumentHelper

