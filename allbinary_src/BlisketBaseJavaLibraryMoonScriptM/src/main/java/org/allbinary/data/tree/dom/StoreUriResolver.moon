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
StoreUriResolver.__index = StoreUriResolver
StoreUriResolver.className = 'StoreUriResolver'
StoreUriResolver.javaClassName = 'org.allbinary.data.tree.dom.StoreUriResolver'
StoreUriResolver.java_implements = ' URIResolver '
StoreUriResolver.java_interfaces = ->
  return {URIResolver}
StoreUriResolver._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.uriResolverStrings = URIResolverStrings.getInstance()
  if self.basicURIResolver == nil
    self.basicURIResolver = nil
  if self.parentTransformInfoInterface == nil
    self.parentTransformInfoInterface = nil
  return
StoreUriResolver._jinit = (self, parentTransformInfoInterface, basicURIResolver) ->
  StoreUriResolver._init_fields(self)
  self.parentTransformInfoInterface = parentTransformInfoInterface
  self.basicURIResolver = basicURIResolver
  return self
StoreUriResolver.new = (...) ->
  self = setmetatable({}, StoreUriResolver)
  StoreUriResolver._jinit(self, ...)
  return self
StoreUriResolver.resolve = (href, base) =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    transformInfoHttpStoreInterface = self.parentTransformInfoInterface
    stringBuffer\append(URLGLOBALS.getMainPath())\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)\append(transformInfoHttpStoreInterface\getStoreName())\append(AbPathData.getInstance().SEPARATOR)\append(href)
    fileAbPath = AbFilePath.new(tostring(stringBuffer))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XMLLOGGING)
      stringBuffer\delete(0, stringBuffer\length())
      stringBuffer\append(self.uriResolverStrings.ATTEMPT)
      stringBuffer\append(href)
      stringBuffer\append(self.uriResolverStrings.BASE)
      stringBuffer\append(base)
      stringBuffer\append(self.uriResolverStrings.NEW_PATH)
      stringBuffer\append(tostring(fileAbPath))
      stringBuffer\append(self.uriResolverStrings.NOTE)
      stringBuffer\append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)
      stringBuffer\append(self.uriResolverStrings.URL_GLOBAL)
      stringBuffer\append(self.uriResolverStrings.REQUIRED_EXTENSION)
      stringBuffer\append(self.basicURIResolver\getExtension())
      self.logUtil\putF(tostring(stringBuffer), self, self.uriResolverStrings.RESOLVE)
    do
      return '__jreturn', StreamSource.new(CryptFileReader.new(TransformInfoTemplateData.getInstance().UNCRYPTED_EXTENSION, TransformInfoTemplateData.getInstance().ENCRYPTED_EXTENSION)\getInputStream(fileAbPath))
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreUriResolver.toString = =>
  jm_fn_5 = ->
    do
      return '__jreturn', require('allbinary_java').to_string(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH) .. require('allbinary_java').to_string('{Store Name if Any}/{import url}')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    return 'StoreUriResolver - Does not work without webapp path should be changed'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
StoreUriResolver.__tostring = (self) ->
  return self\toString()
return StoreUriResolver

