
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';



class MyElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final ButtonStyle? style;
  
 
  final Widget? child;
  
  final Widget? icon;
  final Widget? label;
  
  final bool _isIconVersion;


  const MyElevatedButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  })  : _isIconVersion = false,
        icon = null,
        label = null;

  const MyElevatedButton.icon({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.style,
  })  : _isIconVersion = true,
        child = null;

  @override
  Widget build(BuildContext context) {
    
    // Creiamo la funzione con la vibrazione (uguale per entrambi)
    final VoidCallback? wrappedOnPressed = onPressed == null 
        ? null 
        : () async {
             HapticFeedback.mediumImpact();
            onPressed!();
          };

    // Se stiamo usando la versione .icon, ritorniamo ElevatedButton.icon
    if (_isIconVersion) {
      return ElevatedButton.icon(
        onPressed: wrappedOnPressed,
        icon: icon!,
        label: label!,
        style: style,
      );
    }

    // Altrimenti, ritorniamo l'ElevatedButton normale
    return ElevatedButton(
      onPressed: wrappedOnPressed,
      style: style,
      child: child!,
    );
  }
}

//************************************************** */






// --- MY TEXT BUTTON ---
class MyTextButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onHover;
  final ValueChanged<bool>? onFocusChange;
  final ButtonStyle? style;
  final FocusNode? focusNode;
  final bool autofocus;
  final Clip clipBehavior;
  final WidgetStatesController? statesController;

  final Widget? child;
  final Widget? icon;
  final Widget? label;
  final bool _isIconVersion;

  const MyTextButton({
    super.key,
    required this.onPressed,
    this.onLongPress,
    this.onHover,
    this.onFocusChange,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.statesController,
    required this.child,
  })  : _isIconVersion = false,
        icon = null,
        label = null;

  const MyTextButton.icon({
    super.key,
    required this.onPressed,
    this.onLongPress,
    this.onHover,
    this.onFocusChange,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.statesController,
    required this.icon,
    required this.label,
  })  : _isIconVersion = true,
        child = null;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? wrappedOnPressed = onPressed == null
        ? null
        : () async {
             HapticFeedback.mediumImpact();
            onPressed!();
          };

    if (_isIconVersion) {
      return TextButton.icon(
        onPressed: wrappedOnPressed,
        onLongPress: onLongPress,
        onHover: onHover,
        onFocusChange: onFocusChange,
        style: style,
        focusNode: focusNode,
        autofocus: autofocus,
        clipBehavior: clipBehavior,
        statesController: statesController,
        icon: icon!,
        label: label!,
      );
    }

    return TextButton(
      onPressed: wrappedOnPressed,
      onLongPress: onLongPress,
      onHover: onHover,
      onFocusChange: onFocusChange,
      style: style,
      focusNode: focusNode,
      autofocus: autofocus,
      clipBehavior: clipBehavior,
      statesController: statesController,
      child: child!,
    );
  }
}


// --- MY FILLED BUTTON ---
class MyFilledButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final ValueChanged<bool>? onHover;
  final ValueChanged<bool>? onFocusChange;
  final ButtonStyle? style;
  final FocusNode? focusNode;
  final bool autofocus;
  final Clip clipBehavior;
  final WidgetStatesController? statesController;

  final Widget? child;
  final Widget? icon;
  final Widget? label;
  final bool _isIconVersion;

  const MyFilledButton({
    super.key,
    required this.onPressed,
    this.onLongPress,
    this.onHover,
    this.onFocusChange,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.statesController,
    required this.child,
  })  : _isIconVersion = false,
        icon = null,
        label = null;

  const MyFilledButton.icon({
    super.key,
    required this.onPressed,
    this.onLongPress,
    this.onHover,
    this.onFocusChange,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.clipBehavior = Clip.none,
    this.statesController,
    required this.icon,
    required this.label,
  })  : _isIconVersion = true,
        child = null;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? wrappedOnPressed = onPressed == null
        ? null
        : () async {
           HapticFeedback.mediumImpact();
            onPressed!();
          };

    if (_isIconVersion) {
      return FilledButton.icon(
        onPressed: wrappedOnPressed,
        onLongPress: onLongPress,
        onHover: onHover,
        onFocusChange: onFocusChange,
        style: style,
        focusNode: focusNode,
        autofocus: autofocus,
        clipBehavior: clipBehavior,
        statesController: statesController,
        icon: icon!,
        label: label!,
      );
    }

    return FilledButton(
      onPressed: wrappedOnPressed,
      onLongPress: onLongPress,
      onHover: onHover,
      onFocusChange: onFocusChange,
      style: style,
      focusNode: focusNode,
      autofocus: autofocus,
      clipBehavior: clipBehavior,
      statesController: statesController,
      child: child!,
    );
  }
}



//************************************************ */

// --- MY CHECKBOX ---
class MyCheckbox extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final bool tristate;
  final MouseCursor? mouseCursor;
  final Color? activeColor;
  final WidgetStateProperty<Color?>? fillColor;
  final Color? checkColor;
  final Color? focusColor;
  final Color? hoverColor;
  final WidgetStateProperty<Color?>? overlayColor;
  final double? splashRadius;
  final MaterialTapTargetSize? materialTapTargetSize;
  final VisualDensity? visualDensity;
  final FocusNode? focusNode;
  final bool autofocus;
  final OutlinedBorder? shape;
  final BorderSide? side;
  final bool isError;
  final String? semanticLabel;

  const MyCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.tristate = false,
    this.mouseCursor,
    this.activeColor,
    this.fillColor,
    this.checkColor,
    this.focusColor,
    this.hoverColor,
    this.overlayColor,
    this.splashRadius,
    this.materialTapTargetSize,
    this.visualDensity,
    this.focusNode,
    this.autofocus = false,
    this.shape,
    this.side,
    this.isError = false,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: value,
      tristate: tristate,
      mouseCursor: mouseCursor,
      activeColor: activeColor,
      fillColor: fillColor,
      checkColor: checkColor,
      focusColor: focusColor,
      hoverColor: hoverColor,
      overlayColor: overlayColor,
      splashRadius: splashRadius,
      materialTapTargetSize: materialTapTargetSize,
      visualDensity: visualDensity,
      focusNode: focusNode,
      autofocus: autofocus,
      shape: shape,
      side: side,
      isError: isError,
      semanticLabel: semanticLabel,
      onChanged: onChanged == null
          ? null
          : (bool? newValue) {
              HapticFeedback.mediumImpact();
              onChanged!(newValue);
            },
    );
  }
}


// --- MY ACTION CHIP ---
class MyActionChip extends StatelessWidget {
  final Widget label;
  final VoidCallback? onPressed;
  final Widget? avatar;
  final TextStyle? labelStyle;
  final EdgeInsetsGeometry? labelPadding;
  final double? pressElevation;
  final String? tooltip;
  final BorderSide? side;
  final OutlinedBorder? shape;
  final Clip clipBehavior;
  final FocusNode? focusNode;
  final bool autofocus;
  final WidgetStateProperty<Color?>? color;
  final Color? backgroundColor;
  final Color? disabledColor;
  final EdgeInsetsGeometry? padding;
  final VisualDensity? visualDensity;
  final MaterialTapTargetSize? materialTapTargetSize;
  final double? elevation;
  final Color? shadowColor;
  final Color? surfaceTintColor;
  final IconThemeData? iconTheme;

  const MyActionChip({
    super.key,
    required this.label,
    required this.onPressed,
    this.avatar,
    this.labelStyle,
    this.labelPadding,
    this.pressElevation,
    this.tooltip,
    this.side,
    this.shape,
    this.clipBehavior = Clip.none,
    this.focusNode,
    this.autofocus = false,
    this.color,
    this.backgroundColor,
    this.disabledColor,
    this.padding,
    this.visualDensity,
    this.materialTapTargetSize,
    this.elevation,
    this.shadowColor,
    this.surfaceTintColor,
    this.iconTheme,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: label,
      avatar: avatar,
      labelStyle: labelStyle,
      labelPadding: labelPadding,
      pressElevation: pressElevation,
      tooltip: tooltip,
      side: side,
      shape: shape,
      clipBehavior: clipBehavior,
      focusNode: focusNode,
      autofocus: autofocus,
      color: color,
      backgroundColor: backgroundColor,
      disabledColor: disabledColor,
      padding: padding,
      visualDensity: visualDensity,
      materialTapTargetSize: materialTapTargetSize,
      elevation: elevation,
      shadowColor: shadowColor,
      surfaceTintColor: surfaceTintColor,
      iconTheme: iconTheme,
      onPressed: onPressed == null
          ? null
          : () {
                HapticFeedback.mediumImpact();
              onPressed!();
            },
    );
  }
}

//******************************************************** */







class MyFilterChip extends StatelessWidget {
  final Widget label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  
  // Tutte le proprietà native esposte come nullable
  final Widget? avatar;
  final TextStyle? labelStyle;
  final EdgeInsetsGeometry? labelPadding;
  final double? pressElevation;
  final Color? disabledColor;
  final Color? selectedColor;
  final String? tooltip;
  final BorderSide? side;
  final OutlinedBorder? shape;
  final Clip? clipBehavior;
  final FocusNode? focusNode;
  final bool? autofocus;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final VisualDensity? visualDensity;
  final MaterialTapTargetSize? materialTapTargetSize;
  final double? elevation;
  final Color? shadowColor;
  final Color? surfaceTintColor;
  final IconThemeData? iconTheme;
  final Color? selectedShadowColor;
  final bool? showCheckmark;
  final Color? checkmarkColor;
  final ShapeBorder? avatarBorder;
  
  // Nota: Usa WidgetStateProperty se sei su Flutter 3.22 o superiore,
  // altrimenti mantieni MaterialStateProperty
  final WidgetStateProperty<Color?>? color; 

  const MyFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.avatar,
    this.labelStyle,
    this.labelPadding,
    this.pressElevation,
    this.disabledColor,
    this.selectedColor,
    this.tooltip,
    this.side,
    this.shape,
    this.clipBehavior,
    this.focusNode,
    this.autofocus,
    this.backgroundColor,
    this.padding,
    this.visualDensity,
    this.materialTapTargetSize,
    this.elevation,
    this.shadowColor,
    this.surfaceTintColor,
    this.iconTheme,
    this.selectedShadowColor,
    this.showCheckmark,
    this.checkmarkColor,
    this.avatarBorder,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      // Proprietà principali
      label: label,
      selected: selected,
      onSelected: onSelected == null
          ? null
          : (bool newValue) {
              // Vibrazione integrata
             HapticFeedback.mediumImpact();
              onSelected!(newValue);
            },
            
      // Mappatura di tutte le altre proprietà
      avatar: avatar,
      labelStyle: labelStyle,
      labelPadding: labelPadding,
      pressElevation: pressElevation,
      disabledColor: disabledColor,
      selectedColor: selectedColor,
      tooltip: tooltip,
      side: side,
      shape: shape,
      clipBehavior: clipBehavior ?? Clip.none,
      focusNode: focusNode,
      autofocus: autofocus ?? false,
      backgroundColor: backgroundColor,
      padding: padding,
      visualDensity: visualDensity,
      materialTapTargetSize: materialTapTargetSize,
      elevation: elevation,
      shadowColor: shadowColor,
      surfaceTintColor: surfaceTintColor,
      iconTheme: iconTheme,
      selectedShadowColor: selectedShadowColor,
      showCheckmark: showCheckmark,
      checkmarkColor: checkmarkColor,
      avatarBorder: avatarBorder ?? const CircleBorder(),
      color: color,
    );
  }
}




class MyInkWell extends StatelessWidget {
  final Widget? child;
  final GestureTapCallback? onTap;
  final GestureTapCallback? onDoubleTap;
  final GestureLongPressCallback? onLongPress;
  final GestureTapDownCallback? onTapDown;
  final GestureTapUpCallback? onTapUp;
  final GestureTapCancelCallback? onTapCancel;
  final ValueChanged<bool>? onHighlightChanged;
  final ValueChanged<bool>? onHover;
  final MouseCursor? mouseCursor;
  final double? radius;
  final BorderRadius? borderRadius;
  final ShapeBorder? customBorder;
  final Color? focusColor;
  final Color? hoverColor;
  final Color? highlightColor;
  final WidgetStateProperty<Color?>? overlayColor;
  final Color? splashColor;
  final InteractiveInkFeatureFactory? splashFactory;
  final bool enableFeedback;
  final bool excludeFromSemantics;
  final FocusNode? focusNode;
  final bool canRequestFocus;
  final ValueChanged<bool>? onFocusChange;
  final bool autofocus;
  final WidgetStatesController? statesController;

  const MyInkWell({
    super.key,
    this.child,
    this.onTap,
    this.onDoubleTap,
    this.onLongPress,
    this.onTapDown,
    this.onTapUp,
    this.onTapCancel,
    this.onHighlightChanged,
    this.onHover,
    this.mouseCursor,
    this.radius,
    this.borderRadius,
    this.customBorder,
    this.focusColor,
    this.hoverColor,
    this.highlightColor,
    this.overlayColor,
    this.splashColor,
    this.splashFactory,
    this.enableFeedback = true,
    this.excludeFromSemantics = false,
    this.focusNode,
    this.canRequestFocus = true,
    this.onFocusChange,
    this.autofocus = false,
    this.statesController,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // --- MAGIA DELLA VIBRAZIONE ---
      onTap: onTap == null
          ? null
          : () {
              HapticFeedback.mediumImpact();
              onTap!();
            },
      onLongPress: onLongPress == null
          ? null
          : () {
              HapticFeedback.mediumImpact();
              onLongPress!();
            },
            
      // --- TUTTI GLI ALTRI PARAMETRI NATIVI ---      
      onDoubleTap: onDoubleTap,
      onTapDown: onTapDown,
      onTapUp: onTapUp,
      onTapCancel: onTapCancel,
      onHighlightChanged: onHighlightChanged,
      onHover: onHover,
      mouseCursor: mouseCursor,
      radius: radius,
      borderRadius: borderRadius,
      customBorder: customBorder,
      focusColor: focusColor,
      hoverColor: hoverColor,
      highlightColor: highlightColor,
      overlayColor: overlayColor,
      splashColor: splashColor,
      splashFactory: splashFactory,
      enableFeedback: enableFeedback,
      excludeFromSemantics: excludeFromSemantics,
      focusNode: focusNode,
      canRequestFocus: canRequestFocus,
      onFocusChange: onFocusChange,
      autofocus: autofocus,
      statesController: statesController,
      child: child,
    );
  }
}