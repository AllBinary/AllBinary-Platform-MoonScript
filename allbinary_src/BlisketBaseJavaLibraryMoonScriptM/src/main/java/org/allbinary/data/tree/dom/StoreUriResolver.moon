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
StoreUriResolver = {}
package.loaded['org.allbinary.data.tree.dom.StoreUriResolver'] = StoreUriResolver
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
Source = java_lazy('javax.xml.transform.Source')
TransformerException = java_lazy('javax.xml.transform.TransformerException')
URIResolver = java_lazy('javax.xml.transform.URIResolver')
StreamSource = java_lazy('javax.xml.transform.stream.StreamSource')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CryptFileReader = java_lazy('org.allbinary.logic.control.crypt.file.CryptFileReader')
AbFilePath = java_lazy('org.allbinary.logic.io.path.AbFilePath')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
TransformInfoHttpStoreInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoTemplateData = java_lazy('org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicUriResolver = java_lazy('org.allbinary.data.tree.dom.BasicUriResolver')
URIResolverStrings = java_lazy('org.allbinary.data.tree.dom.URIResolverStrings')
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
StoreUriResolver.__index = StoreUriResolver
StoreUriResolver.className = 'StoreUriResolver'
StoreUriResolver.javaClassName = 'org.allbinary.data.tree.dom.StoreUriResolver'
StoreUriResolver.java_implements = ' URIResolver '
StoreUriResolver.java_interfaces = ->
  return {URIResolver}
StoreUriResolver._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.uriResolverStrings_pStoreUriResolver = URIResolverStrings.getInstance()
  if self.basicURIResolver_pStoreUriResolver == nil
    self.basicURIResolver_pStoreUriResolver = nil
  if self.parentTransformInfoInterface_pStoreUriResolver == nil
    self.parentTransformInfoInterface_pStoreUriResolver = nil
  return
StoreUriResolver._jinit = (self, parentTransformInfoInterface, basicURIResolver) ->
  StoreUriResolver._init_fields(self)
  self.parentTransformInfoInterface_pStoreUriResolver = parentTransformInfoInterface
  self.basicURIResolver_pStoreUriResolver = basicURIResolver
  return self
StoreUriResolver.new = (...) ->
  self = setmetatable({}, StoreUriResolver)
  StoreUriResolver._jinit(self, ...)
  return self
StoreUriResolver.resolve = (href, base) =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    transformInfoHttpStoreInterface = self.parentTransformInfoInterface_pStoreUriResolver
    stringBuffer\append(URLGLOBALS.getMainPath())\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)\append(transformInfoHttpStoreInterface\getStoreName())\append(AbPathData.getInstance().SEPARATOR)\append(href)
    fileAbPath = AbFilePath.new(require('allbinary_java').to_string(stringBuffer))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XMLLOGGING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.uriResolverStrings_pStoreUriResolver.ATTEMPT)
      stringBuffer\append(href)
      stringBuffer\append(self.uriResolverStrings_pStoreUriResolver.BASE)
      stringBuffer\append(base)
      stringBuffer\append(self.uriResolverStrings_pStoreUriResolver.NEW_PATH)
      stringBuffer\append(require('allbinary_java').to_string(fileAbPath))
      stringBuffer\append(self.uriResolverStrings_pStoreUriResolver.NOTE)
      stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
      stringBuffer\append(self.uriResolverStrings_pStoreUriResolver.URL_GLOBAL)
      stringBuffer\append(self.uriResolverStrings_pStoreUriResolver.REQUIRED_EXTENSION)
      stringBuffer\append(self.basicURIResolver_pStoreUriResolver\getExtension())
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.uriResolverStrings_pStoreUriResolver.RESOLVE)
    do
      return '__jreturn', StreamSource.new(CryptFileReader.new(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION)\getInputStream(fileAbPath))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'TransformerException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(java_exception('TransformerException', e), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreUriResolver.toString = =>
  jm_fn_5 = ->
    do
      return '__jreturn', require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. '{Store Name if Any}/{import url}'
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      return 'StoreUriResolver - Does not work without webapp path should be changed'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreUriResolver.__tostring = (self) ->
  return self\toString()
return StoreUriResolver

