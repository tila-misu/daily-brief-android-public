package com.chatgpt.dailybrief;

import android.content.Context;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** List-only card layout. The star is an independent overlay, not a heading row. */
public final class CompactCard {
    private CompactCard() {}

    public static FrameLayout create(Context context, TextView topic, TextView title,
                                      TextView summary, View star) {
        FrameLayout card = new FrameLayout(context);
        LinearLayout text = new LinearLayout(context);
        text.setOrientation(LinearLayout.VERTICAL);
        // Reserve a horizontal lane, but let text alone determine card height.
        text.setPaddingRelative(dp(context, 11), dp(context, 7), dp(context, 58), dp(context, 7));
        add(context, text, topic, 0);
        add(context, text, title, 1);
        add(context, text, summary, 2);
        card.addView(text, new FrameLayout.LayoutParams(-1, -2));
        FrameLayout.LayoutParams badge = new FrameLayout.LayoutParams(dp(context, 46),
                dp(context, 46), Gravity.END | Gravity.TOP);
        badge.setMarginEnd(dp(context, 4));
        badge.topMargin = dp(context, 2);
        card.addView(star, badge);
        return card;
    }

    private static void add(Context context, LinearLayout layout, TextView view, int above) {
        view.setIncludeFontPadding(false);
        view.setLineSpacing(dp(context, 1), 1f);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-1, -2);
        params.topMargin = dp(context, above);
        layout.addView(view, params);
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }
}
