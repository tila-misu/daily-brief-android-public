.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;->f$5:Ljava/lang/String;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$editNote$34$com-chatgpt-dailybrief-ReaderActivity(Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method
