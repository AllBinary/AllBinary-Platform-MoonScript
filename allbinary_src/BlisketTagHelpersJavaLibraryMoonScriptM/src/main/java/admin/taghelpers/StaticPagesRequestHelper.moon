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
StaticPagesRequestHelper = {}
package.loaded['admin.taghelpers.StaticPagesRequestHelper'] = StaticPagesRequestHelper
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
AbContext = require('org.allbinary.business.context.AbContext')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
URLGLOBALS = java_lazy('org.allbinary.globals.URLGLOBALS')
AcceptableResponseGenerator = java_lazy('org.allbinary.logic.communication.http.AcceptableResponseGenerator')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
UserEmailEventNameData = java_lazy('org.allbinary.logic.communication.smtp.event.UserEmailEventNameData')
UserEmailEventHandler = java_lazy('org.allbinary.logic.communication.smtp.event.handler.UserEmailEventHandler')
AdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.AdminUserEmailEventHandlerSingletons')
StoreAdminUserEmailEventHandlerSingletons = java_lazy('org.allbinary.logic.communication.smtp.event.handler.factory.StoreAdminUserEmailEventHandlerSingletons')
AdminEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.AdminEmailInfo')
BasicEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.BasicEmailInfo')
EmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.EmailInfo')
StoreEmailInfo = java_lazy('org.allbinary.logic.communication.smtp.info.StoreEmailInfo')
SearchParams = java_lazy('org.allbinary.logic.control.search.SearchParams')
SearchRequest = java_lazy('org.allbinary.logic.control.search.SearchRequest')
FileUtil = java_lazy('org.allbinary.logic.io.file.FileUtil')
AbPath = java_lazy('org.allbinary.logic.io.path.AbPath')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
TransformInfoData = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoData')
ProductListingFactory = java_lazy('views.admin.inventory.listings.ProductListingFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
TagHelperInterface = require('admin.taghelpers.TagHelperInterface')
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
StaticPagesRequestHelper.__index = StaticPagesRequestHelper
StaticPagesRequestHelper.className = 'StaticPagesRequestHelper'
StaticPagesRequestHelper.javaClassName = 'admin.taghelpers.StaticPagesRequestHelper'
setmetatable(StaticPagesRequestHelper, {__index: AbContext})
StaticPagesRequestHelper.java_implements = ' TagHelperInterface '
StaticPagesRequestHelper.java_interfaces = ->
  return {TagHelperInterface}
StaticPagesRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  if self.request == nil
    self.request = nil
  if self.storeName == nil
    self.storeName = nil
  if self.searchParams == nil
    self.searchParams = nil
  if self.xslFile == nil
    self.xslFile = nil
  return
StaticPagesRequestHelper._jinit = (self, propertiesHashMap, pageContext) ->
  java_super_init(AbContext, self, propertiesHashMap, pageContext)
  StaticPagesRequestHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self.xslFile = propertiesHashMap\get(TransformInfoData.getInstance().TEMPLATEFILENAME)
  self\getFormData()
  return self
StaticPagesRequestHelper.new = (...) ->
  self = setmetatable({}, StaticPagesRequestHelper)
  StaticPagesRequestHelper._jinit(self, ...)
  return self
StaticPagesRequestHelper.getFormData = =>
  self.storeName = self.request\getParameter(StoreFrontData.getInstance().NAME)
  self.searchParams = SearchParams.new(self.request)
  return
java_overload(StaticPagesRequestHelper, 'getFormData', 0)
StaticPagesRequestHelper.email = =>
  jm_fn_3 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGING)
      self.logUtil\putF('Generated Static Pages Notification Email', self, 'email')
    storeFrontInterface = StoreFrontFactory.getInstance(self.storeName)
    adminEmailSubject = 'Generated Static Pages Email Notification'
    adminEmailTextBody = require('allbinary_java').to_string('Generated static pages for store: ') .. require('allbinary_java').to_string(self.storeName)
    adminBasicEmailInfo = AdminEmailInfo.new(adminEmailSubject, adminEmailTextBody)
    storeAdminBasicEmailInfo = StoreEmailInfo.new(storeFrontInterface, adminEmailSubject, adminEmailTextBody)
    storeAdminEmailInfo = EmailInfo.new(storeAdminBasicEmailInfo)
    adminEmailInfo = EmailInfo.new(adminBasicEmailInfo)
    adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance()\getInstance(self.abeClientInformation, UserEmailEventNameData.STOREGENERATINGSTATICPAGES)
    storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance()\getInstance(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, self.abeClientInformation, storeFrontInterface)
    storeAdminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, storeAdminEmailInfo)
    adminUserEmailEventHandler\receiveEmailInfo(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, adminEmailInfo)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'email', e)
  return
java_overload(StaticPagesRequestHelper, 'email', 0)
StaticPagesRequestHelper.generateStaticPages = =>
  jm_fn_4 = ->
    contentType = AcceptableResponseGenerator.getInstance()\get(self.request)
    searchRequest = SearchRequest.new(nil, self.searchParams, self.xslFile, contentType, self\getPropertiesHashMap(), self\getPageContext())
    success = ProductListingFactory.getInstance(searchRequest)\generateAll(self.storeName)
    self\email()
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'generateStaticPages()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to generate staticpages table'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'generateStaticPages()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(StaticPagesRequestHelper, 'generateStaticPages', 0)
StaticPagesRequestHelper.makePublic = =>
  jm_fn_5 = ->
    storeFrontInterface = StoreFrontFactory.getInstance(self.storeName)
    fromAbPath = AbPath.new(storeFrontInterface\getTestHtmlPath() + storeFrontInterface\getStaticPath(), StringUtil.getInstance().EMPTY_STRING)
    toAbPath = AbPath.new(require('allbinary_java').to_string(require('allbinary_java').to_string(require('allbinary_java').to_string(URLGLOBALS.getWebappPath()) .. require('allbinary_java').to_string(storeFrontInterface\getName())) .. require('allbinary_java').to_string(AbPathData.getInstance().SEPARATOR)) .. require('allbinary_java').to_string(storeFrontInterface\getStaticPath()), StringUtil.getInstance().EMPTY_STRING)
    FileUtil.getInstance()\copy(fromAbPath, toAbPath)
    success = 'Made Public'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'makePublic()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to makePublic'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'makePublic()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(StaticPagesRequestHelper, 'makePublic', 0)
return StaticPagesRequestHelper

