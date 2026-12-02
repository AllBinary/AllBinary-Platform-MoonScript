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
-- package org.allbinary.servlet.file
DownloadFileServlet = {}
package.loaded['org.allbinary.servlet.file.DownloadFileServlet'] = DownloadFileServlet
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
IOException = java_lazy('java.io.IOException')
InputStream = java_lazy('java.io.InputStream')
HashMap = java_lazy('java.util.HashMap')
ServletException = java_lazy('javax.servlet.ServletException')
HttpServlet = java_lazy('javax.servlet.http.HttpServlet')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
HttpServletResponse = java_lazy('javax.servlet.http.HttpServletResponse')
AuthenticationHelper = java_lazy('admin.taghelpers.AuthenticationHelper')
AuthenticationHelperFactory = java_lazy('admin.taghelpers.AuthenticationHelperFactory')
AuthenticationHelperUtil = java_lazy('admin.taghelpers.AuthenticationHelperUtil')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CloudStreamUtil = java_lazy('org.allbinary.logic.io.CloudStreamUtil')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BlisketServletUtil = java_lazy('org.allbinary.servlet.BlisketServletUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
local java_is_interface
java_is_interface = (interface, name, depth) ->
  interface = java_real(interface)
  if type(interface) != 'table' or depth > 32
    return false
  if rawget(interface, 'className') == name
    return true
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_is_interface(each, name, depth + 1)
        return true
  parent = getmetatable(interface)
  return parent != nil and parent.__index != interface and java_is_interface(parent.__index, name, depth + 1)
local java_class_matches
java_class_matches = (class_jm, name) ->
  while type(class_jm) == 'table'
    class_jm = java_real(class_jm)
    if rawget(class_jm, 'className') == name
      return true
    implements = rawget(class_jm, 'java_implements')
    if implements != nil and string.find(implements, ' ' .. name .. ' ', 1, true)
      return true
    interfaces = rawget(class_jm, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_is_interface(each, name, 0)
          return true
    parent = getmetatable(class_jm)
    if parent != nil
      class_jm = parent.__index
    else
      index = rawget(class_jm, '__index')
      if index != class_jm
        class_jm = index
      else
        class_jm = nil
  return false
java_type_matches = setmetatable({}, {__mode: 'k'})
local java_is
java_is = (object, name) ->
  if type(object) != 'table'
    return false
  class_jm = getmetatable(object)
  if type(class_jm) != 'table'
    return false
  matches = java_type_matches[class_jm]
  if matches and matches[name]
    return true
  if not java_class_matches(class_jm, name)
    return false
  if not matches
    matches = {}
    java_type_matches[class_jm] = matches
  matches[name] = true
  return true
local java_super_init
java_super_init = (base, self, ...) ->
  init = rawget(base, '_jinit')
  if init != nil
    return init(self, ...)
  if base.new != nil
    object = base.new(...)
    if type(object) == 'table'
      for key, value in pairs(object)
        if rawget(self, key) == nil
          self[key] = value
  return
local java_overload
java_overload = (class_jm, name, count, test) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  typed = (self, ...) ->
    if test == nil or test(...)
      return override(self, ...)
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return override(self, ...)
    return inherited(self, ...)
  class_jm[mangled] = typed
  dispatcher = (self, ...) ->
    if select('#', ...) == count
      return typed(self, ...)
    inherited = base[name]
    if inherited == nil
      return override(self, ...)
    return inherited(self, ...)
  class_jm[name] = dispatcher
  class_jm[name .. '__jdispatcher'] = dispatcher
  return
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
DownloadFileServlet.__index = DownloadFileServlet
DownloadFileServlet.className = 'DownloadFileServlet'
DownloadFileServlet.javaClassName = 'org.allbinary.servlet.file.DownloadFileServlet'
setmetatable(DownloadFileServlet, {__index: HttpServlet})
DownloadFileServlet._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.DOWNLOAD = 'download'
  self.DEFAULT_BUFFER_SIZE = 16384
  return
DownloadFileServlet._jinit = (self) ->
  java_super_init(HttpServlet, self)
  DownloadFileServlet._init_fields(self)
  return self
DownloadFileServlet.new = ->
  return DownloadFileServlet._jinit(setmetatable({}, DownloadFileServlet))
DownloadFileServlet.processRequest = (request, response) =>
  inputStream = nil
  jm_fn_3 = ->
    BlisketServletUtil.getInstance()\init(request)
    requestPath = request\getRequestURI()
    if rawequal(requestPath, nil)
      response\sendError(HttpServletResponse.SC_NOT_FOUND)
      do
        return '__jreturn'
    beginIndex = ((string.find(requestPath, self.DOWNLOAD, 1, true) or 0) - 1)
    filePath = StringUtil.getInstance().EMPTY_STRING
    if beginIndex >= 0
      filePath = string.sub(requestPath, (beginIndex + (#self.DOWNLOAD)) + 1)
    else
      response\sendError(HttpServletResponse.SC_NOT_FOUND)
    file = AbFile.createAbFile(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(filePath))
    if not (file\exists())
      response\sendError(HttpServletResponse.SC_NOT_FOUND)
      do
        return '__jreturn'
    hashMap = StdUtil.getInstance()\createHashMap()
    authenticationHelper = AuthenticationHelperFactory.new()\getInstance(hashMap, request)
    if authenticationHelper\isAuthenticated()
      if AuthenticationHelperUtil.getInstance()\isAuthorized(authenticationHelper, filePath)
        inputStream = CloudStreamUtil.getInstance()\getFile(file)
        contentType = self\getServletContext()\getMimeType(file\getName())
        if rawequal(contentType, nil)
          contentType = 'application/octet-stream'
        response\reset()
        response\setBufferSize(self.DEFAULT_BUFFER_SIZE)
        response\setContentType(contentType)
        response\setHeader('Content-Length', tostring(file\length()))
        stringBuffer = StringMaker.new()
        stringBuffer\append('attachment; filename=\"')
        stringBuffer\append(file\getName())
        stringBuffer\append(CommonSeps.getInstance().QUOTE)
        response\setHeader('Content-Disposition', tostring(stringBuffer))
        StreamUtil.getInstance()\get(inputStream, response\getOutputStream(), java_typed_array('B', java_new_array(0, 16348)))
      else
        response\sendError(HttpServletResponse.SC_UNAUTHORIZED, 'You are not Authorized')
    else
      response\sendError(HttpServletResponse.SC_UNAUTHORIZED, 'Please Login')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processRequest()', e)
    response\sendError(HttpServletResponse.SC_NOT_FOUND)
  do
    StreamUtil.getInstance()\close(response\getOutputStream())
    if not (StreamUtil.getInstance()\close(inputStream))
      nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(DownloadFileServlet, 'processRequest', 2, jm_fn_4)
DownloadFileServlet.doGet = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(DownloadFileServlet, 'doGet', 2, jm_fn_5)
DownloadFileServlet.doPost = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(DownloadFileServlet, 'doPost', 2, jm_fn_6)
DownloadFileServlet.getServletInfo = =>
  return 'Serves Up Cloud Files'
java_overload(DownloadFileServlet, 'getServletInfo', 0)
return DownloadFileServlet

