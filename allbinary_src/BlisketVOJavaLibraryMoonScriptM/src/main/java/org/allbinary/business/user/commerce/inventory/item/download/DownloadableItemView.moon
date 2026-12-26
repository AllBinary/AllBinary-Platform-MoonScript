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
-- package org.allbinary.business.user.commerce.inventory.item.download
DownloadableItemView = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView'] = DownloadableItemView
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
Set = java_lazy('java.util.Set')
DomNodeInterface = java_lazy('org.allbinary.data.tree.dom.DomNodeInterface')
ModDomHelper = java_lazy('org.allbinary.data.tree.dom.ModDomHelper')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Document = java_lazy('org.w3c.dom.Document')
Node = java_lazy('org.w3c.dom.Node')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
DownloadItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData')
DownloadableItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem')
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
DownloadableItemView.__index = DownloadableItemView
DownloadableItemView.className = 'DownloadableItemView'
DownloadableItemView.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView'
DownloadableItemView.java_implements = ' DomNodeInterface '
DownloadableItemView.java_interfaces = ->
  return {DomNodeInterface}
DownloadableItemView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.downloadableItem_pDownloadableItemView == nil
    self.downloadableItem_pDownloadableItemView = nil
  return
DownloadableItemView._jinit = (self, downloadableItem) ->
  DownloadableItemView._init_fields(self)
  self.downloadableItem_pDownloadableItemView = downloadableItem
  return self
DownloadableItemView.new = (...) ->
  self = setmetatable({}, DownloadableItemView)
  DownloadableItemView._jinit(self, ...)
  return self
DownloadableItemView.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'toXmlNode')
  hashMap = self.downloadableItem_pDownloadableItemView\toHashMap()
  totalTime = require('allbinary_java').number_value(self.downloadableItem_pDownloadableItemView\getValidTime(), 'longValue')
  calendar = Calendar.getInstance()
  year = calendar\get(Calendar.YEAR)
  month = calendar\get(Calendar.MONTH)
  day = calendar\get(Calendar.DAY_OF_MONTH)
  hour = calendar\get(Calendar.HOUR)
  minute = calendar\get(Calendar.MINUTE)
  second = calendar\get(Calendar.SECOND)
  calendar\setTimeInMillis(calendar\getTimeInMillis() + totalTime)
  yearDelta = calendar\get(Calendar.YEAR)
  monthDelta = calendar\get(Calendar.MONTH)
  dayDelta = calendar\get(Calendar.DAY_OF_MONTH)
  hourDelta = calendar\get(Calendar.HOUR)
  minuteDelta = calendar\get(Calendar.MINUTE)
  secondDelta = calendar\get(Calendar.SECOND)
  hashMap\put(DownloadItemData.VALID_TIME_YEARS, require('java.lang.Integer').valueOf((((yearDelta - year) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  hashMap\put(DownloadItemData.VALID_TIME_MONTHS, require('java.lang.Integer').valueOf((((monthDelta - month) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  hashMap\put(DownloadItemData.VALID_TIME_DAYS, require('java.lang.Integer').valueOf((((dayDelta - day) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  hashMap\put(DownloadItemData.VALID_TIME_HOURS, require('java.lang.Integer').valueOf((((hourDelta - hour) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  hashMap\put(DownloadItemData.VALID_TIME_MINUTES, require('java.lang.Integer').valueOf((((minuteDelta - minute) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  hashMap\put(DownloadItemData.VALID_TIME_SECONDS, require('java.lang.Integer').valueOf((((secondDelta - second) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)))
  keySet = hashMap\keySet()
  node = document\createElement(DownloadItemData.NAME)
  stringUtil = StringUtil.getInstance()
  nameArray = keySet\toArray()
  size = (nameArray.n or (#nameArray))
  for index = 0, size - 1
    name = nameArray[index + 1]
    value = hashMap\get(name)
    value = stringUtil\getNonNull(value)
    node\appendChild(ModDomHelper.createNameValueNodes(document, name, value))
  return node
DownloadableItemView.toXmlDoc = =>
  return nil
DownloadableItemView.view = =>
  return nil
return DownloadableItemView

