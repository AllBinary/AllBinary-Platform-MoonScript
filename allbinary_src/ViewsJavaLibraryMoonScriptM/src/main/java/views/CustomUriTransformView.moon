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
-- package views
CustomUriTransformView = {}
package.loaded['views.CustomUriTransformView'] = CustomUriTransformView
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
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
TransformInfoCustomUriTransformer = java_lazy('org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
TransformDocumentFactory = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentFactory')
TransformDocumentInterface = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
CustomUriTransformView.__index = CustomUriTransformView
CustomUriTransformView.className = 'CustomUriTransformView'
CustomUriTransformView.javaClassName = 'views.CustomUriTransformView'
CustomUriTransformView.java_implements = ' TransformInterface '
CustomUriTransformView.java_interfaces = ->
  return {TransformInterface}
CustomUriTransformView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.transformInfoInterface == nil
    self.transformInfoInterface = nil
  if self.transformDocumentInterface == nil
    self.transformDocumentInterface = nil
  self.NO_TYPE = 0
  return
CustomUriTransformView._jinit = (self, transformInfoInterface) ->
  CustomUriTransformView._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('View Name: ' .. require('allbinary_java').to_string(transformInfoInterface\getName()), self, self.commonStrings.CONSTRUCTOR)
  self\setTransformInfoInterface(transformInfoInterface)
  self\setTransformDocumentInterface(TransformDocumentFactory.getInstance())
  return self
CustomUriTransformView.new = (...) ->
  self = setmetatable({}, CustomUriTransformView)
  CustomUriTransformView._jinit(self, ...)
  return self
CustomUriTransformView.getTypeId = =>
  return self.NO_TYPE
CustomUriTransformView.getTransformInfoInterface = =>
  return self.transformInfoInterface
CustomUriTransformView.setTransformInfoInterface = (transformInfoInterface) =>
  self.transformInfoInterface = transformInfoInterface
  return
CustomUriTransformView.getTransformDocumentInterface = =>
  return self.transformDocumentInterface
CustomUriTransformView.setTransformDocumentInterface = (transformDocumentInterface) =>
  self.transformDocumentInterface = transformDocumentInterface
  return
CustomUriTransformView.toXmlDoc = =>
  return self.transformDocumentInterface\getDoc()
CustomUriTransformView.getDoc = =>
  document = self\getTransformInfoInterface()\getDataDocument()
  dataNode = self\getTransformDocumentInterface()\getDoc()\importNode(document\getFirstChild(), true)
  if not rawequal(dataNode, nil)
    self\getTransformDocumentInterface()\getBaseNode()\appendChild(dataNode)
  return self\getTransformDocumentInterface()\getDoc()
CustomUriTransformView.view = =>
  jm_fn_3 = ->
    success = XmlDocumentHelper.toString(self\getDoc())
    result = TransformInfoCustomUriTransformer.new(self.abeClientInformation, self\getTransformInfoInterface())\translate(success)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return CustomUriTransformView

