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
      self.logUtil\putF('Not Authorized: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(basicUserRole)), self, 'isAuthorized()')
    return false
  return
AuthenticationHelperUtil.instance_f = AuthenticationHelperUtil.new()
return AuthenticationHelperUtil

