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
-- package admin.taghelpers
BasicGroupItemsRequestHelper = {}
package.loaded['admin.taghelpers.BasicGroupItemsRequestHelper'] = BasicGroupItemsRequestHelper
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
HttpServletRequest = java_lazy('javax.servlet.http.HttpServletRequest')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
EntryData = java_lazy('org.allbinary.business.entry.EntryData')
BasicItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.BasicItemData')
BasicGroupItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.group.BasicGroupItemData')
BasicGroupItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.groups.BasicGroupItemsEntityFactory')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ModifyTable = require('admin.taghelpers.ModifyTable')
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
BasicGroupItemsRequestHelper.__index = BasicGroupItemsRequestHelper
BasicGroupItemsRequestHelper.className = 'BasicGroupItemsRequestHelper'
BasicGroupItemsRequestHelper.javaClassName = 'admin.taghelpers.BasicGroupItemsRequestHelper'
setmetatable(BasicGroupItemsRequestHelper, {__index: ModifyTable})
BasicGroupItemsRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.request == nil
    self.request = nil
  if self.id == nil
    self.id = nil
  if self.itemOne == nil
    self.itemOne = nil
  if self.itemTwo == nil
    self.itemTwo = nil
  if self.itemThree == nil
    self.itemThree = nil
  if self.itemFour == nil
    self.itemFour = nil
  if self.itemFive == nil
    self.itemFive = nil
  if self.itemSix == nil
    self.itemSix = nil
  if self.itemSeven == nil
    self.itemSeven = nil
  if self.itemEight == nil
    self.itemEight = nil
  if self.itemNine == nil
    self.itemNine = nil
  if self.itemTen == nil
    self.itemTen = nil
  if self.timeEntered == nil
    self.timeEntered = nil
  if self.lastModified == nil
    self.lastModified = nil
  return
BasicGroupItemsRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(ModifyTable, self)
  BasicGroupItemsRequestHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self\getFormData()
  return self
BasicGroupItemsRequestHelper.new = (...) ->
  self = setmetatable({}, BasicGroupItemsRequestHelper)
  BasicGroupItemsRequestHelper._jinit(self, ...)
  return self
BasicGroupItemsRequestHelper.getFormData = =>
  self.id = self.request\getParameter(self.basicItemData.ID)
  self.itemOne = self.request\getParameter(BasicGroupItemData.ITEM_ONE)
  self.itemTwo = self.request\getParameter(BasicGroupItemData.ITEM_TWO)
  self.itemThree = self.request\getParameter(BasicGroupItemData.ITEM_THREE)
  self.itemFour = self.request\getParameter(BasicGroupItemData.ITEM_FOUR)
  self.itemFive = self.request\getParameter(BasicGroupItemData.ITEM_FIVE)
  self.itemSix = self.request\getParameter(BasicGroupItemData.ITEM_SIX)
  self.itemSeven = self.request\getParameter(BasicGroupItemData.ITEM_SEVEN)
  self.itemEight = self.request\getParameter(BasicGroupItemData.ITEM_EIGHT)
  self.itemNine = self.request\getParameter(BasicGroupItemData.ITEM_NINE)
  self.itemTen = self.request\getParameter(BasicGroupItemData.ITEM_TEN)
  self.timeEntered = self.request\getParameter(EntryData.getInstance().TIMECREATED)
  self.lastModified = self.request\getParameter(EntryData.getInstance().LASTMODIFIED)
  return
java_overload(BasicGroupItemsRequestHelper, 'getFormData', 0)
BasicGroupItemsRequestHelper.getHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(self.basicItemData.ID, self.id)
  values\put(BasicGroupItemData.ITEM_ONE, self.itemOne)
  values\put(BasicGroupItemData.ITEM_TWO, self.itemTwo)
  values\put(BasicGroupItemData.ITEM_THREE, self.itemThree)
  values\put(BasicGroupItemData.ITEM_FOUR, self.itemFour)
  values\put(BasicGroupItemData.ITEM_FIVE, self.itemFive)
  values\put(BasicGroupItemData.ITEM_SIX, self.itemSix)
  values\put(BasicGroupItemData.ITEM_SEVEN, self.itemSeven)
  values\put(BasicGroupItemData.ITEM_EIGHT, self.itemEight)
  values\put(BasicGroupItemData.ITEM_NINE, self.itemNine)
  values\put(BasicGroupItemData.ITEM_TEN, self.itemTen)
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
java_overload(BasicGroupItemsRequestHelper, 'getHashMap', 0)
BasicGroupItemsRequestHelper.insert = =>
  jm_fn_3 = ->
    calendar = Calendar.getInstance()
    time = tostring(tostring(calendar\getTimeInMillis()))
    values = BasicArrayListD.new()
    values\add(self.id)
    values\add(self.itemOne)
    values\add(self.itemTwo)
    values\add(self.itemThree)
    values\add(self.itemFour)
    values\add(self.itemFive)
    values\add(self.itemSix)
    values\add(self.itemSeven)
    values\add(self.itemEight)
    values\add(self.itemNine)
    values\add(self.itemTen)
    values\add(time)
    values\add(time)
    BasicGroupItemsEntityFactory.getInstance()\getBasicGroupItemsEntityInstance()\insert(values)
    success = require('allbinary_java').to_string(require('allbinary_java').to_string('Successfully inserted ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' into items table')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'insert()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_3)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = require('allbinary_java').to_string(require('allbinary_java').to_string('Failed to insert ') .. require('allbinary_java').to_string(self.id)) .. require('allbinary_java').to_string(' into items table')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'inserts()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicGroupItemsRequestHelper, 'insert', 0)
BasicGroupItemsRequestHelper.delete = =>
  jm_fn_4 = ->
    BasicGroupItemsEntityFactory.getInstance()\getBasicGroupItemsEntityInstance()\delete(self.id)
    success = 'Successfully deleted'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(success, self, 'delete()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_4)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = 'Failed to delete'
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'delete()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicGroupItemsRequestHelper, 'delete', 0)
BasicGroupItemsRequestHelper.update = =>
  jm_fn_5 = ->
    success = 'Update Pricing Successful'
    values = self\getHashMap()
    BasicGroupItemsEntityFactory.getInstance()\getBasicGroupItemsEntityInstance()\update(values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(tostring(StringMaker.new()\append(self.id)\append(CommonSeps.getInstance().SPACE)\append(success)), self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = require('allbinary_java').to_string('Failed to update: ') .. require('allbinary_java').to_string(self.id)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(BasicGroupItemsRequestHelper, 'update', 0)
return BasicGroupItemsRequestHelper

