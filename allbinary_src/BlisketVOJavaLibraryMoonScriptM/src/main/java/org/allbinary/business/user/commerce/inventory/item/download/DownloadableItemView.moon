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
DownloadableItemView.__index = DownloadableItemView
DownloadableItemView.className = 'DownloadableItemView'
DownloadableItemView.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.download.DownloadableItemView'
DownloadableItemView.java_implements = ' DomNodeInterface '
DownloadableItemView.java_interfaces = ->
  return {DomNodeInterface}
DownloadableItemView._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.downloadableItem == nil
    self.downloadableItem = nil
  return
DownloadableItemView._jinit = (self, downloadableItem) ->
  DownloadableItemView._init_fields(self)
  self.downloadableItem = downloadableItem
  return self
DownloadableItemView.new = (...) ->
  self = setmetatable({}, DownloadableItemView)
  DownloadableItemView._jinit(self, ...)
  return self
DownloadableItemView.toXmlNode = (document) =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'toXmlNode')
  hashMap = self.downloadableItem\toHashMap()
  totalTime = require('allbinary_java').number_value(self.downloadableItem\getValidTime(), 'longValue')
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
  hashMap\put(DownloadItemData.VALID_TIME_YEARS, tostring(yearDelta - year))
  hashMap\put(DownloadItemData.VALID_TIME_MONTHS, tostring(monthDelta - month))
  hashMap\put(DownloadItemData.VALID_TIME_DAYS, tostring(dayDelta - day))
  hashMap\put(DownloadItemData.VALID_TIME_HOURS, tostring(hourDelta - hour))
  hashMap\put(DownloadItemData.VALID_TIME_MINUTES, tostring(minuteDelta - minute))
  hashMap\put(DownloadItemData.VALID_TIME_SECONDS, tostring(secondDelta - second))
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

