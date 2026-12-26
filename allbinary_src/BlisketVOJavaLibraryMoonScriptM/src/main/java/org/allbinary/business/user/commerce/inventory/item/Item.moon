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
-- package org.allbinary.business.user.commerce.inventory.item
Item = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.Item'] = Item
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
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
ShippingAddressData = java_lazy('org.allbinary.business.user.address.ShippingAddressData')
StreetAddress = java_lazy('org.allbinary.business.user.address.StreetAddress')
StreetAddressData = java_lazy('org.allbinary.business.user.address.StreetAddressData')
OrderHistoryData = java_lazy('org.allbinary.business.user.commerce.inventory.order.OrderHistoryData')
MoneyException = java_lazy('org.allbinary.business.user.commerce.money.MoneyException')
ShippingMethodData = java_lazy('org.allbinary.business.user.commerce.shipping.ShippingMethodData')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
BasicItem = require('org.allbinary.business.user.commerce.inventory.item.BasicItem')
OrderItemInterface = require('org.allbinary.business.user.commerce.inventory.item.OrderItemInterface')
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
Item.__index = Item
Item.className = 'Item'
Item.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.Item'
setmetatable(Item, {__index: BasicItem})
Item.java_implements = ' OrderItemInterface '
Item.java_interfaces = ->
  return {OrderItemInterface}
Item._init_fields = =>
  if self.group_pItem == nil
    self.group_pItem = nil
  if self.tax_pItem == nil
    self.tax_pItem = nil
  if self.shippingType_pItem == nil
    self.shippingType_pItem = nil
  if self.shippingCost_pItem == nil
    self.shippingCost_pItem = nil
  if self.shippedDate_pItem == nil
    self.shippedDate_pItem = nil
  if self.shippingAddress_pItem == nil
    self.shippingAddress_pItem = nil
  if self.special_pItem == nil
    self.special_pItem = nil
  return
Item._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return Item._new1(self, ...)
  elseif count == 0
    return Item._new0(self, ...)
  error('No constructor of Item takes ' .. count .. ' arguments')
  return
Item.new = (...) ->
  self = setmetatable({}, Item)
  Item._jinit(self, ...)
  return self
Item._new1 = (self, itemHashMap) ->
  java_super_init(BasicItem, self, itemHashMap)
  Item._init_fields(self)
  self\setData(itemHashMap)
  return self
Item._new0 = (self) ->
  java_super_init(BasicItem, self)
  Item._init_fields(self)
  EMPTY = StringUtil.getInstance().EMPTY_STRING
  self.group_pItem = EMPTY
  self.tax_pItem = EMPTY
  self.shippingType_pItem = EMPTY
  self.shippingCost_pItem = EMPTY
  self.shippingAddress_pItem = StreetAddress.new()
  return self
Item.setData = (itemHashMap) =>
  self.group_pItem = itemHashMap\get(ShippingMethodData.GROUP)
  self.tax_pItem = itemHashMap\get(OrderHistoryData.TAX)
  self.shippingType_pItem = itemHashMap\get(ShippingMethodData.NAME)
  self.shippingCost_pItem = itemHashMap\get(ShippingMethodData.COST)
  self.shippedDate_pItem = itemHashMap\get(OrderHistoryData.SHIPPEDDATE)
  itemHashMap\put(StreetAddressData.NAME, itemHashMap\get(ShippingAddressData.NAME))
  itemHashMap\put(StreetAddressData.STREET, itemHashMap\get(ShippingAddressData.STREET))
  itemHashMap\put(StreetAddressData.CITY, itemHashMap\get(ShippingAddressData.CITY))
  itemHashMap\put(StreetAddressData.STATE, itemHashMap\get(ShippingAddressData.STATE))
  itemHashMap\put(StreetAddressData.CODE, itemHashMap\get(ShippingAddressData.CODE))
  itemHashMap\put(StreetAddressData.COUNTRY, itemHashMap\get(ShippingAddressData.COUNTRY))
  self.shippingAddress_pItem = StreetAddress.new(itemHashMap)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(Item, 'setData', 1, jm_fn_3, 'ClassOrInterfaceType:HashMap')
Item.setGroup = (value) =>
  self.group_pItem = value
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setGroup', 1, jm_fn_4, 'ClassOrInterfaceType:String')
Item.setTax = (value) =>
  self.tax_pItem = value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setTax', 1, jm_fn_5, 'ClassOrInterfaceType:String')
Item.setShippingType = (value) =>
  self.shippingType_pItem = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setShippingType', 1, jm_fn_6, 'ClassOrInterfaceType:String')
Item.setShippingCost = (value) =>
  self.shippingCost_pItem = value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setShippingCost', 1, jm_fn_7, 'ClassOrInterfaceType:String')
Item.setShippingAddress = (value) =>
  self.shippingAddress_pItem = value
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(Item, 'setShippingAddress', 1, jm_fn_8, 'ClassOrInterfaceType:StreetAddress')
Item.setSpecial = (value) =>
  self.special_pItem = value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setSpecial', 1, jm_fn_9, 'ClassOrInterfaceType:String')
Item.getGroup = =>
  return self.group_pItem
java_overload(Item, 'getGroup', 0, nil, '')
Item.getTax = =>
  return self.tax_pItem
java_overload(Item, 'getTax', 0, nil, '')
Item.getShippingType = =>
  return self.shippingType_pItem
java_overload(Item, 'getShippingType', 0, nil, '')
Item.getShippingCost = =>
  return self.shippingCost_pItem
java_overload(Item, 'getShippingCost', 0, nil, '')
Item.getShippingAddress = =>
  return self.shippingAddress_pItem
java_overload(Item, 'getShippingAddress', 0, nil, '')
Item.getSpecial = =>
  return self.special_pItem
java_overload(Item, 'getSpecial', 0, nil, '')
Item.toHashMap = =>
  hashMap = java_super(BasicItem, 'toHashMap', 0)(self)
  hashMap\put(ShippingMethodData.GROUP, self.group_pItem)
  hashMap\put(OrderHistoryData.TAX, self.tax_pItem)
  hashMap\put(ShippingMethodData.NAME, self.shippingType_pItem)
  hashMap\put(ShippingMethodData.COST, self.shippingCost_pItem)
  hashMap\put(OrderHistoryData.SHIPPEDDATE, self.shippedDate_pItem)
  hashMap\put(EntryData.getInstance().SPECIAL, self.special_pItem)
  return hashMap
java_overload(Item, 'toHashMap', 0, nil, '')
return Item

