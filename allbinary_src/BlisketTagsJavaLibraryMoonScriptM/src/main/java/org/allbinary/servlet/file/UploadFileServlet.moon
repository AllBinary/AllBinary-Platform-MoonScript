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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
UploadFileServlet.__index = UploadFileServlet
UploadFileServlet.className = 'UploadFileServlet'
UploadFileServlet.javaClassName = 'org.allbinary.servlet.file.UploadFileServlet'
setmetatable(UploadFileServlet, {__index: HttpServlet})
UploadFileServlet._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.requestHashMap == nil
    self.requestHashMap = nil
  if self.fileName_pUploadFileServlet == nil
    self.fileName_pUploadFileServlet = nil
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
        response\getOutputStream()\write({string.byte(('OK!'), 1, -1)})
      else
        isError = true
        response\sendError(HttpServletResponse.SC_UNAUTHORIZED, 'You are not Authorized')
    else
      isError = true
      response\sendError(HttpServletResponse.SC_UNAUTHORIZED, 'Please Login')
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      jm_fn_4 = (e) ->
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
          self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processRequest()', e)
        isError = true
        response\sendError(HttpServletResponse.SC_NOT_FOUND)
        return
      try_ok, try_error, try_value = pcall(jm_fn_4, try_error)
  do
    if not (isError)
      StreamUtil.getInstance()\close(response\getOutputStream())
    if not (StreamUtil.getInstance()\close(inputStream))
      nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(UploadFileServlet, 'processRequest', 2, jm_fn_5, 'ClassOrInterfaceType:HttpServletRequest,ClassOrInterfaceType:HttpServletResponse')
UploadFileServlet.saveFile = (filePath) =>
  fileOutputStream = nil
  jm_fn_6 = ->
    fileItem = self.requestHashMap\get(FileUploadData.getInstance().FILE_DATA)
    if (not rawequal(fileItem, nil)) and fileItem\getSize() > 1
      self.fileName_pUploadFileServlet = HttpRequestUtil.getInstance()\generateFileName(fileItem\getName())
      if ('/' == '' or string.sub(filePath, -#'/') == '/') or ('\\' == '' or string.sub(filePath, -#'\\') == '\\')
        filePath = require('allbinary_java').to_string(filePath) .. require('allbinary_java').to_string(self.fileName_pUploadFileServlet)
      file = AbFile.createAbFile(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(filePath))
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().HTTPREQUEST)
        stringBuffer = StringMaker.new()
        stringBuffer\append('Uploaded File: ')
        stringBuffer\append(self.fileName_pUploadFileServlet)
        stringBuffer\append(' New File: ')
        stringBuffer\append(file\getPath())
        self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'saveFile()')
      HttpFileUploadUtil.log(fileItem)
      byteArray = fileItem\get()
      if file\isFile()
        file\delete()
        file\createNewFile()
      fileOutputStream = AbFileOutputStream.createFromAbFile(file)
      fileOutputStream\write(byteArray)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  do
    if not rawequal(fileOutputStream, nil)
      fileOutputStream\close()
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(UploadFileServlet, 'saveFile', 1, jm_fn_7, 'ClassOrInterfaceType:String')
UploadFileServlet.doGet = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(UploadFileServlet, 'doGet', 2, jm_fn_8, 'ClassOrInterfaceType:HttpServletRequest,ClassOrInterfaceType:HttpServletResponse')
UploadFileServlet.doPost = (request, response) =>
  self\processRequest(request, response)
  return
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HttpServletRequest')) and (java_a2 == nil or java_is(java_a2, 'HttpServletResponse'))
  java_overload(UploadFileServlet, 'doPost', 2, jm_fn_9, 'ClassOrInterfaceType:HttpServletRequest,ClassOrInterfaceType:HttpServletResponse')
UploadFileServlet.getServletInfo = =>
  return 'Upload Cloud Files'
java_overload(UploadFileServlet, 'getServletInfo', 0, nil, '')
return UploadFileServlet

