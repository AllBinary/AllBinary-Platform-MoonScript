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
BasicOptionItemsRequestHelper = {}
package.loaded['admin.taghelpers.BasicOptionItemsRequestHelper'] = BasicOptionItemsRequestHelper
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
BasicOptionItemData = java_lazy('org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData')
BasicOptionItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.options.BasicOptionItemsEntityFactory')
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
BasicOptionItemsRequestHelper.__index = BasicOptionItemsRequestHelper
BasicOptionItemsRequestHelper.className = 'BasicOptionItemsRequestHelper'
BasicOptionItemsRequestHelper.javaClassName = 'admin.taghelpers.BasicOptionItemsRequestHelper'
setmetatable(BasicOptionItemsRequestHelper, {__index: ModifyTable})
BasicOptionItemsRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.basicItemData = BasicItemData.getInstance()
  if self.request == nil
    self.request = nil
  if self.id == nil
    self.id = nil
  if self.optionOneTitle == nil
    self.optionOneTitle = nil
  if self.defaultOptionItem == nil
    self.defaultOptionItem = nil
  if self.defaultOptionValue == nil
    self.defaultOptionValue = nil
  if self.optionItem == nil
    self.optionItem = nil
  if self.optionValue == nil
    self.optionValue = nil
  if self.timeEntered == nil
    self.timeEntered = nil
  if self.lastModified == nil
    self.lastModified = nil
  return
BasicOptionItemsRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(ModifyTable, self)
  BasicOptionItemsRequestHelper._init_fields(self)
  self.request = pageContext\getRequest()
  self\getFormData()
  return self
BasicOptionItemsRequestHelper.new = (...) ->
  self = setmetatable({}, BasicOptionItemsRequestHelper)
  BasicOptionItemsRequestHelper._jinit(self, ...)
  return self
BasicOptionItemsRequestHelper.getFormData = =>
  self.optionItem = BasicArrayListD.new()
  self.optionValue = BasicArrayListD.new()
  self.id = self.request\getParameter(self.basicItemData.ID)
  self.optionOneTitle = self.request\getParameter(BasicOptionItemData.OPTION_ONE_TITLE)
  self.defaultOptionItem = self.request\getParameter(BasicOptionItemData.DEFAULT_OPTION_ITEM)
  self.defaultOptionValue = self.request\getParameter(BasicOptionItemData.DEFAULT_OPTION_VALUE)
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_ONE_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_ONE_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_TWO_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_TWO_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_THREE_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_THREE_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_FOUR_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_FOUR_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_FIVE_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_FIVE_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_SIX_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_SIX_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE))
  self.optionItem\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_NINE_ITEM))
  self.optionValue\add(self.request\getParameter(BasicOptionItemData.OPTION_ONE_NINE_VALUE))
  self.timeEntered = self.request\getParameter(EntryData.getInstance().TIMECREATED)
  self.lastModified = self.request\getParameter(EntryData.getInstance().LASTMODIFIED)
  return
java_overload(BasicOptionItemsRequestHelper, 'getFormData', 0)
BasicOptionItemsRequestHelper.getHashMap = =>
  values = StdUtil.getInstance()\createHashMap()
  values\put(self.basicItemData.ID, self.id)
  values\put(BasicOptionItemData.OPTION_ONE_ONE_ITEM, self.optionItem\get(0))
  values\put(BasicOptionItemData.OPTION_ONE_ONE_VALUE, self.optionValue\get(0))
  values\put(BasicOptionItemData.OPTION_ONE_TWO_ITEM, self.optionItem\get(1))
  values\put(BasicOptionItemData.OPTION_ONE_TWO_VALUE, self.optionValue\get(1))
  values\put(BasicOptionItemData.OPTION_ONE_THREE_ITEM, self.optionItem\get(2))
  values\put(BasicOptionItemData.OPTION_ONE_THREE_VALUE, self.optionValue\get(2))
  values\put(BasicOptionItemData.OPTION_ONE_FOUR_ITEM, self.optionItem\get(3))
  values\put(BasicOptionItemData.OPTION_ONE_FOUR_VALUE, self.optionValue\get(3))
  values\put(BasicOptionItemData.OPTION_ONE_FIVE_ITEM, self.optionItem\get(4))
  values\put(BasicOptionItemData.OPTION_ONE_FIVE_VALUE, self.optionValue\get(4))
  values\put(BasicOptionItemData.OPTION_ONE_SIX_ITEM, self.optionItem\get(5))
  values\put(BasicOptionItemData.OPTION_ONE_SIX_VALUE, self.optionValue\get(5))
  values\put(BasicOptionItemData.OPTION_ONE_SEVEN_ITEM, self.optionItem\get(6))
  values\put(BasicOptionItemData.OPTION_ONE_SEVEN_VALUE, self.optionValue\get(6))
  values\put(BasicOptionItemData.OPTION_ONE_EIGHT_ITEM, self.optionItem\get(7))
  values\put(BasicOptionItemData.OPTION_ONE_EIGHT_VALUE, self.optionValue\get(7))
  values\put(BasicOptionItemData.OPTION_ONE_NINE_ITEM, self.optionItem\get(8))
  values\put(BasicOptionItemData.OPTION_ONE_NINE_VALUE, self.optionValue\get(8))
  calendar = Calendar.getInstance()
  time = tostring(tostring(calendar\getTimeInMillis()))
  values\put(EntryData.getInstance().LASTMODIFIED, time)
  return values
java_overload(BasicOptionItemsRequestHelper, 'getHashMap', 0)
BasicOptionItemsRequestHelper.insert = =>
  jm_fn_3 = ->
    calendar = Calendar.getInstance()
    time = tostring(tostring(calendar\getTimeInMillis()))
    values = BasicArrayListD.new()
    values\add(self.id)
    size = self.optionValue\size()
    for index = 0, size - 1
      values\add(self.optionValue\get(index))
      values\add(self.optionItem\get(index))
    values\add(time)
    values\add(time)
    BasicOptionItemsEntityFactory.getInstance()\getBasicOptionItemsEntityInstance()\insert(values)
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
java_overload(BasicOptionItemsRequestHelper, 'insert', 0)
BasicOptionItemsRequestHelper.delete = =>
  jm_fn_4 = ->
    BasicOptionItemsEntityFactory.getInstance()\getBasicOptionItemsEntityInstance()\delete(self.id)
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
java_overload(BasicOptionItemsRequestHelper, 'delete', 0)
BasicOptionItemsRequestHelper.update = =>
  jm_fn_5 = ->
    success = 'Update Pricing Successful'
    values = self\getHashMap()
    BasicOptionItemsEntityFactory.getInstance()\getBasicOptionItemsEntityInstance()\update(values)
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
java_overload(BasicOptionItemsRequestHelper, 'update', 0)
return BasicOptionItemsRequestHelper

