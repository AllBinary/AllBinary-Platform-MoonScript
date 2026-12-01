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
-- package org.allbinary.dom
DomHelper = {}
package.loaded['org.allbinary.dom.DomHelper'] = DomHelper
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
File = java_lazy('java.io.File')
DocumentBuilder = java_lazy('javax.xml.parsers.DocumentBuilder')
DocumentBuilderFactory = java_lazy('javax.xml.parsers.DocumentBuilderFactory')
Transformer = java_lazy('javax.xml.transform.Transformer')
TransformerFactory = java_lazy('javax.xml.transform.TransformerFactory')
DOMSource = java_lazy('javax.xml.transform.dom.DOMSource')
StreamResult = java_lazy('javax.xml.transform.stream.StreamResult')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
NodeList = java_lazy('org.w3c.dom.NodeList')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
DomHelper.__index = DomHelper
DomHelper.className = 'DomHelper'
DomHelper.javaClassName = 'org.allbinary.dom.DomHelper'
DomHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
DomHelper.getInstance = ->
  return DomHelper.instance_f
DomHelper._jinit = (self) ->
  DomHelper._init_fields(self)
  return self
DomHelper.new = (...) ->
  self = setmetatable({}, DomHelper)
  DomHelper._jinit(self, ...)
  return self
DomHelper.createDocument_j0 = =>
  jm_fn_4 = ->
    factory = DocumentBuilderFactory.newInstance()
    builder = factory\newDocumentBuilder()
    document = builder\newDocument()
    do
      return '__jreturn', document
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
DomHelper.createDocument_j1 = (xmlFile) =>
  jm_fn_5 = ->
    factory = DocumentBuilderFactory.newInstance()
    builder = factory\newDocumentBuilder()
    document = builder\parse(xmlFile)
    do
      return '__jreturn', document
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
DomHelper.createDocument = (...) =>
  count = select('#', ...)
  if count == 0
    return self\createDocument_j0(...)
  if count == 1
    return self\createDocument_j1(...)
  error('No method createDocument takes ' .. count .. ' arguments')
  return
DomHelper.createDocument__jdispatcher = DomHelper.createDocument
DomHelper.toString = (document) =>
  jm_fn_6 = ->
    domSource = DOMSource.new(document)
    byteArrayOutputStream = require('java.io.ByteArrayOutputStream').new()
    streamResult = StreamResult.new(byteArrayOutputStream)
    copyTransformerFactory = TransformerFactory.newInstance()
    copyTransformer = copyTransformerFactory\newTransformer()
    copyTransformer\transform(domSource, streamResult)
    do
      return '__jreturn', tostring(byteArrayOutputStream)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
DomHelper.save = (file, document) =>
  jm_fn_7 = ->
    copyTransformerFactory = TransformerFactory.newInstance()
    copyTransformer = copyTransformerFactory\newTransformer()
    domSource = DOMSource.new(document)
    file\createNewFile()
    streamResult = StreamResult.new(file)
    copyTransformer\transform(domSource, streamResult)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  return
DomHelper.getChildNodeList = (nodeName, nodeList) =>
  numberOfNodes = nodeList\getLength()
  for index = 0, numberOfNodes - 1
    node = nodeList\item(index)
    if rawequal(node\getNodeName()\compareTo(nodeName), 0)
      return node\getChildNodes()
  error(require('java.lang.Exception').new(require('allbinary_java').to_string(nodeName) .. require('allbinary_java').to_string(' Node Not Found')), 0)
  return
DomHelper.getChildrenWithoutTextNodes = (nodeName, nodeList) =>
  list = BasicArrayListD.new()
  childNodeList = self\getChildNodeList(nodeName, nodeList)
  numberOfChildren = childNodeList\getLength()
  for index = 0, numberOfChildren - 1
    node = childNodeList\item(index)
    if not rawequal(node\getNodeType(), Node.TEXT_NODE)
      list\add(node)
  return list
DomHelper.getWithoutTextNodes = (nodeList) =>
  list = BasicArrayListD.new()
  numberOfChildren = nodeList\getLength()
  for index = 0, numberOfChildren - 1
    node = nodeList\item(index)
    if not rawequal(node\getNodeType(), Node.TEXT_NODE)
      list\add(node)
  return list
DomHelper.searchNodeList_j2_1 = (nodeName, nodeList) =>
  numberOfNodes = nodeList\getLength()
  for index = 0, numberOfNodes - 1
    node = nodeList\item(index)
    self.logUtil\putF(require('allbinary_java').to_string('NodeName: ') .. require('allbinary_java').to_string(node\getNodeName()), self, 'searchNodeList')
    if rawequal(node\getNodeName()\compareTo(nodeName), 0)
      return node
  error(require('java.lang.Exception').new(require('allbinary_java').to_string(nodeName) .. require('allbinary_java').to_string(' Node Not Found in search')), 0)
  return
DomHelper.searchNodeList_j2_2 = (nodeName, nodeList) =>
  numberOfNodes = nodeList\size()
  for index = 0, numberOfNodes - 1
    node = nodeList\get(index)
    self.logUtil\putF(require('allbinary_java').to_string('NodeName: ') .. require('allbinary_java').to_string(node\getNodeName()), self, 'searchNodeList')
    if rawequal(node\getNodeName()\compareTo(nodeName), 0)
      return node
  error(require('java.lang.Exception').new(require('allbinary_java').to_string(nodeName) .. require('allbinary_java').to_string(' Node Not Found in search')), 0)
  return
DomHelper.searchNodeList = (...) =>
  count = select('#', ...)
  if count == 2
    return self\searchNodeList_j2(...)
  error('No method searchNodeList takes ' .. count .. ' arguments')
  return
DomHelper.searchNodeList__jdispatcher = DomHelper.searchNodeList
DomHelper.searchNodeList_j2 = (...) =>
  java_a1, java_a2 = ...
  if true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or java_is(java_a2, 'NodeList'))
    return DomHelper.searchNodeList_j2_1(self, ...)
  return DomHelper.searchNodeList_j2_2(self, ...)
DomHelper.instance_f = DomHelper.new()
return DomHelper

