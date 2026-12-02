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
DateRangeOrderHistoryView = {}
package.loaded['views.admin.orderhistory.DateRangeOrderHistoryView'] = DateRangeOrderHistoryView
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
Calendar = java_lazy('java.util.Calendar')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
OrderHistoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
GLOBALS2 = java_lazy('org.allbinary.globals.GLOBALS2')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
ValidationComponentInterface = java_lazy('org.allbinary.logic.control.validate.ValidationComponentInterface')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
TimeUtil = java_lazy('org.allbinary.time.TimeUtil')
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
DateRangeOrderHistoryView.__index = DateRangeOrderHistoryView
DateRangeOrderHistoryView.className = 'DateRangeOrderHistoryView'
DateRangeOrderHistoryView.javaClassName = 'views.admin.orderhistory.DateRangeOrderHistoryView'
setmetatable(DateRangeOrderHistoryView, {__index: HttpStoreComponentView})
DateRangeOrderHistoryView.java_implements = ' ValidationComponentInterface DomNodeInterface '
DateRangeOrderHistoryView.java_interfaces = ->
  return {ValidationComponentInterface, DomNodeInterface}
DateRangeOrderHistoryView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.VIEWALLORDERS = 'View All'
  self.VIEWORDERSINLASTHOUR = 'Last Hour'
  self.VIEWORDERSINLASTDAY = 'Last Day'
  self.VIEWORDERSINLASTWEEK = 'Last Week'
  self.VIEWORDERSINLAST30DAYS = '30 Days'
  if self.request == nil
    self.request = nil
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
  if self.dateType == nil
    self.dateType = nil
  if self.toDate == nil
    self.toDate = nil
  if self.fromDate == nil
    self.fromDate = nil
  if self.fromYear == nil
    self.fromYear = nil
  if self.fromMonth == nil
    self.fromMonth = nil
  if self.fromDay == nil
    self.fromDay = nil
  if self.fromHour == nil
    self.fromHour = nil
  if self.toYear == nil
    self.toYear = nil
  if self.toMonth == nil
    self.toMonth = nil
  if self.toDay == nil
    self.toDay = nil
  if self.toHour == nil
    self.toHour = nil
  if self.command == nil
    self.command = nil
  self.ON = 'on'
  self.MAXLEN = 15
  return
DateRangeOrderHistoryView._jinit = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  DateRangeOrderHistoryView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  self\getFormData()
  return self
DateRangeOrderHistoryView.new = (...) ->
  self = setmetatable({}, DateRangeOrderHistoryView)
  DateRangeOrderHistoryView._jinit(self, ...)
  return self
DateRangeOrderHistoryView.getFormData = =>
  self.dateType = self.request\getParameter(OrderHistoryData.DATETYPE)
  self.preprocessing = self.request\getParameter(OrderHistoryData.PREPROCESSINGNAME)
  self.shipped = self.request\getParameter(OrderHistoryData.SHIPPEDNAME)
  self.partiallyShipped = self.request\getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME)
  self.processing = self.request\getParameter(OrderHistoryData.PROCESSINGNAME)
  self.cancelled = self.request\getParameter(OrderHistoryData.CANCELLEDNAME)
  self.fromYear = self.request\getParameter(OrderHistoryData.FROMYEAR)
  self.fromMonth = self.request\getParameter(OrderHistoryData.FROMMONTH)
  self.fromDay = self.request\getParameter(OrderHistoryData.FROMDAY)
  self.fromHour = self.request\getParameter(OrderHistoryData.FROMHOUR)
  self.toYear = self.request\getParameter(OrderHistoryData.TOYEAR)
  self.toMonth = self.request\getParameter(OrderHistoryData.TOMONTH)
  self.toDay = self.request\getParameter(OrderHistoryData.TODAY)
  self.toHour = self.request\getParameter(OrderHistoryData.TOHOUR)
  self.command = self.request\getParameter(GLOBALS2.ADMINCOMMAND)
  return
java_overload(DateRangeOrderHistoryView, 'getFormData', 0)
DateRangeOrderHistoryView.addDomNodeInterfaces = =>
  self\addDomNodeInterface(self)
  return
java_overload(DateRangeOrderHistoryView, 'addDomNodeInterfaces', 0)
DateRangeOrderHistoryView.view = =>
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
java_overload(DateRangeOrderHistoryView, 'view', 0)
DateRangeOrderHistoryView.toXmlNode = (document) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Attempt to View orders in (fromDate=')
      stringBuffer\append(self.fromDate)
      stringBuffer\append(',toDate=')
      stringBuffer\append(self.toDate)
      stringBuffer\append(') and status')
      self.logUtil\putF(tostring(stringBuffer), self, 'view')
    node = document\createElement(OrderData.ORDERS)
    if (not rawequal(self.preprocessing, nil)) and rawequal(((self.preprocessing < self.ON and (-1)) or (self.preprocessing > self.ON and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('Adding Preprocessing Orders', self, 'toXmlNode')
      orderHistoryVector = OrderHistoryEntityFactory.getInstance()\getOrders(OrderHistoryData.PREPROCESSING, self.fromDate, self.toDate)
      size = orderHistoryVector\size()
      for index = 0, size - 1
        orderHistory = orderHistoryVector\get(index)
        node\appendChild(orderHistory\toXmlNode(document))
    if (not rawequal(self.shipped, nil)) and rawequal(((self.shipped < self.ON and (-1)) or (self.shipped > self.ON and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('Adding Shipped Orders', self, 'toXmlNode')
      orderHistoryVector = OrderHistoryEntityFactory.getInstance()\getOrders(OrderHistoryData.SHIPPED, self.fromDate, self.toDate)
      size = orderHistoryVector\size()
      for index = 0, size - 1
        orderHistory = orderHistoryVector\get(index)
        node\appendChild(orderHistory\toXmlNode(document))
    if (not rawequal(self.partiallyShipped, nil)) and rawequal(((self.partiallyShipped < self.ON and (-1)) or (self.partiallyShipped > self.ON and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('Adding Partially Shipped Orders', self, 'toDomNode')
      orderHistoryVector = OrderHistoryEntityFactory.getInstance()\getOrders(OrderHistoryData.PARTIALLYSHIPPED, self.fromDate, self.toDate)
      size = orderHistoryVector\size()
      for index = 0, size - 1
        orderHistory = orderHistoryVector\get(index)
        node\appendChild(orderHistory\toXmlNode(document))
    if (not rawequal(self.processing, nil)) and rawequal(((self.processing < self.ON and (-1)) or (self.processing > self.ON and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('Adding Processing Orders', self, 'toXmlNode')
      orderHistoryVector = OrderHistoryEntityFactory.getInstance()\getOrders(OrderHistoryData.PROCESSING, self.fromDate, self.toDate)
      size = orderHistoryVector\size()
      for index = 0, size - 1
        orderHistory = orderHistoryVector\get(index)
        node\appendChild(orderHistory\toXmlNode(document))
    if (not rawequal(self.cancelled, nil)) and rawequal(((self.cancelled < self.ON and (-1)) or (self.cancelled > self.ON and 1) or 0), 0)
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\putF('Adding Cancelled Orders', self, 'view')
      orderHistoryVector = OrderHistoryEntityFactory.getInstance()\getOrders(OrderHistoryData.CANCELLED, self.fromDate, self.toDate)
      size = orderHistoryVector\size()
      for index = 0, size - 1
        orderHistory = orderHistoryVector\get(index)
        node\appendChild(orderHistory\toXmlNode(document))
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
  java_overload(DateRangeOrderHistoryView, 'toXmlNode', 1, jm_fn_5)
DateRangeOrderHistoryView.isValid = =>
  jm_fn_6 = ->
    isValid = true
    if rawequal(self.dateType, nil) or ((not rawequal(((self.dateType < OrderHistoryData.TYPELONG and (-1)) or (self.dateType > OrderHistoryData.TYPELONG and 1) or 0), 0)) and (not rawequal(((self.dateType < OrderHistoryData.TYPECAESAR and (-1)) or (self.dateType > OrderHistoryData.TYPECAESAR and 1) or 0), 0)))
      isValid = false
    if not rawequal(self.dateType, nil)
      if rawequal(((self.dateType < OrderHistoryData.TYPELONG and (-1)) or (self.dateType > OrderHistoryData.TYPELONG and 1) or 0), 0)
        calendar = Calendar.getInstance()
        currentTime = calendar\getTimeInMillis()
        rangeDate = StringUtil.getInstance().EMPTY_STRING
        if rawequal(((self.command < self.VIEWORDERSINLASTHOUR and (-1)) or (self.command > self.VIEWORDERSINLASTHOUR and 1) or 0), 0)
          oneHour = 60 * 60 * 1000
          rangeDate = tostring(oneHour)
        elseif rawequal(((self.command < self.VIEWORDERSINLASTDAY and (-1)) or (self.command > self.VIEWORDERSINLASTDAY and 1) or 0), 0)
          oneDay = 24 * 60 * 60 * 1000
          rangeDate = tostring(oneDay)
        elseif rawequal(((self.command < self.VIEWORDERSINLASTWEEK and (-1)) or (self.command > self.VIEWORDERSINLASTWEEK and 1) or 0), 0)
          oneWeek = 7 * 24 * 60 * 60 * 1000
          rangeDate = tostring(oneWeek)
        elseif rawequal(((self.command < self.VIEWORDERSINLAST30DAYS and (-1)) or (self.command > self.VIEWORDERSINLAST30DAYS and 1) or 0), 0)
          thirtyDays = 30 * 24 * 60 * 60 * 1000
          rangeDate = tostring(thirtyDays)
        elseif rawequal(((self.command < self.VIEWALLORDERS and (-1)) or (self.command > self.VIEWALLORDERS and 1) or 0), 0)
          rangeDate = tostring(currentTime)
        rangeDateLong = require('allbinary_java').number_value(rangeDate, 'longValue')
        self.fromDate = tostring(currentTime - rangeDateLong)
        time = tostring(tostring(currentTime))
        self.toDate = time
      elseif rawequal(((self.dateType < OrderHistoryData.TYPECAESAR and (-1)) or (self.dateType > OrderHistoryData.TYPECAESAR and 1) or 0), 0)
        calendar = Calendar.getInstance()
        TimeUtil.getInstance()\setCalendar(calendar, self.fromYear, self.fromMonth, self.fromDay, self.fromHour)
        self.fromDate = tostring(calendar\getTimeInMillis())
        TimeUtil.getInstance()\setCalendar(calendar, self.toYear, self.toMonth, self.toDay, self.toHour)
        self.toDate = tostring(calendar\getTimeInMillis())
      if StringValidationUtil.getInstance()\isEmpty(self.toDate) or (#self.toDate) > self.MAXLEN
        isValid = false
      if StringValidationUtil.getInstance()\isEmpty(self.fromDate) or (#self.fromDate) > self.MAXLEN
        isValid = false
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Attempt to View orders in (fromDate=')
      stringBuffer\append(self.fromDate)
      stringBuffer\append(',toDate=')
      stringBuffer\append(self.toDate)
      stringBuffer\append(')')
      self.logUtil\putF(tostring(stringBuffer), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', isValid
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      self.logUtil\put('Exception in validation', self, self.commonStrings.IS_VALID, e)
    return false
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DateRangeOrderHistoryView, 'isValid', 0)
DateRangeOrderHistoryView.toValidationInfoDoc = =>
  return nil
java_overload(DateRangeOrderHistoryView, 'toValidationInfoDoc', 0)
DateRangeOrderHistoryView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(DateRangeOrderHistoryView, 'toValidationInfoNode', 1, jm_fn_7)
DateRangeOrderHistoryView.validationInfo = =>
  jm_fn_8 = ->
    result = StringMaker.new()
    if rawequal(self.dateType, nil) or ((not rawequal(((self.dateType < OrderHistoryData.TYPELONG and (-1)) or (self.dateType > OrderHistoryData.TYPELONG and 1) or 0), 0)) and (not rawequal(((self.dateType < OrderHistoryData.TYPECAESAR and (-1)) or (self.dateType > OrderHistoryData.TYPECAESAR and 1) or 0), 0)))
      result\append('DATETYPE not recognized')
    if StringValidationUtil.getInstance()\isEmpty(self.toDate) or (#self.toDate) > self.MAXLEN
      result\append('Invalid To Date')
    if StringValidationUtil.getInstance()\isEmpty(self.fromDate) or (#self.fromDate) > self.MAXLEN
      result\append('Invalid From Date')
    do
      return '__jreturn', tostring(result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
      self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
    return 'Error Getting Validation Info'
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DateRangeOrderHistoryView, 'validationInfo', 0)
DateRangeOrderHistoryView.getTransformInfoInterface = =>
  return java_super(HttpStoreComponentView, 'getTransformInfoInterface', 0)(self)
java_overload(DateRangeOrderHistoryView, 'getTransformInfoInterface', 0)
return DateRangeOrderHistoryView

