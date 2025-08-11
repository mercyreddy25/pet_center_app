import 'package:flutter/material.dart';
import 'package:pet_services_app/app_colors.dart';

class AccountSettings extends StatelessWidget {
  

  const AccountSettings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
            
              children: [
                Container(
                  color: AppColors.greycolor,
                 
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        height: 90,
                      ),
                      
                      
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Mercy Pochampally",
                          textScaler: const TextScaler.linear(1.0),
                          style:Theme.of(context).textTheme.headlineMedium!.copyWith(color:Colors.white),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                   
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('lib/assets/canva2.png'),
                        fit: BoxFit.cover,
                      ),
                      color: Colors.white,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: AppColors.borderPrimary,
                                width: 1,
                                style: BorderStyle.solid),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildMenuItem(
                                icon: Icons.person,
                                title: 'Account',
                                onTap: () {
                                 
                                },
                              ),
                              _buildDivider(),
                              _buildMenuItem(
                                icon: Icons.help,
                                title: 'Help',
                                onTap: () {
                                 
                                },
                              ),
                              _buildDivider(),
                             
                                 
                              _buildMenuItem(
                                icon: Icons.logout,
                                title: 'Sign Out',
                                onTap: () async {
                                 
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.greycolor, size: 30),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          color: Colors.black,
        ),
      ),
      trailing: Icon(Icons.arrow_forward_ios,
          size: 16, color: Colors.black),
      onTap: onTap,
      tileColor: Colors.blueGrey[50],
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Divider(
        color: Colors.black.withOpacity(0.1),
        thickness: 2,
        height: 0,
      ),
    );
  }
}
