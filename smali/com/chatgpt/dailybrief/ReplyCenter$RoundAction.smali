.class final Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;
.super Landroid/view/View;
.source "ReplyCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/ReplyCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RoundAction"
.end annotation


# instance fields
.field private final glyph:I

.field private final paint:Landroid/graphics/Paint;

.field private final primary:Z

.field final synthetic this$0:Lcom/chatgpt/dailybrief/ReplyCenter;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;IZLjava/lang/Runnable;)V
    .registers 9
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    .line 270
    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 266
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    .line 271
    iput p3, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->glyph:I

    iput-boolean p4, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->primary:Z

    .line 272
    invoke-virtual {p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setTooltipText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setClickable(Z)V

    .line 273
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 274
    if-eqz p4, :cond_2c

    const p3, -0xe7e7e5

    goto :goto_2f

    :cond_2c
    const p3, -0x190d01

    :goto_2f
    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 275
    new-instance p3, Landroid/graphics/drawable/RippleDrawable;

    if-eqz p4, :cond_3d

    const v0, 0x44ffffff    # 2047.9999f

    goto :goto_3f

    :cond_3d
    const/high16 v0, 0x22000000

    :goto_3f
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {p3, v0, p2, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 276
    const/high16 p2, 0x40a00000    # 5.0f

    if-eqz p4, :cond_7b

    .line 277
    new-instance p4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v0, -0xf0f0f

    invoke-virtual {p4, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 278
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, -0x101009e

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1, p4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 279
    const/4 p4, 0x0

    new-array p4, p4, [I

    invoke-virtual {v0, p4, p3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/graphics/drawable/InsetDrawable;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I
    invoke-static {p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$200(Lcom/chatgpt/dailybrief/ReplyCenter;F)I

    move-result p1

    invoke-direct {p3, v0, p1}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {p0, p3}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 280
    goto :goto_87

    :cond_7b
    new-instance p4, Landroid/graphics/drawable/InsetDrawable;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I
    invoke-static {p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$200(Lcom/chatgpt/dailybrief/ReplyCenter;F)I

    move-result p1

    invoke-direct {p4, p3, p1}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {p0, p4}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 281
    :goto_87
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 282
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 283
    new-instance p1, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction$$ExternalSyntheticLambda0;

    invoke-direct {p1, p5}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 283
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 285
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 287
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 288
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 289
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 290
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    const v1, 0x3fe66666    # 1.8f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 291
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->primary:Z

    if-eqz v1, :cond_3f

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3b

    const/4 v1, -0x1

    goto :goto_42

    :cond_3b
    const v1, -0x7b7a77

    goto :goto_42

    :cond_3f
    const v1, -0xdfb79b

    :goto_42
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 292
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    .line 293
    iget v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->glyph:I

    const/high16 v8, -0x3f400000    # -6.0f

    const/4 v9, 0x0

    if-nez v0, :cond_6e

    .line 294
    invoke-virtual {v7, v9, v8}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {v7, v9, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 295
    const/4 v4, 0x0

    iget-object v5, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x3f400000    # -6.0f

    const/4 v2, 0x0

    const/high16 v3, 0x40e00000    # 7.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_8e

    .line 297
    :cond_6e
    const/high16 v4, -0x3f400000    # -6.0f

    iget-object v5, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/high16 v2, 0x40c00000    # 6.0f

    const/4 v3, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 298
    const/high16 v0, -0x3f600000    # -5.0f

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {v7, v9, v8}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 300
    :goto_8e
    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 301
    return-void
.end method
