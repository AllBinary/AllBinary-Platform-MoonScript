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
AbTransformer.__index = AbTransformer
AbTransformer.className = 'AbTransformer'
AbTransformer.javaClassName = 'org.allbinary.logic.visual.transform.AbTransformer'
AbTransformer.java_implements = ' BasicTransformerInterface '
AbTransformer.java_interfaces = ->
  return {BasicTransformerInterface}
AbTransformer._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.transformInfoInterface_pAbTransformer == nil
    self.transformInfoInterface_pAbTransformer = nil
  if self.inputStream_pAbTransformer == nil
    self.inputStream_pAbTransformer = nil
  if self.uriResolver_pAbTransformer == nil
    self.uriResolver_pAbTransformer = nil
  return
AbTransformer._jinit = (self, transformInfoInterface) ->
  AbTransformer._init_fields(self)
  self.transformInfoInterface_pAbTransformer = transformInfoInterface
  return self
AbTransformer.new = (...) ->
  self = setmetatable({}, AbTransformer)
  AbTransformer._jinit(self, ...)
  return self
AbTransformer.getTransformInfoInterface = =>
  return self.transformInfoInterface_pAbTransformer
AbTransformer.setInputStream = (inputStream) =>
  self.inputStream_pAbTransformer = inputStream
  return
AbTransformer.setURIResolver = (uriResolver) =>
  self.uriResolver_pAbTransformer = uriResolver
  return
AbTransformer.getInputStream = =>
  return self.inputStream_pAbTransformer
AbTransformer.getURIResolver = =>
  return self.uriResolver_pAbTransformer
AbTransformer.getStreamSource = =>
  return StreamSource.new(self\getInputStream())
AbTransformer.translate = (xmlDocumentStr) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XMLLOGGING)
      self.logUtil\putF('xml: \n' .. require('allbinary_java').to_string(xmlDocumentStr), self, 'translate(String xmlDocumentStr)')
    if rawequal(self\getURIResolver(), nil)
      error(require('java.lang.Exception').new('No URIResolver'), 0)
    result = XslHelper.getInstance()\translate(self\getURIResolver(), StreamSource.new(self\getInputStream()), StreamSource.new(StringBufferInputStream.new(xmlDocumentStr)))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XSLLOGGING)
      self.logUtil\putF('translated xml: ' .. require('allbinary_java').to_string(result), self, 'translate(String xmlDocumentStr)')
    transformInfoObjectConfigGeneratorInterface = TransformInfoObjectConfigGeneratorFactory.getInstance()\getInstance(self\getTransformInfoInterface())
    do
      return '__jreturn', transformInfoObjectConfigGeneratorInterface\process(result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put(self.transformInfoInterface_pAbTransformer\log(), self, 'translate(document)', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return AbTransformer

