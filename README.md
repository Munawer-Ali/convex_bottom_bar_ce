# convex_bottom_bar_ce

[![pub package](https://img.shields.io/pub/v/convex_bottom_bar_ce.svg)](https://pub.dev/packages/convex_bottom_bar_ce)

<p align="center"><img src="https://github.com/hacktons/convex_bottom_bar/raw/master/doc/preview.png" alt="ConvexAppBar preview"></p>

A maintained fork of [convex_bottom_bar](https://pub.dev/packages/convex_bottom_bar) by Chaobin Wu (hacktons). The last convex_bottom_bar release is 3.2.0 from January 2023. Same API.

**Switching from convex_bottom_bar:** change the dependency to `convex_bottom_bar_ce: ^3.3.3` and imports to `package:convex_bottom_bar_ce/convex_bottom_bar.dart`. Nothing else changes.

**What's fixed in this fork**
- Long tab labels no longer cause "A RenderFlex overflowed" errors; they stay on one line and end with an ellipsis
- Changing `initialActiveIndex` from the parent (for example from a `PageView` or your state management) now moves the active tab, no `GlobalKey` needed
- Tabs are announced as buttons with their label and selected state by VoiceOver/TalkBack (thanks to PR #219 by Maurizio Pinotti)
- No deprecated `Matrix4.translate`; Dart 3, current Flutter

The official BottomAppBar can only display a notch FAB with an app bar, and sometimes we need a convex FAB. BottomAppBar and NotchShape's implementation inspires this ConvexAppBar.


Here are some supported style:

|             **fixed**             |            **react**             |      **badge chip**       |
|:---------------------------------:|:--------------------------------:|:-------------------------:|
|     ![](doc/appbar-fixed.gif)     |    ![](doc/appbar-react.gif)     | ![](doc/appbar-badge.gif) |
|          **fixedCircle**          |         **reactCircle**          |         **flip**          |
| ![](doc/appbar-fixed-circle.gif)  | ![](doc/appbar-react-circle.gif) | ![](doc/appbar-flip.gif)  |
|            **textIn**             |            **titled**            |       **tab image**       |
|    ![](doc/appbar-textIn.gif)     |    ![](doc/appbar-titled.gif)    | ![](doc/appbar-image.gif) |
|            **button**             |         **fixed corner**         |                           |
| ![](doc/appbar-single-button.png) | ![](doc/appbar-corner-fixed.png) |                           |

<img src="https://raw.githubusercontent.com/Munawer-Ali/convex_bottom_bar_ce/master/screenshots/convex_bottom_bar.png" width="360" alt="ConvexAppBar in react, fixed circle and flip styles with badges" />

## How to use
Typically ConvexAppBar can work with `Scaffold` by setup its `bottomNavigationBar`.

The `ConvexAppBar` has two constructors. The `ConvexAppBar()` will use the default style to simplify the tab creation.

Add this to your package's pubspec.yaml file, use the latest version [![Pub](https://img.shields.io/pub/v/convex_bottom_bar.svg)](https://pub.dartlang.org/packages/convex_bottom_bar):

```yaml
dependencies:
  convex_bottom_bar_ce: ^3.3.3
```

```dart
import 'package:convex_bottom_bar_ce/convex_bottom_bar.dart';

Scaffold(
  bottomNavigationBar: ConvexAppBar(
    items: [
      TabItem(icon: Icons.home, title: 'Home'),
      TabItem(icon: Icons.map, title: 'Discovery'),
      TabItem(icon: Icons.add, title: 'Add'),
      TabItem(icon: Icons.message, title: 'Message'),
      TabItem(icon: Icons.people, title: 'Profile'),
    ],
    onTap: (int i) => print('click index=$i'),
  )
);
```

**Flutter Version Support**  
As Flutter is developing fast. There can be breaking changes. We will be trying to support the
stable version and beta version through different package versions.

| **Stable Flutter Version** | **Package Version** |                                  **More**                                  |
|:--------------------------:|:-------------------:|:--------------------------------------------------------------------------:|
|          >=3.7.0           |       >=3.2.0       |   Since v3.7.0, the stable version changed the DefaultTabController api    |
|           >=1.20           |       >=2.4.0       |           Since v1.20, the stable version changed the Stack api            |
|           <1.20            |       <=2.3.0       | Support for stable version such as v1.17, v1.12 is not going to be updated |

## Features
* Provide multiple internal styles
* Ability to change the theme of AppBar
* Provide builder API to customize a new style
* Add badge on the tab menu
* Elegant transition animation
* Provide hook API to override some of the internal styles
* RTL support

## Table of contents

- [Theming](#theming)
- [Badge](#badge)
- [Single Button](#single-button)
- [Style Hook](#style-hook)
- [RTL Support](#rtl-support)
- [Custom Example](#custom-example)
- [FAQ](#faq)
- [Donate](#donate)

## Theming
The bar will use default style, you may want to theme it. Here are some supported attributes:

![](doc/appbar-theming.png)

| Attributes      | Description                                                                          |
|-----------------|--------------------------------------------------------------------------------------|
| backgroundColor | AppBar background                                                                    |
| gradient        | gradient will override backgroundColor                                               |
| height          | AppBar height                                                                        |
| color           | tab icon/text color                                                                  |
| activeColor     | tab icon/text color **when selected**                                                |
| curveSize       | size of the convex shape                                                             |
| top             | top edge of the convex shape relative to AppBar                                      |
| cornerRadius    | draw the background with topLeft and topRight corner; Only work with fixed tab style |
| style           | style to describe the convex shape: **fixed, fixedCircle, react, reactCircle**, ...  |
| chipBuilder     | custom badge builder, use **ConvexAppBar.badge** for default badge                   |

## Badge

If you need to add a badge on the tab, use the `ConvexAppBar.badge` to get it done. 

[![badge demo](doc/badge-demo-preview.gif)](doc/badge-demo.mp4 "badge demo")

```dart
ConvexAppBar.badge({0: '99+', 1: Icons.assistant_photo, 2: Colors.redAccent},
  items: [
    TabItem(icon: Icons.home, title: 'Home'),
    TabItem(icon: Icons.map, title: 'Discovery'),
    TabItem(icon: Icons.add, title: 'Add'),
  ],
  onTap: (int i) => print('click index=$i'),
);
```

The `badge()` method accepts an array of badges; The `badges` is a map with tab items. Each value of entry can be either `String`, `IconData`, `Color` or `Widget`. 

## Single Button

If you only need a single button, checkout the `ConvexButton`.

![button](doc/appbar-single-shape.png)

```dart
Scaffold(
  appBar: AppBar(title: const Text('ConvexButton Example')),
  body: Center(child: Text('count $count')),
  bottomNavigationBar: ConvexButton.fab(
    onTap: () => setState(() => count++),
  ),
);
```

## Style Hook
Hook for internal tab style. Unlike the `ConvexAppBar.builder`, you may want to update the tab style without defining a new tab style.

**Warning:**  
This hook is limited and can lead to `overflow broken` if the size you provide does not match with internal style.

```dart
StyleProvider(
  style: Style(),
  child: ConvexAppBar(
    initialActiveIndex: 1,
    height: 50,
    top: -30,
    curveSize: 100,
    style: TabStyle.fixedCircle,
    items: [
      TabItem(icon: Icons.link),
      TabItem(icon: Icons.import_contacts),
      TabItem(title: "2020", icon: Icons.work),
    ],
    backgroundColor: _tabBackgroundColor,
  ),
)
class Style extends StyleHook {
  @override
  double get activeIconSize => 40;

  @override
  double get activeIconMargin => 10;

  @override
  double get iconSize => 20;

  @override
  TextStyle textStyle(Color color) {
    return TextStyle(fontSize: 20, color: color);
  }
}
```

## RTL Support
RTL is supported internally, and if you define the TextDirection inside the app, the AppBar should work fine.
Both RTL and LTR can be configured through `Directionality`:
```dart
Directionality(
  textDirection: TextDirection.rtl,
  child: Scaffold(body:ConvexAppBar(/*TODO ...*/)),
)
```

## Custom Example

If the default style does not match your situation, try with `ConvexAppBar.builder()`, allowing you to custom nearly all the tab features.

```dart
Scaffold(
  bottomNavigationBar: ConvexAppBar.builder(
    count: 5,
    backgroundColor: Colors.blue,
    itemBuilder: Builder(),
  )
);

// user defined class
class Builder extends DelegateBuilder {
  @override
  Widget build(BuildContext context, int index, bool active) {
    return Text('TAB $index');
  }
}
```

Full custom example can be found at [example](example). 

## FAQ
Please file feature requests and bugs at the [issue tracker](https://github.com/hacktons/convex_bottom_bar/issues).

* [How to block tab event?](doc/how-to-block-tab-event.md)
* [Crash on flutter dev/beta channel](doc/issue-crash-on-flutter-dev-channel.md)
* [Change active tab index programmatically](doc/issue-change-active-tab-index.md)
* [Using an image instead of an icon for actionItem](doc/issue-image-for-actionitem.md)
* [Is there anyway to remove elevation in the bottom bar?](doc/issue-remove-elevation.md) 

## Donate
You like the package ? Buy me a coffee :)

[![ko-fi](doc/donate-kofi1.png)](https://ko-fi.com/hacktons)


## FAQ

**Is convex_bottom_bar still maintained?**
The last convex_bottom_bar release was 3.2.0 in January 2023. `convex_bottom_bar_ce` is a maintained fork with the same API.

**How do I change the active tab of ConvexAppBar from code?**
Pass your index as `initialActiveIndex` and update it with `setState` (or your state management); `convex_bottom_bar_ce` animates to the new tab. With a `TabController`, call `controller.animateTo(index)` as before.

**My tab label overflows. How do I fix it?**
In `convex_bottom_bar_ce` labels are limited to one line with an ellipsis. If you want two lines, give the bar more room with `height`.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/convex_bottom_bar_ce/issues).
