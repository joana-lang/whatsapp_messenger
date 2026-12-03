import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:whatsapp_messenger/common/extension/custome_theme_extension.dart';
import 'package:whatsapp_messenger/common/widgets/custom_icon_button.dart';

class ImagePickerPage extends StatefulWidget {
  const ImagePickerPage({super.key});

  @override
  State<ImagePickerPage> createState() => _ImagePickerPageState();
}

class _ImagePickerPageState extends State<ImagePickerPage> {
  List<Widget> imageList = [];
  int currentPage = 0;
  int? LastPage;

  handLeScrollEvent(ScrollNotification scroll) {
    if (scroll.metrics.pixels / scroll.metrics.maxScrollExtent < .33) return;
    if (currentPage == LastPage) return;
    fetchAllImages();
  }

  Future<void> fetchAllImages() async {
    LastPage = currentPage;
    final permission = await PhotoManager.requestPermissionExtend();
    if (!permission.isAuth && !permission.hasAccess) {
      await PhotoManager.openSetting();
      return;
    }

    List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
      type: RequestType.image,
      onlyAll: true,
    );

    if (albums.isEmpty) {
      LastPage = null;
      return;
    }

    List<AssetEntity> photos =
        await albums[0].getAssetListPaged(page: currentPage, size: 24);

    if (photos.isEmpty) {
      LastPage = null;
      return;
    }

    List<Widget> temp = [];
    for (var asset in photos) {
      temp.add(
        FutureBuilder<Uint8List?>(
          future: asset.thumbnailDataWithSize(
            const ThumbnailSize(200, 200),
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done &&
                snapshot.data != null) {
              return InkWell(
                onTap: () => Navigator.pop(context, snapshot.data),
                borderRadius: BorderRadius.circular(5),
                splashFactory: NoSplash.splashFactory,
                child: Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: context.theme.greyColor!.withOpacity(0.4),
                      width: 1,
                    ),
                    image: DecorationImage(
                      image: MemoryImage(snapshot.data!),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              );
            }
            return Container(
              margin: const EdgeInsets.all(2),
              color: Colors.grey.shade300,
            );
          },
        ),
      );
    }

    if (!mounted) return;
    setState(() {
      imageList.addAll(temp);
      currentPage++;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchAllImages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        //elevation: 0,
        leading: CustomIconButton(
          onTap: () => Navigator.pop(context),
          icon: Icons.arrow_back,
        ),
        title: Text(
          'WhatsApp',
          style: TextStyle(
            color: context.theme.authAppbarTextColor,
          ),
        ),
        actions: [
          CustomIconButton(
            onTap: () {},
            icon: Icons.more_vert,
          ),
        ],
      ),
      body: imageList.isEmpty
          ? const Center(
              child: Text('No hay imágenes disponibles'),
            )
          : Padding(
              padding: const EdgeInsets.all(5),
              child: NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification scroll) {
                  handLeScrollEvent(scroll);
                  return true;
                },
                child: GridView.builder(
                  itemCount: imageList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                  ),
                  itemBuilder: (_, index) {
                    return imageList[index];
                  },
                ),
              ),
            ),
    );
  }
}
