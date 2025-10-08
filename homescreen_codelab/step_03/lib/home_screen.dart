import 'package:flutter/material.dart';
import 'package:home_widget/home_widget.dart'; // AÑADIDO: Importación del paquete

import 'article_screen.dart';
import 'news_data.dart';

// AÑADIDO: Nombre para identificar nuestro widget en Android
const String androidWidgetName = 'NewsWidget';

// AÑADIDO: Esta es la función clave que guarda los datos y notifica al widget
void updateHeadline(NewsArticle newHeadline) {
  HomeWidget.saveWidgetData<String>('headline_title', newHeadline.title);
  HomeWidget.saveWidgetData<String>('headline_description', newHeadline.description);
  HomeWidget.updateWidget(
    androidName: androidWidgetName,
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // AÑADIDO: Se ejecuta una vez cuando la pantalla se carga
  @override
  void initState() {
    super.initState();
    // Al iniciar la app, enviamos el primer artículo al widget
    final newHeadline = getNewsStories()[0];
    updateHeadline(newHeadline);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Top Stories'),
        centerTitle: false,
        titleTextStyle: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      body: ListView.separated(
        separatorBuilder: (context, idx) {
          return const Divider();
        },
        itemCount: getNewsStories().length,
        itemBuilder: (context, idx) {
          final article = getNewsStories()[idx];
          return ListTile(
            key: Key('$idx ${article.hashCode}'),
            title: Text(article.title),
            subtitle: Text(article.description),
            onTap: () {
              // AÑADIDO: Lógica para actualizar el widget al tocar un artículo
              updateHeadline(article);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Actualizando el widget...'),
              ));
              
              // Esto abre la pantalla de detalle del artículo, se mantiene igual
              Navigator.of(context).push(
                MaterialPageRoute<ArticleScreen>(
                  builder: (context) {
                    return ArticleScreen(article: article);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}