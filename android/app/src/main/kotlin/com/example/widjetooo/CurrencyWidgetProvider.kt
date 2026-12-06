package com.example.widjetooo

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin

class CurrencyWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.currency_widget_layout)
            val widgetData = HomeWidgetPlugin.getData(context)
            val price = widgetData.getString("price", "0")
            views.setTextViewText(R.id.tv_price, price)
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
