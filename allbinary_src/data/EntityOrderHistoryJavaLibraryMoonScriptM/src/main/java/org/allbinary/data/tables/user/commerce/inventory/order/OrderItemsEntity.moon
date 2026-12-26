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
OrderItemsEntity = {}
package.loaded['org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity'] = OrderItemsEntity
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
ListIterator = java_lazy('java.util.ListIterator')
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontData = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontData')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
HistoryDbInitInfo = java_lazy('org.allbinary.business.init.db.HistoryDbInitInfo')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
UserData = java_lazy('org.allbinary.business.user.UserData')
ShippingAddressData = java_lazy('org.allbinary.business.user.address.ShippingAddressData')
BasketInterface = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
BasketReview = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketReview')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
Item = java_lazy('org.allbinary.business.user.commerce.inventory.item.Item')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
OrderData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderData')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
OrderInterface = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderInterface')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
OrderItemIdGenerator = java_lazy('org.allbinary.data.generator.OrderItemIdGenerator')
TableDataFactory = java_lazy('org.allbinary.data.tables.TableDataFactory')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
AbSqlBean = require('org.allbinary.logic.communication.sql.AbSqlBean')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
OrderItemsEntityInterface = require('org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntityInterface')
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
OrderItemsEntity.__index = OrderItemsEntity
OrderItemsEntity.className = 'OrderItemsEntity'
OrderItemsEntity.javaClassName = 'org.allbinary.data.tables.user.commerce.inventory.order.OrderItemsEntity'
setmetatable(OrderItemsEntity, {__index: AbSqlBean})
OrderItemsEntity.java_implements = ' OrderItemsEntityInterface '
OrderItemsEntity.java_interfaces = ->
  return {OrderItemsEntityInterface}
OrderItemsEntity._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  self.tableName = 'orderitems'
  return
OrderItemsEntity._jinit = (self) ->
  java_super_init(AbSqlBean, self, HistoryDbInitInfo.new())
  OrderItemsEntity._init_fields(self)
  self\setTableName(self.tableName)
  return self
OrderItemsEntity.new = (...) ->
  self = setmetatable({}, OrderItemsEntity)
  OrderItemsEntity._jinit(self, ...)
  return self
OrderItemsEntity.insert_j2 = (userName, order) =>
  vector = BasicArrayListD.new()
  jm_fn_3 = ->
    basket = order\getBasket()
    items = basket\getIds()
    ZERO_STRING = TableDataFactory.getInstance().ZERO_STRING
    EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
    inventoryEntity = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
    itemsArray = items\toArray()
    itemsSize = (itemsArray.n or (#itemsArray))
    for i = 0, itemsSize - 1
      item = itemsArray[i + 1]
      itemInterface = inventoryEntity\getItem(item)
      vector = BasicArrayListD.new()
      vector\add(OrderItemIdGenerator.new()\getNext())
      vector\add(order\getId())
      vector\add(TableDataFactory.getInstance().INTEGER_MAX_VALUE_STRING)
      vector\add(userName)
      vector\add(order\getStoreName())
      vector\add(itemInterface\getId())
      vector\add(require('allbinary_java').to_string(basket\getNumberOf(item)))
      vector\add(itemInterface\getNewOrUsed())
      vector\add(itemInterface\getSummary())
      vector\add(itemInterface\getDistributor())
      vector\add(itemInterface\getIdUsedByDistributor())
      vector\add(itemInterface\getProducedBy())
      vector\add(itemInterface\getProductionDate())
      vector\add(itemInterface\getStartProductionDate())
      vector\add(itemInterface\getDescription())
      vector\add(itemInterface\getKeywords())
      vector\add(itemInterface\getCategory())
      vector\add(itemInterface\getType())
      vector\add(itemInterface\getSmallImage())
      vector\add(itemInterface\getMediumImage())
      vector\add(itemInterface\getLargeImage())
      vector\add(itemInterface\getWeight())
      vector\add(require('allbinary_java').to_string(itemInterface\getPrice()))
      vector\add(itemInterface\getComment())
      vector\add(itemInterface\getCustoms())
      vector\add(itemInterface\getDownloads())
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(EMPTY_STRING)
      vector\add(ZERO_STRING)
      vector\add(ZERO_STRING)
      vector\add(ZERO_STRING)
      vector\add(ZERO_STRING)
      self\insert(vector)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
      self.logUtil\putF('Command Success Added: ' .. require('allbinary_java').to_string(items\size()), self, self.INSERT)
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put('Command Failed: ' .. require('allbinary_java').to_string(require('allbinary_java').to_string(vector)), self, self.INSERT, e)
  if not try_ok
    error(try_error, 0)
  return
OrderItemsEntity.setStatus = (orderId, groupId, status) =>
  jm_fn_4 = ->
    whereHashMap = StdUtil.getInstance()\createHashMap()
    updateHashMap = StdUtil.getInstance()\createHashMap()
    whereHashMap\put(OrderData.ID, orderId)
    whereHashMap\put(ShippingMethodData.GROUP, groupId)
    updateHashMap\put(OrderHistoryData.STATUS, status)
    java_super(AbSqlBean, 'updateWhere', 2)(self, whereHashMap, updateHashMap)
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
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
  jm_fn_5 = (java_a1, java_a2, java_a3) ->
    return true and (java_a1 == nil or type(java_a1) == 'string') and (java_a2 == nil or type(java_a2) == 'string') and (java_a3 == nil or type(java_a3) == 'string')
  java_overload(OrderItemsEntity, 'setStatus', 3, jm_fn_5, 'ClassOrInterfaceType:String,ClassOrInterfaceType:String,ClassOrInterfaceType:String')
OrderItemsEntity.isEverythingShipped = (orderId) =>
  jm_fn_6 = ->
    itemStatusVector = java_super(AbSqlBean, 'getColumnWhere', 3)(self, OrderHistoryData.STATUS, OrderData.ID, orderId)
    size = itemStatusVector\size()
    for index = 0, size - 1
      status = itemStatusVector\get(index)
      if not rawequal(((status < OrderHistoryData.SHIPPED and (-1)) or (status > OrderHistoryData.SHIPPED and 1) or 0), 0)
        do
          return '__jreturn', false
    do
      return '__jreturn', true
    return
  try_ok, try_error, try_value = pcall(jm_fn_6)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'isEverythingShipped', e)
      return false
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderItemsEntity, 'isEverythingShipped', 1, jm_fn_7, 'ClassOrInterfaceType:String')
OrderItemsEntity.getBasketReview = (orderId) =>
  jm_fn_8 = ->
    basketReview = BasketReview.new()
    keyValues = StdUtil.getInstance()\createHashMap()
    keyValues\put(OrderData.ID, orderId)
    items = java_super(AbSqlBean, 'getRows', 1)(self, keyValues)
    entryData = EntryData.getInstance()
    if (not rawequal(items, nil)) and items\size() > 0
      EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING
      itemsArray = items\toArray()
      itemsSize = (itemsArray.n or (#itemsArray))
      for i = 0, itemsSize - 1
        itemHashMap = itemsArray[i + 1]
        itemHashMap\put(self.basicItemData.INBASKETS, EMPTY_STRING)
        itemHashMap\put(entryData.ENABLE, EMPTY_STRING)
        itemHashMap\put(entryData.TIMECREATED, EMPTY_STRING)
        itemHashMap\put(entryData.LASTMODIFIED, EMPTY_STRING)
        itemHashMap\put(self.basicItemData.GROUPS, EMPTY_STRING)
        itemHashMap\put(self.basicItemData.OPTIONS, EMPTY_STRING)
        itemHashMap\put(self.basicItemData.PERMISSIONS, EMPTY_STRING)
        itemHashMap\put(self.basicItemData.SPECIALS, EMPTY_STRING)
        item = Item.new(itemHashMap)
        basketReview\addItem(item)
      do
        return '__jreturn', basketReview
    else
      do
        return '__jreturn', nil
    return
  try_ok, try_error, try_value = pcall(jm_fn_8)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'getBasketReview', e)
      return nil
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(OrderItemsEntity, 'getBasketReview', 1, jm_fn_9, 'ClassOrInterfaceType:String')
OrderItemsEntity.createTableStatement = =>
  entryData = EntryData.getInstance()
  stringBuffer = StringMaker.new()
  stringBuffer\append('CREATE TABLE ')
  stringBuffer\append(self.tableName)
  stringBuffer\append(' (')
  stringBuffer\append(entryData.ID)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(OrderData.ID)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(ShippingMethodData.GROUP)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(UserData.USERNAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(StoreFrontData.getInstance().NAME)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.ID)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.NUMBER)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.NEWORUSED)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.SUMMARY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.DISTRIBUTOR)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.IDUSEDBYDISTRIBUTOR)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.PRODUCEDBY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.PRODUCTIONDATE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.STARTPRODUCTIONDATE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.DESCRIPTION)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(self.basicItemData.KEYWORDS)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.CATEGORY)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.TYPE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.SMALLIMAGE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.MEDIUMIMAGE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.LARGEIMAGE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.WEIGHT)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(self.basicItemData.PRICE)
  stringBuffer\append(' VARCHAR(20) NOT NULL,')
  stringBuffer\append(self.basicItemData.COMMENT)
  stringBuffer\append(self.sqlTypeStrings.BLOB_NOT_NULL)
  stringBuffer\append(self.basicItemData.CUSTOMS)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(self.basicItemData.DOWNLOADS)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(ShippingMethodData.COST)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.TAX)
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
  stringBuffer\append(entryData.SPECIAL)
  stringBuffer\append(' VARCHAR(255) ,')
  stringBuffer\append(OrderHistoryData.STATUS)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.CANCELINFO)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.CANCELTYPE)
  stringBuffer\append(self.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL)
  stringBuffer\append(OrderHistoryData.SHIPPEDDATE)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append(OrderHistoryData.ORDERDATE)
  stringBuffer\append(self.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL)
  stringBuffer\append(OrderHistoryData.TRANSDATE)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append(OrderHistoryData.CANCELDATE)
  stringBuffer\append(' BIGINT(19) UNSIGNED ,')
  stringBuffer\append('PRIMARY KEY(')
  stringBuffer\append(entryData.ID)
  stringBuffer\append(') )')
  return require('allbinary_java').to_string(stringBuffer)
java_overload(OrderItemsEntity, 'createTableStatement', 0, nil, '')
OrderItemsEntity.createTable = =>
  return java_super(AbSqlBean, 'createTable', 1)(self, self\createTableStatement())
java_overload(OrderItemsEntity, 'createTable', 0, nil, '')
OrderItemsEntity.dropTable = =>
  return java_super(AbSqlBean, 'dropTable', 0)(self)
java_overload(OrderItemsEntity, 'dropTable', 0, nil, '')
OrderItemsEntity.insert_j1 = (values) =>
  java_super(AbSqlBean, 'insert', 1)(self, values)
  return
OrderItemsEntity.insert = (...) =>
  count = select('#', ...)
  if count == 2
    return self\insert_j2(...)
  if count == 1
    return self\insert_j1(...)
  parent = getmetatable(OrderItemsEntity).__index
  if parent.insert
    return parent.insert(self, ...)
  error('No method insert takes ' .. count .. ' arguments')
  return
OrderItemsEntity.insert__jdispatcher = OrderItemsEntity.insert
return OrderItemsEntity

