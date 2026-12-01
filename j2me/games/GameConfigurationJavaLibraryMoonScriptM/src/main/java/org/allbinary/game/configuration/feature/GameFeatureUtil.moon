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
-- package org.allbinary.game.configuration.feature
GameFeatureUtil = {}
package.loaded['org.allbinary.game.configuration.feature.GameFeatureUtil'] = GameFeatureUtil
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
Enumeration = java_lazy('java.util.Enumeration')
ChoiceGroup = java_lazy('javax.microedition.lcdui.ChoiceGroup')
TsUtil = java_lazy('org.allbinary.TsUtil')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
StringMaker = java_lazy('org.allbinary.logic.string.StringMaker')
CommonLabels = java_lazy('org.allbinary.string.CommonLabels')
ABHashtable = java_lazy('org.allbinary.util.ABHashtable')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
EnumerationUtil = java_lazy('org.allbinary.util.EnumerationUtil')
HashtableUtil = java_lazy('org.allbinary.util.HashtableUtil')
Feature = java_lazy('org.allbinary.game.configuration.feature.Feature')
Features = java_lazy('org.allbinary.game.configuration.feature.Features')
GameFeatureChoiceGroups = java_lazy('org.allbinary.game.configuration.feature.GameFeatureChoiceGroups')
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
GameFeatureUtil.__index = GameFeatureUtil
GameFeatureUtil.className = 'GameFeatureUtil'
GameFeatureUtil.javaClassName = 'org.allbinary.game.configuration.feature.GameFeatureUtil'
GameFeatureUtil._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.tsUtil = TsUtil.getInstance()
  self.enumerationUtil = EnumerationUtil.getInstance()
  self.ON_GAME_FEATURE_CHANGE = 'onGameFeatureChange'
  self.GAME_FEATURE_CHANGED = 'Game Feature Changed: '
  return
GameFeatureUtil._jinit = (self) ->
  GameFeatureUtil._init_fields(self)
  return self
GameFeatureUtil.new = ->
  return GameFeatureUtil._jinit(setmetatable({}, GameFeatureUtil))
GameFeatureUtil.getInstance = ->
  return GameFeatureUtil.instance_f
GameFeatureUtil.setDefault = (choiceGroup) =>
  stringBuffer = StringMaker.new()
  METHOD_NAME = 'setDefault'
  SELECTED_ARRAY_RETURN = 'selectedArray_return['
  SELECTED_SEP = '] = '
  selectedArray_return = java_new_array(false, choiceGroup\size())
  total = choiceGroup\getSelectedFlags(selectedArray_return)
  stringBuffer\append('Multiple Total Choices: ')
  stringBuffer\appendint(total)
  self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
  features = Features.getInstance()
  for index = 0, (selectedArray_return.n or (#selectedArray_return)) - 1
    isSelected = selectedArray_return[index + 1]
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(SELECTED_ARRAY_RETURN)
    stringBuffer\appendint(index)
    stringBuffer\append(SELECTED_SEP)
    stringBuffer\appendboolean(isSelected)
    self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
    selectedChoiceLabel = choiceGroup\getString(index)
    gameFeature = Feature.getInstance(selectedChoiceLabel)
    if features\isDefault(gameFeature)
      features\add(gameFeature)
      choiceGroup\setSelectedIndex(index, true)
    else
      features\remove(gameFeature)
      choiceGroup\setSelectedIndex(index, false)
  return
GameFeatureUtil.updateMultiple = (choiceGroup) =>
  stringBuffer = StringMaker.new()
  METHOD_NAME = 'updateMultiple'
  SELECTED_ARRAY_RETURN = 'selectedArray_return['
  SELECTED_SEP = '] = '
  selectedArray_return = java_new_array(false, choiceGroup\size())
  total = choiceGroup\getSelectedFlags(selectedArray_return)
  stringBuffer\append('Multiple Total Choices: ')
  stringBuffer\appendint(total)
  self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
  features = Features.getInstance()
  for index = 0, (selectedArray_return.n or (#selectedArray_return)) - 1
    isSelected = selectedArray_return[index + 1]
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(SELECTED_ARRAY_RETURN)
    stringBuffer\appendint(index)
    stringBuffer\append(SELECTED_SEP)
    stringBuffer\appendboolean(isSelected)
    self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
    selectedChoiceLabel = choiceGroup\getString(index)
    gameFeature = Feature.getInstance(selectedChoiceLabel)
    if (not (isSelected)) and features\isFeature(gameFeature)
      features\remove(gameFeature)
    elseif isSelected and (not (features\isFeature(gameFeature)))
      features\add(gameFeature)
  return
GameFeatureUtil.updateExclusiveForChoiceGroup = (choiceGroup) =>
  stringBuffer = StringMaker.new()
  METHOD_NAME = 'updateExclusive'
  SELECTED_ARRAY_RETURN = 'selectedArray_return['
  SELECTED_SEP = '] = '
  selectedArray_return = java_new_array(false, choiceGroup\size())
  total = choiceGroup\getSelectedFlags(selectedArray_return)
  stringBuffer\append('Exclusive Total Choices: 1==')
  stringBuffer\appendint(total)
  self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
  for index = 0, (selectedArray_return.n or (#selectedArray_return)) - 1
    isSelected = selectedArray_return[index + 1]
    stringBuffer\delete(0, stringBuffer\length())
    stringBuffer\append(SELECTED_ARRAY_RETURN)
    stringBuffer\appendint(index)
    stringBuffer\append(SELECTED_SEP)
    stringBuffer\appendboolean(isSelected)
    self.logUtil\putF(tostring(stringBuffer), self, METHOD_NAME)
    if isSelected
      selectedChoiceLabel = choiceGroup\getString(index)
      self\updateExclusive(selectedChoiceLabel)
  return
GameFeatureUtil.isExclusive = (itemLabel) =>
  enumeration = GameFeatureChoiceGroups.getExclusiveInstance()\get()\keys()
  name = nil
  while self.enumerationUtil\hasMoreElements(enumeration)
    name = self.enumerationUtil\nextElement(enumeration)
    if rawequal(self.tsUtil\compareTo(itemLabel, name), 0)
      return true
  return false
GameFeatureUtil.updateExclusive = (selectedChoiceLabel) =>
  self.logUtil\putF(tostring(StringMaker.new()\append(CommonLabels.getInstance().ITEM_LABEL)\append(selectedChoiceLabel)), self, 'updateExclusive')
  gameFeature = Feature.getInstance(selectedChoiceLabel)
  hashtable = GameFeatureChoiceGroups.getExclusiveInstance()\get()
  objectArray = HashtableUtil.getInstance()\getKeysAsArray(hashtable)
  basicArrayList = nil
  anyType = nil
  size = (objectArray.n or (#objectArray))
  for index = 0, size - 1
    anyType = objectArray[index + 1]
    basicArrayList = hashtable\get(anyType)
    self\updateExclusiveList(gameFeature, basicArrayList)
  return
GameFeatureUtil.updateExclusiveList = (gameFeature, list) =>
  if list\contains(gameFeature)
    features = Features.getInstance()
    addIndex = list\indexOf(gameFeature)
    size = list\size()
    for index = 0, size - 1
      if not rawequal(addIndex, index)
        features\remove(list.objectArray[index + 1])
      else
        features\add(list.objectArray[index + 1])
  return
GameFeatureUtil.instance_f = GameFeatureUtil.new()
return GameFeatureUtil

