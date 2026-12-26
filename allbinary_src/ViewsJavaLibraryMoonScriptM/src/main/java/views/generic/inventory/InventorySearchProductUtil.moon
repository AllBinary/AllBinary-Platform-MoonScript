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
-- package views.generic.inventory
InventorySearchProductUtil = {}
package.loaded['views.generic.inventory.InventorySearchProductUtil'] = InventorySearchProductUtil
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
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
BasicItemView = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemView')
ItemInterface = java_lazy('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
InventoryEntity = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity')
InventoryEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory')
XmlDocumentHelper = java_lazy('org.allbinary.data.tree.dom.document.XmlDocumentHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SearchRequest = java_lazy('org.allbinary.logic.control.search.SearchRequest')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
StoreTransformer = java_lazy('org.allbinary.logic.visual.transform.StoreTransformer')
TransformDocumentInterface = java_lazy('org.allbinary.logic.visual.transform.data.TransformDocumentInterface')
TransformStoreDocumentFactory = java_lazy('org.allbinary.logic.visual.transform.data.TransformStoreDocumentFactory')
TransformInfoHttpSearch = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch')
TransformInfoInterface = java_lazy('org.allbinary.logic.visual.transform.info.TransformInfoInterface')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
local java_exception
java_exception = (className, message, cause) ->
  if cause == nil and type(message) == 'table'
    cause = message
    message = tostring(message)
  exception = {className: className, message: message, cause: cause}
  exception.getMessage = =>
    return self.message
  exception.getCause = =>
    return self.cause
  exception.printStackTrace = =>
    print(debug.traceback(tostring(self)))
    return
  jm_fn_3 = (self) ->
    if self.message != nil
      return tostring(self.message)
    return self.className
  return setmetatable(exception, {__tostring: jm_fn_3})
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
InventorySearchProductUtil.__index = InventorySearchProductUtil
InventorySearchProductUtil.className = 'InventorySearchProductUtil'
InventorySearchProductUtil.javaClassName = 'views.generic.inventory.InventorySearchProductUtil'
InventorySearchProductUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.ITEM_NOT_FOUND = 'Item Not Found.'
  return
InventorySearchProductUtil._jinit = (self) ->
  InventorySearchProductUtil._init_fields(self)
  return self
InventorySearchProductUtil.new = ->
  return InventorySearchProductUtil._jinit(setmetatable({}, InventorySearchProductUtil))
InventorySearchProductUtil.getInstance = ->
  return InventorySearchProductUtil.instance_f
InventorySearchProductUtil.getProduct = (abeClientInformation, searchRequest, product) =>
  jm_fn_4 = ->
    inventoryEntityInterface = InventoryEntityFactory.getInstance()\getInventoryEntityInstance()
    itemInterface = inventoryEntityInterface\getItem(product)
    if not rawequal(itemInterface, nil)
      viewDocumentInterface = TransformStoreDocumentFactory.getInstance(searchRequest)
      viewDocumentInterface\getBaseNode()\appendChild(BasicItemView.new(itemInterface, BasicArrayListD.new())\toXmlNode(viewDocumentInterface\getDoc()))
      success = XmlDocumentHelper.toString(viewDocumentInterface\getDoc())
      outputStr = StoreTransformer.new(abeClientInformation, TransformInfoHttpSearch.new(searchRequest))\translate(success)
      do
        return '__jreturn', outputStr
    else
      do
        return '__jreturn', self.ITEM_NOT_FOUND
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'getProduct', e)
      error(require('java.lang.Exception').new('Failed to getProduct'), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InventorySearchProductUtil.instance_f = InventorySearchProductUtil.new()
return InventorySearchProductUtil

