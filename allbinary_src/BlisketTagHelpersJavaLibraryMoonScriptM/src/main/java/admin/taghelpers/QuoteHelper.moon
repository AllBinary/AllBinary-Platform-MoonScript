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
QuoteHelper = {}
package.loaded['admin.taghelpers.QuoteHelper'] = QuoteHelper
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
HashMap = java_lazy('java.util.HashMap')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFront = java_lazy('org.allbinary.business.context.modules.storefront.StoreFront')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
Portion = java_lazy('org.allbinary.business.installer.Portion')
UserInterface = java_lazy('org.allbinary.business.user.UserInterface')
QuoteRequest = java_lazy('org.allbinary.business.user.quoterequest.QuoteRequest')
UserEntityFactory = java_lazy('org.allbinary.data.tables.user.UserEntityFactory')
QuoteRequestEntity = java_lazy('org.allbinary.data.tables.user.quoterequest.QuoteRequestEntity')
QuoteRequestEntityFactory = java_lazy('org.allbinary.data.tables.user.quoterequest.QuoteRequestEntityFactory')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
AdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons')
StoreAdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons')
UserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.UserEmailEventHandlerSingletons')
BasicEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.BasicEmailInfo')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
StoreEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.StoreEmailInfo')
AbSqlTableUtil = java_lazy('org.allbinary.logic.communication.sql.AbSqlTableUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicTable = require('admin.taghelpers.BasicTable')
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
QuoteHelper.__index = QuoteHelper
QuoteHelper.className = 'QuoteHelper'
QuoteHelper.javaClassName = 'admin.taghelpers.QuoteHelper'
setmetatable(QuoteHelper, {__index: BasicTable})
QuoteHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.storeFrontInterface == nil
    self.storeFrontInterface = nil
  if self.portion == nil
    self.portion = nil
  return
QuoteHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(BasicTable, self)
  QuoteHelper._init_fields(self)
  storeName = hashMap\get(StoreFrontData.getInstance().NAME)
  if not rawequal(storeName, nil)
    self.storeFrontInterface = StoreFrontFactory.getInstance(storeName)
  else
    self.storeFrontInterface = StoreFront.new()
  self.weblisketSession = WeblisketSession.new(hashMap, pageContext)
  self.portion = Portion.new(hashMap)
  return self
QuoteHelper.new = (...) ->
  self = setmetatable({}, QuoteHelper)
  QuoteHelper._jinit(self, ...)
  return self
QuoteHelper.emailUser = (quoteRequest) =>
  user = UserEntityFactory.getInstance()\getUser(quoteRequest\getUserName())
  userEmailSubject = 'Quote Request Receipt'
  stringBuffer = StringMaker.new()
  stringBuffer\append('This is just a verification email. ')
  stringBuffer\append('We usually respond to quote request within 24 hours.')
  stringBuffer\append('\n\nThank You For Your Business.')
  userEmailTextBody = require('allbinary_java').to_string(stringBuffer)
  basicEmailInfo = StoreEmailInfo.new(self.storeFrontInterface, userEmailSubject, userEmailTextBody)
  emailInfo = EmailInfo.new(basicEmailInfo)
  userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST, user)
  userEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'QuoteRequest'))
  java_overload(QuoteHelper, 'emailUser', 1, jm_fn_4, 'ClassOrInterfaceType:QuoteRequest')
QuoteHelper.emailAdmins = (quoteRequest) =>
  adminEmailSubject = 'Quote Request'
  stringBuffer = StringMaker.new()
  stringBuffer\append('\nUserName: ')
  stringBuffer\append(quoteRequest\getUserName())
  stringBuffer\append('\nProject Info: \n')
  stringBuffer\append(quoteRequest\getProjectInfo())
  stringBuffer\append('\nUser Comments: \n')
  stringBuffer\append(quoteRequest\getUserComments())
  stringBuffer\append('\nBudget: \n')
  stringBuffer\append(quoteRequest\getBudget())
  stringBuffer\append('\nTime Frame: \n')
  stringBuffer\append(quoteRequest\getTimeFrame())
  stringBuffer\append('\nComments: \n')
  stringBuffer\append(quoteRequest\getComments())
  adminEmailTextBody = require('allbinary_java').to_string(stringBuffer)
  basicEmailInfo = StoreEmailInfo.new(self.storeFrontInterface, adminEmailSubject, adminEmailTextBody)
  emailInfo = EmailInfo.new(basicEmailInfo)
  storeAdminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, UserEmailEventNameData.QUOTEREQUEST)
  adminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance()\getInstance(UserEmailEventNameData.QUOTEREQUEST, self.abeClientInformation, self.storeFrontInterface)
  storeAdminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
  adminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.QUOTEREQUEST, emailInfo)
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'QuoteRequest'))
  java_overload(QuoteHelper, 'emailAdmins', 1, jm_fn_5, 'ClassOrInterfaceType:QuoteRequest')
QuoteHelper.email = =>
  jm_fn_6 = ->
    quoteRequestEntity = QuoteRequestEntityFactory.getInstance()\getQuoteRequestEntityInstance()
    userName = self.weblisketSession\getUserName()
    vector = quoteRequestEntity\getIds(userName)
    id = 0
    size = vector\size()
    for index = 0, size - 1
      nextId = require('allbinary_java').number_value((vector\get(index)), 'intValue')
      if id < nextId
        id = nextId
    quoteRequest = quoteRequestEntity\get(userName, id)
    if not rawequal(quoteRequest, nil)
      self\emailUser(quoteRequest)
      self\emailAdmins(quoteRequest)
      do
        return '__jreturn', 'Thank You For Your Business.<p/>'
    else
      error(require('java.lang.Exception').new('No Quote Request'), 0)
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'email', e)
      return 'Thank You For Your Business.<p>'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(QuoteHelper, 'email', 0, nil, '')
QuoteHelper.drop = =>
  jm_fn_7 = ->
    success = QuoteRequestEntityFactory.getInstance()\getQuoteRequestEntityInstance()\dropTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, self.commonStrings.DROP)
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to drop QuoteRequest table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(QuoteHelper, 'drop', 0, nil, '')
QuoteHelper.create = =>
  jm_fn_8 = ->
    success = QuoteRequestEntityFactory.getInstance()\getQuoteRequestEntityInstance()\createTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'create()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to create new QuoteRequest table'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'create()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(QuoteHelper, 'create', 0, nil, '')
QuoteHelper.restore = =>
  jm_fn_9 = ->
    success = 'Restore Successful'
    result = AbSqlTableUtil.getInstance()\restoreTable(QuoteRequestEntityFactory.getInstance()\getQuoteRequestEntityInstance(), self.portion)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'restore()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to restore backup'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'restore()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(QuoteHelper, 'restore', 0, nil, '')
QuoteHelper.backup = =>
  jm_fn_10 = ->
    success = 'Restore Successful'
    result = AbSqlTableUtil.getInstance()\backupTable(QuoteRequestEntityFactory.getInstance()\getQuoteRequestEntityInstance())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'backup()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error = 'Failed to make backup'
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'backup()', e)
      return error
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(QuoteHelper, 'backup', 0, nil, '')
return QuoteHelper

