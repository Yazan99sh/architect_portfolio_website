import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaher_website/features/home/presentation/cubit/home_cubit.dart';

class ProjectsCells extends StatefulWidget {
  final Map data;
  final int index;
  @override
  _ProjectsCellsState createState() => _ProjectsCellsState();

  ProjectsCells(this.data, this.index);
}

class _ProjectsCellsState extends State<ProjectsCells> {
  bool hover = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _audioPlayer.setReleaseMode(ReleaseMode.stop);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<HomeCubit>().setProjectData(widget.data as Map<String, dynamic>);
        context.read<HomeCubit>().tapProject(widget.index);
        Navigator.of(context).pushNamed('/ProjectDetails');
      },
      onHover: (hov) async {
        if (hov) {
          try {
            await _audioPlayer.play(AssetSource('audio/zapsplat_sound_design_whoosh_short_deep_54865.mp3'));
          } catch (e) {}
          setState(() {
            hover = true;
          });
        } else {
          setState(() {
            hover = false;
          });
        }
      },
      child: Stack(
        children: [
          CachedNetworkImage(
            height: double.maxFinite,
            width: double.maxFinite,
            fit: BoxFit.cover,
            placeholder: (context, url) => Image.asset('images/notfound.jpg'),
            imageUrl: '${widget.data['image']}',
          ),
          hover
              ? AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  color: hover
                      ? Colors.black.withValues(alpha: 0.4)
                      : Colors.transparent,
                  child: hover
                      ? Center(
                          child: Text(
                            '${widget.data['title']}',
                            style: GoogleFonts.cairo(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold),
                            textScaler: TextScaler.noScaling,
                          ),
                        )
                      : null,
                )
              : Container(),
        ],
      ),
    );
  }
}
