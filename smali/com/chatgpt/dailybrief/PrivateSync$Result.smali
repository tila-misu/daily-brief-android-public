.class final Lcom/chatgpt/dailybrief/PrivateSync$Result;
.super Ljava/lang/Object;
.source "PrivateSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/PrivateSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final code:I

.field final data:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(ILorg/json/JSONObject;)V
    .registers 3

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    iput-object p2, p0, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    return-void
.end method
