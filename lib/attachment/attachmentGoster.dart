import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'attachmentModel.dart';
import 'imageTest.dart';
import 'pdfEkrani.dart';

class AttachmentGoster extends StatefulWidget {
  int GB_id;
  AttachmentGoster({super.key, required this.GB_id});

  @override
  State<AttachmentGoster> createState() => _AttachmentGosterState();
}

class _AttachmentGosterState extends State<AttachmentGoster> {
  List<GeriBildirimAttachment> geriBildirimler = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    geriBildirimAttachmentAl(widget.GB_id).then((value) {

      setState(() {
        geriBildirimler = value;

      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ((MediaQuery.of(context).size.width)/3)*2,
      height: ((MediaQuery.of(context).size.height)/3)*2,
      child: SizedBox(
        height: 500,
        child: ListView.builder(
            itemCount: geriBildirimler.length,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  onTap: () {},
                  title: Text(geriBildirimler[index].dosyaAdi!),
                  trailing: TextButton(onPressed: () async{
                    if(geriBildirimler[index].dosyaAdi!.contains(".jpg") || geriBildirimler[index].dosyaAdi!.contains(".png")) {
                      debugPrint("this is a jpg");
                      openImageViewer(geriBildirimler[index].dosya!);
                    }
                    else if (geriBildirimler[index].dosyaAdi!.contains(".pdf")) {
                      debugPrint("this is a pdf");
                      openPDFViewer(geriBildirimler[index].dosya!);

                    }
                    else {
                      return showDialog(context: context, builder: (BuildContext context) {
                        return AlertDialog(
                          title: Text("Dosya uzantısı sorunu!"),
                          content: Text("Oopsie :("),
                        );
                      });
                    }

                  },child: Text("Aç"),),
                ),
              );

            }),
      ),
    );
  }
}
