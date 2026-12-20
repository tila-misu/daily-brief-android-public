.class public final Lcom/chatgpt/dailybrief/DialogStyle;
.super Ljava/lang/Object;
.source "DialogStyle.java"


# static fields
.field private static final EDGE:I = -0x1a1a19

.field private static final INK:I = -0xe7e7e7

.field private static final LIGHT:I = -0xb0b0b

.field private static final MUTED:I = -0xa6a6a2


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .registers 3

    .line 21
    invoke-static {p0, p1, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->decorate(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static apply(Landroid/app/AlertDialog;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .registers 9

    .line 26
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 27
    if-nez v0, :cond_7

    return-void

    .line 28
    :cond_7
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 29
    const/16 v2, 0x1a

    const v3, -0x1a1a19

    const/4 v4, -0x1

    invoke-static {v1, v4, v2, v3}, Lcom/chatgpt/dailybrief/DialogStyle;->shape(Landroid/view/View;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 30
    const/16 v2, 0x1e0

    invoke-static {v1, v2}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v5, 0x20

    invoke-static {v1, v5}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v5

    sub-int/2addr v3, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 31
    const/4 v3, -0x2

    if-lez v2, :cond_39

    invoke-virtual {v0, v2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 32
    :cond_39
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 33
    const v2, 0x3e8a3d71    # 0.27f

    invoke-virtual {v0, v2}, Landroid/view/Window;->setDimAmount(F)V

    .line 34
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 35
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/view/View;->setClipToOutline(Z)V

    .line 37
    invoke-static {v1, p1, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->decorate(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    .line 38
    invoke-virtual {p0, v3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Lcom/chatgpt/dailybrief/DialogStyle;->pill(Landroid/widget/Button;Landroid/graphics/Typeface;Z)V

    .line 39
    const/4 v1, -0x3

    invoke-virtual {p0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    invoke-static {v1, p1, v2}, Lcom/chatgpt/dailybrief/DialogStyle;->pill(Landroid/widget/Button;Landroid/graphics/Typeface;Z)V

    .line 40
    invoke-virtual {p0, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    invoke-static {v1, p2, v0}, Lcom/chatgpt/dailybrief/DialogStyle;->pill(Landroid/widget/Button;Landroid/graphics/Typeface;Z)V

    .line 41
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p0

    .line 42
    if-eqz p0, :cond_8d

    .line 43
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 44
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x20808080

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    .line 45
    const/16 v5, 0xe

    invoke-static {p0, v4, v5, v2}, Lcom/chatgpt/dailybrief/DialogStyle;->shape(Landroid/view/View;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-direct {v1, v3, v0, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 44
    invoke-virtual {p0, v1}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 46
    new-instance v0, Lcom/chatgpt/dailybrief/DialogStyle$1;

    invoke-direct {v0, p1, p2}, Lcom/chatgpt/dailybrief/DialogStyle$1;-><init>(Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    invoke-virtual {p0, v0}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 53
    :cond_8d
    return-void
.end method

.method private static decorate(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .registers 8

    .line 56
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_63

    .line 57
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 58
    instance-of v1, v0, Landroid/widget/Button;

    if-nez v1, :cond_27

    .line 59
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :cond_1d

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Typeface;->isBold()Z

    move-result v1

    if-eqz v1, :cond_1d

    move-object v1, p2

    goto :goto_1e

    :cond_1d
    move-object v1, p1

    .line 60
    :goto_1e
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    if-eq v2, v1, :cond_27

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 62
    :cond_27
    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_63

    .line 63
    const v1, -0xe7e7e7

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const v1, -0xa6a6a2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 64
    const/16 v1, 0x12

    const v2, -0x1a1a19

    const v3, -0xb0b0b

    invoke-static {v0, v3, v1, v2}, Lcom/chatgpt/dailybrief/DialogStyle;->shape(Landroid/view/View;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    const/16 v1, 0xd

    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v2

    const/16 v3, 0xb

    invoke-static {v0, v3}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v4

    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v1

    invoke-static {v0, v3}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 66
    const v1, 0x30618076

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHighlightColor(I)V

    .line 69
    :cond_63
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_7a

    .line 70
    check-cast p0, Landroid/view/ViewGroup;

    .line 71
    const/4 v0, 0x0

    :goto_6a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_7a

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->decorate(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6a

    .line 73
    :cond_7a
    return-void
.end method

.method private static dp(Landroid/view/View;I)I
    .registers 2

    .line 108
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static pill(Landroid/widget/Button;Landroid/graphics/Typeface;Z)V
    .registers 9

    .line 76
    if-nez p0, :cond_3

    return-void

    .line 77
    :cond_3
    const/4 v0, 0x0

    if-eqz p2, :cond_28

    invoke-virtual {p0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u5220\u9664"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual {p0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u6e05\u7a7a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_28

    :cond_26
    const/4 v1, 0x1

    goto :goto_29

    :cond_28
    move v1, v0

    .line 78
    :goto_29
    const v2, -0xe7e7e7

    if-eqz v1, :cond_32

    const v1, -0x7cc2c4

    goto :goto_39

    :cond_32
    if-eqz p2, :cond_36

    move v1, v2

    goto :goto_39

    :cond_36
    const v1, -0xb0b0b

    .line 79
    :goto_39
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 80
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 81
    new-instance p1, Landroid/content/res/ColorStateList;

    const v3, -0x101009e

    filled-new-array {v3}, [I

    move-result-object v3

    new-array v4, v0, [I

    filled-new-array {v3, v4}, [[I

    move-result-object v3

    .line 82
    if-eqz p2, :cond_54

    const v4, -0x42423e

    goto :goto_57

    :cond_54
    const v4, -0xa6a6a2

    :goto_57
    const/4 v5, -0x1

    if-eqz p2, :cond_5b

    move v2, v5

    :cond_5b
    filled-new-array {v4, v2}, [I

    move-result-object v2

    invoke-direct {p1, v3, v2}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 81
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 83
    const/16 p1, 0x2c

    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 84
    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 85
    const/16 p1, 0x36

    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 86
    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 87
    const/16 p1, 0xc

    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v2

    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v4

    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result p1

    invoke-static {p0, v3}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v3

    invoke-virtual {p0, v2, v4, p1, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 88
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    if-eqz p2, :cond_a3

    const p2, 0x36ffffff

    goto :goto_a6

    :cond_a3
    const p2, 0x20808080

    :goto_a6
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 89
    const/16 v2, 0x16

    invoke-static {p0, v1, v2, v0}, Lcom/chatgpt/dailybrief/DialogStyle;->shape(Landroid/view/View;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-static {p0, v5, v2, v0}, Lcom/chatgpt/dailybrief/DialogStyle;->shape(Landroid/view/View;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-direct {p1, p2, v1, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 88
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 90
    invoke-virtual {p0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 91
    instance-of p2, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p2, :cond_e2

    .line 92
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 93
    const/4 p2, 0x3

    invoke-static {p0, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-static {p0, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 94
    invoke-static {p0, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-static {p0, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result p2

    iput p2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 95
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    :cond_e2
    return-void
.end method

.method private static shape(Landroid/view/View;III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 100
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 101
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 102
    invoke-static {p0, p2}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 103
    if-eqz p3, :cond_1a

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/chatgpt/dailybrief/DialogStyle;->dp(Landroid/view/View;I)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 104
    :cond_1a
    return-object v0
.end method
