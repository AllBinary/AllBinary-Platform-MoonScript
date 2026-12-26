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
  if select('#', ...) > 0
    for index = 1, size
      array[index] = java_new_array(default, ...)
  else
    for index = 1, size
      array[index] = default
  return array
local java_typed_array
java_typed_array = (code, array) ->
  array.jt = code
  return array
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
RTSFormInput.__index = RTSFormInput
RTSFormInput.className = 'RTSFormInput'
RTSFormInput.javaClassName = 'org.allbinary.game.input.form.RTSFormInput'
RTSFormInput._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.groupCommonFactory_pRTSFormInput = GroupCommonFactory.getInstance()
  self.hashtable_pRTSFormInput = StdUtil.getInstance()\createHashtable()
  self.newUnconstructedRTSLayerInterfaceArray = java_new_array(nil, 7)
  if self.groupInterfaceArray == nil
    self.groupInterfaceArray = nil
  self.selectedGeographicCellPosition_pRTSFormInput = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
  if self.stickyItemSelected_pRTSFormInput == nil
    self.stickyItemSelected_pRTSFormInput = false
  if self.selectedStickyItemIndex_pRTSFormInput == nil
    self.selectedStickyItemIndex_pRTSFormInput = 0
  self.selectedStickyItem_pRTSFormInput = ABCustomItem.getNullInstance()
  return
RTSFormInput._jinit = (self, groupInterfaceArray) ->
  RTSFormInput._init_fields(self)
  size = (self.newUnconstructedRTSLayerInterfaceArray.n or (#self.newUnconstructedRTSLayerInterfaceArray))
  for index = 0, size - 1
    self.newUnconstructedRTSLayerInterfaceArray[index + 1] = CollidableDestroyableDamageableLayer.getNullInstance()
  self.groupInterfaceArray = groupInterfaceArray
  self.hashtable_pRTSFormInput\put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().DOWN)
  if not rawequal(groupInterfaceArray, nil)
    self.hashtable_pRTSFormInput\put(self.groupCommonFactory_pRTSFormInput.ID, groupInterfaceArray)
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
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Point: ')\append(StringUtil.getInstance()\toString(point))), self, 'getItemAt')
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  return scrollSelectionForm\getSelectedItem(point)
RTSFormInput.getIndexAt = (rtsPlayerLayerInterface, point) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Point: ')\append(StringUtil.getInstance()\toString(point))), self, 'getItemAt')
  scrollSelectionForm = rtsPlayerLayerInterface\getCurrentScrollSelectionForm()
  return scrollSelectionForm\getSelectedIndexForPoint(point)
RTSFormInput.getInstance = (layerManager, aItem, geographicMapCellPosition) =>
  item = aItem
  layerInterfaceFactoryInterface = item\getLayerInterfaceFactoryInterface()
  cellPoint = geographicMapCellPosition\getPoint()
  if not rawequal(layerInterfaceFactoryInterface, nil)
    self.hashtable_pRTSFormInput\put(AllBinaryGameLayerManager.ID, layerManager)
    return layerInterfaceFactoryInterface\getNextInstance(self\getHashtable(), cellPoint\getX(), cellPoint\getY(), cellPoint\getZ())
  return CollidableDestroyableDamageableLayer.getNullInstance()
RTSFormInput.getSelectedGeographicCellPosition = =>
  return self.selectedGeographicCellPosition_pRTSFormInput
RTSFormInput.setSelectedGeographicCellPosition = (selectedGeographicCellPosition) =>
  self.logUtil\putF(require('allbinary_java').to_string(StringMaker.new()\append('Selected GeographicMapCellPosition: ')\append(require('allbinary_java').to_string(selectedGeographicCellPosition))), self, 'setSelectedGeographicCellPosition')
  self.selectedGeographicCellPosition_pRTSFormInput = selectedGeographicCellPosition
  return
RTSFormInput.isStickyItemSelected = =>
  return self.stickyItemSelected_pRTSFormInput
RTSFormInput.setStickyItemSelected = (stickyItemSelected) =>
  self.stickyItemSelected_pRTSFormInput = stickyItemSelected
  return
RTSFormInput.getSelectedStickyItem = =>
  return self.selectedStickyItem_pRTSFormInput
RTSFormInput.setSelectedStickyItem = (selectedStickyItem) =>
  self.selectedStickyItem_pRTSFormInput = selectedStickyItem
  return
RTSFormInput.getSelectedStickyItemIndex = =>
  return self.selectedStickyItemIndex_pRTSFormInput
RTSFormInput.setSelectedStickyItemIndex = (selectedStickyItemIndex) =>
  self.selectedStickyItemIndex_pRTSFormInput = selectedStickyItemIndex
  return
RTSFormInput.getHashtable = =>
  return self.hashtable_pRTSFormInput
return RTSFormInput

