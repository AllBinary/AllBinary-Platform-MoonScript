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
Item.__index = Item
Item.className = 'Item'
Item.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.Item'
setmetatable(Item, {__index: BasicItem})
Item.java_implements = ' OrderItemInterface '
Item.java_interfaces = ->
  return {OrderItemInterface}
Item._init_fields = =>
  if self.group == nil
    self.group = nil
  if self.tax == nil
    self.tax = nil
  if self.shippingType == nil
    self.shippingType = nil
  if self.shippingCost == nil
    self.shippingCost = nil
  if self.shippedDate == nil
    self.shippedDate = nil
  if self.shippingAddress == nil
    self.shippingAddress = nil
  if self.special == nil
    self.special = nil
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
  self.group = EMPTY
  self.tax = EMPTY
  self.shippingType = EMPTY
  self.shippingCost = EMPTY
  self.shippingAddress = StreetAddress.new()
  return self
Item.setData = (itemHashMap) =>
  self.group = itemHashMap\get(ShippingMethodData.GROUP)
  self.tax = itemHashMap\get(OrderHistoryData.TAX)
  self.shippingType = itemHashMap\get(ShippingMethodData.NAME)
  self.shippingCost = itemHashMap\get(ShippingMethodData.COST)
  self.shippedDate = itemHashMap\get(OrderHistoryData.SHIPPEDDATE)
  itemHashMap\put(StreetAddressData.NAME, itemHashMap\get(ShippingAddressData.NAME))
  itemHashMap\put(StreetAddressData.STREET, itemHashMap\get(ShippingAddressData.STREET))
  itemHashMap\put(StreetAddressData.CITY, itemHashMap\get(ShippingAddressData.CITY))
  itemHashMap\put(StreetAddressData.STATE, itemHashMap\get(ShippingAddressData.STATE))
  itemHashMap\put(StreetAddressData.CODE, itemHashMap\get(ShippingAddressData.CODE))
  itemHashMap\put(StreetAddressData.COUNTRY, itemHashMap\get(ShippingAddressData.COUNTRY))
  self.shippingAddress = StreetAddress.new(itemHashMap)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'HashMap'))
  java_overload(Item, 'setData', 1, jm_fn_3)
Item.setGroup = (value) =>
  self.group = value
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setGroup', 1, jm_fn_4)
Item.setTax = (value) =>
  self.tax = value
  return
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setTax', 1, jm_fn_5)
Item.setShippingType = (value) =>
  self.shippingType = value
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setShippingType', 1, jm_fn_6)
Item.setShippingCost = (value) =>
  self.shippingCost = value
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setShippingCost', 1, jm_fn_7)
Item.setShippingAddress = (value) =>
  self.shippingAddress = value
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'StreetAddress'))
  java_overload(Item, 'setShippingAddress', 1, jm_fn_8)
Item.setSpecial = (value) =>
  self.special = value
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or type(java_a1) == 'string')
  java_overload(Item, 'setSpecial', 1, jm_fn_9)
Item.getGroup = =>
  return self.group
java_overload(Item, 'getGroup', 0)
Item.getTax = =>
  return self.tax
java_overload(Item, 'getTax', 0)
Item.getShippingType = =>
  return self.shippingType
java_overload(Item, 'getShippingType', 0)
Item.getShippingCost = =>
  return self.shippingCost
java_overload(Item, 'getShippingCost', 0)
Item.getShippingAddress = =>
  return self.shippingAddress
java_overload(Item, 'getShippingAddress', 0)
Item.getSpecial = =>
  return self.special
java_overload(Item, 'getSpecial', 0)
Item.toHashMap = =>
  hashMap = java_super(BasicItem, 'toHashMap', 0)(self)
  hashMap\put(ShippingMethodData.GROUP, self.group)
  hashMap\put(OrderHistoryData.TAX, self.tax)
  hashMap\put(ShippingMethodData.NAME, self.shippingType)
  hashMap\put(ShippingMethodData.COST, self.shippingCost)
  hashMap\put(OrderHistoryData.SHIPPEDDATE, self.shippedDate)
  hashMap\put(EntryData.getInstance().SPECIAL, self.special)
  return hashMap
java_overload(Item, 'toHashMap', 0)
return Item

