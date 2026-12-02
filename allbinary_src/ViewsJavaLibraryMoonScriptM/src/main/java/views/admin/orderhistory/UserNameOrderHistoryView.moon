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
-- package views.admin.orderhistory
UserNameOrderHistoryView = {}
package.loaded['views.admin.orderhistory.UserNameOrderHistoryView'] = UserNameOrderHistoryView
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
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
UserData = java_lazy('org.allbinary.business.user.UserData')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
UserName = java_lazy('org.allbinary.business.user.username.UserName')
OrderHistoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
HttpStoreComponentView = require('views.business.context.modules.storefront.HttpStoreComponentView')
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
UserNameOrderHistoryView.__index = UserNameOrderHistoryView
UserNameOrderHistoryView.className = 'UserNameOrderHistoryView'
UserNameOrderHistoryView.javaClassName = 'views.admin.orderhistory.UserNameOrderHistoryView'
setmetatable(UserNameOrderHistoryView, {__index: HttpStoreComponentView})
UserNameOrderHistoryView.java_implements = ' ValidationComponentInterface DomNodeInterface '
UserNameOrderHistoryView.java_interfaces = ->
  return {ValidationComponentInterface, DomNodeInterface}
UserNameOrderHistoryView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.request == nil
    self.request = nil
  if self.userName == nil
    self.userName = nil
  if self.shipped == nil
    self.shipped = nil
  if self.partiallyShipped == nil
    self.partiallyShipped = nil
  if self.processing == nil
    self.processing = nil
  if self.preprocessing == nil
    self.preprocessing = nil
  if self.cancelled == nil
    self.cancelled = nil
  self.ON = 'on'
  return
UserNameOrderHistoryView._jinit = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  UserNameOrderHistoryView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  self.userName = self.request\getParameter(UserData.USERNAME)
  self.preprocessing = self.request\getParameter(OrderHistoryData.PREPROCESSINGNAME)
  self.shipped = self.request\getParameter(OrderHistoryData.SHIPPEDNAME)
  self.partiallyShipped = self.request\getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME)
  self.processing = self.request\getParameter(OrderHistoryData.PROCESSINGNAME)
  self.cancelled = self.request\getParameter(OrderHistoryData.CANCELLEDNAME)
  return self
UserNameOrderHistoryView.new = (...) ->
  self = setmetatable({}, UserNameOrderHistoryView)
  UserNameOrderHistoryView._jinit(self, ...)
  return self
UserNameOrderHistoryView.addDomNodeInterfaces = =>
  self\addDomNodeInterface(self)
  return
java_overload(UserNameOrderHistoryView, 'addDomNodeInterfaces', 0)
UserNameOrderHistoryView.view = =>
  jm_fn_3 = ->
    self\addDomNodeInterfaces()
    do
      return '__jreturn', java_super(HttpStoreComponentView, 'view', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(UserNameOrderHistoryView, 'view', 0)
UserNameOrderHistoryView.toXmlNode = (document) =>
  jm_fn_4 = ->
    node = document\createElement(OrderData.ORDERS)
    orderHistoryEntity = OrderHistoryEntity.new()
    orderReviewVector = orderHistoryEntity\getOrders(self.userName)
    size = orderReviewVector\size()
    for index = 0, size - 1
      orderHistory = orderReviewVector\get(index)
      orderHistoryNode = orderHistory\toXmlNode(document)
      orderNode = document\createElement(orderHistory\getPaymentMethod())
      node\appendChild(orderHistory\toXmlNode(document))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\putF('Attempt to View a users order history', self, 'view')
    node\appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING))
    node\appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING))
    node\appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED))
    node\appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED))
    node\appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED))
    node\appendChild(ModDomHelper.createNameValueNodes(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW))
    do
      return '__jreturn', node
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'toXmlNode', e)
    return nil
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(UserNameOrderHistoryView, 'toXmlNode', 1, jm_fn_5)
UserNameOrderHistoryView.isValid = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
    self.logUtil\putF('Started', self, self.commonStrings.IS_VALID)
  if rawequal(UserName.getInstance()\isValid(self.userName), true)
    return true
  return false
java_overload(UserNameOrderHistoryView, 'isValid', 0)
UserNameOrderHistoryView.toValidationInfoDoc = =>
  return nil
java_overload(UserNameOrderHistoryView, 'toValidationInfoDoc', 0)
UserNameOrderHistoryView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(UserNameOrderHistoryView, 'toValidationInfoNode', 1, jm_fn_6)
UserNameOrderHistoryView.validationInfo = =>
  if rawequal(self.userName, nil)
    return 'No User Name Specified<br />'
  if rawequal(UserName.getInstance()\isValid(self.userName), false)
    return 'Invalid User Name<br />'
  return 'Unknown Error<br />'
java_overload(UserNameOrderHistoryView, 'validationInfo', 0)
UserNameOrderHistoryView.getTransformInfoInterface = =>
  return java_super(HttpStoreComponentView, 'getTransformInfoInterface', 0)(self)
java_overload(UserNameOrderHistoryView, 'getTransformInfoInterface', 0)
return UserNameOrderHistoryView

