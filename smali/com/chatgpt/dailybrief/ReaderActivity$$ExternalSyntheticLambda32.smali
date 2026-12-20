.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Landroid/widget/TextView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$detail$11$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
