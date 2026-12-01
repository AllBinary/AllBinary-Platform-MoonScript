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
-- package admin.taghelpers
AuthenticationHelperUtil = {}
package.loaded['admin.taghelpers.AuthenticationHelperUtil'] = AuthenticationHelperUtil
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicUserRole = java_lazy('org.allbinary.business.user.role.BasicUserRole')
UserRole = java_lazy('org.allbinary.business.user.role.UserRole')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
HttpFilePermissions = java_lazy('org.allbinary.logic.communication.http.file.upload.HttpFilePermissions')
HttpRequestUtil = java_lazy('org.allbinary.logic.communication.http.request.HttpRequestUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
AuthenticationHelper = java_lazy('admin.taghelpers.AuthenticationHelper')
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
AuthenticationHelperUtil.__index = AuthenticationHelperUtil
AuthenticationHelperUtil.className = 'AuthenticationHelperUtil'
AuthenticationHelperUtil.javaClassName = 'admin.taghelpers.AuthenticationHelperUtil'
AuthenticationHelperUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  return
AuthenticationHelperUtil._jinit = (self) ->
  AuthenticationHelperUtil._init_fields(self)
  return self
AuthenticationHelperUtil.new = ->
  return AuthenticationHelperUtil._jinit(setmetatable({}, AuthenticationHelperUtil))
AuthenticationHelperUtil.getInstance = ->
  return AuthenticationHelperUtil.instance_f
AuthenticationHelperUtil.isAuthorized = (authenticationHelper, filePath) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
    self.logUtil\putF(require('allbinary_java').to_string(CommonLabels.getInstance().START) .. require('allbinary_java').to_string(filePath), self, 'isAuthorized()')
  endIndex = HttpRequestUtil.getInstance()\getLastSeparatorIndex(filePath)
  fullPath = AbPath.new(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(string.sub(filePath, (0) + 1, endIndex)), StringUtil.getInstance().EMPTY_STRING)
  downloadFilePermissions = HttpFilePermissions.new(fullPath)
  userRoles = downloadFilePermissions\getUserRoles()
  userRole = authenticationHelper\getRole()
  basicUserRole = userRole\getBasicUserRole()
  if userRoles\contains(basicUserRole)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Authorized', self, 'isAuthorized()')
    return true
  else
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF(require('allbinary_java').to_string('Not Authorized: ') .. require('allbinary_java').to_string(tostring(basicUserRole)), self, 'isAuthorized()')
    return false
  return
AuthenticationHelperUtil.instance_f = AuthenticationHelperUtil.new()
return AuthenticationHelperUtil

