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
TransformDocument.__index = TransformDocument
TransformDocument.className = 'TransformDocument'
TransformDocument.javaClassName = 'org.allbinary.logic.visual.transform.data.TransformDocument'
TransformDocument.java_implements = ' TransformDocumentInterface '
TransformDocument.java_interfaces = ->
  return {TransformDocumentInterface}
TransformDocument._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pTransformDocument = CommonStrings.getInstance()
  if self.baseNode_pTransformDocument == nil
    self.baseNode_pTransformDocument = nil
  if self.document_pTransformDocument == nil
    self.document_pTransformDocument = nil
  return
TransformDocument._jinit = (self) ->
  TransformDocument._init_fields(self)
  jm_fn_3 = ->
    self.document_pTransformDocument = DomDocumentHelper.create()
    allbinaryNode = self.document_pTransformDocument\createElement('allbinary')
    self.baseNode_pTransformDocument = allbinaryNode
    self.document_pTransformDocument\appendChild(self.baseNode_pTransformDocument)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\putF(self\log(), self, self.commonStrings_pTransformDocument.CONSTRUCTOR)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings_pTransformDocument.EXCEPTION, self, self.commonStrings_pTransformDocument.CONSTRUCTOR, e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return self
TransformDocument.new = (...) ->
  self = setmetatable({}, TransformDocument)
  TransformDocument._jinit(self, ...)
  return self
TransformDocument.getBaseNode = =>
  return self.baseNode_pTransformDocument
TransformDocument.getDoc = =>
  return self.document_pTransformDocument
TransformDocument.log = =>
  stringBuffer = StringMaker.new()
  if not rawequal(self.baseNode_pTransformDocument, nil)
    stringBuffer\append('BaseNode: ')
    stringBuffer\append(self.baseNode_pTransformDocument\getNodeName())
  else
    stringBuffer\append('Log-Error: BaseNode is Null')
  stringBuffer\append('\nDocument: ')
  stringBuffer\append(XmlDocumentHelper.toString(self.document_pTransformDocument))
  return require('allbinary_java').to_string(stringBuffer)
return TransformDocument

