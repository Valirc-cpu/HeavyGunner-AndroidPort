.class Lcom/com2us/hub/activity/hP;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:Ljava/lang/String;

.field private final synthetic c:Ljava/lang/String;

.field private final synthetic d:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/hP;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/com2us/hub/activity/hP;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/activity/hP;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/activity/hP;->d:Ljava/lang/String;

    iput p5, p0, Lcom/com2us/hub/activity/hP;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v2, 0x0

    invoke-static {}, Lcom/com2us/hub/httpclient/HttpClient;->getRosemaryHttp()Lcom/com2us/hub/httpclient/RosemaryHttp;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lcom/com2us/hub/activity/hP;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/httpclient/RosemaryHttp;->getCachedBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/hP;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/activity/hP;->c:Ljava/lang/String;

    invoke-static {v0, v3, v1}, Lcom/com2us/hub/activity/HubConstant;->callHubAddUserAvatar(Ljava/lang/String;Ljava/lang/String;[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->HubUserAvatarType_Public:Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move v1, v2

    :goto_1
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move-result-object v3

    array-length v3, v3

    if-lt v1, v3, :cond_1

    new-instance v1, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v1}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v3, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v1, v3}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    const-string v3, "0"

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/com2us/hub/activity/hP;->b:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->HubUserAvatarType_Private:Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    if-ne v0, v3, :cond_3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :goto_2
    iget-object v0, p0, Lcom/com2us/hub/activity/hP;->d:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

    iget v2, p0, Lcom/com2us/hub/activity/hP;->a:I

    invoke-static {v0, v1, v2}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;I)V

    return-void

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/com2us/hub/activity/hP;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/activity/hP;->c:Ljava/lang/String;

    invoke-static {v1, v3, v0}, Lcom/com2us/hub/activity/HubConstant;->callHubAddUserAvatar(Ljava/lang/String;Ljava/lang/String;[B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move-result-object v3

    aget-object v3, v3, v1

    invoke-virtual {v3}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->name()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/com2us/hub/activity/hP;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move-result-object v0

    aget-object v0, v0, v1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    goto :goto_2
.end method
