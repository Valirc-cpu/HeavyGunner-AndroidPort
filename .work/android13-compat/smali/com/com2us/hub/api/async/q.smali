.class Lcom/com2us/hub/api/async/q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/async/AsyncLogin;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:Z

.field private final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncLogin;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iput-object p2, p0, Lcom/com2us/hub/api/async/q;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/api/async/q;->b:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/com2us/hub/api/async/q;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryWSAuth;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/async/q;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/com2us/hub/api/async/q;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/rosemary/RosemaryWSAuth;->setLogin(Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/com2us/hub/api/async/q;->a:Z

    if-eqz v0, :cond_1

    new-instance v0, Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {v0, v5}, Lcom/com2us/hub/api/resource/CurrentUser;-><init>(Z)V

    move-object v1, v0

    :goto_0
    const-string v0, "uid"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    const-string v0, "did"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->did:Ljava/lang/String;

    const-string v0, "sessionkey"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->sessionkey:Ljava/lang/String;

    const-string v0, "email"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->email:Ljava/lang/String;

    const-string v0, "nickname"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    const-string v0, "phonenumber"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->phonenumber:Ljava/lang/String;

    const-string v0, "country"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    iget-object v3, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryNameWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    iget-object v3, v1, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/resource/CountryFlag;->getDrawableWithCountry2Code(Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    const-string v3, "US"

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/resource/CountryFlag;->getDrawableWithCountry2Code(Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    :cond_0
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    const-string v0, "birthday"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->birthday:Ljava/lang/String;

    const-string v0, "gender"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v0, "bloodtype"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v0, "pubavatar"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    const-string v0, "privavatar"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->privavatar:Ljava/lang/String;

    const-string v0, "comment"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    const-string v0, "auth"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, v1, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->setAvatarBitmapFromServer()V

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->HubUserAvatarSize_100px:Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;

    invoke-virtual {v2}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v2, v0}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;)V

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v2, v1, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->HubUserAvatarSize_100px:Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;

    invoke-virtual {v2}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubEventType;->HubEventType_LoginAvatarDownload:Lcom/com2us/hub/api/CSHubType$HubEventType;

    invoke-static {v2, v0}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/hub/api/async/r;

    invoke-direct {v2, p0, v1}, Lcom/com2us/hub/api/async/r;-><init>(Lcom/com2us/hub/api/async/q;Lcom/com2us/hub/api/resource/CurrentUser;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->loginUser(Lcom/com2us/hub/api/resource/CurrentUser;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iget-object v0, v0, Lcom/com2us/hub/api/async/AsyncLogin;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;

    invoke-interface {v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;->onSuccess(Lcom/com2us/hub/api/resource/CurrentUser;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncLogin;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncLogin;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;

    :goto_1
    return-void

    :cond_1
    new-instance v0, Lcom/com2us/hub/api/resource/CurrentUser;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/CurrentUser;-><init>()V

    move-object v1, v0

    goto/16 :goto_0

    :cond_2
    const-string v0, ""

    const-string v1, ""

    const-string v3, "result"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "resultmsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    :cond_3
    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_0
    const-string v1, "resultmsg"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v3, "|"

    invoke-static {v1, v3}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    :goto_2
    iget-object v3, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncLogin;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncLogin;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iput-object v4, v0, Lcom/com2us/hub/api/async/AsyncLogin;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;

    goto :goto_1

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/q;->a:Lcom/com2us/hub/api/async/AsyncLogin;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncLogin;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v3}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_5
    const-string v3, "errorcode"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "errormsg"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_6
    const-string v0, "mj"

    const-string v1, "AsyncLogin errormsg"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "result"

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_2
.end method
