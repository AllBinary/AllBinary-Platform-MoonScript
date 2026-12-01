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
-- package org.allbinary.logic.visual.transform
AbTransformer = {}
package.loaded['org.allbinary.logic.visual.transform.AbTransformer'] = AbTransformer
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
InputStream = java_lazy('java.io.InputStream')
StringBufferInputStream = java_lazy('java.io.StringBufferInputStream')
URIResolver = java_lazy('javax.xml.transform.URIResolver')
StreamSource = java_lazy('javax.xml.transform.stream.StreamSource')
XslHelper = java_lazy('org.allbinary.data.tree.dom.XslHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TransformInfoObjectConfigGenerator = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGenerator')
TransformInfoObjectConfigGeneratorFactory = java_lazy('org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactory')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicTransformerInterface = require('org.allbinary.logic.visual.transform.BasicTransformerInterface')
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
AbTransformer.__index = AbTransformer
AbTransformer.className = 'AbTransformer'
AbTransformer.javaClassName = 'org.allbinary.logic.visual.transform.AbTransformer'
AbTransformer.java_implements = ' BasicTransformerInterface '
AbTransformer.java_interfaces = ->
  return {BasicTransformerInterface}
AbTransformer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  if self.inputStream == nil
    self.inputStream = nil
  if self.uriResolver == nil
    self.uriResolver = nil
  return
AbTransformer._jinit = (self, transformInfoInterface) ->
  AbTransformer._init_fields(self)
  self.transformInfoInterface = transformInfoInterface
  return self
AbTransformer.new = (...) ->
  self = setmetatable({}, AbTransformer)
  AbTransformer._jinit(self, ...)
  return self
AbTransformer.getTransformInfoInterface = =>
  return self.transformInfoInterface
AbTransformer.setInputStream = (inputStream) =>
  self.inputStream = inputStream
  return
AbTransformer.setURIResolver = (uriResolver) =>
  self.uriResolver = uriResolver
  return
AbTransformer.getInputStream = =>
  return self.inputStream
AbTransformer.getURIResolver = =>
  return self.uriResolver
AbTransformer.getStreamSource = =>
  return StreamSource.new(self\getInputStream())
AbTransformer.translate = (xmlDocumentStr) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XMLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string('xml: \n') .. require('allbinary_java').to_string(xmlDocumentStr), self, 'translate(String xmlDocumentStr)')
    if rawequal(self\getURIResolver(), nil)
      error(require('java.lang.Exception').new('No URIResolver'), 0)
    result = XslHelper.getInstance()\translate(self\getURIResolver(), StreamSource.new(self\getInputStream()), StreamSource.new(StringBufferInputStream.new(xmlDocumentStr)))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XSLLOGGING)
      self.logUtil\putF(require('allbinary_java').to_string('translated xml: ') .. require('allbinary_java').to_string(result), self, 'translate(String xmlDocumentStr)')
    transformInfoObjectConfigGeneratorInterface = TransformInfoObjectConfigGeneratorFactory.getInstance()\getInstance(self\getTransformInfoInterface())
    do
      return '__jreturn', transformInfoObjectConfigGeneratorInterface\process(result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(self.transformInfoInterface\log(), self, 'translate(document)', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbTransformer

