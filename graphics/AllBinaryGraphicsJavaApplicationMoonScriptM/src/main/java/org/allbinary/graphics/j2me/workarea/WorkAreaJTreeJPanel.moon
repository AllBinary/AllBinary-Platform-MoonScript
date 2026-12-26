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
local java_instanceof_interface
java_instanceof_interface = (interface, wanted, depth) ->
  interface = java_real(interface)
  if interface == wanted
    return true
  if type(interface) != 'table' or depth > 32
    return false
  interfaces = rawget(interface, 'java_interfaces')
  if interfaces != nil
    for _, each in pairs(interfaces())
      if java_instanceof_interface(each, wanted, depth + 1)
        return true
  return false
local java_instanceof
java_instanceof = (object, class_jm) ->
  class_jm = java_real(class_jm)
  metatable = getmetatable(object)
  while metatable
    if metatable == class_jm
      return true
    interfaces = rawget(metatable, 'java_interfaces')
    if interfaces != nil
      for _, each in pairs(interfaces())
        if java_instanceof_interface(each, class_jm, 0)
          return true
    parent = getmetatable(metatable)
    metatable = parent and java_real(parent.__index)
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
WorkAreaJTreeJPanel.__index = WorkAreaJTreeJPanel
WorkAreaJTreeJPanel.className = 'WorkAreaJTreeJPanel'
WorkAreaJTreeJPanel.javaClassName = 'org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel'
setmetatable(WorkAreaJTreeJPanel, {__index: JPanel})
WorkAreaJTreeJPanel._init_fields = =>
  self.logUtil = LogUtil.getInstance()
  self.commonStrings_pWorkAreaJTreeJPanel = CommonStrings.getInstance()
  if self.rootTreeNode_pWorkAreaJTreeJPanel == nil
    self.rootTreeNode_pWorkAreaJTreeJPanel = nil
  if self.workAreaJTree_pWorkAreaJTreeJPanel == nil
    self.workAreaJTree_pWorkAreaJTreeJPanel = nil
  if self.highlightedBasicArrayList_pWorkAreaJTreeJPanel == nil
    self.highlightedBasicArrayList_pWorkAreaJTreeJPanel = nil
  if self.copyJMenuItem_pWorkAreaJTreeJPanel == nil
    self.copyJMenuItem_pWorkAreaJTreeJPanel = nil
  if self.deleteJMenuItem_pWorkAreaJTreeJPanel == nil
    self.deleteJMenuItem_pWorkAreaJTreeJPanel = nil
  if self.itemJPopupMenu_pWorkAreaJTreeJPanel == nil
    self.itemJPopupMenu_pWorkAreaJTreeJPanel = nil
  if self.itemJScrollPane1_pWorkAreaJTreeJPanel == nil
    self.itemJScrollPane1_pWorkAreaJTreeJPanel = nil
  if self.rotateJMenuItem_pWorkAreaJTreeJPanel == nil
    self.rotateJMenuItem_pWorkAreaJTreeJPanel = nil
  if self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel == nil
    self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel = nil
  return
WorkAreaJTreeJPanel._jinit = (self, workAreaName) ->
  java_super_init(JPanel, self)
  WorkAreaJTreeJPanel._init_fields(self)
  self\initComponents()
  self.rootTreeNode_pWorkAreaJTreeJPanel = DefaultMutableTreeNode.new(workAreaName)
  self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel\removeAll()
  self\updateTree()
  self.highlightedBasicArrayList_pWorkAreaJTreeJPanel = BasicArrayListD.new()
  return self
WorkAreaJTreeJPanel.new = (...) ->
  self = setmetatable({}, WorkAreaJTreeJPanel)
  WorkAreaJTreeJPanel._jinit(self, ...)
  return self
WorkAreaJTreeJPanel.add = (treeNode) =>
  self.rootTreeNode_pWorkAreaJTreeJPanel\add(treeNode)
  return
do
  jm_fn_3 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'add', 1, jm_fn_3, 'ClassOrInterfaceType:MutableTreeNode')
WorkAreaJTreeJPanel.updateTree = =>
  self.workAreaJTree_pWorkAreaJTreeJPanel = JTree.new(self.rootTreeNode_pWorkAreaJTreeJPanel)
  jm_fn_4 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.workAreaJTreeMousePressed and self or java_outer_self)\workAreaJTreeMousePressed(evt)
      return
    jm_fn_5 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_5, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.workAreaJTree_pWorkAreaJTreeJPanel\addMouseListener((jm_fn_4)())
  self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel\removeAll()
  self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel\add(self.workAreaJTree_pWorkAreaJTreeJPanel)
  return
java_overload(WorkAreaJTreeJPanel, 'updateTree', 0, nil, '')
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
  size = self.highlightedBasicArrayList_pWorkAreaJTreeJPanel\size()
  self.logUtil\putF('size: ' .. require('allbinary_java').to_string(size), self, 'deselectAll')
  for index = 0, size - 1
    node = self.highlightedBasicArrayList_pWorkAreaJTreeJPanel\get(index)
    MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.DESELECT, node)))
  self.highlightedBasicArrayList_pWorkAreaJTreeJPanel\clear()
  return
java_overload(WorkAreaJTreeJPanel, 'deselectAll', 0, nil, '')
WorkAreaJTreeJPanel.selectGraphicItem = (node) =>
  self.highlightedBasicArrayList_pWorkAreaJTreeJPanel\add(node)
  MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.SELECT, node)))
  return
do
  jm_fn_6 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DefaultMutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'selectGraphicItem', 1, jm_fn_6, 'ClassOrInterfaceType:DefaultMutableTreeNode')
WorkAreaJTreeJPanel.removeGraphicItem = (node) =>
  MyGraphicItemEventService.fire(MyGraphicItemEvent.new(MyGraphicItemEventSource.new(MyGraphicItemEventService.DELETE, node)))
  return
do
  jm_fn_7 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DefaultMutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'removeGraphicItem', 1, jm_fn_7, 'ClassOrInterfaceType:DefaultMutableTreeNode')
WorkAreaJTreeJPanel.removeCanvas = (node) =>
  MyCanvasEventService.fire(MyCanvasEvent.new(MyCanvasEventSource.new(MyCanvasEventService.DELETE, node)))
  return
do
  jm_fn_8 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'DefaultMutableTreeNode'))
  java_overload(WorkAreaJTreeJPanel, 'removeCanvas', 1, jm_fn_8, 'ClassOrInterfaceType:DefaultMutableTreeNode')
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
  java_overload(WorkAreaJTreeJPanel, 'remove', 1, jm_fn_9, 'ClassOrInterfaceType:TreePath')
WorkAreaJTreeJPanel.copy_j0 = =>
  treePath = self.workAreaJTree_pWorkAreaJTreeJPanel\getSelectionPath()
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
  angle = angle + 0.0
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
  java_overload(WorkAreaJTreeJPanel, 'rotate', 2, jm_fn_10, 'ClassOrInterfaceType:TreePath,DOUBLE:')
WorkAreaJTreeJPanel.getRootTreeNode = =>
  return self.rootTreeNode_pWorkAreaJTreeJPanel
java_overload(WorkAreaJTreeJPanel, 'getRootTreeNode', 0, nil, '')
WorkAreaJTreeJPanel.expand_j0 = =>
  self.workAreaJTree_pWorkAreaJTreeJPanel\expandRow(0)
  self.workAreaJTree_pWorkAreaJTreeJPanel\expandRow(1)
  return
WorkAreaJTreeJPanel.expand_j1 = (treePath) =>
  self.workAreaJTree_pWorkAreaJTreeJPanel\expandPath(treePath)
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
  self.itemJPopupMenu_pWorkAreaJTreeJPanel = JPopupMenu.new()
  self.deleteJMenuItem_pWorkAreaJTreeJPanel = JMenuItem.new()
  self.copyJMenuItem_pWorkAreaJTreeJPanel = JMenuItem.new()
  self.rotateJMenuItem_pWorkAreaJTreeJPanel = JMenuItem.new()
  self.itemJScrollPane1_pWorkAreaJTreeJPanel = JScrollPane.new()
  self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel = JPanel.new()
  jm_fn_11 = ->
    java_outer_self = self
    o = PopupMenuListener.new and PopupMenuListener.new() or setmetatable({}, {__index: PopupMenuListener})
    o.popupMenuCanceled = (evt) =>
      return
    jm_fn_12 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
    java_overload(o, 'popupMenuCanceled', 1, jm_fn_12, 'ClassOrInterfaceType:PopupMenuEvent')
    o.popupMenuWillBecomeInvisible = (evt) =>
      (self.itemJPopupMenuPopupMenuWillBecomeInvisible and self or java_outer_self)\itemJPopupMenuPopupMenuWillBecomeInvisible(evt)
      return
    jm_fn_13 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
    java_overload(o, 'popupMenuWillBecomeInvisible', 1, jm_fn_13, 'ClassOrInterfaceType:PopupMenuEvent')
    o.popupMenuWillBecomeVisible = (evt) =>
      (self.itemJPopupMenuPopupMenuWillBecomeVisible and self or java_outer_self)\itemJPopupMenuPopupMenuWillBecomeVisible(evt)
      return
    jm_fn_14 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
    java_overload(o, 'popupMenuWillBecomeVisible', 1, jm_fn_14, 'ClassOrInterfaceType:PopupMenuEvent')
    return o
  self.itemJPopupMenu_pWorkAreaJTreeJPanel\addPopupMenuListener((jm_fn_11)())
  self.deleteJMenuItem_pWorkAreaJTreeJPanel\setText('Delete')
  jm_fn_15 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.deleteJMenuItemMousePressed and self or java_outer_self)\deleteJMenuItemMousePressed(evt)
      return
    jm_fn_16 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_16, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.deleteJMenuItem_pWorkAreaJTreeJPanel\addMouseListener((jm_fn_15)())
  self.itemJPopupMenu_pWorkAreaJTreeJPanel\add(self.deleteJMenuItem_pWorkAreaJTreeJPanel)
  self.copyJMenuItem_pWorkAreaJTreeJPanel\setText('Copy')
  jm_fn_17 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.copyJMenuItemMousePressed and self or java_outer_self)\copyJMenuItemMousePressed(evt)
      return
    jm_fn_18 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_18, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.copyJMenuItem_pWorkAreaJTreeJPanel\addMouseListener((jm_fn_17)())
  self.itemJPopupMenu_pWorkAreaJTreeJPanel\add(self.copyJMenuItem_pWorkAreaJTreeJPanel)
  self.rotateJMenuItem_pWorkAreaJTreeJPanel\setText('Rotate 45*')
  jm_fn_19 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.rotateJMenuItemMousePressed and self or java_outer_self)\rotateJMenuItemMousePressed(evt)
      return
    jm_fn_20 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_20, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.rotateJMenuItem_pWorkAreaJTreeJPanel\addMouseListener((jm_fn_19)())
  self.itemJPopupMenu_pWorkAreaJTreeJPanel\add(self.rotateJMenuItem_pWorkAreaJTreeJPanel)
  self\setLayout(GridLayout.new(1, 1))
  jm_fn_21 = ->
    java_outer_self = self
    o = MouseAdapter.new and MouseAdapter.new() or setmetatable({}, {__index: MouseAdapter})
    o.mousePressed = (evt) =>
      (self.workAreaPropertiesJPanelMousePressed and self or java_outer_self)\workAreaPropertiesJPanelMousePressed(evt)
      return
    jm_fn_22 = (java_a1) ->
      return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
    java_overload(o, 'mousePressed', 1, jm_fn_22, 'ClassOrInterfaceType:MouseEvent')
    return o
  self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel\addMouseListener((jm_fn_21)())
  self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel\setLayout(GridLayout.new(1, 0))
  self.itemJScrollPane1_pWorkAreaJTreeJPanel\setViewportView(self.workAreaPropertiesJPanel_pWorkAreaJTreeJPanel)
  self\add(self.itemJScrollPane1_pWorkAreaJTreeJPanel)
  return
java_overload(WorkAreaJTreeJPanel, 'initComponents', 0, nil, '')
WorkAreaJTreeJPanel.rotateJMenuItemMousePressed = (evt) =>
  jm_fn_23 = ->
    treePath = self.workAreaJTree_pWorkAreaJTreeJPanel\getSelectionPath()
    self\rotate(treePath, 45)
    self\updateTree()
    self\expand()
    self\repaint()
    return
  try_ok, try_error, try_value = pcall(jm_fn_23)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pWorkAreaJTreeJPanel.EXCEPTION, self, 'rotateJMenuItemMousePressed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_24 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'rotateJMenuItemMousePressed', 1, jm_fn_24, 'ClassOrInterfaceType:MouseEvent')
WorkAreaJTreeJPanel.workAreaJTreeMousePressed = (evt) =>
  jm_fn_25 = ->
    selectedTreePathArray = self.workAreaJTree_pWorkAreaJTreeJPanel\getSelectionPaths()
    list = self\getNode(selectedTreePathArray)
    if list\size() > 0
      if rawequal((evt\getModifiers() & evt.BUTTON3_MASK), evt.BUTTON3_MASK)
        for index = 0, (selectedTreePathArray.n or (#selectedTreePathArray)) - 1
          defaultMutableTreeNode = list\get(index)
          if java_instanceof(defaultMutableTreeNode\getUserObject(), CanvasTreeLabel)
            self.itemJPopupMenu_pWorkAreaJTreeJPanel\show(self, evt\getX(), evt\getY())
          else
            self.itemJPopupMenu_pWorkAreaJTreeJPanel\show(self, evt\getX(), evt\getY())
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
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pWorkAreaJTreeJPanel.EXCEPTION, self, 'workAreaJTreeMousePressed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_26 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'workAreaJTreeMousePressed', 1, jm_fn_26, 'ClassOrInterfaceType:MouseEvent')
WorkAreaJTreeJPanel.itemJPopupMenuPopupMenuWillBecomeInvisible = (evt) =>
  return
do
  jm_fn_27 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
  java_overload(WorkAreaJTreeJPanel, 'itemJPopupMenuPopupMenuWillBecomeInvisible', 1, jm_fn_27, 'ClassOrInterfaceType:PopupMenuEvent')
WorkAreaJTreeJPanel.itemJPopupMenuPopupMenuWillBecomeVisible = (evt) =>
  return
do
  jm_fn_28 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'PopupMenuEvent'))
  java_overload(WorkAreaJTreeJPanel, 'itemJPopupMenuPopupMenuWillBecomeVisible', 1, jm_fn_28, 'ClassOrInterfaceType:PopupMenuEvent')
WorkAreaJTreeJPanel.copyJMenuItemMousePressed = (evt) =>
  jm_fn_29 = ->
    self\copy()
    return
  try_ok, try_error, try_value = pcall(jm_fn_29)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pWorkAreaJTreeJPanel.EXCEPTION, self, 'copyJMenuItemMousePressed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_30 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'copyJMenuItemMousePressed', 1, jm_fn_30, 'ClassOrInterfaceType:MouseEvent')
WorkAreaJTreeJPanel.deleteJMenuItemMousePressed = (evt) =>
  jm_fn_31 = ->
    selectedTreePathArray = self.workAreaJTree_pWorkAreaJTreeJPanel\getSelectionPaths()
    for index = 0, (selectedTreePathArray.n or (#selectedTreePathArray)) - 1
      treePath = selectedTreePathArray[index + 1]
      self\remove(treePath)
      self\updateTree()
      self\expand()
      self\repaint()
    return
  try_ok, try_error, try_value = pcall(jm_fn_31)
  if not try_ok
    try_error = require('allbinary_java').throwable(try_error)
    if require('allbinary_java').catches(try_error, 'Exception')
      try_ok = true
      e = try_error
      self.logUtil\put(self.commonStrings_pWorkAreaJTreeJPanel.EXCEPTION, self, 'deleteJMenuItemMousePressed', e)
  if not try_ok
    error(try_error, 0)
  return
do
  jm_fn_32 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'deleteJMenuItemMousePressed', 1, jm_fn_32, 'ClassOrInterfaceType:MouseEvent')
WorkAreaJTreeJPanel.workAreaPropertiesJPanelMousePressed = (evt) =>
  return
do
  jm_fn_33 = (java_a1) ->
    return true and (java_a1 == nil or java_is(java_a1, 'MouseEvent'))
  java_overload(WorkAreaJTreeJPanel, 'workAreaPropertiesJPanelMousePressed', 1, jm_fn_33, 'ClassOrInterfaceType:MouseEvent')
return WorkAreaJTreeJPanel

