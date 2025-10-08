package com.mydomain.homescreen_widgets // Revisa que coincida con tu paquete

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.graphics.BitmapFactory
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File

class NewsWidget : AppWidgetProvider() {
    override fun onUpdate(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            val widgetData = HomeWidgetPlugin.getData(context)
            val views = RemoteViews(context.packageName, R.layout.news_widget).apply {

                val title = widgetData.getString("headline_title", null)
                setTextViewText(R.id.headline_title, title ?: "No hay título")

                val description = widgetData.getString("headline_description", null)
                setTextViewText(R.id.headline_description, description ?: "No hay descripción")

                val imagePath = widgetData.getString("filename", null)
                if (imagePath != null) {
                    val imageFile = File(imagePath)
                    if (imageFile.exists()) {
                        // --- NUEVOS LOGS AQUÍ ---
                        println("Image file found at: ${imageFile.absolutePath}")
                        val imageBitmap = BitmapFactory.decodeFile(imageFile.absolutePath)
                        println("Bitmap created successfully: ${imageBitmap != null}")
                        // --- FIN DE NUEVOS LOGS ---
                        
                        setImageViewBitmap(R.id.widget_image, imageBitmap)
                    } else {
                         println("image not found!, looked @: ${imagePath}")
                    }
                }
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}