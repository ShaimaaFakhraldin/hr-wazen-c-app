import 'package:flutter/material.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/shared.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({required this.error, this.onRetry, this.avatar, super.key});

  factory ErrorView.defaultError({
    required String message,
    VoidCallback? onRetry,
  }) {
    return ErrorView(
      error: AppExceptions(message: message),
      onRetry: onRetry,
    );
  }

  final AppExceptions error;
  final VoidCallback? onRetry;
  final Widget? avatar;

  @override
  Widget build(BuildContext context) {
    if (error is NetworkException) {
      return _buildNetworkError(error as NetworkException, context);
    }
    return _buildDefaultError(context);
  }

  Widget _buildNetworkError(NetworkException error, BuildContext context) {
    return error.maybeWhen(
      noInternetConnection: () => _ErrorViewContent(
        title: '',
        message: error.message ?? 'no_internet_connection',
        avatar: avatar,
        onRetry: onRetry,
      ),
      notFound: () => _ErrorViewContent(
        title: '',
        message: error.message ?? 'notFound',
        avatar: avatar,
        onRetry: onRetry,
      ),
      requestTimeout: () => _ErrorViewContent(
        title: '',
        message: error.message ?? 'requestTimeout',
        avatar: avatar,
        onRetry: onRetry,
      ),
      businessError: (message, code) => _ErrorViewContent(
        title: '',
        message: error.message ?? 'businessError',
        avatar: avatar,
        onRetry: onRetry,
      ),
      orElse: () => _buildDefaultError(context),
    );
  }

  Widget _buildDefaultError(BuildContext context) {
    return _ErrorViewContent(
      title: '',
      message: error.message ?? 'something_went_wrong',
      avatar: avatar,
      onRetry: onRetry,
    );
  }
}

class _ErrorViewContent extends StatelessWidget {
  const _ErrorViewContent({
    required this.message,
    required this.title,
    this.onRetry,
    this.avatar,
  });

  final Widget? avatar;
  final String message;
  final String title;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        return Padding(
          padding: const EdgeInsets.all(AppDimens.x2s),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: AppDimens.x2s),
                    child: avatar ?? Assets.svg.svgErrorAvatar.svg(height: 200),
                  ),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.titleMedium?.copyWith(
                      color: ThemeColors.error,
                    ),
                  ),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.bodyLarge?.copyWith(
                      color: ThemeColors.error,
                    ),
                  ),
                ],
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 20),
                Container(
                  margin: const EdgeInsets.only(bottom: 60),
                  child: PrimaryButton(
                    onPressed: onRetry,
                    text: 'Retry',
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
