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
UploadFileServlet = {}
package.loaded['org.allbinary.servlet.file.UploadFileServlet'] = UploadFileServlet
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
FileUploadData = java_lazy('org.allbinary.logic.communication.http.file.upload.FileUploadData')
HttpFileUploadUtil = java_lazy('org.allbinary.logic.communication.http.file.upload.HttpFileUploadUtil')
HttpRequestUtil = java_lazy('org.allbinary.logic.communication.http.request.HttpRequestUtil')
MultipartRequestParams = java_lazy('org.allbinary.logic.communication.http.request.MultipartRequestParams')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbFileOutputStream = java_lazy('org.allbinary.logic.io.AbFileOutputStream')
StreamUtil = java_lazy('org.allbinary.logic.io.StreamUtil')
AbFile = java_lazy('org.allbinary.logic.io.file.AbFile')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
BlisketServletUtil = java_lazy('org.allbinary.servlet.BlisketServletUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
FileItem = java_lazy('org.apache.commons.fileupload.FileItem')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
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
UploadFileServlet.__index = UploadFileServlet
UploadFileServlet.className = 'UploadFileServlet'
UploadFileServlet.javaClassName = 'org.allbinary.servlet.file.UploadFileServlet'
setmetatable(UploadFileServlet, {__index: HttpServlet})
UploadFileServlet._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.requestHashMap == nil
    self.requestHashMap = nil
  if self.fileName == nil
    self.fileName = nil
  return
UploadFileServlet._jinit = (self) ->
  java_super_init(HttpServlet, self)
  UploadFileServlet._init_fields(self)
  return self
UploadFileServlet.new = ->
  return UploadFileServlet._jinit(setmetatable({}, UploadFileServlet))
UploadFileServlet.processRequest = (request, response) =>
  isError = false
  inputStream = nil
  jm_fn_3 = ->
    BlisketServletUtil.getInstance()\init(request)
    self.requestHashMap = MultipartRequestParams.new(request)\toHashMap()
    filePath = self.requestHashMap\get(FileUploadData.getInstance().UPLOAD_TO_FILE_PATH)
    if rawequal(filePath, nil)
      isError = true
      response\sendError(HttpServletResponse.SC_NOT_FOUND)
      do
        return '__jreturn'
    hashMap = StdUtil.getInstance()\createHashMap()
    authenticationHelper = AuthenticationHelperFactory.new()\getInstance(hashMap, request)
    if authenticationHelper\isAuthenticated()
      if AuthenticationHelperUtil.getInstance()\isAuthorized(authenticationHelper, filePath)
        self\saveFile(filePath)
        response\setContentType('text/plain')
        response\getOutputStream()\write({string.byte('OK!', 1, -1)})
      else
        isError = true
        response\sendError(HttpServletResponse.SC_UNAUTHORIZED, 'You are not Authorized')
    else
      isError = true
      response\sendError(HttpServletResponse.SC_UNAUTHORIZED, 'Please Login')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processRequest()', e)
    isError = true
    response\sendError(HttpServletResponse.SC_NOT_FOUND)
  do
    if not (isError)
      StreamUtil.getInstance()\close(response\getOutputStream())
    if not (StreamUtil.getInstance()\close(inputStream))
      nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_4 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(UploadFileServlet, 'processRequest', 2, jm_fn_4)
UploadFileServlet.saveFile = (filePath) =>
  fileOutputStream = nil
  jm_fn_5 = ->
    fileItem = self.requestHashMap\get(FileUploadData.getInstance().FILE_DATA)
    if (not rawequal(fileItem, nil)) and fileItem\getSize() > 1
      self.fileName = HttpRequestUtil.getInstance()\generateFileName(fileItem\getName())
      if ('/' == '' or string.sub(filePath, -#'/') == '/') or ('\\' == '' or string.sub(filePath, -#'\\') == '\\')
        filePath = require('allbinary_java').to_string(filePath) .. require('allbinary_java').to_string(self.fileName)
      file = AbFile.createAbFile(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(filePath))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Uploaded File: ')
        stringBuffer\append(self.fileName)
        stringBuffer\append(' New File: ')
        stringBuffer\append(file\getPath())
        self.logUtil\putF(tostring(stringBuffer), self, 'saveFile()')
      HttpFileUploadUtil.log(fileItem)
      byteArray = fileItem\get()
      if file\isFile()
        file\delete()
        file\createNewFile()
      fileOutputStream = AbFileOutputStream.createFromAbFile(file)
      fileOutputStream\write(byteArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  do
    if not rawequal(fileOutputStream, nil)
      fileOutputStream\close()
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(UploadFileServlet, 'saveFile', 1, jm_fn_6)
UploadFileServlet.doGet = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_7 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(UploadFileServlet, 'doGet', 2, jm_fn_7)
UploadFileServlet.doPost = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(UploadFileServlet, 'doPost', 2, jm_fn_8)
UploadFileServlet.getServletInfo = =>
  return 'Upload Cloud Files'
java_overload(UploadFileServlet, 'getServletInfo', 0)
return UploadFileServlet

