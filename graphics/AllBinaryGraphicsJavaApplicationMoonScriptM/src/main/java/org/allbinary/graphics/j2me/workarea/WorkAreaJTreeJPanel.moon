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
-- package org.allbinary.graphics.j2me.workarea
WorkAreaJTreeJPanel = {}
package.loaded['org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel'] = WorkAreaJTreeJPanel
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
JTree = java_lazy('javax.swing.JTree')
DefaultMutableTreeNode = java_lazy('javax.swing.tree.DefaultMutableTreeNode')
MutableTreeNode = java_lazy('javax.swing.tree.MutableTreeNode')
TreePath = java_lazy('javax.swing.tree.TreePath')
CanvasTreeLabel = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel')
MyCanvasEvent = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent')
MyCanvasEventService = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService')
MyCanvasEventSource = java_lazy('org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource')
MyGraphicItemEvent = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent')
MyGraphicItemEventService = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService')
MyGraphicItemEventSource = java_lazy('org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource')
LogUtil = java_lazy('org.allbinary.logic.communication.log.LogUtil')
CommonStrings = java_lazy('org.allbinary.string.CommonStrings')
BasicArrayList = java_lazy('org.allbinary.util.BasicArrayList')
BasicArrayListD = java_lazy('org.allbinary.util.BasicArrayListD')
GridLayout = java_lazy('java.awt.GridLayout')
MouseAdapter = java_lazy('java.awt.event.MouseAdapter')
MouseEvent = java_lazy('java.awt.event.MouseEvent')
JMenuItem = java_lazy('javax.swing.JMenuItem')
JPanel = java_lazy('javax.swing.JPanel')
JPopupMenu = java_lazy('javax.swing.JPopupMenu')
JScrollPane = java_lazy('javax.swing.JScrollPane')
PopupMenuEvent = java_lazy('javax.swing.event.PopupMenuEvent')
PopupMenuListener = java_lazy('javax.swing.event.PopupMenuListener')
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    parent = getmetatable(metatable)
    metatable = parent and parent.__index
  return false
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
WorkAreaJTreeJPanel.__index = WorkAreaJTreeJPanel
WorkAreaJTreeJPanel.className = 'WorkAreaJTreeJPanel'
WorkAreaJTreeJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel'
setmetatable(WorkAreaJTreeJPanel, {__index: JPanel})
WorkAreaJTreeJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings = CommonStrings.getInstance()
  if self.rootTreeNode == nil
    self.rootTreeNode = nil
  if self.workAreaJTree == nil
    self.workAreaJTree = nil
  if self.highlightedBasicArrayList == nil
    self.highlightedBasicArrayList = nil
  if self.copyJMenuItem == nil
    self.copyJMenuItem = nil
  if self.deleteJMenuItem == nil
    self.deleteJMenuItem = nil
  if self.itemJPopupMenu == nil
    self.itemJPopupMenu = nil
  if self.itemJScrollPane1 == nil
    self.itemJScrollPane1 = nil
  if self.rotateJMenuItem == nil
    self.rotateJMenuItem = nil
  if self.workAreaPropertiesJPanel == nil
    self.workAreaPropertiesJPanel = nil
  return
WorkAreaJTreeJPanel._jinit = (self, workAreaName) ->
  java_super_init(JPanel, self)
  WorkAreaJTreeJPanel._init_fields(self)
  self\initComponents()
  self.rootTreeNode = DefaultMutableTreeNode.new(workAreaName)
  self.workAreaPropertiesJPanel\removeAll()
  self\updateTree()
  self.highlightedBasicArrayList = BasicArrayListD.new()
  return self
WorkAreaJTreeJPanel.new = (...) ->
  self = setmetatable({}, WorkAreaJTreeJPanel)
  WorkAreaJTreeJPanel._jinit(self, ...)
  return self
WorkAreaJTreeJPanel.add = (treeNode) =>
  self.rootTreeNode\add(treeNode)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'add', 1, jm_fn_3)
WorkAreaJTreeJPanel.updateTree = =>
  self.workAreaJTree = JTree.new(self.rootTreeNode)
  jm_fn_4 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.workAreaJTreeMousePressed and self or java_outer_self)\workAreaJTreeMousePressed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_5)
    return o
  self.workAreaJTree\addMouseListener((jm_fn_4)())
  self.workAreaPropertiesJPanel\removeAll()
  self.workAreaPropertiesJPanel\add(self.workAreaJTree)
  return
java_overload(WorkAreaJTreeJPanel, 'updateTree', 0)
WorkAreaJTreeJPanel.getNode_j1_1 = (treePathArray) =>
  basicArrayList = BasicArrayListD.new()
  if not rawequal(treePathArray, nil)
    for index = 0, (treePathArray.n or (#treePathArray)) - 1
      basicArrayList\add(self\getNode(treePathArray[index + 1]))
  return basicArrayList
WorkAreaJTreeJPanel.getNode_j1_2 = (treePath) =>
  if not rawequal(treePath, nil)
    obj = treePath\getPath()
    if not rawequal(obj, nil)
      node = obj[(obj.n or (#obj)) - 1 + 1]
      return node
  return nil
WorkAreaJTreeJPanel.getNode = (...) =>
  count = select('#', ...)
  if count == 1
    return self\getNode_j1(...)
  parent = getmetatable(WorkAreaJTreeJPanel).__index
  if parent.getNode
    return parent.getNode(self, ...)
  error('No method getNode takes ' .. count .. ' arguments')
  return
WorkAreaJTreeJPanel.getNode__jdispatcher = WorkAreaJTreeJPanel.getNode
WorkAreaJTreeJPanel.getNode_j1 = (...) =>
  java_a1 = ...
  if true and (java_a1 == nil or (type(java_a1) == 'table' and getmetatable(java_a1) == nil and java_a1.jt == nil and (java_a1[1] == nil or type(java_a1[1]) == 'table')))
    return WorkAreaJTreeJPanel.getNode_j1_1(self, ...)
  return WorkAreaJTreeJPanel.getNode_j1_2(self, ...)
WorkAreaJTreeJPanel.deselectAll = =>
  size = self.highlightedBasicArrayList\size()
  self.logUtil\putF(require('allbinary_java').to_string('size: ') .. require('allbinary_java').to_string(size), self, 'deselectAll')
  for index = 0, size - 1
    node = self.highlightedBasicArrayList\get(index)
    MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.DESELECT, node)))
  self.highlightedBasicArrayList\clear()
  return
java_overload(WorkAreaJTreeJPanel, 'deselectAll', 0)
WorkAreaJTreeJPanel.selectGraphicItem = (node) =>
  self.highlightedBasicArrayList\add(node)
  MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.SELECT, node)))
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DefaultMutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'selectGraphicItem', 1, jm_fn_6)
WorkAreaJTreeJPanel.removeGraphicItem = (node) =>
  MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.DELETE, node)))
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DefaultMutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'removeGraphicItem', 1, jm_fn_7)
WorkAreaJTreeJPanel.removeCanvas = (node) =>
  MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.DELETE, node)))
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DefaultMutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'removeCanvas', 1, jm_fn_8)
WorkAreaJTreeJPanel.remove = (treePath) =>
  node = self\getNode(treePath)
  if not rawequal(node, nil)
    if java_instanceof(node\getUserObject(), CanvasTreeLabel)
      self\removeCanvas(node)
    else
      self\removeGraphicItem(node)
  parent = node\getParent()
  parent\remove(node)
  return
do
  jm_fn_9 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TreePath'))
  java_overload(WorkAreaJTreeJPanel, 'remove', 1, jm_fn_9)
WorkAreaJTreeJPanel.copy_j0 = =>
  treePath = self.workAreaJTree\getSelectionPath()
  self\copy(treePath)
  self\updateTree()
  self\expand()
  self\repaint()
  return
WorkAreaJTreeJPanel.copy_j1 = (treePath) =>
  node = self\getNode(treePath)
  if not rawequal(node, nil)
    if java_instanceof(node\getUserObject(), CanvasTreeLabel)
      MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.DUPLICATE, node)))
    else
      MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.DUPLICATE, node)))
  return
WorkAreaJTreeJPanel.copy = (...) =>
  count = select('#', ...)
  if count == 0
    return self\copy_j0(...)
  if count == 1
    return self\copy_j1(...)
  parent = getmetatable(WorkAreaJTreeJPanel).__index
  if parent.copy
    return parent.copy(self, ...)
  error('No method copy takes ' .. count .. ' arguments')
  return
WorkAreaJTreeJPanel.copy__jdispatcher = WorkAreaJTreeJPanel.copy
WorkAreaJTreeJPanel.rotate = (treePath, angle) =>
  node = self\getNode(treePath)
  if not rawequal(node, nil)
    if java_instanceof(node\getUserObject(), CanvasTreeLabel)
      MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.ROTATE, angle, node)))
    else
      MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.ROTATE, angle, node)))
  return
do
  jm_fn_10 = (java_a1, java_a2) ->
    return true and (java_a1 == nil or java_is(java_a1, 'TreePath')) and type(java_a2) == 'number'
  java_overload(WorkAreaJTreeJPanel, 'rotate', 2, jm_fn_10)
WorkAreaJTreeJPanel.getRootTreeNode = =>
  return self.rootTreeNode
java_overload(WorkAreaJTreeJPanel, 'getRootTreeNode', 0)
WorkAreaJTreeJPanel.expand_j0 = =>
  self.workAreaJTree\expandRow(0)
  self.workAreaJTree\expandRow(1)
  return
WorkAreaJTreeJPanel.expand_j1 = (treePath) =>
  self.workAreaJTree\expandPath(treePath)
  return
WorkAreaJTreeJPanel.expand = (...) =>
  count = select('#', ...)
  if count == 0
    return self\expand_j0(...)
  if count == 1
    return self\expand_j1(...)
  parent = getmetatable(WorkAreaJTreeJPanel).__index
  if parent.expand
    return parent.expand(self, ...)
  error('No method expand takes ' .. count .. ' arguments')
  return
WorkAreaJTreeJPanel.expand__jdispatcher = WorkAreaJTreeJPanel.expand
WorkAreaJTreeJPanel.initComponents = =>
  self.itemJPopupMenu = JPopupMenu.new()
  self.deleteJMenuItem = JMenuItem.new()
  self.copyJMenuItem = JMenuItem.new()
  self.rotateJMenuItem = JMenuItem.new()
  self.itemJScrollPane1 = JScrollPane.new()
  self.workAreaPropertiesJPanel = JPanel.new()
  jm_fn_11 = ->
    java_outer_self = self
    o = PopupMenuListener.new and PopupMenuListener.new() or setmetatable({}, {__index: PopupMenuListener})
    o.popupMenuCanceled = (evt) =>
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
    java_overload(o, 'popupMenuCanceled', 1, jm_fn_12)
    o.popupMenuWillBecomeInvisible = (evt) =>
      (self.itemJPopupMenuPopupMenuWillBecomeInvisible and self or java_outer_self)\itemJPopupMenuPopupMenuWillBecomeInvisible(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
    java_overload(o, 'popupMenuWillBecomeInvisible', 1, jm_fn_13)
    o.popupMenuWillBecomeVisible = (evt) =>
      (self.itemJPopupMenuPopupMenuWillBecomeVisible and self or java_outer_self)\itemJPopupMenuPopupMenuWillBecomeVisible(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
    java_overload(o, 'popupMenuWillBecomeVisible', 1, jm_fn_14)
    return o
  self.itemJPopupMenu\addPopupMenuListener((jm_fn_11)())
  self.deleteJMenuItem\setText('Delete')
  jm_fn_15 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.deleteJMenuItemMousePressed and self or java_outer_self)\deleteJMenuItemMousePressed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_16)
    return o
  self.deleteJMenuItem\addMouseListener((jm_fn_15)())
  self.itemJPopupMenu\add(self.deleteJMenuItem)
  self.copyJMenuItem\setText('Copy')
  jm_fn_17 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.copyJMenuItemMousePressed and self or java_outer_self)\copyJMenuItemMousePressed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_18)
    return o
  self.copyJMenuItem\addMouseListener((jm_fn_17)())
  self.itemJPopupMenu\add(self.copyJMenuItem)
  self.rotateJMenuItem\setText('Rotate 45*')
  jm_fn_19 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.rotateJMenuItemMousePressed and self or java_outer_self)\rotateJMenuItemMousePressed(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_20)
    return o
  self.rotateJMenuItem\addMouseListener((jm_fn_19)())
  self.itemJPopupMenu\add(self.rotateJMenuItem)
  self\setLayout(GridLayout.new(1, 1))
  jm_fn_21 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.workAreaPropertiesJPanelMousePressed and self or java_outer_self)\workAreaPropertiesJPanelMousePressed(evt)
      return
    jm_fn_22 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_22)
    return o
  self.workAreaPropertiesJPanel\addMouseListener((jm_fn_21)())
  self.workAreaPropertiesJPanel\setLayout(GridLayout.new(1, 0))
  self.itemJScrollPane1\setViewportView(self.workAreaPropertiesJPanel)
  self\add(self.itemJScrollPane1)
  return
java_overload(WorkAreaJTreeJPanel, 'initComponents', 0)
WorkAreaJTreeJPanel.rotateJMenuItemMousePressed = (evt) =>
  jm_fn_23 = ->
    treePath = self.workAreaJTree\getSelectionPath()
    self\rotate(treePath, 45)
    self\updateTree()
    self\expand()
    self\repaint()
    return
  try_ok, try_error, try_value = pcall(jm_fn_23)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'rotateJMenuItemMousePressed', e)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'rotateJMenuItemMousePressed', 1, jm_fn_24)
WorkAreaJTreeJPanel.workAreaJTreeMousePressed = (evt) =>
  jm_fn_25 = ->
    selectedTreePathArray = self.workAreaJTree\getSelectionPaths()
    list = self\getNode(selectedTreePathArray)
    if list\size() > 0
      if rawequal((evt\getModifiers() & evt.BUTTON3_MASK), evt.BUTTON3_MASK)
        for index = 0, (selectedTreePathArray.n or (#selectedTreePathArray)) - 1
          defaultMutableTreeNode = list\get(index)
          if java_instanceof(defaultMutableTreeNode\getUserObject(), CanvasTreeLabel)
            self.itemJPopupMenu\show(self, evt\getX(), evt\getY())
          else
            self.itemJPopupMenu\show(self, evt\getX(), evt\getY())
      if rawequal((evt\getModifiers() & evt.BUTTON1_MASK), evt.BUTTON1_MASK)
        self\deselectAll()
        for index = 0, (selectedTreePathArray.n or (#selectedTreePathArray)) - 1
          defaultMutableTreeNode = list\get(index)
          if java_instanceof(defaultMutableTreeNode\getUserObject(), CanvasTreeLabel)
            MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.SELECT, defaultMutableTreeNode)))
          else
            self\selectGraphicItem(defaultMutableTreeNode)
    return
  try_ok, try_error, try_value = pcall(jm_fn_25)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'workAreaJTreeMousePressed', e)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'workAreaJTreeMousePressed', 1, jm_fn_26)
WorkAreaJTreeJPanel.itemJPopupMenuPopupMenuWillBecomeInvisible = (evt) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
  java_overload(WorkAreaJTreeJPanel, 'itemJPopupMenuPopupMenuWillBecomeInvisible', 1, jm_fn_27)
WorkAreaJTreeJPanel.itemJPopupMenuPopupMenuWillBecomeVisible = (evt) =>
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
  java_overload(WorkAreaJTreeJPanel, 'itemJPopupMenuPopupMenuWillBecomeVisible', 1, jm_fn_28)
WorkAreaJTreeJPanel.copyJMenuItemMousePressed = (evt) =>
  jm_fn_29 = ->
    self\copy()
    return
  try_ok, try_error, try_value = pcall(jm_fn_29)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'copyJMenuItemMousePressed', e)
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'copyJMenuItemMousePressed', 1, jm_fn_30)
WorkAreaJTreeJPanel.deleteJMenuItemMousePressed = (evt) =>
  jm_fn_31 = ->
    selectedTreePathArray = self.workAreaJTree\getSelectionPaths()
    for index = 0, (selectedTreePathArray.n or (#selectedTreePathArray)) - 1
      treePath = selectedTreePathArray[index + 1]
      self\remove(treePath)
      self\updateTree()
      self\expand()
      self\repaint()
    return
  try_ok, try_error, try_value = pcall(jm_fn_31)
  if not try_ok
    e = try_error
    if type(e) != 'table'
      e = require('java.lang.RuntimeException').new(tostring(e))
    self.logUtil\put(self.commonStrings.EXCEPTION, self, 'deleteJMenuItemMousePressed', e)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'deleteJMenuItemMousePressed', 1, jm_fn_32)
WorkAreaJTreeJPanel.workAreaPropertiesJPanelMousePressed = (evt) =>
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'workAreaPropertiesJPanelMousePressed', 1, jm_fn_33)
return WorkAreaJTreeJPanel

