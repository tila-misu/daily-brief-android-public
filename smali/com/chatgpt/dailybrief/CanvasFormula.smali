.class final Lcom/chatgpt/dailybrief/CanvasFormula;
.super Ljava/lang/Object;
.source "CanvasFormula.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chatgpt/dailybrief/CanvasFormula$Parser;,
        Lcom/chatgpt/dailybrief/CanvasFormula$Box;,
        Lcom/chatgpt/dailybrief/CanvasFormula$Pen;
    }
.end annotation


# static fields
.field private static final SYMBOL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 66

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chatgpt/dailybrief/CanvasFormula;->SYMBOL:Ljava/util/Map;

    .line 20
    const-string v64, "langle \u27e8"

    const-string v65, "rangle \u27e9"

    const-string v1, "alpha \u03b1"

    const-string v2, "beta \u03b2"

    const-string v3, "gamma \u03b3"

    const-string v4, "delta \u03b4"

    const-string v5, "epsilon \u03b5"

    const-string v6, "varepsilon \u03f5"

    const-string v7, "theta \u03b8"

    const-string v8, "lambda \u03bb"

    const-string v9, "mu \u03bc"

    const-string v10, "nu \u03bd"

    const-string v11, "xi \u03be"

    const-string v12, "pi \u03c0"

    const-string v13, "rho \u03c1"

    const-string v14, "sigma \u03c3"

    const-string v15, "tau \u03c4"

    const-string v16, "phi \u03c6"

    const-string v17, "psi \u03c8"

    const-string v18, "omega \u03c9"

    const-string v19, "eta \u03b7"

    const-string v20, "Gamma \u0393"

    const-string v21, "Delta \u0394"

    const-string v22, "Theta \u0398"

    const-string v23, "Lambda \u039b"

    const-string v24, "Xi \u039e"

    const-string v25, "Sigma \u03a3"

    const-string v26, "Phi \u03a6"

    const-string v27, "Omega \u03a9"

    const-string v28, "times \u00d7"

    const-string v29, "cdot \u00b7"

    const-string v30, "pm \u00b1"

    const-string v31, "le \u2264"

    const-string v32, "leq \u2264"

    const-string v33, "ge \u2265"

    const-string v34, "geq \u2265"

    const-string v35, "ne \u2260"

    const-string v36, "neq \u2260"

    const-string v37, "in \u2208"

    const-string v38, "to \u2192"

    const-string v39, "mapsto \u21a6"

    const-string v40, "rightarrow \u2192"

    const-string v41, "approx \u2248"

    const-string v42, "equiv \u2261"

    const-string v43, "infty \u221e"

    const-string v44, "partial \u2202"

    const-string v45, "nabla \u2207"

    const-string v46, "sum \u2211"

    const-string v47, "prod \u220f"

    const-string v48, "int \u222b"

    const-string v49, "sin sin"

    const-string v50, "cos cos"

    const-string v51, "tan tan"

    const-string v52, "sinh sinh"

    const-string v53, "cosh cosh"

    const-string v54, "exp exp"

    const-string v55, "log log"

    const-string v56, "ln ln"

    const-string v57, "max max"

    const-string v58, "min min"

    const-string v59, "lim lim"

    const-string v60, "ldots \u2026"

    const-string v61, "cdots \u22ef"

    const-string v62, "quad \u2003"

    const-string v63, "qquad \u2003\u2003"

    filled-new-array/range {v1 .. v65}, [Ljava/lang/String;

    move-result-object v0

    .line 21
    const/4 v1, 0x0

    move v2, v1

    :goto_8f
    const/16 v3, 0x41

    if-ge v2, v3, :cond_ad

    aget-object v3, v0, v2

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    sget-object v5, Lcom/chatgpt/dailybrief/CanvasFormula;->SYMBOL:Ljava/util/Map;

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_8f

    .line 22
    :cond_ad
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Map;
    .registers 1

    .line 16
    sget-object v0, Lcom/chatgpt/dailybrief/CanvasFormula;->SYMBOL:Ljava/util/Map;

    return-object v0
.end method

.method static block(Landroid/content/Context;Ljava/lang/String;I)Landroid/view/View;
    .registers 9

    .line 110
    const-string v0, "$$"

    const/4 v1, 0x1

    :try_start_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 111
    const-string v3, "\\["

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_18

    const-string v3, "\\]"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_34

    :cond_18
    const-string v3, "\\("

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    const-string v3, "\\)"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_34

    :cond_28
    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3d

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3d

    :cond_34
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {v2, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 112
    :cond_3d
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x3e8

    if-gt v0, v3, :cond_c0

    .line 113
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/high16 v3, 0x41980000    # 19.0f

    invoke-static {v4, v3, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    .line 114
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 115
    new-instance v4, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;

    invoke-direct {v4, v2, v3}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;-><init>(Ljava/lang/String;Landroid/graphics/Paint;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v5, v5}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->line(FIZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object v5

    .line 116
    iget v4, v4, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v4, v2, :cond_ba

    iget v2, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-lez v2, :cond_ba

    iget v2, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    const/high16 v4, 0x467a0000    # 16000.0f

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_ba

    iget v2, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    iget v4, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    add-float/2addr v2, v4

    const/high16 v4, 0x457a0000    # 4000.0f

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_ba

    .line 117
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 118
    new-instance v4, Lcom/chatgpt/dailybrief/CanvasFormula$1;

    invoke-direct {v4, p0, v5, v0, v3}, Lcom/chatgpt/dailybrief/CanvasFormula$1;-><init>(Landroid/content/Context;Lcom/chatgpt/dailybrief/CanvasFormula$Box;FLandroid/graphics/Paint;)V

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u516c\u5f0f\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 123
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    return-object v2

    .line 116
    :cond_ba
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 112
    :cond_c0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
    :try_end_c6
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_c6} :catch_c6

    .line 125
    :catch_c6
    move-exception v0

    .line 126
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u516c\u5f0f\u539f\u6587\uff1a"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p0, 0x41800000    # 16.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    return-object v0
.end method
