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
-- package org.allbinary.logic.communication.http.request
AbResponseHandler = {}
package.loaded['org.allbinary.logic.communication.http.request.AbResponseHandler'] = AbResponseHandler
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
RequestDispatcher = java_lazy('javax.servlet.RequestDispatcher')
ServletException = java_lazy('javax.servlet.ServletException')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
HttpServletResponse = java_lazy('javax.servlet.http.HttpServletResponse')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
FREEBLISKET_PATH_GLOBALS = java_lazy('org.allbinary.globals.FREEBLISKET_PATH_GLOBALS')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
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
AbResponseHandler.__index = AbResponseHandler
AbResponseHandler.className = 'AbResponseHandler'
AbResponseHandler.javaClassName = 'org.allbinary.logic.communication.http.request.AbResponseHandler'
AbResponseHandler._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
AbResponseHandler._jinit = (self) ->
  AbResponseHandler._init_fields(self)
  return self
AbResponseHandler.new = (...) ->
  self = setmetatable({}, AbResponseHandler)
  AbResponseHandler._jinit(self, ...)
  return self
AbResponseHandler.sendJspTagRedirect = (pageContext, e) ->
  logUtil = LogUtil.getInstance()
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      logUtil\put('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', e)
    AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().ERRORPAGE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e2 = try_error
    if type(e2) != 'table'
      e2 = require('java.lang.RuntimeException').new(tostring(e2))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
      logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', e)
    error(java_exception('JspTagException'), 0)
  return
AbResponseHandler.sendServletRedirect = (pageContext, e) ->
  logUtil = LogUtil.getInstance()
  jm_fn_5 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      logUtil\put('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', e)
    AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().ERRORPAGE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e2 = try_error
    if type(e2) != 'table'
      e2 = require('java.lang.RuntimeException').new(tostring(e2))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
      logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', e)
    error(java_exception('ServletException'), 0)
  return
AbResponseHandler.sendJspTagLicensingRedirect = (pageContext, e) ->
  logUtil = LogUtil.getInstance()
  jm_fn_6 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      logUtil\put('Licensing Exception', 'AbResponseHandler', 'sendJspTagLicensingRedirect()', e)
    AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().LICENSEERRORPAGE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e2 = try_error
    if type(e2) != 'table'
      e2 = require('java.lang.RuntimeException').new(tostring(e2))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
      logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspTagLicensingRedirect', e)
    error(java_exception('JspTagException'), 0)
  return
AbResponseHandler.sendServletLicensingRedirect = (pageContext, e) ->
  logUtil = LogUtil.getInstance()
  jm_fn_7 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
      logUtil\put('Licensing Exception', 'AbResponseHandler', 'sendServletLicensingRedirect()', e)
    AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().LICENSEERRORPAGE)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e2 = try_error
    if type(e2) != 'table'
      e2 = require('java.lang.RuntimeException').new(tostring(e2))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
      logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendServletLicensingRedirect', e)
    error(java_exception('ServletException'), 0)
  return
AbResponseHandler.sendRedirect = (pageContext, page) ->
  request = pageContext\getRequest()
  response = pageContext\getResponse()
  requestDispatcher = request\getRequestDispatcher(page)
  if response\isCommitted()
    response\sendRedirect(page)
  else
    jm_fn_8 = ->
      requestDispatcher\forward(request, response)
      return
    try_ok, try_error, try_value = pcall(jm_fn_8)
    if not try_ok
      e = try_error
      if type(e) != 'table'
        e = require('java.lang.RuntimeException').new(tostring(e))
      pageContext\getOut()\print(require('allbinary_java').to_string('Error: ') .. require('allbinary_java').to_string(page))
  return
return AbResponseHandler

