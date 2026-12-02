-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2006 AllBinary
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
-- package org.allbinary.game.input.form
CompositeRTSFormInput = {}
package.loaded['org.allbinary.game.input.form.CompositeRTSFormInput'] = CompositeRTSFormInput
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
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
Group = java_lazy('org.allbinary.game.identification.Group')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
BasicGeographicMap = java_lazy('org.allbinary.media.graphics.geography.map.BasicGeographicMap')
GeographicMapCompositeInterface = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
RTSFormInput = require('org.allbinary.game.input.form.RTSFormInput')
UnitRTSFormInput = java_lazy('org.allbinary.game.input.form.UnitRTSFormInput')
WaypointRTSFormInput = java_lazy('org.allbinary.game.input.form.WaypointRTSFormInput')
local java_new_array
java_new_array = (default, size, ...) ->
  array = {n: size}
  for index = 1, size
    if select('#', ...) > 0
      array[index] = java_new_array(default, ...)
    else
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
local java_super
java_super = (class_jm, name, count) ->
  mangled = name .. '_j' .. count
  current = class_jm
  while type(current) == 'table'
    method = rawget(current, mangled)
    if method != nil
      return method
    method = rawget(current, name)
    if method != nil and method != rawget(current, name .. '__jdispatcher')
      return method
    parent = getmetatable(current)
    index = parent and parent.__index
    if index == current
      index = nil
    current = index
  return class_jm[name]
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
CompositeRTSFormInput.__index = CompositeRTSFormInput
CompositeRTSFormInput.className = 'CompositeRTSFormInput'
CompositeRTSFormInput.javaClassName = 'org.allbinary.game.input.form.CompositeRTSFormInput'
setmetatable(CompositeRTSFormInput, {__index: RTSFormInput})
CompositeRTSFormInput._init_fields = =>
  if self.rtsFormInputArray == nil
    self.rtsFormInputArray = nil
  if self.itemIndex == nil
    self.itemIndex = nil
  if self.isPrimaryWaypointCreator == nil
    self.isPrimaryWaypointCreator = false
  return
CompositeRTSFormInput._jinit = (self, groupInterface, isPrimaryWaypointCreator, itemIndex) ->
  java_super_init(RTSFormInput, self, groupInterface)
  CompositeRTSFormInput._init_fields(self)
  self.itemIndex = itemIndex
  self.isPrimaryWaypointCreator = isPrimaryWaypointCreator
  self.rtsFormInputArray = java_new_array(nil, 2)
  self.rtsFormInputArray[1] = WaypointRTSFormInput.new(self.groupInterfaceArray, isPrimaryWaypointCreator)
  self.rtsFormInputArray[2] = UnitRTSFormInput.new(self.groupInterfaceArray)
  return self
CompositeRTSFormInput.new = (...) ->
  self = setmetatable({}, CompositeRTSFormInput)
  CompositeRTSFormInput._jinit(self, ...)
  return self
CompositeRTSFormInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  java_super(RTSFormInput, 'setAllBinaryGameLayerManager', 1)(self, allBinaryGameLayerManager)
  geographicMapCompositeInterface = allBinaryGameLayerManager
  geographicMapInterface = geographicMapCompositeInterface\getGeographicMapInterface()[1]
  size = (self.rtsFormInputArray.n or (#self.rtsFormInputArray))
  for index = 0, size - 1
    self.rtsFormInputArray[index + 1]\setAllBinaryGameLayerManager(allBinaryGameLayerManager)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'AllBinaryGameLayerManager'))
  java_overload(CompositeRTSFormInput, 'setAllBinaryGameLayerManager', 1, jm_fn_3)
CompositeRTSFormInput.processAtPoint = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) =>
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  index = scrollSelectionForm\getSelectedIndexForPoint(point)
  if self\isStickyItemSelected() and rawequal(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    if self\getSelectedStickyItemIndex() <= self.itemIndex[1]
      self.rtsFormInputArray[1]\processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
  elseif index > self.itemIndex[1]
    self.rtsFormInputArray[2]\processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
  return
do
  jm_fn_4 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'GPoint'))
  java_overload(CompositeRTSFormInput, 'processAtPoint', 4, jm_fn_4)
CompositeRTSFormInput.processGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) =>
  commonStrings = CommonStrings.getInstance()
  self.logUtil\putF(require('allbinary_java').to_string(require('allbinary_java').to_string(CommonLabels.getInstance().INDEX_LABEL + index) .. require('allbinary_java').to_string(' > ')) .. require('allbinary_java').to_string(self.itemIndex[1]), self, commonStrings.PROCESS)
  if self\isStickyItemSelected() and rawequal(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())
    if self\getSelectedStickyItemIndex() <= self.itemIndex[1]
      self.rtsFormInputArray[1]\processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
  elseif index > self.itemIndex[1]
    self.rtsFormInputArray[2]\processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
  return
do
  jm_fn_5 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'ABCustomItem')) and type(java_a5) == 'number'
  java_overload(CompositeRTSFormInput, 'processGameSpecific', 5, jm_fn_5)
CompositeRTSFormInput.processSticky = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) =>
  return self.rtsFormInputArray[1]\processSticky(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
do
  jm_fn_6 = (java_a1, java_a2, java_a3, java_a4) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'GPoint'))
  java_overload(CompositeRTSFormInput, 'processSticky', 4, jm_fn_6)
CompositeRTSFormInput.processStickyGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) =>
  self.rtsFormInputArray[1]\processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
  return
do
  jm_fn_7 = (java_a1, java_a2, java_a3, java_a4, java_a5) ->
    return true and (java_a1 == nil or java_is(java_a1, 'CollidableDestroyableDamageableLayer')) and (java_a2 == nil or java_is(java_a2, 'RTSPlayerLayerInterface')) and (java_a3 == nil or java_is(java_a3, 'AllBinaryLayerManager')) and (java_a4 == nil or java_is(java_a4, 'ABCustomItem')) and type(java_a5) == 'number'
  java_overload(CompositeRTSFormInput, 'processStickyGameSpecific', 5, jm_fn_7)
CompositeRTSFormInput.getSelectedStickyItemIndex = =>
  return self.rtsFormInputArray[1]\getSelectedStickyItemIndex()
java_overload(CompositeRTSFormInput, 'getSelectedStickyItemIndex', 0)
CompositeRTSFormInput.isStickyItemSelected = =>
  return self.rtsFormInputArray[1]\isStickyItemSelected()
java_overload(CompositeRTSFormInput, 'isStickyItemSelected', 0)
CompositeRTSFormInput.setStickyItemSelected = (stickyItemSelected) =>
  self.rtsFormInputArray[1]\setStickyItemSelected(stickyItemSelected)
  return
do
  jm_fn_8 = (java_a1) ->
    return true and type(java_a1) == 'boolean'
  java_overload(CompositeRTSFormInput, 'setStickyItemSelected', 1, jm_fn_8)
CompositeRTSFormInput.getSelectedStickyItem = =>
  return self.rtsFormInputArray[1]\getSelectedStickyItem()
java_overload(CompositeRTSFormInput, 'getSelectedStickyItem', 0)
CompositeRTSFormInput.setSelectedStickyItem = (selectedStickyItem) =>
  self.rtsFormInputArray[1]\setSelectedStickyItem(selectedStickyItem)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'ABCustomItem'))
  java_overload(CompositeRTSFormInput, 'setSelectedStickyItem', 1, jm_fn_9)
return CompositeRTSFormInput

