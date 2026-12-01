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
-- package taghelpers
ViewHelper = {}
package.loaded['taghelpers.ViewHelper'] = ViewHelper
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
HashMap = java_lazy('java.util.HashMap')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
TransformFactory = java_lazy('org.allbinary.logic.visual.transform.TransformFactory')
TransformInterface = java_lazy('org.allbinary.logic.visual.transform.TransformInterface')
TransformDocumentInterface = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
ViewHelper.__index = ViewHelper
ViewHelper.className = 'ViewHelper'
ViewHelper.javaClassName = 'taghelpers.ViewHelper'
ViewHelper.java_implements = ' TransformInterface '
ViewHelper.java_interfaces = ->
  return {TransformInterface}
ViewHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.componentInterface == nil
    self.componentInterface = nil
  self.NO_TYPE = 0
  return
ViewHelper._jinit = (self, hashMap, pageContext) ->
  ViewHelper._init_fields(self)
  self.componentInterface = TransformFactory.getInstance()\getInstance(self.abeClientInformation, hashMap, pageContext)
  return self
ViewHelper.new = (...) ->
  self = setmetatable({}, ViewHelper)
  ViewHelper._jinit(self, ...)
  return self
ViewHelper.getTypeId = =>
  return self.NO_TYPE
ViewHelper.view = =>
  jm_fn_4 = ->
    do
      return '__jreturn', self.componentInterface\view()
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to View: '
    if not rawequal(self.componentInterface, nil)
      error = error .. tostring((getmetatable(self.componentInterface).javaClassName or getmetatable(self.componentInterface).className))
    else
      error = error .. tostring('Unknown')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
ViewHelper.toXmlDoc = =>
  jm_fn_5 = ->
    error(require('java.lang.Exception').new(require('allbinary_java').to_string('Hmm: ') .. require('allbinary_java').to_string(self.componentInterface\getTransformDocumentInterface()\getDoc())), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to View: '
    if not rawequal(self.componentInterface, nil)
      error = error .. tostring((getmetatable(self.componentInterface).javaClassName or getmetatable(self.componentInterface).className))
    else
      error = error .. tostring('Unknown')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  return
ViewHelper.getViewObject = =>
  return self.componentInterface
ViewHelper.getTransformInfoInterface = =>
  return self.componentInterface\getTransformInfoInterface()
ViewHelper.getTransformDocumentInterface = =>
  return nil
ViewHelper.setTransformDocumentInterface = (viewDocumentInterface) =>
  return
return ViewHelper

