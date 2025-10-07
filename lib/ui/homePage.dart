import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

    bool _obscureText = true;
  @override
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _senhaConfirmeController = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      // obscureText: _obscureText,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome onboard!",
              style: TextStyle(
                color: Colors.lightGreen,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Let's help you meet your tasks",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 20),
            ),

            SizedBox(height: 100), 
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width:380,
                    child: TextFormField(
                      controller: _nomeController,
                      decoration: InputDecoration(
                        labelText: "Name",
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width:380,
                    child: TextFormField(
                      controller: _emailController,
                      decoration: InputDecoration(
                        labelText: "Email",
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                        border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width:380,
                    child: TextFormField(
                      controller: _senhaController,
                      decoration: InputDecoration(
                        labelText: "PassWord",
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                        border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10),
                        ),
                        suffixIcon: IconButton(
                            icon: Icon(
                              _obscureText ? Icons.visibility_off : Icons.visibility,
                            ),
                            onPressed: (){
                              setState(() {
                                _obscureText = ! _obscureText;
                              });
                            },
                          ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                      width:380,
                      child: TextFormField(
                        controller: _senhaConfirmeController,
                        decoration: InputDecoration(
                        
                          labelText: "Verify Your PassWord",
                          labelStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                          border: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(10),
                          ),
                        // Este pequeno trexo do codigo e responsavel por mostrar a visibilidade da senha
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureText ? Icons.visibility_off : Icons.visibility,
                            ),
                            onPressed: (){
                              setState(() {
                                _obscureText = ! _obscureText;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ),
            SizedBox(height: 30),
            Column(
              children: [
                ElevatedButton(
                  onPressed: (){},
                  style:ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightGreen,
                    foregroundColor: Colors.white,
                    
                    padding: EdgeInsets.symmetric(
                      horizontal: 150,
                      vertical: 15,
                    ),

                  ), 
                  child: Text("Register",
                      style: TextStyle(
                        fontSize: 15,
                      ),
                  ),
                  
                
                ),
                SizedBox(height: 20),
                Text("Already have an account? Sing in"),
              ],
            )
          ],
        ),
      ),
    );
  }
}
