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
InventorySearch = {}
package.loaded['views.generic.inventory.InventorySearch'] = InventorySearch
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
StoreFrontInterface = java_lazy('org.allbinary.business.context.modules.storefront.StoreFrontInterface')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
StaticPagesEntity = java_lazy('org.allbinary.data.tables.staticpages.StaticPagesEntity')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
SearchParams = java_lazy('org.allbinary.logic.control.search.SearchParams')
SearchRequest = java_lazy('org.allbinary.logic.control.search.SearchRequest')
InputOutputTypeData = java_lazy('org.allbinary.logic.io.InputOutputTypeData')
AbPathData = java_lazy('org.allbinary.logic.io.path.AbPathData')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
Replace = java_lazy('org.allbinary.logic.string.regex.replace.Replace')
AbeClientInformationInterface = java_lazy('org.allbinary.logic.system.security.licensing.AbeClientInformationInterface')
ServiceClientInformationInterfaceFactory = java_lazy('org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
InventoryViewSearchInterface = java_lazy('views.admin.inventory.listings.InventoryViewSearchInterface')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
InventorySearchProductUtil = java_lazy('views.generic.inventory.InventorySearchProductUtil')
InventorySearchUtil = java_lazy('views.generic.inventory.InventorySearchUtil')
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
InventorySearch.__index = InventorySearch
InventorySearch.className = 'InventorySearch'
InventorySearch.javaClassName = 'views.generic.inventory.InventorySearch'
InventorySearch.java_implements = ' InventoryViewSearchInterface '
InventorySearch.java_interfaces = ->
  return {InventoryViewSearchInterface}
InventorySearch._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.searchRequest == nil
    self.searchRequest = nil
  return
InventorySearch._jinit = (self, searchRequest) ->
  InventorySearch._init_fields(self)
  self.searchRequest = searchRequest
  return self
InventorySearch.new = (...) ->
  self = setmetatable({}, InventorySearch)
  InventorySearch._jinit(self, ...)
  return self
InventorySearch.searchSingleStaticPage = =>
  jm_fn_4 = ->
    storeFront = self.searchRequest\getStoreFront()
    searchParams = self.searchRequest\getParams()
    columnValueHashMap = searchParams\get()
    file = StaticPagesEntity.new()\getFile(storeFront\getName(), Replace.new('-', CommonSeps.getInstance().SPACE)\all(columnValueHashMap\get(self.basicItemData.KEYWORDS)))
    if StringValidationUtil.getInstance()\isEmpty(file)
      do
        return '__jreturn', nil
    else
      stringBuffer = StringMaker.new()
      stringBuffer\append(storeFront\getCurrentHostName())
      stringBuffer\append(storeFront\getCurrentHostNamePath())
      stringBuffer\append(storeFront\getStaticPath())
      stringBuffer\append(file)
      stringBuffer\append(self.searchRequest\getParams()\getEndPage())
      stringBuffer\append(AbPathData.getInstance().EXTENSION_SEP)
      stringBuffer\append(InputOutputTypeData.getInstance().DEFAULT)
      filePath = Replace.new(CommonSeps.getInstance().SPACE, '%20')\all(require('allbinary_java').to_string(stringBuffer))
      do
        return '__jreturn', filePath
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'searchSingleStaticPage', e)
      error(require('java.lang.Exception').new('Failed retrieve Single Product Page Static'), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InventorySearch.searchSingleDynamicPage = =>
  jm_fn_5 = ->
    str = self\search()
    do
      return '__jreturn', str[require('allbinary_java').number_value(self.searchRequest\getParams()\getStartPageInt(), 'intValue') + 1]
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGINGERROR)
        self.logUtil\put(self.commonStrings.FAILURE, self, 'searchSingleDynamicPage', e)
      error(require('java.lang.Exception').new('Failed retrieve Single Product Page Dynamically'), 0)
  if not try_ok
    error(try_error, 0)
  if try_ok and try_error == '__jreturn'
    return try_value
  return
InventorySearch.search = =>
  abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  inventorySearchUtil = InventorySearchUtil.getInstance()
  vector = inventorySearchUtil\getBasicItemIdColumn(self.searchRequest)
  return inventorySearchUtil\search(abeClientInformation, self.searchRequest, vector)
InventorySearch.getProduct = (product) =>
  abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance()
  return InventorySearchProductUtil.getInstance()\getProduct(abeClientInformation, self.searchRequest, product)
return InventorySearch

