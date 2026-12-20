package com.chatgpt.dailybrief;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.AbsListView;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ListView;
import android.widget.TextView;

/** Uniform native popup treatment. Does not replace controllers or their listeners. */
public final class DialogStyle {
    private static final int INK=0xff181819, MUTED=0xff59595e, EDGE=0xffe5e5e7, LIGHT=0xfff4f4f5;
    private DialogStyle(){}

    public static void apply(AlertDialog dialog, Typeface kai, Typeface kaiBold){
        Window window=dialog.getWindow();
        if(window==null)return;
        View decor=window.getDecorView();
        window.setBackgroundDrawable(shape(decor,Color.WHITE,26,EDGE));
        int width=Math.min(dp(decor,480),decor.getResources().getDisplayMetrics().widthPixels-dp(decor,32));
        if(width>0)window.setLayout(width,WindowManager.LayoutParams.WRAP_CONTENT);
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
        window.setDimAmount(0.27f);
        window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        decor.setClipToOutline(true);

        decorate(decor,kai,kaiBold);
        pill(dialog.getButton(DialogInterface.BUTTON_NEGATIVE),kai,false);
        pill(dialog.getButton(DialogInterface.BUTTON_NEUTRAL),kai,false);
        pill(dialog.getButton(DialogInterface.BUTTON_POSITIVE),kaiBold,true);
        ListView list=dialog.getListView();
        if(list!=null){
            list.setDivider(null);
            list.setSelector(new RippleDrawable(ColorStateList.valueOf(0x20808080),
                    null,shape(list,Color.WHITE,14,Color.TRANSPARENT)));
            list.setOnScrollListener(new AbsListView.OnScrollListener(){
                @Override public void onScrollStateChanged(AbsListView view,int state){}
                @Override public void onScroll(AbsListView view,int first,int count,int total){
                    for(int i=0;i<view.getChildCount();i++)decorate(view.getChildAt(i),kai,kaiBold);
                }
            });
        }
    }

    private static void decorate(View root,Typeface kai,Typeface kaiBold){
        if(root instanceof TextView){
            TextView view=(TextView)root;
            if(!(view instanceof Button)){
                Typeface choice=view.getTypeface()!=null&&view.getTypeface().isBold()?kaiBold:kai;
                if(view.getTypeface()!=choice)view.setTypeface(choice);
            }
            if(view instanceof EditText){
                view.setTextColor(INK);view.setHintTextColor(MUTED);
                view.setBackground(shape(view,LIGHT,18,EDGE));
                view.setPadding(dp(view,13),dp(view,11),dp(view,13),dp(view,11));
                view.setHighlightColor(0x30618076);
            }
        }
        if(root instanceof ViewGroup){
            ViewGroup group=(ViewGroup)root;
            for(int i=0;i<group.getChildCount();i++)decorate(group.getChildAt(i),kai,kaiBold);
        }
    }

    private static void pill(Button button,Typeface kai,boolean primary){
        if(button==null)return;
        boolean destructive=primary&&(button.getText().toString().contains("删除")||button.getText().toString().contains("清空"));
        int fill=destructive?0xff833d3c:primary?INK:LIGHT;
        button.setTypeface(kai);
        button.setAllCaps(false);
        button.setTextColor(new ColorStateList(new int[][]{new int[]{-android.R.attr.state_enabled}, new int[]{}},
                new int[]{primary?0xffbdbdc2:MUTED,primary?Color.WHITE:INK}));
        button.setMinimumHeight(dp(button,44));
        button.setMinHeight(dp(button,44));
        button.setMinimumWidth(dp(button,54));
        button.setMinWidth(dp(button,54));
        button.setPadding(dp(button,12),dp(button,6),dp(button,12),dp(button,6));
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(primary?0x36ffffff:0x20808080),
                shape(button,fill,22,Color.TRANSPARENT),shape(button,Color.WHITE,22,Color.TRANSPARENT)));
        ViewGroup.LayoutParams raw=button.getLayoutParams();
        if(raw instanceof ViewGroup.MarginLayoutParams){
            ViewGroup.MarginLayoutParams margins=(ViewGroup.MarginLayoutParams)raw;
            margins.setMarginStart(dp(button,3));margins.setMarginEnd(dp(button,3));
            margins.topMargin=dp(button,3);margins.bottomMargin=dp(button,3);
            button.setLayoutParams(margins);
        }
    }

    private static GradientDrawable shape(View view,int fill,int radius,int edge){
        GradientDrawable shape=new GradientDrawable();
        shape.setColor(fill);
        shape.setCornerRadius(dp(view,radius));
        if(edge!=Color.TRANSPARENT)shape.setStroke(dp(view,1),edge);
        return shape;
    }

    private static int dp(View view,int value){
        return Math.round(value*view.getResources().getDisplayMetrics().density);
    }
}
