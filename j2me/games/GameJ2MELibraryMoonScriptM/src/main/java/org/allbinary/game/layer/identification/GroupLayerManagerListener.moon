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
-- package org.allbinary.game.layer.identification
GroupLayerManagerListener = {}
package.loaded['org.allbinary.game.layer.identification.GroupLayerManagerListener'] = GroupLayerManagerListener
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
Group = java_lazy('org.allbinary.game.identification.Group')
GroupInterfaceCompositeInterface = java_lazy('org.allbinary.game.identification.GroupInterfaceCompositeInterface')
AllBinaryLayer = java_lazy('org.allbinary.layer.AllBinaryLayer')
LayerManagerEvent = java_lazy('org.allbinary.layer.event.LayerManagerEvent')
LayerManagerEventHandler = java_lazy('org.allbinary.layer.event.LayerManagerEventHandler')
LayerManagerEventListener = require('org.allbinary.layer.event.LayerManagerEventListener')
ForcedLogUtil = java_lazy('org.allbinary.logic.communication.log.ForcedLogUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
AllBinaryEventObject = java_lazy('org.allbinary.logic.util.event.AllBinaryEventObject')
EventStrings = java_lazy('org.allbinary.logic.util.event.EventStrings')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
CommonSeps = java_lazy('org.allbinary.string.CommonSeps')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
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
  proxy = getmetatable(base)
  if type(proxy) == 'table' and rawget(proxy, '__jmodule')
    base = require(proxy.__jmodule)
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
java_overload = (class_jm, name, count, test, signature) ->
  parent = getmetatable(class_jm)
  base = parent and parent.__index
  if type(base) != 'table' or base == class_jm
    return
  override = rawget(class_jm, name)
  mangled = name .. '_j' .. count
  signatureKey = mangled .. '__jsignature'
  resolved = nil
  local resolve
  resolve = ->
    inherited = base[mangled]
    if inherited == nil
      plain = base[name]
      if plain != nil and plain != base[name .. '__jdispatcher']
        inherited = plain
    if inherited == nil or inherited == override
      return false
    if signature != nil
      current = base
      while type(current) == 'table'
        if rawget(current, mangled) != nil
          if rawget(current, signatureKey) == signature
            return false
          break
        up = getmetatable(current)
        up = up and up.__index
        if up == current
          up = nil
        current = up
    return inherited
  typed = (self, ...) ->
    if resolved == nil
      resolved = resolve()
    if resolved == false or test == nil or test(...)
      return override(self, ...)
    return resolved(self, ...)
  class_jm[mangled] = typed
  if signature != nil
    class_jm[signatureKey] = signature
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
GroupLayerManagerListener.__index = GroupLayerManagerListener
GroupLayerManagerListener.className = 'GroupLayerManagerListener'
GroupLayerManagerListener.javaClassName = 'org.allbinary.game.layer.identification.GroupLayerManagerListener'
setmetatable(GroupLayerManagerListener, {__index: LayerManagerEventListener})
GroupLayerManagerListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list_pGroupLayerManagerListener = BasicArrayListD.new()
  return
GroupLayerManagerListener.getInstance = ->
  return GroupLayerManagerListener.SINGLETON
GroupLayerManagerListener._jinit = (self) ->
  java_super_init(LayerManagerEventListener, self)
  GroupLayerManagerListener._init_fields(self)
  LayerManagerEventHandler.getInstance()\addListener(self)
  return self
GroupLayerManagerListener.new = (...) ->
  self = setmetatable({}, GroupLayerManagerListener)
  GroupLayerManagerListener._jinit(self, ...)
  return self
GroupLayerManagerListener.clear = =>
  groupList = nil
  size = self.list_pGroupLayerManagerListener\size()
  for index = size - 1, 0, -1
    groupList = self.list_pGroupLayerManagerListener.objectArray[index + 1]
    groupList\clear()
  return
java_overload(GroupLayerManagerListener, 'clear', 0, nil, '')
GroupLayerManagerListener.getGroupSizeFromInterface = (groupInterfaceCompositeInterface) =>
  groupInterfaceArray = groupInterfaceCompositeInterface\getGroupInterface()
  return self\getGroupSize(groupInterfaceArray[1])
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GroupInterfaceCompositeInterface'))
  java_overload(GroupLayerManagerListener, 'getGroupSizeFromInterface', 1, jm_fn_3, 'ClassOrInterfaceType:GroupInterfaceCompositeInterface')
GroupLayerManagerListener.getGroupSize = (groupInterface) =>
  id = groupInterface\getGroupId()
  return self\getGroupSizeById(id)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Group'))
  java_overload(GroupLayerManagerListener, 'getGroupSize', 1, jm_fn_4, 'ClassOrInterfaceType:Group')
GroupLayerManagerListener.getList = (groupInterface) =>
  id = groupInterface\getGroupId()
  return self\getListById(id)
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Group'))
  java_overload(GroupLayerManagerListener, 'getList', 1, jm_fn_5, 'ClassOrInterfaceType:Group')
GroupLayerManagerListener.getListById = (groupId) =>
  groupList = self.list_pGroupLayerManagerListener.objectArray[groupId + 1]
  return groupList
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GroupLayerManagerListener, 'getListById', 1, jm_fn_6, 'INT:')
GroupLayerManagerListener.getGroupSizeById = (groupId) =>
  groupList = self.list_pGroupLayerManagerListener.objectArray[groupId + 1]
  size = groupList\size()
  return size
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GroupLayerManagerListener, 'getGroupSizeById', 1, jm_fn_7, 'INT:')
GroupLayerManagerListener.areAllOtherGroupsEmpty = (groupInterface) =>
  id = groupInterface\getGroupId()
  size = self.list_pGroupLayerManagerListener\size()
  for index = size - 1, 0, -1
    if not rawequal(id, index)
      groupSize = self\getGroupSizeById(index)
      if not rawequal(groupSize, 0)
        self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Group Size: ')\appendint(groupSize)), self, 'areAllOtherGroupsEmpty')
        return false
  return true
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Group'))
  java_overload(GroupLayerManagerListener, 'areAllOtherGroupsEmpty', 1, jm_fn_8, 'ClassOrInterfaceType:Group')
GroupLayerManagerListener.isIdInList = (id, excludeGroupList) =>
  size = excludeGroupList\size()
  groupInterfaceArray = nil
  groupInterface = nil
  groupId = 0
  for index = size - 1, 0, -1
    groupInterfaceArray = excludeGroupList.objectArray[index + 1]
    size2 = (groupInterfaceArray.n or (#groupInterfaceArray))
    for index2 = 0, size2 - 1
      groupInterface = groupInterfaceArray[index2 + 1]
      groupId = groupInterface\getGroupId()
      if rawequal(groupId, id)
        return true
  return false
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(GroupLayerManagerListener, 'isIdInList', 2, jm_fn_9, 'INT:,ClassOrInterfaceType:BasicArrayList')
GroupLayerManagerListener.areAllOtherGroupsLessThan = (excludeGroupList, maxSize) =>
  size = self.list_pGroupLayerManagerListener\size()
  for index = size - 1, 0, -1
    if not (self\isIdInList(index, excludeGroupList))
      groupSize = self\getGroupSizeById(index)
      if groupSize >= maxSize
        return false
  return true
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and type(java_a2) == 'number'
  java_overload(GroupLayerManagerListener, 'areAllOtherGroupsLessThan', 2, jm_fn_10, 'ClassOrInterfaceType:BasicArrayList,INT:')
GroupLayerManagerListener.init = (total) =>
  while self.list_pGroupLayerManagerListener\size() <= (((total + 1) + 0x80000000 & 0xFFFFFFFF) - 0x80000000)
    self.list_pGroupLayerManagerListener\add(BasicArrayListD.new())
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GroupLayerManagerListener, 'init', 1, jm_fn_11, 'INT:')
GroupLayerManagerListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(GroupLayerManagerListener, 'onEvent', 1, jm_fn_12, 'ClassOrInterfaceType:AllBinaryEventObject')
GroupLayerManagerListener.onCreateLayerManagerEvent = (layerManagerEvent) =>
  layerInterface = layerManagerEvent\getLayerInterface()
  groupInterfaceArray = layerInterface\getGroupInterface()
  size = (groupInterfaceArray.n or (#groupInterfaceArray))
  id = 0
  groupList = nil
  for index = 0, size - 1
    id = groupInterfaceArray[index + 1]\getGroupId()
    groupList = self.list_pGroupLayerManagerListener.objectArray[id + 1]
    if rawequal(groupList, nil)
      self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('id: ')\appendint(id)), self, 'onCreateLayerManagerEvent')
    if not (groupList\contains(layerInterface))
      groupList\add(layerInterface)
    else
      nil
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManagerEvent'))
  java_overload(GroupLayerManagerListener, 'onCreateLayerManagerEvent', 1, jm_fn_13, 'ClassOrInterfaceType:LayerManagerEvent')
GroupLayerManagerListener.onDeleteLayerManagerEvent = (layerManagerEvent) =>
  layerInterface = layerManagerEvent\getLayerInterface()
  groupInterfaceArray = layerInterface\getGroupInterface()
  size = (groupInterfaceArray.n or (#groupInterfaceArray))
  id = 0
  groupList = nil
  for index = 0, size - 1
    id = groupInterfaceArray[index + 1]\getGroupId()
    groupList = self.list_pGroupLayerManagerListener.objectArray[id + 1]
    groupList\remove(layerInterface)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManagerEvent'))
  java_overload(GroupLayerManagerListener, 'onDeleteLayerManagerEvent', 1, jm_fn_14, 'ClassOrInterfaceType:LayerManagerEvent')
GroupLayerManagerListener.log = =>
  stringBuffer = StringMaker.new()
  GROUP = 'Group: '
  SPACE = CommonSeps.getInstance().SPACE
  TOTAL_LABEL = CommonLabels.getInstance().TOTAL_LABEL
  size = self.list_pGroupLayerManagerListener\size()
  for index = size - 1, 0, -1
    groupList = self.list_pGroupLayerManagerListener.objectArray[index + 1]
    stringBuffer\append(GROUP)
    stringBuffer\appendint(index)
    stringBuffer\append(SPACE)
    stringBuffer\append(TOTAL_LABEL)
    stringBuffer\appendint(groupList\size())
    stringBuffer\append(SPACE)
  self.logUtil\putF(require('allbinary_java').to_string(stringBuffer), self, 'log')
  return
java_overload(GroupLayerManagerListener, 'log', 0, nil, '')
GroupLayerManagerListener.SINGLETON = GroupLayerManagerListener.new()
return GroupLayerManagerListener

