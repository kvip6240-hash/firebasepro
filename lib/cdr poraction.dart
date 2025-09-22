import 'package:flutter/material.dart';

class listw extends StatefulWidget {
  const listw({super.key});

  @override
  State<listw> createState() => _listwState();
}

class _listwState extends State<listw> {

  TextEditingController ctrl = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();
  List a =[];




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
          children: [
            TextFormField(
              controller: ctrl,
              decoration: InputDecoration(
                  border: OutlineInputBorder()
              ),
            ),
            Row(
              children: [
                ElevatedButton(onPressed: (){
                  setState(() {
                    a.add(ctrl.text);
                  });
                }, child: Text("Search")),
                ElevatedButton(onPressed: (){
                  setState(() {
                    a.sort();
                    showDialog(context: context, builder: (context)
                    {
                      return AboutDialog(
                        children: [
                          Text("min no: ${a.first}"),
                        ],
                      );
                    });
                  });
                }, child: Text("min")),
                ElevatedButton(onPressed: (){
                  setState(() {
                    a.sort();
                    showDialog(context: context, builder: (context)
                    {
                      return AboutDialog(
                        children: [
                          Text("max no: ${a.last}"),
                        ],
                      );
                    });
                  });
                }, child: Text("max")),
                ElevatedButton(onPressed: (){
                  setState(() {
                    a.sort();
                    showDialog(context: context, builder: (context)
                    {
                      return AboutDialog(
                        children: [
                          Text("ast no: ${a}")
                        ],
                      );
                    });
                  });
                }, child: Text("ast no")),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  ElevatedButton(onPressed: (){
                    setState(() {
                      a.sort();
                      showDialog(context: context, builder: (context)
                      {
                        return AboutDialog(
                          children: [
                            Text("dcs no:${a.reversed}")
                          ],
                        );
                      });
                    });
                  }, child: Text("dcs no")),
                ],
              ),
            ),
            SizedBox(
              height: 400,
              child: ListView.builder(
                  scrollDirection: Axis.vertical,
                  itemCount: a.length,
                  itemBuilder: (BuildContext context,int index){
                    return GestureDetector(
                      onTap: ()
                      {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>second(data: a[index],)));
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          height: 40,
                          color: Colors.black,
                          child: Row(
                            children: [
                              InkWell(
                                child: Text(a[index],style: TextStyle(color: Colors.white,fontSize: 18),),
                              ),
                              InkWell(
                                onTap: (){
                                  setState(() {
                                    a.removeAt(index);
                                  });

                                },
                                child: Icon(Icons.delete,color: Colors.white,),
                              ),
                              InkWell(
                                onTap: (){
                                  showDialog(context: context, builder: (context)
                                  {
                                    return AboutDialog(
                                      children: [
                                        TextFormField(controller: ctrl2,),
                                        OutlinedButton(onPressed: (){
                                          setState(() {
                                            a[index]=ctrl2.text;
                                            Navigator.pop(context);
                                          });
                                        }, child: Text("update")),
                                      ],
                                    );
                                  });
                                },
                                child: Icon(Icons.edit,color: Colors.white,),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            )
          ],
        )
    );
  }
}

class second extends StatefulWidget {
  String data;
  second({super.key,required this.data});

  @override
  State<second> createState() => _secondState();
}

class _secondState extends State<second> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("${widget.data}"),
    );
  }
}