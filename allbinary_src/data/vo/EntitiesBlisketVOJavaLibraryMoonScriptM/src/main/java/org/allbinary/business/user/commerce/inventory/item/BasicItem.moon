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
BasicItem = {}
package.loaded['org.allbinary.business.user.commerce.inventory.item.BasicItem'] = BasicItem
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
Money = java_lazy('org.allbinary.business.user.commerce.money.Money')
MoneyException = java_lazy('org.allbinary.business.user.commerce.money.MoneyException')
ProductIdGenerator = java_lazy('org.allbinary.data.generator.ProductIdGenerator')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
StringValidationUtil = java_lazy('org.allbinary.logic.string.StringValidationUtil')
CommonPhoneStrings = java_lazy('org.allbinary.string.CommonPhoneStrings')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ItemInterface = require('org.allbinary.business.user.commerce.inventory.item.ItemInterface')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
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
BasicItem.__index = BasicItem
BasicItem.className = 'BasicItem'
BasicItem.javaClassName = 'org.allbinary.business.user.commerce.inventory.item.BasicItem'
BasicItem.java_implements = ' ItemInterface '
BasicItem.java_interfaces = ->
  return {ItemInterface}
BasicItem._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.itemId == nil
    self.itemId = nil
  if self.number == nil
    self.number = nil
  if self.inBaskets == nil
    self.inBaskets = nil
  if self.weight == nil
    self.weight = nil
  if self.enabled == nil
    self.enabled = nil
  if self.newOrUsed == nil
    self.newOrUsed = nil
  if self.summary == nil
    self.summary = nil
  if self.distributor == nil
    self.distributor = nil
  if self.idUsedByDistributor == nil
    self.idUsedByDistributor = nil
  if self.producedBy == nil
    self.producedBy = nil
  if self.productionDate == nil
    self.productionDate = nil
  if self.startProductionDate == nil
    self.startProductionDate = nil
  if self.description == nil
    self.description = nil
  if self.keywords == nil
    self.keywords = nil
  if self.category == nil
    self.category = nil
  if self.type == nil
    self.type = nil
  if self.smallImage == nil
    self.smallImage = nil
  if self.mediumImage == nil
    self.mediumImage = nil
  if self.largeImage == nil
    self.largeImage = nil
  if self.price == nil
    self.price = nil
  if self.comment == nil
    self.comment = nil
  if self.customs == nil
    self.customs = nil
  if self.downloads_pBasicItem == nil
    self.downloads_pBasicItem = nil
  if self.groups == nil
    self.groups = nil
  if self.options == nil
    self.options = nil
  if self.permissions == nil
    self.permissions = nil
  if self.specials == nil
    self.specials = nil
  if self.downloadable_pBasicItem == nil
    self.downloadable_pBasicItem = false
  if self.timeEntered == nil
    self.timeEntered = nil
  if self.lastModified == nil
    self.lastModified = nil
  return
BasicItem._jinit = (self, ...) ->
  count = select('#', ...)
  if count == 1
    return BasicItem._new1(self, ...)
  elseif count == 0
    return BasicItem._new0(self, ...)
  error('No constructor of BasicItem takes ' .. count .. ' arguments')
  return
BasicItem.new = (...) ->
  self = setmetatable({}, BasicItem)
  BasicItem._jinit(self, ...)
  return self
BasicItem._new1 = (self, itemHashMap) ->
  BasicItem._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'Constructor(HashMap)')
  self.itemId = itemHashMap\get(self.basicItemData.ID)
  self.number = itemHashMap\get(self.basicItemData.NUMBER)
  self.inBaskets = itemHashMap\get(self.basicItemData.INBASKETS)
  self.weight = itemHashMap\get(self.basicItemData.WEIGHT)
  self.enabled = itemHashMap\get(EntryData.getInstance().ENABLE)
  self.newOrUsed = itemHashMap\get(self.basicItemData.NEWORUSED)
  self.summary = itemHashMap\get(self.basicItemData.SUMMARY)
  self.distributor = itemHashMap\get(self.basicItemData.DISTRIBUTOR)
  self.idUsedByDistributor = itemHashMap\get(self.basicItemData.IDUSEDBYDISTRIBUTOR)
  self.producedBy = itemHashMap\get(self.basicItemData.PRODUCEDBY)
  self.productionDate = itemHashMap\get(self.basicItemData.PRODUCTIONDATE)
  self.startProductionDate = itemHashMap\get(self.basicItemData.STARTPRODUCTIONDATE)
  self.description = itemHashMap\get(self.basicItemData.DESCRIPTION)
  self.keywords = itemHashMap\get(self.basicItemData.KEYWORDS)
  self.category = itemHashMap\get(self.basicItemData.CATEGORY)
  self.type = itemHashMap\get(self.basicItemData.TYPE)
  self.smallImage = itemHashMap\get(self.basicItemData.SMALLIMAGE)
  self.mediumImage = itemHashMap\get(self.basicItemData.MEDIUMIMAGE)
  self.largeImage = itemHashMap\get(self.basicItemData.LARGEIMAGE)
  self.timeEntered = itemHashMap\get(EntryData.getInstance().TIMECREATED)
  self.lastModified = itemHashMap\get(EntryData.getInstance().LASTMODIFIED)
  self.price = Money.new(itemHashMap\get(self.basicItemData.PRICE))
  self.comment = itemHashMap\get(self.basicItemData.COMMENT)
  self.customs = itemHashMap\get(self.basicItemData.CUSTOMS)
  self\setDownloads(itemHashMap\get(self.basicItemData.DOWNLOADS))
  self.groups = itemHashMap\get(self.basicItemData.GROUPS)
  self.options = itemHashMap\get(self.basicItemData.OPTIONS)
  self.permissions = itemHashMap\get(self.basicItemData.PERMISSIONS)
  self.specials = itemHashMap\get(self.basicItemData.SPECIALS)
  return self
BasicItem._new0 = (self) ->
  BasicItem._init_fields(self)
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
  EMPTY = StringUtil.getInstance().EMPTY_STRING
  self.itemId = ProductIdGenerator.new()\getNext()
  self.number = CommonPhoneStrings.getInstance().ZERO
  self.inBaskets = EMPTY
  self.weight = EMPTY
  self.enabled = EMPTY
  self.newOrUsed = EMPTY
  self.summary = EMPTY
  self.distributor = EMPTY
  self.idUsedByDistributor = EMPTY
  self.producedBy = EMPTY
  self.productionDate = EMPTY
  self.startProductionDate = EMPTY
  self.description = EMPTY
  self.keywords = EMPTY
  self.category = EMPTY
  self.type = EMPTY
  self.smallImage = EMPTY
  self.mediumImage = EMPTY
  self.largeImage = EMPTY
  self.timeEntered = EMPTY
  self.lastModified = EMPTY
  self.price = Money.new()
  self.comment = EMPTY
  self.customs = EMPTY
  self\setDownloads(EMPTY)
  self.groups = EMPTY
  self.options = EMPTY
  self.permissions = EMPTY
  self.specials = EMPTY
  return self
BasicItem.setId = (itemId) =>
  self.itemId = itemId
  return
BasicItem.setNumber = (number) =>
  self.number = number
  return
BasicItem.setInBaskets = (value) =>
  self.inBaskets = value
  return
BasicItem.setWeight = (value) =>
  self.weight = value
  return
BasicItem.setNewOrUsed = (value) =>
  self.newOrUsed = value
  return
BasicItem.setSummary = (value) =>
  self.summary = value
  return
BasicItem.setDistributor = (value) =>
  self.distributor = value
  return
BasicItem.setIdUsedByDistributor = (value) =>
  self.idUsedByDistributor = value
  return
BasicItem.setProducedBy = (value) =>
  self.producedBy = value
  return
BasicItem.setProductionDate = (value) =>
  self.productionDate = value
  return
BasicItem.setStartProductionDate = (value) =>
  self.startProductionDate = value
  return
BasicItem.setDescription = (value) =>
  self.description = value
  return
BasicItem.setKeywords = (value) =>
  self.keywords = value
  return
BasicItem.setCategory = (value) =>
  self.category = value
  return
BasicItem.setType = (value) =>
  self.type = value
  return
BasicItem.setSmallImage = (value) =>
  self.smallImage = value
  return
BasicItem.setMediumImage = (value) =>
  self.mediumImage = value
  return
BasicItem.setLargeImage = (value) =>
  self.largeImage = value
  return
BasicItem.setTimeEntered = (value) =>
  self.timeEntered = value
  return
BasicItem.setLastModified = (value) =>
  self.lastModified = value
  return
BasicItem.setPrice = (value) =>
  self.price = value
  return
BasicItem.setComment = (value) =>
  self.comment = value
  return
BasicItem.setCustoms = (value) =>
  self.customs = value
  return
BasicItem.setDownloads = (value) =>
  self.downloads_pBasicItem = value
  if not (StringValidationUtil.getInstance()\isEmpty(self.downloads_pBasicItem))
    downloadInteger = require('java.lang.Integer').valueOf(self.downloads_pBasicItem)
    if not rawequal(require('allbinary_java').number_value(downloadInteger, 'intValue'), 0)
      self\setDownloadable(true)
  return
BasicItem.setGroups = (value) =>
  self.groups = value
  return
BasicItem.setOptions = (value) =>
  self.options = value
  return
BasicItem.setPermissions = (value) =>
  self.permissions = value
  return
BasicItem.setSpecials = (value) =>
  self.specials = value
  return
BasicItem.setEnabled = (value) =>
  self.enabled = value
  return
BasicItem.getId = =>
  return self.itemId
BasicItem.getNumber = =>
  return self.number
BasicItem.getInBaskets = =>
  return self.inBaskets
BasicItem.getWeight = =>
  return self.weight
BasicItem.getNewOrUsed = =>
  return self.newOrUsed
BasicItem.getSummary = =>
  return self.summary
BasicItem.getDistributor = =>
  return self.distributor
BasicItem.getIdUsedByDistributor = =>
  return self.idUsedByDistributor
BasicItem.getProducedBy = =>
  return self.producedBy
BasicItem.getProductionDate = =>
  return self.productionDate
BasicItem.getStartProductionDate = =>
  return self.startProductionDate
BasicItem.getDescription = =>
  return self.description
BasicItem.getKeywords = =>
  return self.keywords
BasicItem.getCategory = =>
  return self.category
BasicItem.getType = =>
  return self.type
BasicItem.getSmallImage = =>
  return self.smallImage
BasicItem.getMediumImage = =>
  return self.mediumImage
BasicItem.getLargeImage = =>
  return self.largeImage
BasicItem.getTimeEntered = =>
  return self.timeEntered
BasicItem.getLastModified = =>
  return self.lastModified
BasicItem.getPrice = =>
  return self.price
BasicItem.getComment = =>
  return self.comment
BasicItem.getCustoms = =>
  return self.customs
BasicItem.getDownloads = =>
  return self.downloads_pBasicItem
BasicItem.getGroups = =>
  return self.groups
BasicItem.getOptions = =>
  return self.options
BasicItem.getPermissions = =>
  return self.permissions
BasicItem.getSpecials = =>
  return self.specials
BasicItem.setDownloadable = (downloadable) =>
  self.downloadable_pBasicItem = downloadable
  return
BasicItem.isDownloadable = =>
  return self.downloadable_pBasicItem
BasicItem.getEnabled = =>
  return self.enabled
BasicItem.getTotal = =>
  itemTotal = Money.new(self.price)
  itemTotal\multiply(require('allbinary_java').number_value(self.number, 'intValue'))
  return itemTotal
BasicItem.toHashMap = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'toHashMap')
  hashMap = StdUtil.getInstance()\createHashMap()
  hashMap\put(self.basicItemData.ID, self.itemId)
  hashMap\put(self.basicItemData.NUMBER, self.number)
  hashMap\put(self.basicItemData.INBASKETS, self.inBaskets)
  hashMap\put(self.basicItemData.WEIGHT, self.weight)
  hashMap\put(EntryData.getInstance().ENABLE, self.enabled)
  hashMap\put(self.basicItemData.NEWORUSED, self.newOrUsed)
  hashMap\put(self.basicItemData.SUMMARY, self.summary)
  hashMap\put(self.basicItemData.DISTRIBUTOR, self.distributor)
  hashMap\put(self.basicItemData.IDUSEDBYDISTRIBUTOR, self.idUsedByDistributor)
  hashMap\put(self.basicItemData.PRODUCEDBY, self.producedBy)
  hashMap\put(self.basicItemData.PRODUCTIONDATE, self.productionDate)
  hashMap\put(self.basicItemData.STARTPRODUCTIONDATE, self.startProductionDate)
  hashMap\put(self.basicItemData.DESCRIPTION, self.description)
  hashMap\put(self.basicItemData.KEYWORDS, self.keywords)
  hashMap\put(self.basicItemData.CATEGORY, self.category)
  hashMap\put(self.basicItemData.TYPE, self.type)
  hashMap\put(self.basicItemData.SMALLIMAGE, self.smallImage)
  hashMap\put(self.basicItemData.MEDIUMIMAGE, self.mediumImage)
  hashMap\put(self.basicItemData.LARGEIMAGE, self.largeImage)
  calendar = Calendar.getInstance()
  time = require('allbinary_java').to_string(calendar\getTimeInMillis())
  hashMap\put(EntryData.getInstance().LASTMODIFIED, time)
  hashMap\put(self.basicItemData.PRICE, require('allbinary_java').to_string(self.price))
  hashMap\put(self.basicItemData.COMMENT, self.comment)
  hashMap\put(self.basicItemData.CUSTOMS, self.customs)
  hashMap\put(self.basicItemData.DOWNLOADS, self\getDownloads())
  hashMap\put(self.basicItemData.GROUPS, self.groups)
  hashMap\put(self.basicItemData.OPTIONS, self.options)
  hashMap\put(self.basicItemData.PERMISSIONS, self.permissions)
  hashMap\put(self.basicItemData.SPECIALS, self.specials)
  return hashMap
BasicItem.toVector = =>
  if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING)
    self.logUtil\putF(self.commonStrings.START, self, 'toVector')
  values = BasicArrayListD.new()
  values\add(self.itemId)
  values\add(self.number)
  values\add(self.inBaskets)
  values\add(self.weight)
  values\add(self.enabled)
  values\add(self.newOrUsed)
  values\add(self.summary)
  values\add(self.distributor)
  values\add(self.idUsedByDistributor)
  values\add(self.producedBy)
  values\add(self.productionDate)
  values\add(self.startProductionDate)
  values\add(self.description)
  values\add(self.keywords)
  values\add(self.category)
  values\add(self.type)
  values\add(self\getSmallImage())
  values\add(self\getMediumImage())
  values\add(self\getLargeImage())
  calendar = Calendar.getInstance()
  time = require('allbinary_java').to_string(calendar\getTimeInMillis())
  values\add(time)
  values\add(time)
  values\add(require('allbinary_java').to_string(self.price))
  values\add(self.comment)
  values\add(self.customs)
  values\add(self\getDownloads())
  values\add(self.groups)
  values\add(self.options)
  values\add(self.permissions)
  values\add(self.specials)
  return values
BasicItem.getKey = =>
  return self\getId()
return BasicItem

