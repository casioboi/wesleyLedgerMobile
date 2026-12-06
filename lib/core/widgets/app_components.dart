import 'package:flutter/material.dart';

import '../theme/app_design_tokens.dart';

/// A themed primary action with a stable label while work is in progress.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: enabled ? onPressed : null,
        icon: isLoading
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Icon(icon ?? Icons.check_rounded),
        label: Text(label),
      ),
    );
  }
}

/// A compact summary surface for a labeled value and optional context.
class AppSummaryCard extends StatelessWidget {
  const AppSummaryCard({
    required this.label,
    required this.value,
    this.detail,
    this.icon,
    super.key,
  });

  final String label;
  final String value;
  final String? detail;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(label, style: theme.textTheme.labelLarge)),
                if (icon != null)
                  Icon(icon, size: 20, color: theme.colorScheme.secondary),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(value, style: theme.textTheme.titleLarge),
            if (detail != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                detail!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A neutral empty state with an optional action for recovery or navigation.
class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  }) : assert((actionLabel == null) == (onAction == null));

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: theme.colorScheme.secondary),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null) ...[
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Icon-only action that always includes a screen-reader label and tooltip.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: onPressed,
    tooltip: label,
    color: color,
    icon: Icon(icon),
  );
}

/// Form field with a persistent label and theme-aware Material styling.
class AppFormField extends StatelessWidget {
  const AppFormField({
    required this.label,
    this.controller,
    this.hintText,
    this.helperText,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.validator,
    this.enabled = true,
    this.maxLines = 1,
    this.obscureText = false,
    super.key,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final int maxLines;
  final bool obscureText;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      hintText: hintText,
      helperText: helperText,
      errorText: errorText,
    ),
    keyboardType: keyboardType,
    textInputAction: textInputAction,
    onChanged: onChanged,
    validator: validator,
    enabled: enabled,
    maxLines: obscureText ? 1 : maxLines,
    obscureText: obscureText,
  );
}

/// Ledger-style row presentation; the caller supplies an already formatted value.
class AppTransactionRow extends StatelessWidget {
  const AppTransactionRow({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.leadingIcon,
    required this.isPositive,
    this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final String amount;
  final IconData leadingIcon;
  final bool isPositive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final amountColor = isPositive
        ? theme.colorScheme.primary
        : theme.colorScheme.error;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 440;
          final description = Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(subtitle, style: theme.textTheme.bodySmall),
              ],
            ),
          );
          final amountText = Text(
            amount,
            style: theme.textTheme.titleMedium?.copyWith(color: amountColor),
            textAlign: TextAlign.end,
          );
          final avatar = CircleAvatar(
            backgroundColor: amountColor.withValues(alpha: 0.12),
            foregroundColor: amountColor,
            child: Icon(leadingIcon),
          );

          return InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: isCompact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            avatar,
                            const SizedBox(width: AppSpacing.md),
                            description,
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: AppSpacing.xxxl + AppSpacing.md,
                          ),
                          child: Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: amountText,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        avatar,
                        const SizedBox(width: AppSpacing.md),
                        description,
                        const SizedBox(width: AppSpacing.md),
                        amountText,
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

/// Card frame for charts, including a text equivalent for assistive technology.
class AppChartFrame extends StatelessWidget {
  const AppChartFrame({
    required this.title,
    required this.summary,
    required this.child,
    super.key,
  });

  final String title;
  final String summary;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.lg),
          Semantics(
            label: summary,
            child: ExcludeSemantics(child: child),
          ),
        ],
      ),
    ),
  );
}

/// Presentation for a notification; read state and actions come from its owner.
class AppNotificationItem extends StatelessWidget {
  const AppNotificationItem({
    required this.title,
    required this.message,
    required this.timestampLabel,
    required this.isRead,
    this.onTap,
    super.key,
  });

  final String title;
  final String message;
  final String timestampLabel;
  final bool isRead;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: SizedBox.square(
          dimension: 40,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.notifications_outlined,
                color: theme.colorScheme.secondary,
              ),
              if (!isRead)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Container(
                    key: const ValueKey('notification-unread-indicator'),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.tertiary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
        title: Text(title, style: theme.textTheme.titleSmall),
        subtitle: Text('$message\n$timestampLabel'),
        isThreeLine: true,
      ),
    );
  }
}

/// Compact progress state for a section or page.
class AppLoadingState extends StatelessWidget {
  const AppLoadingState({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Semantics(
      liveRegion: true,
      label: message,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(message),
        ],
      ),
    ),
  );
}

/// Retryable error presentation with an optional recovery action.
class AppErrorState extends StatelessWidget {
  const AppErrorState({
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  }) : assert((actionLabel == null) == (onAction == null));

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => AppEmptyState(
    icon: Icons.error_outline_rounded,
    title: title,
    message: message,
    actionLabel: actionLabel,
    onAction: onAction,
  );
}

/// Brief inline confirmation that uses the active theme's success color.
class AppSuccessMessage extends StatelessWidget {
  const AppSuccessMessage({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppRadius.field),
        ),
        child: Row(
          children: [
            Icon(Icons.check_circle_outline_rounded, color: color),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}

/// Consistent scroll-safe sheet surface with the approved rounded top edge.
class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(
      AppSpacing.xl,
      AppSpacing.md,
      AppSpacing.xl,
      AppSpacing.xxl,
    ),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Padding(
          padding: padding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                key: const ValueKey('app-bottom-sheet-handle'),
                width: AppSpacing.xxxl,
                height: AppSpacing.xs,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              child,
            ],
          ),
        ),
      ),
    ),
  );
}

/// Opens a themed bottom sheet and returns its selected result, if any.
Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = true,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: isScrollControlled,
  useSafeArea: true,
  backgroundColor: Theme.of(context).colorScheme.surface,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.sheet)),
  ),
  builder: (sheetContext) => AppBottomSheet(child: builder(sheetContext)),
);

/// Shows an explicit cancel/confirm choice. Dismissal is always treated as cancel.
Future<bool?> showAppConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  String confirmLabel = 'Continue',
  String cancelLabel = 'Cancel',
  bool isDestructive = false,
}) => showDialog<bool>(
  context: context,
  builder: (dialogContext) => AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(dialogContext).pop(false),
        child: Text(cancelLabel),
      ),
      FilledButton(
        style: isDestructive
            ? FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              )
            : null,
        onPressed: () => Navigator.of(dialogContext).pop(true),
        child: Text(confirmLabel),
      ),
    ],
  ),
);
