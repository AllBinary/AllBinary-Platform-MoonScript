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
-- package views.generic.basket
BasketView = {}
package.loaded['views.generic.basket.BasketView'] = BasketView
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
Set = java_lazy('java.util.Set')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
BasketData = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketData')
BasketInterface = java_lazy('org.allbinary.business.user.commerce.inventory.basket.BasketInterface')
BasicItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemView')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SearchData = java_lazy('org.allbinary.logic.control.search.SearchData')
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
BasketView.__index = BasketView
BasketView.className = 'BasketView'
BasketView.javaClassName = 'views.generic.basket.BasketView'
setmetatable(BasketView, {__index: HttpStoreComponentView})
BasketView.java_implements = ' DomNodeInterface '
BasketView.java_interfaces = ->
  return {DomNodeInterface}
BasketView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.request == nil
    self.request = nil
  return
BasketView._jinit = (self, transformInfoInterface) ->
  java_super_init(HttpStoreComponentView, self, transformInfoInterface)
  BasketView._init_fields(self)
  self.request = self\getPageContext()\getRequest()
  return self
BasketView.new = (...) ->
  self = setmetatable({}, BasketView)
  BasketView._jinit(self, ...)
  return self
BasketView.toXmlNode = (document) =>
  jm_fn_3 = ->
    inventoryEntity = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
    basketInterface = self\getWeblisketSession()\getOrder()\getBasket()
    basketNode = document\createElement(BasketData.BASKET)
    itemsAndNumberInBasket = basketInterface\getItems()
    numberOfResults = 1
    items = itemsAndNumberInBasket\keySet()
    productArray = items\toArray()
    size = (productArray.n or (#productArray))
    for index = 0, size - 1
      product = tostring(productArray[index + 1])
      itemInterface = inventoryEntity\getItem(product)
      if not rawequal(itemInterface, nil)
        basicItemView = BasicItemView.new(itemInterface, BasicArrayListD.new())
        node = basicItemView\toXmlNode(document)
        numberInBasket = tostring(basketInterface\getNumberOf(product))
        node\appendChild(ModDomHelper.createNameValueNodes(document, BasketData.ITEMTOTALINBASKET, numberInBasket))
        itemPrice = itemInterface\getPrice()
        itemTotal = Money.new(itemPrice)
        itemTotal\multiply(require('allbinary_java').number_value(basketInterface\getNumberOf(product), 'intValue'))
        node\appendChild(ModDomHelper.createNameValueNodes(document, BasketData.ITEMTOTAL, tostring(itemTotal)))
        basketNode\appendChild(node)
      else
        self.logUtil\putF(require('allbinary_java').to_string('Product Failed: ') .. require('allbinary_java').to_string(product), self, 'toXmlNode')
      numberOfResults = numberOfResults + 1
    totalNumberNode = document\createElement(SearchData.TOTAL_NUMBER_ITEMS)
    totalNumberTextNode = document\createTextNode(tostring(basketInterface\getNumberOfItems()))
    totalNumberNode\appendChild(totalNumberTextNode)
    totalWeightNode = document\createElement(BasketData.TOTALWEIGHT)
    totalWeightTextNode = document\createTextNode(tostring(basketInterface\getTotalWeight()))
    totalWeightNode\appendChild(totalWeightTextNode)
    subTotalNode = document\createElement(BasketData.SUBTOTAL)
    subTotalTextNode = document\createTextNode(tostring(basketInterface\getSubTotal()))
    subTotalNode\appendChild(subTotalTextNode)
    basketNode\appendChild(totalNumberNode)
    basketNode\appendChild(totalWeightNode)
    basketNode\appendChild(subTotalNode)
    do
      return '__jreturn', basketNode
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR)
      self.logUtil\put(self.commonStrings.FAILURE, self, 'toXmlNode', e)
    error(e, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Document'))
  java_overload(BasketView, 'toXmlNode', 1, jm_fn_4)
BasketView.addDomNodeInterfaces = =>
  self\addDomNodeInterface(self)
  return
java_overload(BasketView, 'addDomNodeInterfaces', 0)
BasketView.view = =>
  jm_fn_5 = ->
    self\addDomNodeInterfaces()
    do
      return '__jreturn', java_super(HttpStoreComponentView, 'view', 0)(self)
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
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
java_overload(BasketView, 'view', 0)
return BasketView

