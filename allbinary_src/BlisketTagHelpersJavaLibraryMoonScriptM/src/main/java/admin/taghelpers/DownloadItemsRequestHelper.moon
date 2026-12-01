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
DownloadItemsRequestHelper = {}
package.loaded['admin.taghelpers.DownloadItemsRequestHelper'] = DownloadItemsRequestHelper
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
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
PageContext = java_lazy('javax.servlet.jsp.PageContext')
AbTagData = java_lazy('admin.tags.AbTagData')
DownloadableItem = java_lazy('org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem')
DownloadItemsEntityFactory = java_lazy('org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
HelperTag = java_lazy('tags.HelperTag')
DownloadableInventoryItemView = java_lazy('views.admin.inventory.download.DownloadableInventoryItemView')
LogConfigTypeFactory = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory')
LogConfigTypes = java_lazy('org.allbinary.logic.communication.log.config.type.LogConfigTypes')
ModifyTable = require('admin.taghelpers.ModifyTable')
InventoryItemViewParentTagHelper = java_lazy('admin.taghelpers.InventoryItemViewParentTagHelper')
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
DownloadItemsRequestHelper.__index = DownloadItemsRequestHelper
DownloadItemsRequestHelper.className = 'DownloadItemsRequestHelper'
DownloadItemsRequestHelper.javaClassName = 'admin.taghelpers.DownloadItemsRequestHelper'
setmetatable(DownloadItemsRequestHelper, {__index: ModifyTable})
DownloadItemsRequestHelper._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  if self.downloadableItem == nil
    self.downloadableItem = nil
  return
DownloadItemsRequestHelper._jinit = (self, hashMap, pageContext) ->
  java_super_init(ModifyTable, self)
  DownloadItemsRequestHelper._init_fields(self)
  inventoryTag = hashMap\get(AbTagData.PARENT)
  inventoryItemViewParentTagHelper = InventoryItemViewParentTagHelper.getInstance()
  downloadableInventoryItemView = inventoryItemViewParentTagHelper\getDownloadableInventoryItemView(inventoryTag)
  self.downloadableItem = downloadableInventoryItemView\getDownloadableItem()
  return self
DownloadItemsRequestHelper.new = (...) ->
  self = setmetatable({}, DownloadItemsRequestHelper)
  DownloadItemsRequestHelper._jinit(self, ...)
  return self
DownloadItemsRequestHelper.insert = =>
  jm_fn_3 = ->
    vector = self.downloadableItem\toVector()
    DownloadItemsEntityFactory.getInstance()\getDownloadItemsEntityInstance()\insert(vector)
    success = require('allbinary_java').to_string(require('allbinary_java').to_string('Successfully inserted ') .. require('allbinary_java').to_string(self.downloadableItem\getId())) .. require('allbinary_java').to_string(' into downloaditems table')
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
    error = require('allbinary_java').to_string(require('allbinary_java').to_string('Failed to insert ') .. require('allbinary_java').to_string(self.downloadableItem\getId())) .. require('allbinary_java').to_string(' into downloaditems table')
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'inserts()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DownloadItemsRequestHelper, 'insert', 0)
DownloadItemsRequestHelper.delete = =>
  jm_fn_4 = ->
    DownloadItemsEntityFactory.getInstance()\getDownloadItemsEntityInstance()\delete(self.downloadableItem\getId())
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
java_overload(DownloadItemsRequestHelper, 'delete', 0)
DownloadItemsRequestHelper.update = =>
  jm_fn_5 = ->
    success = 'Update Successful'
    values = self.downloadableItem\toHashMap()
    DownloadItemsEntityFactory.getInstance()\getDownloadItemsEntityInstance()\update(values)
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGS)
      self.logUtil\putF(require('allbinary_java').to_string(self.downloadableItem\getId() + CommonSeps.getInstance().SPACE) .. require('allbinary_java').to_string(success), self, 'update()')
    do
      return '__jreturn', success
    return
  try_ok, try_error, try_value = pcall(jm_fn_5)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    error = require('allbinary_java').to_string('Failed to update: ') .. require('allbinary_java').to_string(self.downloadableItem\getId())
    if LogConfigTypes.LOGGING\contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)
      self.logUtil\put(self.commonStrings.EXCEPTION, self, 'update()', e)
    return error
  if try_ok and try_error == '__jreturn'
    return try_value
  return
java_overload(DownloadItemsRequestHelper, 'update', 0)
return DownloadItemsRequestHelper

