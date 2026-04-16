import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_app_teste/pages/registrar_usuario.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscureText = true;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailControler = TextEditingController();
  final TextEditingController _senhaControler = TextEditingController();

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 46, 1, 58),
              const Color.fromARGB(255, 81, 1, 105),
              Color.fromARGB(255, 108, 2, 134),
              const Color.fromARGB(255, 125, 1, 163),
            ],
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10.0,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/img/logo_v1.png",
                        height: 175.0,
                        width: 175.0,
                        color: const Color.fromARGB(255, 156, 2, 136),
                      ),
                      SizedBox(height: 20.0),
                      TextFormField(
                        controller: _emailControler,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 119, 119, 119),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(color: Colors.lightBlueAccent),
                          ),
                          labelText: "E-mail",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          prefixIcon: IconButton(
                            onPressed: () {},
                            icon: FaIcon(
                              FontAwesomeIcons.user,
                              color: Colors.black,
                            ),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              _emailControler.clear();
                            },
                            icon: FaIcon(
                              FontAwesomeIcons.xmark,
                              color: Colors.black45,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if(value == null || value.isEmpty) {
                            return "Informe o e-mail";
                          } else if(!value.contains('@')) {
                            return "Informe um e-mail válido!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.0),
                      TextFormField(
                        controller: _senhaControler,
                        obscureText: _obscureText,
                        decoration: InputDecoration(
                          labelText: "Senha",
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 119, 119, 119),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(color: Colors.lightBlueAccent),
                          ),
                          prefixIcon: IconButton(
                            onPressed: () {},
                            icon: FaIcon(FontAwesomeIcons.lock),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                 _obscureText = !_obscureText;   
                              });
                            }, 
                          icon: FaIcon(_obscureText ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye))
                        ),
                        validator: (value) {
                          if(value == null || value.isEmpty) {
                            return "Informe a senha";
                          } else if(value.length < 6) {
                            return "A senha deve conter mais de 5 digitos!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center, // Centralizei para ficar melhor como botão
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const RegistrarUsuario()),
                              );
                            },
                          style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent, // Fundo transparente para combinar com o degradê
                          foregroundColor: const Color.fromARGB(255, 201, 201, 201), // Cor do texto
                          elevation: 0, 
                          side: const BorderSide(color: Color.fromARGB(255, 71, 71, 71), width: 1), 
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        child: const Text(
                          "Não Possuí Cadastro? Clique Aqui!",
                          style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                          ),
                        ),
                    ),
                   ],
                  ),
                      SizedBox(height: 20.0),
                      SizedBox(
                        height: 40.0,
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if(_formKey.currentState!.validate()) {
                              print("Logado com Sucesso!");
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Verifiqe o formulário!"), 
                                backgroundColor: Colors.red,
                                duration: Duration(seconds: 4),));
                            }
                          },
                          label: Text("Logar"),
                          icon: Icon(Icons.login),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
