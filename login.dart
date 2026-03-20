import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthScreen(),
    );
  }
}

class AuthScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.green[100],
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        Text(
                          "ECOMMERCE Store",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            children: [
                              SizedBox(
                                child : TabBar(
                                  labelColor: Colors.green,
                                  unselectedLabelColor: Colors.grey,
                                  indicatorColor: Colors.green,
                                  tabs: [
                                    Tab(text: "Sign In"),
                                    Tab(text: "Sign Up"),
                                  ],
                                ),
                              ),

                              SizedBox(
                                height: 400, // Adjusted height for scrolling content
                                child: TabBarView(
                                  children: [
                                    SingleChildScrollView(child: SignInForm()),  // Make form scrollable
                                    SingleChildScrollView(child: SignUpForm()),  // Make form scrollable
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SignInForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,  // Prevent overflow issues
        children: [
          TextFormField(
            decoration: InputDecoration(
              filled: true,  // Enables background color
              fillColor: Colors.lightGreen[100],
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
                borderRadius: BorderRadius.circular(100),
                // Rounded corners
              ),
              focusedBorder:OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green,width: 2),
                  borderRadius: BorderRadius.circular(100),),
          labelText: "Email",
              labelStyle: TextStyle(color: Colors.green),
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: "Password",
              labelStyle: TextStyle(color: Colors.green),
              filled: true,  // Enables background color
              fillColor: Colors.lightGreen[100],
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
                borderRadius: BorderRadius.circular(100),  // Rounded corners
              ),
              focusedBorder:OutlineInputBorder(
                borderSide: BorderSide(color: Colors.green,width: 2),
                borderRadius: BorderRadius.circular(100),),
            ),
          ),
          SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Forgot Password?",
              style: TextStyle(color: Colors.grey),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
              ),
            ),
            onPressed: () {},
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Sign In", style: TextStyle(color: Colors.white)),
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon:Icon(Icons.facebook),
                iconSize: 50,
                color: Colors.blue,
                onPressed: () {},
              ),
              IconButton(
                icon:Icon(Icons.g_mobiledata),
                iconSize: 70,
                color: Colors.red,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SignUpForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,  // Prevent overflow issues
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: "Username",labelStyle: TextStyle(color: Colors.green),
        filled: true,  // Enables background color
        fillColor: Colors.lightGreen[100],
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
          borderRadius: BorderRadius.circular(100),  // Rounded corners
        ),
        focusedBorder:OutlineInputBorder(
          borderSide: BorderSide(color: Colors.green,width: 2),
          borderRadius: BorderRadius.circular(100),),
      ),
    ),
          SizedBox(height: 20),

          TextFormField(
            decoration: InputDecoration(labelText: "Phone Number",labelStyle: TextStyle(color: Colors.green),
    filled: true,  // Enables background color
    fillColor: Colors.lightGreen[100],
    enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
    borderRadius: BorderRadius.circular(100),  // Rounded corners
    ),
    focusedBorder:OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green,width: 2),
    borderRadius: BorderRadius.circular(100),),
    ),
          ),
          SizedBox(height: 20),

          TextFormField(
            decoration: InputDecoration(labelText: "Email",
    labelStyle: TextStyle(color: Colors.green),
    filled: true,  // Enables background color
    fillColor: Colors.lightGreen[100],
    enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
    borderRadius: BorderRadius.circular(100),  // Rounded corners
    ),
    focusedBorder:OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green,width: 2),
    borderRadius: BorderRadius.circular(100),),
    ),
          ),
          SizedBox(height: 20),

          TextFormField(
            obscureText: true,
            decoration: InputDecoration(labelText: "Password",
    labelStyle: TextStyle(color: Colors.green),
    filled: true,  // Enables background color
    fillColor: Colors.lightGreen[100],
    enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
    borderRadius: BorderRadius.circular(100),  // Rounded corners
    ),
    focusedBorder:OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green,width: 2),
    borderRadius: BorderRadius.circular(100),),
    ),
          ),
          SizedBox(height: 20),
          TextFormField(
            obscureText: true,
            decoration: InputDecoration(labelText: "Confirm Password",
    labelStyle: TextStyle(color: Colors.green),
    filled: true,  // Enables background color
    fillColor: Colors.lightGreen[100],
    enabledBorder: OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green, width: 2),  // Border color
    borderRadius: BorderRadius.circular(100),  // Rounded corners
    ),
    focusedBorder:OutlineInputBorder(
    borderSide: BorderSide(color: Colors.green,width: 2),
    borderRadius: BorderRadius.circular(100),),
    ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {},
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Sign Up", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
