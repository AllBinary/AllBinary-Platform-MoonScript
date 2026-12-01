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
-- package org.allbinary.logic.visual.transform.info
TransformInfoHttpFactory = {}
package.loaded['org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory'] = TransformInfoHttpFactory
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
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TransformInfoHttpContext = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpContext')
TransformInfoHttpStore = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpStore')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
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
TransformInfoHttpFactory.__index = TransformInfoHttpFactory
TransformInfoHttpFactory.className = 'TransformInfoHttpFactory'
TransformInfoHttpFactory.javaClassName = 'org.allbinary.logic.visual.transform.info.TransformInfoHttpFactory'
TransformInfoHttpFactory._jinit = (self) ->
  return self
TransformInfoHttpFactory.new = (...) ->
  self = setmetatable({}, TransformInfoHttpFactory)
  TransformInfoHttpFactory._jinit(self, ...)
  return self
TransformInfoHttpFactory.getInstance = (propertiesHashMap, pageContext) ->
  logUtil = LogUtil.getInstance()
  jm_fn_4 = ->
    weblisketSession = WeblisketSession.new(propertiesHashMap, pageContext)
    if not (StringValidationUtil.getInstance()\isEmpty(weblisketSession\getStoreName()))
      storeFrontInterface = StoreFrontFactory.getInstance(weblisketSession\getStoreName())
      if not rawequal(storeFrontInterface, nil)
        do
          return '__jreturn', TransformInfoHttpStore.new(storeFrontInterface, propertiesHashMap, pageContext)
      else
        error(require('java.lang.Exception').new(require('allbinary_java').to_string('No StoreFront with: ') .. require('allbinary_java').to_string(weblisketSession\getStoreName())), 0)
    else
      do
        return '__jreturn', TransformInfoHttpContext.new(propertiesHashMap, pageContext)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR)
      commonStrings = CommonStrings.getInstance()
      logUtil\put(commonStrings.EXCEPTION, 'TransformInfoFactory', commonStrings.GET_INSTANCE, e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
return TransformInfoHttpFactory

