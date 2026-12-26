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
TransformHttpRequestDocument.__index = TransformHttpRequestDocument
TransformHttpRequestDocument.className = 'TransformHttpRequestDocument'
TransformHttpRequestDocument.javaClassName = 'org.allbinary.logic.visual.transform.data.TransformHttpRequestDocument'
TransformHttpRequestDocument.java_implements = ' TransformDocumentInterface '
TransformHttpRequestDocument.java_interfaces = ->
  return {TransformDocumentInterface}
TransformHttpRequestDocument._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.baseNode_pTransformHttpRequestDocument == nil
    self.baseNode_pTransformHttpRequestDocument = nil
  if self.document_pTransformHttpRequestDocument == nil
    self.document_pTransformHttpRequestDocument = nil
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
    self.document_pTransformHttpRequestDocument = DomDocumentHelper.create()
    contentTypeNode = self.document_pTransformHttpRequestDocument\createElement(contentType)
    languageTypeNode = self.document_pTransformHttpRequestDocument\createElement(TransformHttpRequestDocument.language)
    localTypeNode = self.document_pTransformHttpRequestDocument\createElement(TransformHttpRequestDocument.local_)
    self.baseNode_pTransformHttpRequestDocument = localTypeNode
    languageTypeNode\appendChild(localTypeNode)
    contentTypeNode\appendChild(languageTypeNode)
    self.document_pTransformHttpRequestDocument\appendChild(contentTypeNode)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\putF(self\log(), self, self.commonStrings.CONSTRUCTOR)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return self
TransformHttpRequestDocument._new1 = (self, searchRequest) ->
  TransformHttpRequestDocument._init_fields(self)
  jm_fn_4 = ->
    contentType = searchRequest\getContentType()
    self.document_pTransformHttpRequestDocument = DomDocumentHelper.create()
    contentTypeNode = self.document_pTransformHttpRequestDocument\createElement(contentType)
    languageTypeNode = self.document_pTransformHttpRequestDocument\createElement(TransformHttpRequestDocument.language)
    localTypeNode = self.document_pTransformHttpRequestDocument\createElement(TransformHttpRequestDocument.local_)
    self.baseNode_pTransformHttpRequestDocument = localTypeNode
    languageTypeNode\appendChild(localTypeNode)
    contentTypeNode\appendChild(languageTypeNode)
    self.document_pTransformHttpRequestDocument\appendChild(contentTypeNode)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return self
TransformHttpRequestDocument.getBaseNode = =>
  return self.baseNode_pTransformHttpRequestDocument
TransformHttpRequestDocument.getDoc = =>
  return self.document_pTransformHttpRequestDocument
TransformHttpRequestDocument.log = =>
  stringBuffer = StringMaker.new()
  if not rawequal(self.baseNode_pTransformHttpRequestDocument, nil)
    stringBuffer\append('BaseNode: ')
    stringBuffer\append(self.baseNode_pTransformHttpRequestDocument\getNodeName())
  else
    stringBuffer\append('Log-Error: BaseNode is Null')
  stringBuffer\append('\nDocument: ')
  stringBuffer\append(XmlDocumentHelper.toString(self.document_pTransformHttpRequestDocument))
  return require('allbinary_java').to_string(stringBuffer)
TransformHttpRequestDocument.language = 'en'
TransformHttpRequestDocument.local_ = 'US'
return TransformHttpRequestDocument

