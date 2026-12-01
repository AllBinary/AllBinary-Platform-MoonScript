-- 
-- AllBinary Open License Version 1
-- Copyright (c) 2003 AllBinary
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
RTSFormInput = {}
package.loaded['org.allbinary.game.input.form.RTSFormInput'] = RTSFormInput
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
GroupCommonFactory = java_lazy('org.allbinary.game.identification.GroupCommonFactory')
RTSLayer = java_lazy('org.allbinary.game.layer.RTSLayer')
RTSPlayerLayerInterface = java_lazy('org.allbinary.game.layer.RTSPlayerLayerInterface')
LayerInterfaceFactoryImageItem = java_lazy('org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem')
ABCustomItem = java_lazy('org.allbinary.graphics.form.item.ABCustomItem')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
DirectionFactory = java_lazy('org.allbinary.direction.DirectionFactory')
Group = java_lazy('org.allbinary.game.identification.Group')
AllBinaryGameLayerManager = java_lazy('org.allbinary.game.layer.AllBinaryGameLayerManager')
CollidableDestroyableDamageableLayer = java_lazy('org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer')
GPoint = java_lazy('org.allbinary.graphics.GPoint')
ScrollSelectionForm = java_lazy('org.allbinary.graphics.form.ScrollSelectionForm')
AllBinaryLayerManager = java_lazy('org.allbinary.layer.AllBinaryLayerManager')
LayerInterfaceFactoryInterface = java_lazy('org.allbinary.layer.LayerInterfaceFactoryInterface')
StdUtil = java_lazy('org.allbinary.logic.StdUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
StringUtil = java_lazy('org.allbinary.logic.string.StringUtil')
GeographicMapCellPosition = java_lazy('org.allbinary.media.graphics.geography.map.GeographicMapCellPosition')
SimpleGeographicMapCellPositionFactory = java_lazy('org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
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
RTSFormInput.__index = RTSFormInput
RTSFormInput.className = 'RTSFormInput'
RTSFormInput.javaClassName = 'org.allbinary.game.input.form.RTSFormInput'
RTSFormInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.groupCommonFactory = GroupCommonFactory.getInstance()
  self.hashtable = StdUtil.getInstance()\createHashtable()
  self.newUnconstructedRTSLayerInterfaceArray = java_new_array(nil, 7)
  if self.groupInterfaceArray == nil
    self.groupInterfaceArray = nil
  self.selectedGeographicCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.stickyItemSelected == nil
    self.stickyItemSelected = false
  if self.selectedStickyItemIndex == nil
    self.selectedStickyItemIndex = 0
  self.selectedStickyItem = ABCustomItem.getNullInstance()
  return
RTSFormInput._jinit = (self, groupInterfaceArray) ->
  RTSFormInput._init_fields(self)
  size = (self.newUnconstructedRTSLayerInterfaceArray.n or (#self.newUnconstructedRTSLayerInterfaceArray))
  for index = 0, size - 1
    self.newUnconstructedRTSLayerInterfaceArray[index + 1] = CollidableDestroyableDamageableLayer.getNullInstance()
  self.groupInterfaceArray = groupInterfaceArray
  self.hashtable\put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN)
  if not rawequal(groupInterfaceArray, nil)
    self.hashtable\put(self.groupCommonFactory.ID, groupInterfaceArray)
  return self
RTSFormInput.new = (...) ->
  self = setmetatable({}, RTSFormInput)
  RTSFormInput._jinit(self, ...)
  return self
RTSFormInput.setAllBinaryGameLayerManager = (allBinaryGameLayerManager) =>
  return
RTSFormInput.processAtPoint = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) =>
  index = self\getIndexAt(rtsPlayerLayerInterface, point)
  if index < 0
    return
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  item = scrollSelectionForm\get(index)
  if rawequal(item, nil)
    return
  self\processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
  return
RTSFormInput.process = (layerManager) =>
  self\setAllBinaryGameLayerManager(layerManager)
  return
RTSFormInput.processGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) =>
  return
RTSFormInput.processSticky = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point) =>
  index = self\getIndexAt(rtsPlayerLayerInterface, point)
  if index < 0
    return false
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  item = scrollSelectionForm\get(index)
  if rawequal(item, nil)
    return false
  self\processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
  return true
RTSFormInput.processStickyGameSpecific = (associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index) =>
  return
RTSFormInput.getItemAt = (rtsPlayerLayerInterface, point) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Point: ')\append(StringUtil.getInstance()\toString(point))), self, 'getItemAt')
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  return scrollSelectionForm\getSelectedItem(point)
RTSFormInput.getIndexAt = (rtsPlayerLayerInterface, point) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Point: ')\append(StringUtil.getInstance()\toString(point))), self, 'getItemAt')
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  return scrollSelectionForm\getSelectedIndexForPoint(point)
RTSFormInput.getInstance = (layerManager, aItem, geographicMapCellPosition) =>
  item = aItem
  layerInterfaceFactoryInterface = item\getLayerInterfaceFactoryInterface()
  cellPoint = geographicMapCellPosition\getPoint()
  if not rawequal(layerInterfaceFactoryInterface, nil)
    self.hashtable\put(AllBinaryGameLayerManager.ID, layerManager)
    return layerInterfaceFactoryInterface\getNextInstance(self\getHashtable(), cellPoint\getX(), cellPoint\getY(), cellPoint\getZ())
  return CollidableDestroyableDamageableLayer.getNullInstance()
RTSFormInput.getSelectedGeographicCellPosition = =>
  return self.selectedGeographicCellPosition
RTSFormInput.setSelectedGeographicCellPosition = (selectedGeographicCellPosition) =>
  self.logUtil\putF(tostring(StringMaker.new()\append('Selected GeographicMapCellPosition: ')\append(tostring(selectedGeographicCellPosition))), self, 'setSelectedGeographicCellPosition')
  self.selectedGeographicCellPosition = selectedGeographicCellPosition
  return
RTSFormInput.isStickyItemSelected = =>
  return self.stickyItemSelected
RTSFormInput.setStickyItemSelected = (stickyItemSelected) =>
  self.stickyItemSelected = stickyItemSelected
  return
RTSFormInput.getSelectedStickyItem = =>
  return self.selectedStickyItem
RTSFormInput.setSelectedStickyItem = (selectedStickyItem) =>
  self.selectedStickyItem = selectedStickyItem
  return
RTSFormInput.getSelectedStickyItemIndex = =>
  return self.selectedStickyItemIndex
RTSFormInput.setSelectedStickyItemIndex = (selectedStickyItemIndex) =>
  self.selectedStickyItemIndex = selectedStickyItemIndex
  return
RTSFormInput.getHashtable = =>
  return self.hashtable
return RTSFormInput

