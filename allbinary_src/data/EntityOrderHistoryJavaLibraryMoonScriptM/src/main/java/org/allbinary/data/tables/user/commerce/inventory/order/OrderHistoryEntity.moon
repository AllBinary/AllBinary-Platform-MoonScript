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
-- package org.allbinary.data.tables.user.commerce.inventory.order
OrderHistoryEntity = {}
package.loaded['org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity'] = OrderHistoryEntity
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
HashMap = java_lazy('java.util.HashMap')
Random = java_lazy('java.util.Random')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
StoreFrontFactory = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontFactory')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
HistoryDbInitInfo = java_lazy('org.allbinary.business.init.db.HistoryDbInitInfo')
UserData = java_lazy('org.allbinary.business.user.UserData')
BillingAddressData = java_lazy('org.allbinary.business.user.address.BillingAddressData')
ShippingAddressData = java_lazy('org.allbinary.business.user.address.ShippingAddressData')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
Basket = java_lazy('org.allbinary.business.user.commerce.inventory.basket.Basket')
BasketInterface = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
Order = java_lazy('org.allbinary.business.user.commerce.inventory.order.Order')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistory = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistory')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
PaymentData = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentData')
PaymentInterface = java_lazy('org.allbinary.business.user.commerce.money.payment.PaymentInterface')
TaxFactory = java_lazy('org.allbinary.business.user.commerce.money.tax.TaxFactory')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
ShippingMethods = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethods')
ShippingInterface = java_lazy('org.allbinary.business.user.commerce.shipping.modules.ShippingInterface')
OrderHistoryIdGenerator = java_lazy('org.allbinary.data.generator.OrderHistoryIdGenerator')
TableDataFactory = java_lazy('org.allbinary.data.tables.TableDataFactory')
BillingAddressesEntity = java_lazy('org.allbinary.data.tables.user.address.billing.BillingAddressesEntity')
ShippingAddressesEntity = java_lazy('org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity')
PaymentEntity = java_lazy('org.allbinary.data.tables.user.commerce.money.payment.PaymentEntity')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
SuperCrypt = java_lazy('org.allbinary.logic.control.crypt.SuperCrypt')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
OrderHistoryEntityInterface = require('org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface')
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
OrderHistoryEntity.__index = OrderHistoryEntity
OrderHistoryEntity.className = 'OrderHistoryEntity'
OrderHistoryEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity'
setmetatable(OrderHistoryEntity, {__index: AbSqlBean})
OrderHistoryEntity.java_implements = ' OrderHistoryEntityInterface '
OrderHistoryEntity.java_interfaces = ->
  return {OrderHistoryEntityInterface}
OrderHistoryEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tableName = 'orderhistory'
  return
OrderHistoryEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, HistoryDbInitInfo.new())
  OrderHistoryEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
OrderHistoryEntity.new = (...) ->
  self = setmetatable({}, OrderHistoryEntity)
  OrderHistoryEntity._jinit(self, ...)
  return self
OrderHistoryEntity.insert_j2 = (userName, order) =>
  vector = BasicArrayListD.new()
  jm_fn_3 = ->
    paymentInterface = PaymentEntity.new()\getDefault(userName)
    billingAddress = BillingAddressesEntity.new(userName)\getDefault()
    shippingAddress = ShippingAddressesEntity.new(userName)\getDefault()
    abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
    storeFrontInterface = StoreFrontFactory.getInstance(order\getStoreName())
    shippingInterface = ShippingMethods.new(abeClientInformation, storeFrontInterface)\getShippingInterface(order\getShippingMethod())
    shippingCost = shippingInterface\getCost(order)
    basketInterface = order\getBasket()
    subTotal = basketInterface\getSubTotal()
    taxRate = TaxFactory.getInstance()\getInstance(abeClientInformation, storeFrontInterface)\getTaxRate(shippingAddress, storeFrontInterface)
    tax = Money.new()
    total = Money.new()
    total\add(require('allbinary_java').to_string(shippingCost))
    total\add(require('allbinary_java').to_string(subTotal))
    tax\add(require('allbinary_java').to_string(total))
    tax\multiply(taxRate)
    total\add(require('allbinary_java').to_string(tax))
    empty = StringUtil.getInstance().EMPTY_STRING
    vector\add(OrderHistoryIdGenerator.new()\getNext())
    ZERO = TableDataFactory.getInstance().ZERO_STRING
    vector\add(order\getId())
    vector\add(userName)
    vector\add(order\getStoreName())
    calendar = Calendar.getInstance()
    time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
    vector\add(ZERO)
    vector\add(time)
    vector\add(ZERO)
    vector\add(ZERO)
    vector\add(OrderHistoryData.PREPROCESSING)
    vector\add(order\getPaymentMethod())
    if not rawequal(paymentInterface, nil)
      vector\add(paymentInterface\getName())
      vector\add(paymentInterface\getType())
      vector\add(paymentInterface\getExpiration())
      random = Random.new()\nextInt(SuperCrypt.KEYMAX)
      vector\add(SuperCrypt.new(random)\encrypt(paymentInterface\getNumber()))
      vector\add(require('allbinary_java').to_string(random))
    else
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(ZERO)
    if not rawequal(billingAddress, nil)
      vector\add(billingAddress\getName())
      vector\add(billingAddress\getStreet())
      vector\add(billingAddress\getCity())
      vector\add(billingAddress\getState())
      vector\add(billingAddress\getCode())
      vector\add(billingAddress\getCountry())
    else
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
    if not rawequal(shippingAddress, nil)
      vector\add(shippingAddress\getName())
      vector\add(shippingAddress\getStreet())
      vector\add(shippingAddress\getCity())
      vector\add(shippingAddress\getState())
      vector\add(shippingAddress\getCode())
      vector\add(shippingAddress\getCountry())
    else
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
      vector\add(empty)
    vector\add(order\getShippingMethod())
    vector\add(require('allbinary_java').to_string(subTotal))
    vector\add(require('allbinary_java').to_string(shippingCost))
    vector\add(require('allbinary_java').to_string(tax))
    vector\add(require('allbinary_java').to_string(total))
    vector\add(order\getSpecial())
    vector\add(order\getUserComments())
    vector\add(order\getUserCancelComments())
    vector\add(order\getStoreComments())
    vector\add(order\getStoreCancelComments())
    self\insert(vector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put('Command Failed: ' .. require('allbinary_java').to_string(vector), self, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
OrderHistoryEntity.insert_j1 = (values) =>
  jm_fn_4 = ->
    java_super(AbSqlBean, 'insert', 1)(self, values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF(self.commonStrings.SUCCESS, self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
OrderHistoryEntity.insert = (...) =>
  count = select('#', ...)
  if count == 2
    return self\insert_j2(...)
  if count == 1
    return self\insert_j1(...)
  parent = getmetatable(OrderHistoryEntity).__index
  if parent.insert
    return parent.insert(self, ...)
  error('No method insert takes ' .. count .. ' arguments')
  return
OrderHistoryEntity.insert__jdispatcher = OrderHistoryEntity.insert
OrderHistoryEntity.setStatus = (orderId, status) =>
  jm_fn_5 = ->
    calendar = Calendar.getInstance()
    time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
    updateHashMap = StdUtil.getInstance()\createHashMap()
    updateHashMap\put(OrderHistoryData.STATUS, status)
    if rawequal(((status < OrderHistoryData.CANCELLED and (-1)) or (status > OrderHistoryData.CANCELLED and 1) or 0), 0)
      updateHashMap\put(OrderHistoryData.CANCELDATE, time)
    elseif rawequal(((status < OrderHistoryData.SHIPPED and (-1)) or (status > OrderHistoryData.SHIPPED and 1) or 0), 0)
      updateHashMap\put(OrderHistoryData.SHIPPEDDATE, time)
    java_super(AbSqlBean, 'updateWhere', 3)(self, OrderData.ID, orderId, updateHashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'setStatus', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_6 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(OrderHistoryEntity, 'setStatus', 2, jm_fn_6, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String')
OrderHistoryEntity.setPaymentMethod = (orderId, paymentMethod) =>
  jm_fn_7 = ->
    calendar = Calendar.getInstance()
    time = tostring(require('allbinary_java').to_string(calendar\getTimeInMillis()))
    updateHashMap = StdUtil.getInstance()\createHashMap()
    updateHashMap\put(PaymentData.METHOD, paymentMethod)
    updateHashMap\put(OrderHistoryData.TRANSDATE, time)
    java_super(AbSqlBean, 'updateWhere', 3)(self, OrderData.ID, orderId, updateHashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_7)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'setPaymentMethod', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_8 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string')
  java_overload(OrderHistoryEntity, 'setPaymentMethod', 2, jm_fn_8, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String')
OrderHistoryEntity.getStoreOrders = (storeFrontInterface) =>
  orderReviewVector = BasicArrayListD.new()
  whereHashMap = StdUtil.getInstance()\createHashMap()
  whereHashMap\put(StoreFrontData.getInstance().NAME, storeFrontInterface\getName())
  orderHashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, whereHashMap)
  size = orderHashMapVector\size()
  for i = 0, size - 1
    orderReviewHashMap = orderHashMapVector\get(i)
    orderReview = OrderHistory.new(Basket.new(), orderReviewHashMap)
    orderReviewVector\add(orderReview)
  return orderReviewVector
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StoreFrontInterface'))
  java_overload(OrderHistoryEntity, 'getStoreOrders', 1, jm_fn_9, 'ClassOrInterfaceType:StoreFrontInterface')
OrderHistoryEntity.getOrders_j1 = (userName) =>
  orderReviewVector = BasicArrayListD.new()
  whereHashMap = StdUtil.getInstance()\createHashMap()
  whereHashMap\put(UserData.USERNAME, userName)
  orderHashMapVector = java_super(AbSqlBean, 'getRows', 1)(self, whereHashMap)
  size = orderHashMapVector\size()
  for index = 0, size - 1
    orderReviewHashMap = orderHashMapVector\get(index)
    orderReview = OrderHistory.new(Basket.new(), orderReviewHashMap)
    orderReviewVector\add(orderReview)
  return orderReviewVector
OrderHistoryEntity.getOrders_j3 = (status, fromDate, toDate) =>
  orderReviewVector = BasicArrayListD.new()
  whereHashMap = StdUtil.getInstance()\createHashMap()
  whereHashMap\put(OrderHistoryData.STATUS, status)
  orderHashMapVector = java_super(AbSqlBean, 'getRowsWhereBetween', 4)(self, whereHashMap, OrderHistoryData.ORDERDATE, fromDate, toDate)
  size = orderHashMapVector\size()
  for index = 0, size - 1
    orderReviewHashMap = orderHashMapVector\get(index)
    orderReview = OrderHistory.new(Basket.new(), orderReviewHashMap)
    orderReviewVector\add(orderReview)
  return orderReviewVector
OrderHistoryEntity.getOrders_j2 = (fromDate, toDate) =>
  orderReviewVector = BasicArrayListD.new()
  orderHashMapVector = java_super(AbSqlBean, 'getRowsWhereBetween', 3)(self, OrderHistoryData.ORDERDATE, fromDate, toDate)
  size = orderHashMapVector\size()
  for index = 0, size - 1
    orderReviewHashMap = orderHashMapVector\get(index)
    orderReview = OrderHistory.new(Basket.new(), orderReviewHashMap)
    orderReviewVector\add(orderReview)
  return orderReviewVector
OrderHistoryEntity.getOrders = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getOrders_j1(...)
  if count == 3
    return self\getOrders_j3(...)
  if count == 2
    return self\getOrders_j2(...)
  parent = getmetatable(OrderHistoryEntity).__index
  if parent.getOrders
    return parent.getOrders(self, ...)
  error('No method getOrders takes ' .. count .. ' arguments')
  return
OrderHistoryEntity.getOrders__jdispatcher = OrderHistoryEntity.getOrders
OrderHistoryEntity.getOrder = (id) =>
  whereHashMap = StdUtil.getInstance()\createHashMap()
  whereHashMap\put(OrderData.ID, id)
  orderReviewHashMap = java_super(AbSqlBean, 'getRow', 1)(self, whereHashMap)
  if not rawequal(orderReviewHashMap, nil)
    orderHistory = OrderHistory.new(Basket.new(), orderReviewHashMap)
    return orderHistory
  else
    return nil
  return
do
  jm_fn_10 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderHistoryEntity, 'getOrder', 1, jm_fn_10, 'ClassOrInterfaceType:String')
OrderHistoryEntity.createTableStatement = =>
  entryData = EntryData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append('CREATE TABLE ')
  stringBuffer\append(self.tableName)
  stringBuffer\append(' (')
  stringBuffer\append(entryData.ID)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(OrderData.ID)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(UserData.USERNAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(StoreFrontData.getInstance().NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.SHIPPEDDATE)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append(OrderHistoryData.ORDERDATE)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(OrderHistoryData.TRANSDATE)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append(OrderHistoryData.CANCELDATE)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append(OrderHistoryData.STATUS)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(PaymentData.METHOD)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(PaymentData.NAME)
  stringBuffer\append(' VARCHAR(255) ,')
  stringBuffer\append(PaymentData.TYPE)
  stringBuffer\append(' VARCHAR(255) ,')
  stringBuffer\append(PaymentData.EXPIRATION)
  stringBuffer\append(' VARCHAR(255) ,')
  stringBuffer\append(PaymentData.NUMBER)
  stringBuffer\append(' VARCHAR(255) ,')
  stringBuffer\append(entryData.ENCRYPTION)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append(BillingAddressData.NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(BillingAddressData.STREET)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(BillingAddressData.CITY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(BillingAddressData.STATE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(BillingAddressData.CODE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(BillingAddressData.COUNTRY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingAddressData.NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingAddressData.STREET)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingAddressData.CITY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingAddressData.STATE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingAddressData.CODE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingAddressData.COUNTRY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(ShippingMethodData.NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.SUBTOTAL)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.SHIPPINGCOST)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.TAX)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.TOTAL)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(entryData.SPECIAL)
  stringBuffer\append(' VARCHAR(255) ,')
  stringBuffer\append(OrderData.CUSTOMERCOMMENT)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(OrderData.CUSTOMERCANCELCOMMENT)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(OrderData.STORECOMMENT)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(OrderData.STORECANCELCOMMENT)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append('PRIMARY KEY(')
  stringBuffer\append(entryData.ID)
  stringBuffer\append(') )')
  return require('allbinary_java').to_string(stringBuffer)
java_overload(OrderHistoryEntity, 'createTableStatement', 0, nil, '')
OrderHistoryEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(OrderHistoryEntity, 'createTable', 0, nil, '')
OrderHistoryEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(OrderHistoryEntity, 'dropTable', 0, nil, '')
OrderHistoryEntity.update = (whereHashMap, orderHashMap) =>
  jm_fn_11 = ->
    self\updateWhere(whereHashMap, orderHashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_11)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      error(e, 0)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_12 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap')) and (java_a2 == nil or java_is(java_a2, 'HashMap'))
  java_overload(OrderHistoryEntity, 'update', 2, jm_fn_12, 'ClassOrInterfaceType:HashMap,ClassOrInterfaceType:HashMap')
return OrderHistoryEntity

