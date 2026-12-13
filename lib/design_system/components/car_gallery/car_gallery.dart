import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Um item da galeria: o que aparece grande e a miniatura.
class CarGalleryItem {
  const CarGalleryItem({
    required this.main,
    required this.thumbnail,
    required this.semanticLabel,
  });

  /// Conteúdo da imagem principal (ex.: `PromoBanner(expand: true)` ou foto).
  final Widget main;

  /// Miniatura (normalmente a mesma foto, em `BoxFit.cover`).
  final Widget thumbnail;
  final String semanticLabel;
}

/// Galeria da Detail: imagem principal de 360 e miniaturas de 124 lado a
/// lado. A miniatura escolhida ganha borda primary de 2 com 8 de respiro.
class CarGallery extends StatelessWidget {
  const CarGallery({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  }) : assert(items.length > 0);

  final List<CarGalleryItem> items;
  final int selectedIndex;
  final ValueChanged<int>? onSelected;

  /// Altura total: imagem + espaço + miniaturas.
  static const double height =
      AppSizes.galleryImageHeight +
      AppSizes.galleryThumbnailGap +
      AppSizes.galleryThumbnailHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: AppSizes.galleryImageHeight,
          child: ClipRRect(
            borderRadius: AppRadius.cardAll,
            child: items[selectedIndex].main,
          ),
        ),
        const SizedBox(height: AppSizes.galleryThumbnailGap),
        SizedBox(
          height: AppSizes.galleryThumbnailHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSizes.galleryThumbnailGap),
                Expanded(child: _thumbnail(i)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _thumbnail(int i) {
    final selected = i == selectedIndex;
    final image = ClipRRect(
      borderRadius: AppRadius.cardAll,
      child: items[i].thumbnail,
    );
    return Semantics(
      button: true,
      selected: selected,
      label: items[i].semanticLabel,
      onTap: onSelected == null ? null : () => onSelected!(i),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSelected == null ? null : () => onSelected!(i),
        child: selected
            ? Container(
                padding: const EdgeInsets.all(AppSizes.gallerySelectionPadding),
                decoration: BoxDecoration(
                  borderRadius: AppRadius.cardAll,
                  border: Border.all(
                    color: AppColors.primary,
                    width: AppSizes.gallerySelectionBorder,
                  ),
                ),
                child: image,
              )
            : image,
      ),
    );
  }
}
