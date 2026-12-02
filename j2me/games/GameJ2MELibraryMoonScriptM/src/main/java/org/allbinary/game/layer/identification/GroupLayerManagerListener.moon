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
GroupLayerManagerListener.__index = GroupLayerManagerListener
GroupLayerManagerListener.className = 'GroupLayerManagerListener'
GroupLayerManagerListener.javaClassName = 'org.allbinary.game.layer.identification.GroupLayerManagerListener'
setmetatable(GroupLayerManagerListener, {__index: LayerManagerEventListener})
GroupLayerManagerListener._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.list = BasicArrayListD.new()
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
  size = self.list\size()
  for index = size - 1, 0, -1
    groupList = self.list.objectArray[index + 1]
    groupList\clear()
  return
java_overload(GroupLayerManagerListener, 'clear', 0)
GroupLayerManagerListener.getGroupSizeFromInterface = (groupInterfaceCompositeInterface) =>
  groupInterfaceArray = groupInterfaceCompositeInterface\getGroupInterface()
  return self\getGroupSize(groupInterfaceArray[1])
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'GroupInterfaceCompositeInterface'))
  java_overload(GroupLayerManagerListener, 'getGroupSizeFromInterface', 1, jm_fn_3)
GroupLayerManagerListener.getGroupSize = (groupInterface) =>
  id = java_int(groupInterface\getGroupId())
  return self\getGroupSizeById(id)
do
  jm_fn_4 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Group'))
  java_overload(GroupLayerManagerListener, 'getGroupSize', 1, jm_fn_4)
GroupLayerManagerListener.getList = (groupInterface) =>
  id = java_int(groupInterface\getGroupId())
  return self\getListById(id)
do
  jm_fn_5 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Group'))
  java_overload(GroupLayerManagerListener, 'getList', 1, jm_fn_5)
GroupLayerManagerListener.getListById = (groupId) =>
  groupList = self.list.objectArray[groupId + 1]
  return groupList
do
  jm_fn_6 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GroupLayerManagerListener, 'getListById', 1, jm_fn_6)
GroupLayerManagerListener.getGroupSizeById = (groupId) =>
  groupList = self.list.objectArray[groupId + 1]
  size = groupList\size()
  return size
do
  jm_fn_7 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GroupLayerManagerListener, 'getGroupSizeById', 1, jm_fn_7)
GroupLayerManagerListener.areAllOtherGroupsEmpty = (groupInterface) =>
  id = java_int(groupInterface\getGroupId())
  size = self.list\size()
  for index = size - 1, 0, -1
    if not rawequal(id, index)
      groupSize = self\getGroupSizeById(index)
      if not rawequal(groupSize, 0)
        self.logUtil\putF(tostring(StringMaker.new()\append('Group Size: ')\appendint(groupSize)), self, 'areAllOtherGroupsEmpty')
        return false
  return true
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'Group'))
  java_overload(GroupLayerManagerListener, 'areAllOtherGroupsEmpty', 1, jm_fn_8)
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
      groupId = java_int(groupInterface\getGroupId())
      if rawequal(groupId, id)
        return true
  return false
do
  jm_fn_9 = (java_a1, java_a2) ->
    return true and type(java_a1) == 'number' and (java_a2 == nil or java_is(java_a2, 'BasicArrayList'))
  java_overload(GroupLayerManagerListener, 'isIdInList', 2, jm_fn_9)
GroupLayerManagerListener.areAllOtherGroupsLessThan = (excludeGroupList, maxSize) =>
  size = self.list\size()
  for index = size - 1, 0, -1
    if not (self\isIdInList(index, excludeGroupList))
      groupSize = self\getGroupSizeById(index)
      if groupSize >= maxSize
        return false
  return true
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'BasicArrayList')) and type(java_a2) == 'number'
  java_overload(GroupLayerManagerListener, 'areAllOtherGroupsLessThan', 2, jm_fn_10)
GroupLayerManagerListener.init = (total) =>
  while self.list\size() <= total + 1
    self.list\add(BasicArrayListD.new())
  return
do
  jm_fn_11 = (java_a1) ->
    return true and type(java_a1) == 'number'
  java_overload(GroupLayerManagerListener, 'init', 1, jm_fn_11)
GroupLayerManagerListener.onEvent = (eventObject) =>
  ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, self)
  return
do
  jm_fn_12 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryEventObject'))
  java_overload(GroupLayerManagerListener, 'onEvent', 1, jm_fn_12)
GroupLayerManagerListener.onCreateLayerManagerEvent = (layerManagerEvent) =>
  layerInterface = layerManagerEvent\getLayerInterface()
  groupInterfaceArray = layerInterface\getGroupInterface()
  size = (groupInterfaceArray.n or (#groupInterfaceArray))
  id = 0
  groupList = nil
  for index = 0, size - 1
    id = java_int(groupInterfaceArray[index + 1]\getGroupId())
    groupList = self.list.objectArray[id + 1]
    if rawequal(groupList, nil)
      self.logUtil\putF(tostring(StringMaker.new()\append('id: ')\appendint(id)), self, 'onCreateLayerManagerEvent')
    if not (groupList\contains(layerInterface))
      groupList\add(layerInterface)
    else
      nil
  return
do
  jm_fn_13 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManagerEvent'))
  java_overload(GroupLayerManagerListener, 'onCreateLayerManagerEvent', 1, jm_fn_13)
GroupLayerManagerListener.onDeleteLayerManagerEvent = (layerManagerEvent) =>
  layerInterface = layerManagerEvent\getLayerInterface()
  groupInterfaceArray = layerInterface\getGroupInterface()
  size = (groupInterfaceArray.n or (#groupInterfaceArray))
  id = 0
  groupList = nil
  for index = 0, size - 1
    id = java_int(groupInterfaceArray[index + 1]\getGroupId())
    groupList = self.list.objectArray[id + 1]
    groupList\remove(layerInterface)
  return
do
  jm_fn_14 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'LayerManagerEvent'))
  java_overload(GroupLayerManagerListener, 'onDeleteLayerManagerEvent', 1, jm_fn_14)
GroupLayerManagerListener.log = =>
  stringBuffer = StringMaker.new()
  GROUP = 'Group: '
  SPACE = CommonSeps.getInstance().SPACE
  TOTAL_LABEL = CommonLabels.getInstance().TOTAL_LABEL
  size = self.list\size()
  for index = size - 1, 0, -1
    groupList = self.list.objectArray[index + 1]
    stringBuffer\append(GROUP)
    stringBuffer\appendint(index)
    stringBuffer\append(SPACE)
    stringBuffer\append(TOTAL_LABEL)
    stringBuffer\appendint(groupList\size())
    stringBuffer\append(SPACE)
  self.logUtil\putF(tostring(stringBuffer), self, 'log')
  return
java_overload(GroupLayerManagerListener, 'log', 0)
GroupLayerManagerListener.SINGLETON = GroupLayerManagerListener.new()
return GroupLayerManagerListener

