import 'package:flutter/material.dart';
import '../data/dummy_data.dart';

class AccountScreen extends StatelessWidget {
	@override
	Widget build(BuildContext context) {
		return Scaffold(
			appBar: AppBar(title: Text("Account")),
			body: SingleChildScrollView(
				child: Column(
					crossAxisAlignment: CrossAxisAlignment.start,
					children: [
						Card(
							margin: EdgeInsets.all(12),
							child: Padding(
								padding: EdgeInsets.all(12),
								child: Row(
									children: [
										CircleAvatar(
											radius: 32,
											backgroundImage: NetworkImage(
											),
										),
										SizedBox(width: 12),
										Column(
											crossAxisAlignment: CrossAxisAlignment.start,
											children: [
												Text(
													"Yash Modha",
													style: TextStyle(
														fontWeight: FontWeight.bold,
														fontSize: 18,
													),
												),
												SizedBox(height: 4),
												Text("yashmodha@email.com"),
											],
										)
									],
								),
							),
						),
						Padding(
							padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
							child: Text(
								"My Pets",
								style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
							),
						),
						SizedBox(
							height: 110,
							child: ListView.builder(
								scrollDirection: Axis.horizontal,
								itemCount: myPets.length,
								itemBuilder: (context, index) {
									final pet = myPets[index];
									return Container(
										margin: EdgeInsets.only(left: 12, right: 6),
										padding: EdgeInsets.all(10),
										decoration: BoxDecoration(
											color: Colors.white,
											borderRadius: BorderRadius.circular(16),
											boxShadow: [
												BoxShadow(
													color: Colors.black12,
													blurRadius: 6,
													offset: Offset(0, 3),
												)
											],
										),
										child: Row(
											children: [
												ClipRRect(
													borderRadius: BorderRadius.circular(12),
													child: Image.network(
														pet.image,
														width: 60,
														height: 60,
														fit: BoxFit.cover,
													),
												),
												SizedBox(width: 10),
												Column(
													mainAxisAlignment: MainAxisAlignment.center,
													crossAxisAlignment: CrossAxisAlignment.start,
													children: [
														Text(
															pet.type,
															style: TextStyle(fontWeight: FontWeight.bold),
														),
														Text(pet.name),
													],
												)
											],
										),
									);
								},
							),
						),
						Padding(
							padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
							child: Text(
								"Options",
								style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
							),
						),
						_buildOption(Icons.shopping_bag, "My Orders"),
						_buildOption(Icons.logout, "Logout"),
						SizedBox(height: 16),
					],
				),
			),
		);
	}

	Widget _buildOption(IconData icon, String title) {
		return Card(
			margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
			child: ListTile(
				leading: Icon(icon, color: Color(0xFF146C6A)),
				title: Text(title),
				trailing: Icon(Icons.chevron_right),
				onTap: () {},
			),
		);
	}
}
