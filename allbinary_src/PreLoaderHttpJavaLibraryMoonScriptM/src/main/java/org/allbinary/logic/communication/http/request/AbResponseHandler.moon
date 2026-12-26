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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e2 = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
        logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', e)
      error(java_exception('JspTagException'), 0)
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e2 = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
        logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', e)
      error(java_exception('ServletException'), 0)
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e2 = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
        logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspTagLicensingRedirect', e)
      error(java_exception('JspTagException'), 0)
  if not try_ok
    error(try_error, 0)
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e2 = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)
        logUtil\put('Exception in Redirect Handling', 'AbResponseHandler', 'sendServletLicensingRedirect', e)
      error(java_exception('ServletException'), 0)
  if not try_ok
    error(try_error, 0)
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
      try_error = require('allbinary_java').throwable(try_error)
      if require('allbinary_java').catches(try_error, 'Exception')
        try_ok = true
        e = try_error
        pageContext\getOut()\print('Error: ' .. require('allbinary_java').to_string(page))
    if not try_ok
      error(try_error, 0)
  return
return AbResponseHandler

