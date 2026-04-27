import 'package:flutter/material.dart';
import 'package:journal/data/journal_entry_model.dart';

class ItemCard extends StatelessWidget {
  final JournalEntryModel _journalEntryModel;
  final int index;

  const ItemCard({super.key, required JournalEntryModel journalEntryModel, required this.index})
    : _journalEntryModel = journalEntryModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Theme(
        data: Theme.of(context).copyWith(
          expansionTileTheme: ExpansionTileThemeData(

          )
        ),
        child: Card(
          elevation: 3,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(16),
            side: const BorderSide(color: Color(0xFF1F6C5F)),
          )  ,
          child: ExpansionTile(
            collapsedShape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(16),
              side: const BorderSide(color: Color(0xFF1F6C5F)),
            )  ,

           leading: Icon(Icons.difference,color: Color(0xFF1F6C5F),),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(16),
              side: const BorderSide(color: Color(0xFF1F6C5F)),
            ) ,
            title: Text("Entry ${index+1} : ${_journalEntryModel.title}",style: TextStyle(color: Color(0xFF1F6C5F),fontSize: 24),overflow: TextOverflow.ellipsis,),
            subtitle:  Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  _journalEntryModel.timeStamp.substring(0, 10),
                  style: const TextStyle(
                    color: Color(0xFF606060),
                    fontWeight: .w200,
                  ),
                ),
                Text(
                  _journalEntryModel.timeStamp.substring(11, 16),
                  style: const TextStyle(
                    color: Color(0xFF606060),
                    fontWeight: .w200,
                  ),
                ),
              ],
            ),
            children: [Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: .min,
                children: [
                  Center(
                    child: Text(
                      _journalEntryModel.title,
                      textAlign: .center,
                      style: const TextStyle(fontWeight: .w800, fontSize: 24),
                    ),
                  ),
                  const Divider(
                    thickness: 3.5,
                    indent: 16,
                    endIndent: 16,
                    height: 10,
                    color: Color(0xFF467371),
                  ),
                Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Container(
                        constraints: BoxConstraints(maxHeight: 400),
                        child: SingleChildScrollView(
                          child: Text(
                            _journalEntryModel.text,
                            textAlign: .justify,
                            style: TextStyle(fontSize: 15, color: Colors.black87),
                          ),
                        ),
                      ),
                    ),

                  const Divider(
                    thickness: 1,
                    indent: 16,
                    endIndent: 16,
                    height: 0,
                    color: Color(0xFF606060),
                  ),

                ],
              ),
            ),]
          ),
        ),
      ),
    );
  }
}
