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
TransformHttpRequestDocument = {}
package.loaded['org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument'] = TransformHttpRequestDocument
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
DomDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.DomDocumentHelper')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
AcceptableResponseGenerator = java_lazy('org.allbinary.logic.communication.http.AcceptableResponseGenerator')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SearchRequest = java_lazy('org.allbinary.logic.control.search.SearchRequest')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformDocumentInterface = require('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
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
TransformHttpRequestDocument.__index = TransformHttpRequestDocument
TransformHttpRequestDocument.className = 'TransformHttpRequestDocument'
TransformHttpRequestDocument.javaClassName = 'org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument'
TransformHttpRequestDocument.java_implements = ' TransformDocumentInterface '
TransformHttpRequestDocument.java_interfaces = ->
  return {TransformDocumentInterface}
TransformHttpRequestDocument._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.baseNode == nil
    self.baseNode = nil
  if self.document == nil
    self.document = nil
  return
TransformHttpRequestDocument._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 2
    return TransformHttpRequestDocument._new2(self, ...)
  elseif count == 1
    return TransformHttpRequestDocument._new1(self, ...)
  error('No constructor of TransformHttpRequestDocument takes ' .. count .. ' arguments')
  return
TransformHttpRequestDocument.new = (...) ->
  self = setmetatable({}, TransformHttpRequestDocument)
  TransformHttpRequestDocument._jinit(self, ...)
  return self
TransformHttpRequestDocument._new2 = (self, pageContext, weblisketSession) ->
  TransformHttpRequestDocument._init_fields(self)
  jm_fn_3 = ->
    contentType = AcceptableResponseGenerator.getInstance()\get(pageContext\getRequest())
    self.document = DomDocumentHelper.create()
    contentTypeNode = self.document\createElement(contentType)
    languageTypeNode = self.document\createElement(TransformHttpRequestDocument.language)
    localTypeNode = self.document\createElement(TransformHttpRequestDocument.local_)
    self.baseNode = localTypeNode
    languageTypeNode\appendChild(localTypeNode)
    contentTypeNode\appendChild(languageTypeNode)
    self.document\appendChild(contentTypeNode)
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
TransformHttpRequestDocument._new1 = (self, searchRequest) ->
  TransformHttpRequestDocument._init_fields(self)
  jm_fn_4 = ->
    contentType = searchRequest\getContentType()
    self.document = DomDocumentHelper.create()
    contentTypeNode = self.document\createElement(contentType)
    languageTypeNode = self.document\createElement(TransformHttpRequestDocument.language)
    localTypeNode = self.document\createElement(TransformHttpRequestDocument.local_)
    self.baseNode = localTypeNode
    languageTypeNode\appendChild(localTypeNode)
    contentTypeNode\appendChild(languageTypeNode)
    self.document\appendChild(contentTypeNode)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
    error(e, 0)
  return self
TransformHttpRequestDocument.getBaseNode = =>
  return self.baseNode
TransformHttpRequestDocument.getDoc = =>
  return self.document
TransformHttpRequestDocument.log = =>
  stringBuffer = StringMaker.new()
  if not rawequal(self.baseNode, nil)
    stringBuffer\append('BaseNode: ')
    stringBuffer\append(self.baseNode\getNodeName())
  else
    stringBuffer\append('Log-Error: BaseNode is Null')
  stringBuffer\append('\nDocument: ')
  stringBuffer\append(XmlDocumentHelper.toString(self.document))
  return tostring(stringBuffer)
TransformHttpRequestDocument.language = 'en'
TransformHttpRequestDocument.local_ = 'US'
return TransformHttpRequestDocument

