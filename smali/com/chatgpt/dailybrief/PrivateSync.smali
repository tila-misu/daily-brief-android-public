.class final Lcom/chatgpt/dailybrief/PrivateSync;
.super Ljava/lang/Object;

# Public snapshot: intentionally offline. No production pairing or network client.
.method constructor <init>(Landroid/content/SharedPreferences;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method devicesUrl()Landroid/net/Uri;
    .locals 1
    const-string v0, "https://example.invalid/dailybrief-offline"
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    return-object v0
.end method

.method pairUrl(Ljava/lang/String;)Landroid/net/Uri;
    .locals 1
    const-string v0, "https://example.invalid/dailybrief-offline"
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    return-object v0
.end method

.method proof()Ljava/lang/String;
    .locals 1
    const-string v0, ""
    return-object v0
.end method

.method newProof()Ljava/lang/String;
    .locals 1
    const-string v0, ""
    return-object v0
.end method

.method hash(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    const-string v0, ""
    return-object v0
.end method

.method get(Ljava/lang/String;Ljava/lang/String;)Lcom/chatgpt/dailybrief/PrivateSync$Result;
    .locals 3
    new-instance v0, Lcom/chatgpt/dailybrief/PrivateSync$Result;
    const/16 v1, 0x1f7
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    invoke-direct {v0, v1, v2}, Lcom/chatgpt/dailybrief/PrivateSync$Result;-><init>(ILorg/json/JSONObject;)V
    return-object v0
.end method

.method post(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/chatgpt/dailybrief/PrivateSync$Result;
    .locals 3
    new-instance v0, Lcom/chatgpt/dailybrief/PrivateSync$Result;
    const/16 v1, 0x1f7
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    invoke-direct {v0, v1, v2}, Lcom/chatgpt/dailybrief/PrivateSync$Result;-><init>(ILorg/json/JSONObject;)V
    return-object v0
.end method
