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
XmlDocumentHelper.__index = XmlDocumentHelper
XmlDocumentHelper.className = 'XmlDocumentHelper'
XmlDocumentHelper.javaClassName = 'org.allbinary.data.tree.dom.document.XmlDocumentHelper'
XmlDocumentHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.INDENT_NUMBER_pXmlDocumentHelper = 'indent-number'
  if self.indent_pXmlDocumentHelper == nil
    self.indent_pXmlDocumentHelper = 0
  if self.ignoreDeclaration_pXmlDocumentHelper == nil
    self.ignoreDeclaration_pXmlDocumentHelper = false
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
  self.indent_pXmlDocumentHelper = indent
  self.ignoreDeclaration_pXmlDocumentHelper = ignoreDeclaration
  return
XmlDocumentHelper.createTransformer_j2 = (indent, ignoreDeclaration) =>
  booleanFactory = BooleanFactory.getInstance()
  transformerFactory = XslHelper.getInstance()\newTransformerFactory()
  jm_fn_3 = ->
    transformerFactory\setAttribute(self.INDENT_NUMBER_pXmlDocumentHelper, indent)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'IllegalArgumentException')
      try_ok = true
      e = try_error
  if not try_ok
    error(try_error, 0)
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
    currentIndent = self.indent_pXmlDocumentHelper
    currentIgnoreDeclaration = self.ignoreDeclaration_pXmlDocumentHelper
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
  return require('allbinary_java').to_string(out)
XmlDocumentHelper.toString = (document) ->
  jm_fn_5 = ->
    domSource = DOMSource.new(document)
    byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
    streamResult = StreamResult.new(byteArrayOutputStream)
    copyTransformerFactory = XslHelper.getInstance()\newTransformerFactory()
    copyTransformer = copyTransformerFactory\newTransformer()
    copyTransformer\transform(domSource, streamResult)
    do
      return '__jreturn', require('allbinary_java').to_string(byteArrayOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
XmlDocumentHelper.instance_f = XmlDocumentHelper.new()
return XmlDocumentHelper

