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
BillingAddressHelper = {}
package.loaded['admin.taghelpers.BillingAddressHelper'] = BillingAddressHelper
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
UserData = java_lazy('org.allbinary.business.user.UserData')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
BillingAddressesEntity = java_lazy('org.allbinary.data.tables.user.address.billing.BillingAddressesEntity')
BillingAddressesEntityFactory = java_lazy('org.allbinary.data.tables.user.address.billing.BillingAddressesEntityFactory')
ShippingAddressesEntityFactory = java_lazy('org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntityFactory')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
WeblisketSessionData = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSessionData')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlTableUtil = java_lazy('org.allbinary.logic.communication.sql.AbSqlTableUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
Table = require('admin.taghelpers.Table')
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
BillingAddressHelper.__index = BillingAddressHelper
BillingAddressHelper.className = 'BillingAddressHelper'
BillingAddressHelper.javaClassName = 'admin.taghelpers.BillingAddressHelper'
setmetatable(BillingAddressHelper, {__index: Table})
BillingAddressHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.stringUtil = StringUtil.getInstance()
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.request == nil
    self.request = nil
  if self.userName == nil
    self.userName = nil
  if self.streetAddress == nil
    self.streetAddress = nil
  if self.portion == nil
    self.portion = nil
  return
BillingAddressHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(Table, self)
  BillingAddressHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self.weblisketSession = WeblisketSession.new(hashMap, pageContext)
  self.portion = Portion.new(hashMap)
  self\getAddressForm()
  return self
BillingAddressHelper.new = (...) ->
  self = setmetatable({}, BillingAddressHelper)
  BillingAddressHelper._jinit(self, ...)
  return self
BillingAddressHelper.getAddressForm = =>
  self.userName = self.request\getParameter(UserData.USERNAME)
  if rawequal(self.userName, nil)
    self.userName = self.request\getParameter(WeblisketSessionData.REMOVABLEUSERNAME)
  self.streetAddress = StreetAddress.new(self.request)
  return
java_overload(BillingAddressHelper, 'getAddressForm', 0)
BillingAddressHelper.drop = =>
  jm_fn_3 = ->
    success = BillingAddressesEntity.new(self.stringUtil.EMPTY_STRING)\drop()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, self.commonStrings.DROP)
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to drop Admin table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'drop', 0)
BillingAddressHelper.create = =>
  jm_fn_4 = ->
    success = BillingAddressesEntity.new(self.stringUtil.EMPTY_STRING)\createTable()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'create()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to create user table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'create()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'create', 0)
BillingAddressHelper.restore = =>
  jm_fn_5 = ->
    success = 'Restore Successful'
    billingAddressesEntity = BillingAddressesEntity.new(StringUtil.getInstance().EMPTY_STRING)
    result = AbSqlTableUtil.getInstance()\restoreTable(billingAddressesEntity, self.portion)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'restore()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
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
java_overload(BillingAddressHelper, 'restore', 0)
BillingAddressHelper.backup = =>
  jm_fn_6 = ->
    success = 'Backup Successful'
    result = AbSqlTableUtil.getInstance()\backupTable(BillingAddressesEntity.new(StringUtil.getInstance().EMPTY_STRING))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'backup()')
    do
      return '__jreturn', result
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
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
java_overload(BillingAddressHelper, 'backup', 0)
BillingAddressHelper.insert = =>
  jm_fn_7 = ->
    success = 'Successfully Added Billing Address'
    BillingAddressesEntityFactory.getInstance()\getInstance(self.weblisketSession\getUserName())\add(self.streetAddress)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'add()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to add Billing Address'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'add()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'insert', 0)
BillingAddressHelper.update = =>
  jm_fn_8 = ->
    success = 'Successfully Updated Billing Address'
    BillingAddressesEntityFactory.getInstance()\getInstance(self.weblisketSession\getUserName())\update(self.streetAddress)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF('Successfull update of a user Billing Address table', self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed update of a User Billing Address Table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'update', 0)
BillingAddressHelper.setToShippingAddress = =>
  jm_fn_9 = ->
    shippingAddressesEntityFactory = ShippingAddressesEntityFactory.getInstance()
    streetAddress = shippingAddressesEntityFactory\getInstance(self.weblisketSession\getUserName())\getDefault()
    if not rawequal(streetAddress, nil)
      shippingAddressesEntityFactory\getInstance(self.weblisketSession\getUserName())\add(streetAddress)
    else
      do
        return '__jreturn', 'No Shipping Address'
    do
      return '__jreturn', StringUtil.getInstance().EMPTY_STRING
    return
  try_ok, try_error, try_value = pcall(jm_fn_9)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to Set Billing address to Shipping Address'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'setToShippingAddress()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'setToShippingAddress', 0)
BillingAddressHelper.delete = =>
  jm_fn_10 = ->
    success = 'Successfully Removed Billing Address'
    BillingAddressesEntityFactory.getInstance()\getInstance(self.weblisketSession\getUserName())\remove(self.streetAddress\getId())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_10)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to remove Billing Address'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'delete', 0)
BillingAddressHelper.set = =>
  jm_fn_11 = ->
    success = 'Successfully Set Billing Address'
    BillingAddressesEntityFactory.getInstance()\getInstance(self.weblisketSession\getUserName())\setDefault(self.streetAddress\getId())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'set()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to set billing Address'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'set()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BillingAddressHelper, 'set', 0)
return BillingAddressHelper

