import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:simple_chat_app/bloc/users_cubit/users_cubit.dart';

class AddUserSheet extends StatefulWidget {
  const AddUserSheet({super.key});

  @override
  State<AddUserSheet> createState() => _AddUserSheetState();
}

class _AddUserSheetState extends State<AddUserSheet> {

  TextEditingController? userController;


  @override
  void initState() {
    userController ??= TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double _screenHeight = MediaQuery.of(context).size.height;
    double _screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: _screenHeight*0.4,
      width: _screenWidth,
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24,),
            child: Text(
              'Add User',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          const SizedBox(height: 6,),
          Container(width: _screenWidth,height: 1, color: Colors.blueGrey.shade50,),
          const SizedBox(height: 18,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24,),
            child: Column(
              children: [
                Text(
                  'You will be able add users simply by typing their name into text box and by clicking the add button below.',
                  style: Theme.of(context).textTheme.bodyMedium?.apply(
                    color: Colors.blueGrey
                  ),
                ),
                const SizedBox(height: 24,),
                TextField(
                  controller: userController,
                 decoration: InputDecoration(
                   border: OutlineInputBorder(
                     borderRadius: BorderRadius.circular(4),
                   ),
                   filled: true,
                   fillColor: Colors.white,
                   hintText: 'User Name',
                 )
                ),
                const SizedBox(height: 36,),
                InkWell(
                  onTap: () {
                    if(userController!=null && userController!.text.isNotEmpty){
                      context.read<UsersCubit>().addUser(name: userController?.text??'');
                      Fluttertoast.showToast(
                          msg: "User :: ${userController?.text.toString()} added",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.green.shade600,
                          textColor: Colors.white,
                          fontSize: 16.0
                      );
                      Navigator.of(context).pop();
                    }
                    else{
                      Fluttertoast.showToast(
                          msg: "Unable to add user, check input",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                          timeInSecForIosWeb: 1,
                          backgroundColor: Colors.red,
                          textColor: Colors.white,
                          fontSize: 16.0
                      );
                    }
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 56),
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                   decoration: BoxDecoration(
                     color: Colors.orangeAccent,
                     borderRadius: BorderRadius.circular(6),
                     border: Border.all(
                       color: Colors.white,
                       width: 1
                     ),
                   ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.person_add_alt_1,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8,),
                        Text(
                          'Add User',
                          style: Theme.of(context).textTheme.bodyLarge?.apply(
                            color: Colors.white,
                            fontWeightDelta: 2
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
  @override
  void dispose() {
    userController?.dispose();
    super.dispose();
  }
}
