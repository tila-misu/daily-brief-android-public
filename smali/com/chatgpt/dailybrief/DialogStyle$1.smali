.class Lcom/chatgpt/dailybrief/DialogStyle$1;
.super Ljava/lang/Object;
.source "DialogStyle.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/DialogStyle;->apply(Landroid/app/AlertDialog;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$kai:Landroid/graphics/Typeface;

.field final synthetic val$kaiBold:Landroid/graphics/Typeface;


# direct methods
.method constructor <init>(Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/chatgpt/dailybrief/DialogStyle$1;->val$kai:Landroid/graphics/Typeface;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/DialogStyle$1;->val$kaiBold:Landroid/graphics/Typeface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .registers 6

    .line 49
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getChildCount()I

    move-result p3

    if-ge p2, p3, :cond_15

    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    iget-object p4, p0, Lcom/chatgpt/dailybrief/DialogStyle$1;->val$kai:Landroid/graphics/Typeface;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/DialogStyle$1;->val$kaiBold:Landroid/graphics/Typeface;

    # invokes: Lcom/chatgpt/dailybrief/DialogStyle;->decorate(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    invoke-static {p3, p4, v0}, Lcom/chatgpt/dailybrief/DialogStyle;->access$000(Landroid/view/View;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 50
    :cond_15
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 3

    .line 47
    return-void
.end method
