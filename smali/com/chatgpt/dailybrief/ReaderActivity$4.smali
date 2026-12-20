.class Lcom/chatgpt/dailybrief/ReaderActivity$4;
.super Landroid/widget/ArrayAdapter;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/ReaderActivity;->topicChoice(Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field final synthetic val$options:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/content/Context;I[Ljava/lang/String;[Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 849
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->val$options:[Ljava/lang/String;

    invoke-direct {p0, p2, p3, p4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getDropDownView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 855
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->val$options:[Ljava/lang/String;

    aget-object p1, p3, p1

    const p3, -0xe7e7e7

    const/4 v0, 0x0

    const/16 v1, 0x10

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    invoke-static {p2, p1, v1, p3, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$500(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 856
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/high16 p3, 0x41500000    # 13.0f

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result p2

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/high16 v1, 0x41200000    # 10.0f

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result v0

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {v2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result p3

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {v2, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result v1

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/high16 p3, 0x42300000    # 44.0f

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 851
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->val$options:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "  \u2304"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p3, -0xe7e7e7

    const/4 v0, 0x0

    const/16 v1, 0xf

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    invoke-static {p2, p1, v1, p3, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$500(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 852
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/high16 p3, 0x41300000    # 11.0f

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result p2

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/high16 v1, 0x41200000    # 10.0f

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result v0

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {v2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result p3

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {v2, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result v1

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$4;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/high16 p3, 0x42300000    # 44.0f

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I
    invoke-static {p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    return-object p1
.end method
