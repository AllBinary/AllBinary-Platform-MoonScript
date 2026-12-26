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
-- package admin.tags
AuthenticationTag = {}
package.loaded['admin.tags.AuthenticationTag'] = AuthenticationTag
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
Method = java_lazy('java.lang.reflect.Method')
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
JspTagException = java_lazy('javax.servlet.jsp.JspTagException')
TagSupport = java_lazy('javax.servlet.jsp.tagext.TagSupport')
AuthenticationHelperFactory = java_lazy('admin.taghelpers.AuthenticationHelperFactory')
AuthenticationRequestHelperFactory = java_lazy('admin.taghelpers.AuthenticationRequestHelperFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
AbResponseHandler = java_lazy('org.allbinary.logic.communication.http.request.AbResponseHandler')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LicensingException = java_lazy('org.allbinary.logic.system.security.licensing.LicensingException')
CustomTagSupport = require('tags.CustomTagSupport')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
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
AuthenticationTag.__index = AuthenticationTag
AuthenticationTag.className = 'AuthenticationTag'
AuthenticationTag.javaClassName = 'admin.tags.AuthenticationTag'
setmetatable(AuthenticationTag, {__index: CustomTagSupport})
AuthenticationTag._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.command == nil
    self.command = nil
  if self.userName == nil
    self.userName = nil
  if self.password == nil
    self.password = nil
  if self.newPassword_f == nil
    self.newPassword_f = nil
  if self.roles == nil
    self.roles = nil
  if self.propertiesHashMap == nil
    self.propertiesHashMap = nil
  return
AuthenticationTag._jinit = (self) ->
  java_super_init(CustomTagSupport, self)
  AuthenticationTag._init_fields(self)
  stringUtil = StringUtil.getInstance()
  self.userName = stringUtil.EMPTY_STRING
  self.password = stringUtil.EMPTY_STRING
  return self
AuthenticationTag.new = (...) ->
  self = setmetatable({}, AuthenticationTag)
  AuthenticationTag._jinit(self, ...)
  return self
AuthenticationTag.setCommand = (command) =>
  self.command = command
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setCommand', 1, jm_fn_3, 'ClassOrInterfaceType:String')
AuthenticationTag.setUserName = (userName) =>
  self.userName = userName
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setUserName', 1, jm_fn_4, 'ClassOrInterfaceType:String')
AuthenticationTag.setPassword = (value) =>
  self.password = value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setPassword', 1, jm_fn_5, 'ClassOrInterfaceType:String')
AuthenticationTag.setNewPassword = (value) =>
  self.newPassword_f = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(AuthenticationTag, 'setNewPassword', 1, jm_fn_6, 'ClassOrInterfaceType:String')
AuthenticationTag.setRoles = (values) =>
  self.roles = values
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList'))
  java_overload(AuthenticationTag, 'setRoles', 1, jm_fn_7, 'ClassOrInterfaceType:BasicArrayList')
AuthenticationTag.changePassword = =>
  jm_fn_8 = ->
    anyType = AuthenticationRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('changePassword', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'changePassword()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'changePassword', 0, nil, '')
AuthenticationTag.newPassword = =>
  jm_fn_9 = ->
    anyType = AuthenticationRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('newPassword', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'newPassword()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'newPassword', 0, nil, '')
AuthenticationTag.invalidateSession = =>
  jm_fn_10 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('invalidateSession', nil)
    resultInteger = method\invoke(anyType, nil)
    do
      return '__jreturn', require('allbinary_java').number_value(resultInteger, 'intValue')
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'invalidateSession()', e)
      return TagSupport.SKIP_BODY
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'invalidateSession', 0, nil, '')
AuthenticationTag.isSessionOld = =>
  jm_fn_11 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    helperClass = require('allbinary_java').get_class(anyType)
    method = helperClass\getMethod('isSessionOld', nil)
    resultBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isSessionOld()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'isSessionOld', 0, nil, '')
AuthenticationTag.isRoleValid = =>
  jm_fn_12 = ->
    anyType = AuthenticationRequestHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    methodParams = {require('allbinary_java').get_class(self.userName), require('allbinary_java').get_class(self.password), require('allbinary_java').get_class(self.roles)}
    method = addressHelperClass\getMethod('isRoleValid', methodParams)
    methodArgs = {self.userName, self.password, self.roles}
    resultBoolean = method\invoke(anyType, methodArgs)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_12)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isRoleValid()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'isRoleValid', 0, nil, '')
AuthenticationTag.validRole = =>
  jm_fn_13 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('validRole', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_13)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to set valid role'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'validRole()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'validRole', 0, nil, '')
AuthenticationTag.invalidRole = =>
  jm_fn_14 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('invalidRole', nil)
    result = method\invoke(anyType, nil)
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_14)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to set role invalid'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'invalidRole()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'invalidRole', 0, nil, '')
AuthenticationTag.isAuthenticationSessionValid = =>
  jm_fn_15 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    methodParams = {require('allbinary_java').get_class(self.roles)}
    method = addressHelperClass\getMethod('isAuthenticationSessionValid', methodParams)
    methodArgs = {self.roles}
    resultBoolean = method\invoke(anyType, methodArgs)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_15)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isAuthenticationSessionValid()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'isAuthenticationSessionValid', 0, nil, '')
AuthenticationTag.processIfNewLogin = =>
  jm_fn_16 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    helperClass = require('allbinary_java').get_class(anyType)
    methodParams = {require('allbinary_java').get_class(self.userName), require('allbinary_java').get_class(self.password)}
    method = helperClass\getMethod('processIfNewLogin', methodParams)
    methodArgs = {self.userName, self.password}
    resultBoolean = method\invoke(anyType, methodArgs)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_16)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'processIfNewLogin()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'processIfNewLogin', 0, nil, '')
AuthenticationTag.processInvalidation = =>
  jm_fn_17 = ->
    anyType = AuthenticationHelperFactory.new()\getInstance(self.propertiesHashMap, self.pageContext)
    addressHelperClass = require('allbinary_java').get_class(anyType)
    method = addressHelperClass\getMethod('processInvalidation', nil)
    resultBoolean = method\invoke(anyType, nil)
    do
      return '__jreturn', resultBoolean
    return
  try_ok, try_error, try_value = pcall(jm_fn_17)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      error(e, 0)
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAGERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'isSetToInvalidate()', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'processInvalidation', 0, nil, '')
AuthenticationTag.doStartTag = =>
  jm_fn_18 = ->
    stringUtil = StringUtil.getInstance()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
      request = self.pageContext\getRequest()
      stringBuffer = StringMaker.new()
      stringBuffer\append(' Request URI: ')
      stringBuffer\append(request\getRequestURI())
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.tagStrings.DO_START_TAG)
    if not rawequal(self.command, nil)
      self.propertiesHashMap = StdUtil.getInstance()\createHashMap()
      if rawequal(((self.command < GLOBALS2.NEWPASSWORD and (-1)) or (self.command > GLOBALS2.NEWPASSWORD and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('New Password', self, self.tagStrings.DO_START_TAG)
        if not (self\newPassword())
          self.pageContext\getOut()\print('New Password Request Failed.<p/>')
          do
            return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          self.pageContext\getOut()\print('New Password Was Sent.<p/>')
          do
            return '__jreturn', self.SKIP_BODY
      elseif rawequal(((self.command < GLOBALS2.CHANGEPASSWORD and (-1)) or (self.command > GLOBALS2.CHANGEPASSWORD and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('Change Password', self, self.tagStrings.DO_START_TAG)
        if not (self\changePassword())
          self.pageContext\getOut()\print('Password Change Attempt Failed.<p/>')
          do
            return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          self.pageContext\getOut()\print('Password Changed Successfully.<p/>')
          do
            return '__jreturn', self.SKIP_BODY
      elseif rawequal(((self.command < WeblisketSessionData.INVALIDATESESSION and (-1)) or (self.command > WeblisketSessionData.INVALIDATESESSION and 1) or 0), 0)
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF('INVALIDATESESSION', self, self.tagStrings.DO_START_TAG)
        do
          return '__jreturn', self\invalidateSession()
      else
        if self\isSessionOld()
          if self\processInvalidation()
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Processing Invalidation', self, self.tagStrings.DO_START_TAG)
            self.pageContext\getOut()\print('Please login again.<p>')
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', TagSupport.SKIP_BODY
            else
              do
                return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
          else
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Preparing session for invalidation', self, self.tagStrings.DO_START_TAG)
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', TagSupport.SKIP_BODY
            else
              do
                return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
        if (rawequal(self.userName, nil) or rawequal(((self.userName < stringUtil.EMPTY_STRING and (-1)) or (self.userName > stringUtil.EMPTY_STRING and 1) or 0), 0)) and (rawequal(self.password, nil) or rawequal(((self.password < stringUtil.EMPTY_STRING and (-1)) or (self.password > stringUtil.EMPTY_STRING and 1) or 0), 0)) and (not rawequal(self.roles, nil)) and self\isAuthenticationSessionValid()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
            self.logUtil\putF('Authenticated session is valid', self, self.tagStrings.DO_START_TAG)
          if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
            do
              return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
          else
            do
              return '__jreturn', TagSupport.SKIP_BODY
        if (not rawequal(self.userName, nil)) and (not rawequal(self.password, nil)) and self\processIfNewLogin()
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
            self.logUtil\putF('Processing new login.', self, self.tagStrings.DO_START_TAG)
          if self\isRoleValid()
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Role is valid - Processing new login', self, self.tagStrings.DO_START_TAG)
            self.pageContext\getOut()\print(self\validRole())
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', self.EVAL_BODY_INCLUDE
            else
              do
                return '__jreturn', self.SKIP_BODY
          else
            if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
              self.logUtil\putF('Role is not valid - Processing new login', self, self.tagStrings.DO_START_TAG)
            self.pageContext\getOut()\print(self\invalidRole())
            if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
              do
                return '__jreturn', self.SKIP_BODY
            else
              do
                return '__jreturn', self.EVAL_BODY_INCLUDE
        else
          if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
            self.logUtil\putF('Invalid Login', self, self.tagStrings.DO_START_TAG)
          if (not rawequal(self.userName, nil)) and (not rawequal(((self.userName < stringUtil.EMPTY_STRING and (-1)) or (self.userName > stringUtil.EMPTY_STRING and 1) or 0), 0)) and (not rawequal(self.password, nil)) and (not rawequal(((self.password < stringUtil.EMPTY_STRING and (-1)) or (self.password > stringUtil.EMPTY_STRING and 1) or 0), 0))
            self.pageContext\getOut()\print('Sorry your username and/or password is invalid.<p/>')
        if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().JSPTAG)
          self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Major authentication error - userName: ')\append(self.userName)\append(' Password: ')\append(self.password)\append(' Command: ')\append(self.command)), self, self.tagStrings.DO_START_TAG)
        if rawequal(((self.command < GLOBALS2.PROCESSBODYIFAUTHENTICATED and (-1)) or (self.command > GLOBALS2.PROCESSBODYIFAUTHENTICATED and 1) or 0), 0)
          do
            return '__jreturn', TagSupport.SKIP_BODY
        else
          do
            return '__jreturn', TagSupport.EVAL_BODY_INCLUDE
    do
      return '__jreturn', self.SKIP_BODY
    return
  try_ok, try_error, try_value = pcall(jm_fn_18)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'LicensingException')
      try_ok = true
      e = try_error
      AbResponseHandler.sendJspTagLicensingRedirect(self.pageContext, e)
      return self.SKIP_BODY
    elseif require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      AbResponseHandler.sendJspTagRedirect(self.pageContext, e)
      return self.SKIP_BODY
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(AuthenticationTag, 'doStartTag', 0, nil, '')
return AuthenticationTag

