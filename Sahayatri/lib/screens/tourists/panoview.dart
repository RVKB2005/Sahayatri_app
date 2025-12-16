import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:panorama_viewer/panorama_viewer.dart';
import 'package:sahayatri/i18n/strings.g.dart';

class Panoview extends StatefulWidget {
  const Panoview({super.key});

  @override
  State<Panoview> createState() => _PanoviewState();
}

class _PanoviewState extends State<Panoview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(context.t.arvr.panoview),
      ),
      body: PanoramaViewer(child: Image.asset('assets/testimage.jpg')),
    );
  }
}

class Arview extends StatefulWidget {
  const Arview({super.key});

  @override
  State<Arview> createState() => _ArviewState();
}

class _ArviewState extends State<Arview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(context.t.arvr.ar_view),
      ),
      body: ModelViewer(
          // src: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
          src: 'assets/sun_temple.glb',
          //src: 'assets/archer.glb',
          //src: 'assets/gate.glb',
          //src: 'assets/sun_temple.glb',
          ar: true,
          cameraControls: true,
        arPlacement: ArPlacement.floor,
        arScale: ArScale.fixed,
        // minFieldOfView: '2deg',
        // maxFieldOfView: '30deg',
        // skyboxImage: 'assets/image.jpg',
        // environmentImage: 'assets/testimage.jpg',
      ),
    );
  }
}
