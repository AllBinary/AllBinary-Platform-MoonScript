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
java_super_found = setmetatable({}, {__mode: 'k'})
local java_super
java_super = (class_jm, name, count) ->
  byName = java_super_found[class_jm]
  byCount = byName and byName[name]
  found = byCount and byCount[count]
  if found != nil
    return found
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method == nil
      method = rawget(current, name)
      if method != nil and method == rawget(current, name .. '__jdispatcher')
        method = nil
    if method != nil
      found = method
      break
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  if found == nil
    return class_jm[name]
  if byName == nil
    byName = {}
    java_super_found[class_jm] = byName
  if byCount == nil
    byCount = {}
    byName[name] = byCount
  byCount[count] = found
  return found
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
java_overload(DateRangeOrderHistoryView, 'getFormData', 0, nil, '')
DateRangeOrderHistoryView.addDomNodeInterfaces = =>
  self\addDomNodeInterface(self)
  return
java_overload(DateRangeOrderHistoryView, 'addDomNodeInterfaces', 0, nil, '')
DateRangeOrderHistoryView.view = =>
  jm_fn_3 = ->
    self\addDomNodeInterfaces()
    do
      return '__jreturn', java_super(HttpStoreComponentView, 'view', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)
        self.logUtil\put(self.commonStrings.EXCEPTION, self, 'view()', e)
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DateRangeOrderHistoryView, 'view', 0, nil, '')
DateRangeOrderHistoryView.toXmlNode = (document) =>
  jm_fn_4 = ->
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
      stringBuffer = StringMaker.new()
      stringBuffer\append('Attempt to View orders in (fromDate=')
      stringBuffer\append(self.fromDate)
      stringBuffer\append(',toDate=')
      stringBuffer\append(self.toDate)
      stringBuffer\append(') and status')
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'view')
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'toXmlNode', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(DateRangeOrderHistoryView, 'toXmlNode', 1, jm_fn_5, 'ClassOrInterfaceType:Document')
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
          rangeDate = require('allbinary_java').to_string(oneHour)
        elseif rawequal(((self.command < self.VIEWORDERSINLASTDAY and (-1)) or (self.command > self.VIEWORDERSINLASTDAY and 1) or 0), 0)
          oneDay = 24 * 60 * 60 * 1000
          rangeDate = require('allbinary_java').to_string(oneDay)
        elseif rawequal(((self.command < self.VIEWORDERSINLASTWEEK and (-1)) or (self.command > self.VIEWORDERSINLASTWEEK and 1) or 0), 0)
          oneWeek = 7 * 24 * 60 * 60 * 1000
          rangeDate = require('allbinary_java').to_string(oneWeek)
        elseif rawequal(((self.command < self.VIEWORDERSINLAST30DAYS and (-1)) or (self.command > self.VIEWORDERSINLAST30DAYS and 1) or 0), 0)
          thirtyDays = 30 * 24 * 60 * 60 * 1000
          rangeDate = require('allbinary_java').to_string(thirtyDays)
        elseif rawequal(((self.command < self.VIEWALLORDERS and (-1)) or (self.command > self.VIEWALLORDERS and 1) or 0), 0)
          rangeDate = require('allbinary_java').to_string(currentTime)
        rangeDateLong = require('allbinary_java').number_value(rangeDate, 'longValue')
        self.fromDate = require('allbinary_java').to_string(currentTime - rangeDateLong)
        time = tostring(require('allbinary_java').to_string(currentTime))
        self.toDate = time
      elseif rawequal(((self.dateType < OrderHistoryData.TYPECAESAR and (-1)) or (self.dateType > OrderHistoryData.TYPECAESAR and 1) or 0), 0)
        calendar = Calendar.getInstance()
        TimeUtil.getInstance()\setCalendar(calendar, self.fromYear, self.fromMonth, self.fromDay, self.fromHour)
        self.fromDate = require('allbinary_java').to_string(calendar\getTimeInMillis())
        TimeUtil.getInstance()\setCalendar(calendar, self.toYear, self.toMonth, self.toDay, self.toHour)
        self.toDate = require('allbinary_java').to_string(calendar\getTimeInMillis())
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
      self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, self.commonStrings.IS_VALID)
    do
      return '__jreturn', isValid
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEW)
        self.logUtil\put('Exception in validation', self, self.commonStrings.IS_VALID, e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DateRangeOrderHistoryView, 'isValid', 0, nil, '')
DateRangeOrderHistoryView.toValidationInfoDoc = =>
  return nil
java_overload(DateRangeOrderHistoryView, 'toValidationInfoDoc', 0, nil, '')
DateRangeOrderHistoryView.toValidationInfoNode = (document) =>
  return nil
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(DateRangeOrderHistoryView, 'toValidationInfoNode', 1, jm_fn_7, 'ClassOrInterfaceType:Document')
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
      return '__jreturn', require('allbinary_java').to_string(result)
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().VIEWERROR)
        self.logUtil\put('Failed to generate validation error info', self, 'validationInfo()', e)
      return 'Error Getting Validation Info'
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DateRangeOrderHistoryView, 'validationInfo', 0, nil, '')
DateRangeOrderHistoryView.getTransformInfoInterface = =>
  return java_super(HttpStoreComponentView, 'getTransformInfoInterface', 0)(self)
java_overload(DateRangeOrderHistoryView, 'getTransformInfoInterface', 0, nil, '')
return DateRangeOrderHistoryView

