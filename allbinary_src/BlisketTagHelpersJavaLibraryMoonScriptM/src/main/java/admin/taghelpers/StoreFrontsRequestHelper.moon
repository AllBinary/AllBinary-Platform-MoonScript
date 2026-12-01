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
StoreFrontsRequestHelper = {}
package.loaded['admin.taghelpers.StoreFrontsRequestHelper'] = StoreFrontsRequestHelper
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
StoreFront = java_lazy('org.allbinary.business.context.modules.storefront.StoreFront')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
Portion = java_lazy('org.allbinary.business.installer.Portion')
StoreFrontsEntityFactory = java_lazy('org.allbinary.data.tables.context.module.storefronts.StoreFrontsEntityFactory')
WeblisketSession = java_lazy('org.allbinary.logic.communication.http.request.session.WeblisketSession')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
AdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons')
StoreAdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons')
AdminEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.AdminEmailInfo')
BasicEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.BasicEmailInfo')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
StoreEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.StoreEmailInfo')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ModifyTable = require('admin.taghelpers.ModifyTable')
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
StoreFrontsRequestHelper.__index = StoreFrontsRequestHelper
StoreFrontsRequestHelper.className = 'StoreFrontsRequestHelper'
StoreFrontsRequestHelper.javaClassName = 'admin.taghelpers.StoreFrontsRequestHelper'
setmetatable(StoreFrontsRequestHelper, {__index: ModifyTable})
StoreFrontsRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.pageContext == nil
    self.pageContext = nil
  if self.request == nil
    self.request = nil
  if self.weblisketSession == nil
    self.weblisketSession = nil
  if self.storeName == nil
    self.storeName = nil
  if self.modifyingStoreFrontInterface == nil
    self.modifyingStoreFrontInterface = nil
  if self.portion == nil
    self.portion = nil
  return
StoreFrontsRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(ModifyTable, self)
  StoreFrontsRequestHelper._init_fields(self)
  self.pageContext = pageContext
  self.request = pageContext\getRequest()
  self.weblisketSession = WeblisketSession.new(hashMap, pageContext)
  self.portion = Portion.new(hashMap)
  self\getFormData()
  return self
StoreFrontsRequestHelper.new = (...) ->
  self = setmetatable({}, StoreFrontsRequestHelper)
  StoreFrontsRequestHelper._jinit(self, ...)
  return self
StoreFrontsRequestHelper.getFormData = =>
  self.storeName = self.weblisketSession\getStoreName()
  self.modifyingStoreFrontInterface = StoreFront.new(self.request)
  return
java_overload(StoreFrontsRequestHelper, 'getFormData', 0)
StoreFrontsRequestHelper.update = =>
  jm_fn_3 = ->
    success = 'Updated Successfully'
    hashMapData = self.modifyingStoreFrontInterface\toHashMap()
    StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()\update(hashMapData)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to update storefronts table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(StoreFrontsRequestHelper, 'update', 0)
StoreFrontsRequestHelper.sendStoreCreatedEmails = =>
  storeManagerEmailSubject = require('allbinary_java').to_string('Store Manager Nofification For Store: ') .. require('allbinary_java').to_string(self.modifyingStoreFrontInterface\getName())
  adminEmailSubject = require('allbinary_java').to_string('Admin Notification For Store: ') .. require('allbinary_java').to_string(self.modifyingStoreFrontInterface\getName())
  stringBuffer = StringMaker.new()
  stringBuffer\append('Store Created: ')
  stringBuffer\append(self.modifyingStoreFrontInterface\getName())
  stringBuffer\append('\n\n')
  stringBuffer\append('Click here for the Admin Interface:\n')
  stringBuffer\append(self.modifyingStoreFrontInterface\getCurrentHomeHostName())
  stringBuffer\append('/admin/login.jsp\n\n')
  stringBuffer\append('Goto Your Store:\n')
  stringBuffer\append(self.modifyingStoreFrontInterface\getCurrentHomeHostName())
  stringBuffer\append(self.modifyingStoreFrontInterface\getName())
  stringBuffer\append('/index.jsp')
  stringBuffer\append('\n\n')
  stringBuffer\append('UserName: ')
  stringBuffer\append(self.weblisketSession\getUserName())
  adminEmailTextBody = tostring(stringBuffer)
  adminBasicEmailInfo = AdminEmailInfo.new(adminEmailSubject, adminEmailTextBody)
  storeAdminBasicEmailInfo = StoreEmailInfo.new(self.modifyingStoreFrontInterface, storeManagerEmailSubject, adminEmailTextBody)
  storeAdminEmailInfo = EmailInfo.new(storeAdminBasicEmailInfo)
  adminEmailInfo = EmailInfo.new(adminBasicEmailInfo)
  adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, UserEmailEventNameData.STORECREATED)
  storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance()\getInstance(UserEmailEventNameData.STORECREATED, self.abeClientInformation, self.modifyingStoreFrontInterface)
  storeAdminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.STORECREATED, storeAdminEmailInfo)
  adminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.STORECREATED, adminEmailInfo)
  return
java_overload(StoreFrontsRequestHelper, 'sendStoreCreatedEmails', 0)
StoreFrontsRequestHelper.install = =>
  jm_fn_4 = ->
    stringBuffer = StringMaker.new()
    stringBuffer\append('Intall StoreFront Successfully: ')
    stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.portion\getCurrent(), 'intValue')))
    stringBuffer\append(' of ')
    stringBuffer\appendint(java_int(require('allbinary_java').number_value(self.portion\getTotal(), 'intValue')))
    success = tostring(stringBuffer)
    self.modifyingStoreFrontInterface\install(require('allbinary_java').number_value(self.portion\getCurrent(), 'intValue'), require('allbinary_java').number_value(self.portion\getTotal(), 'intValue'))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'install()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to Install storefront'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'install()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(StoreFrontsRequestHelper, 'install', 0)
StoreFrontsRequestHelper.insert = =>
  jm_fn_5 = ->
    success = 'Added Successfully'
    values = self.modifyingStoreFrontInterface\toVector()
    StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()\insert(values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'insert()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to add storefront'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'insert()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(StoreFrontsRequestHelper, 'insert', 0)
StoreFrontsRequestHelper.delete = =>
  jm_fn_6 = ->
    success = 'Delete Successfully'
    StoreFrontsEntityFactory.getInstance()\getStoreFrontsEntityInstance()\delete(self.storeName)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to delete storefronts table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(StoreFrontsRequestHelper, 'delete', 0)
return StoreFrontsRequestHelper

