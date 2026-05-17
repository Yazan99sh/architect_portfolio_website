import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaher_website/features/home/presentation/cubit/home_cubit.dart';
import 'package:shaher_website/responsive/ReviewView.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectDetElements extends StatefulWidget {
  final int index;
  final List ads;
  @override
  _ProjectDetElementsState createState() => _ProjectDetElementsState();

  ProjectDetElements(this.index, this.ads);
}

class _ProjectDetElementsState extends State<ProjectDetElements> {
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
        context.read<HomeCubit>().selectTab(widget.index);
        Navigator.of(context).push(PageRouteBuilder(
            pageBuilder: (context, animation, secondAnimation) {
          return ReviewView(widget.index, widget.ads);
        }, transitionDuration: Duration(milliseconds: 1000),
            transitionsBuilder: (context, animation, secondAnimation, child) {
          animation = CurvedAnimation(curve: Curves.easeIn, parent: animation);
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        }));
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
          Hero(
            tag: '${widget.ads[widget.index]['image'].toString().split('/').last}-tag',
            child: CachedNetworkImage(
              width: double.maxFinite,
              height: 650,
              fit: BoxFit.cover,
              placeholder: (context, url) => Image.asset('images/notfound.jpg'),
              imageUrl: '${widget.ads[widget.index]['image']}',
            ),
          ),
          hover
              ? AnimatedContainer(
                  duration: Duration(milliseconds: 500),
                  color: hover
                      ? Colors.black.withValues(alpha: 0.4)
                      : Colors.transparent,
                  child: hover
                      ? Center(
                          child: IconButton(
                              icon: Icon(
                                Icons.download_rounded,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                launchUrl(Uri.parse(
                                    "https://shahersalousi.000webhostapp.com/Shaher/download.php?image=${widget.ads[widget.index]['image']}"));
                              }),
                        )
                      : null,
                )
              : Container(),
        ],
      ),
    );
  }
}
