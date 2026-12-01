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
PaymentGatewayHelper = {}
package.loaded['admin.taghelpers.PaymentGatewayHelper'] = PaymentGatewayHelper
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
Portion = java_lazy('org.allbinary.business.installer.Portion')
PaymentGatewayInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface')
PaymentGatewayInterfaceFactory = java_lazy('org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory')
BasicPaymentTypeUtil = java_lazy('org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil')
PaymentGatewayEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlTableUtil = java_lazy('org.allbinary.logic.communication.sql.AbSqlTableUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
BasicTable = require('admin.taghelpers.BasicTable')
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
PaymentGatewayHelper.__index = PaymentGatewayHelper
PaymentGatewayHelper.className = 'PaymentGatewayHelper'
PaymentGatewayHelper.javaClassName = 'admin.taghelpers.PaymentGatewayHelper'
setmetatable(PaymentGatewayHelper, {__index: BasicTable})
PaymentGatewayHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.httpServletRequest == nil
    self.httpServletRequest = nil
  if self.portion == nil
    self.portion = nil
  return
PaymentGatewayHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(BasicTable, self)
  PaymentGatewayHelper._init_fields(self)
  jm_fn_3 = ->
    self.weblisketSession = WeblisketSession.new(hashMap, pageContext)
    self.httpServletRequest = pageContext\getRequest()
    self.portion = Portion.new(hashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PAYMENTERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
    error(e, 0)
  return self
PaymentGatewayHelper.new = (...) ->
  self = setmetatable({}, PaymentGatewayHelper)
  PaymentGatewayHelper._jinit(self, ...)
  return self
PaymentGatewayHelper.insert = =>
  jm_fn_4 = ->
    paymentGatewayInterface = PaymentGatewayInterfaceFactory.new()\getInstance(self.httpServletRequest)
    paymentGatewayInterface\setStoreName(self.weblisketSession\getStoreName())
    PaymentGatewayEntityFactory.getInstance()\add(paymentGatewayInterface)
    success = 'Successfully Added New Payment Gateway'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'insert()')
    do
      return '__jreturn', require('allbinary_java').to_string(success) .. require('allbinary_java').to_string('<br/>')
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to add'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'add()', e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(error) .. require('allbinary_java').to_string('<br>')) .. require('allbinary_java').to_string('Exception: ')) .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('<br>')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'insert', 0)
PaymentGatewayHelper.update = =>
  jm_fn_5 = ->
    paymentGatewayInterface = PaymentGatewayInterfaceFactory.new()\getInstance(self.httpServletRequest)
    paymentGatewayInterface\setStoreName(self.weblisketSession\getStoreName())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Gateway Name: ')
      stringBuffer\append(paymentGatewayInterface\getName())
      stringBuffer\append(' HashMap=')
      stringBuffer\append(tostring(paymentGatewayInterface\toHashMap(true)))
      self.logUtil\putF(tostring(stringBuffer), self, 'update()')
    PaymentGatewayEntityFactory.getInstance()\update(paymentGatewayInterface)
    success = 'Successfully Updated Payment Gateway information'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'update()')
    do
      return '__jreturn', require('allbinary_java').to_string(success) .. require('allbinary_java').to_string('<br/>')
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to update payment gateway information'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(error) .. require('allbinary_java').to_string('<br/>')) .. require('allbinary_java').to_string('Exception: ')) .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('<br/>')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'update', 0)
PaymentGatewayHelper.delete = =>
  jm_fn_6 = ->
    paymentGatewayInterface = PaymentGatewayInterfaceFactory.new()\getInstance(self.httpServletRequest)
    paymentGatewayInterface\setStoreName(self.weblisketSession\getStoreName())
    storeName = paymentGatewayInterface\getStoreName()
    gatewayName = paymentGatewayInterface\getName()
    PaymentGatewayEntityFactory.getInstance()\remove(storeName, BasicPaymentTypeUtil.getInstance()\get(gatewayName))
    stringBuffer = StringMaker.new()
    stringBuffer\append('Successfully Removed payment gateway where store name=')
    stringBuffer\append(storeName)
    stringBuffer\append(' and gateway name=')
    stringBuffer\append(gatewayName)
    success = tostring(stringBuffer)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', require('allbinary_java').to_string(success) .. require('allbinary_java').to_string('<br/>')
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to remove payment gateway from table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'remove()', e)
    return require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(error) .. require('allbinary_java').to_string('<br/>')) .. require('allbinary_java').to_string('Exception: ')) .. require('allbinary_java').to_string(e)) .. require('allbinary_java').to_string('<br>')
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'delete', 0)
PaymentGatewayHelper.drop = =>
  jm_fn_7 = ->
    success = PaymentGatewayEntityFactory.getInstance()\dropTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, self.commonStrings.DROP)
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to drop payment transaction result table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'drop', 0)
PaymentGatewayHelper.create = =>
  jm_fn_8 = ->
    success = PaymentGatewayEntityFactory.getInstance()\createTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'create()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to create payment transaction result table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'create()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'create', 0)
PaymentGatewayHelper.restore = =>
  jm_fn_9 = ->
    success = 'Restore Successful'
    result = AbSqlTableUtil.getInstance()\restoreTable(PaymentGatewayEntityFactory.getInstance(), self.portion)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'restore()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to restore backup'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'restore()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'restore', 0)
PaymentGatewayHelper.backup = =>
  jm_fn_10 = ->
    success = 'Restore Successful'
    result = AbSqlTableUtil.getInstance()\backupTable(PaymentGatewayEntityFactory.getInstance())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'backup()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to make backup'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'backup()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(PaymentGatewayHelper, 'backup', 0)
return PaymentGatewayHelper

