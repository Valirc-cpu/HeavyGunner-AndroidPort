.class Lcom/com2us/hub/api/async/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

.field final synthetic a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic b:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/api/async/AsyncAccountInfoModify;Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iput-object p2, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    iput-object p3, p0, Lcom/com2us/hub/api/async/a;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/api/async/a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Email:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Password:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getMD5Hash([B)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    new-instance v1, Lcom/com2us/hub/rosemary/RosemaryWSAccount;

    invoke-direct {v1}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;-><init>()V

    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->getCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/com2us/hub/api/async/a;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/com2us/hub/rosemary/RosemaryWSAccount;->setAccountInfoModify(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object v3

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "100"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "modifytype"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "modifyvalue"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_AccessLevel:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    :cond_1
    :goto_1
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iget-object v3, v3, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountInfoModify;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->getEnum(I)Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    move-result-object v0

    invoke-interface {v3, v2, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountInfoModify;->onSuccess(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iput-object v5, v0, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iput-object v5, v0, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountInfoModify;

    :goto_2
    return-void

    :cond_2
    const-string v0, "NOT"

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Birthday:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->birthday:Ljava/lang/String;

    goto :goto_1

    :cond_4
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Blood:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Comment:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    goto :goto_1

    :cond_6
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_CountryCode:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountryNameWithCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    goto :goto_1

    :cond_7
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Email:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->email:Ljava/lang/String;

    goto :goto_1

    :cond_8
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Gender:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    goto :goto_1

    :cond_9
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Password:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Phone:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->phonenumber:Ljava/lang/String;

    goto/16 :goto_1

    :cond_a
    iget-object v3, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    sget-object v4, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->HubAccountInfoType_Username:Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;

    invoke-virtual {v3, v4}, Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iput-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    goto/16 :goto_1

    :cond_b
    const-string v0, ""

    const-string v1, ""

    const-string v2, "result"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "resultmsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    :cond_c
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :try_start_0
    const-string v1, "resultmsg"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "|"

    invoke-static {v1, v2}, Lcom/com2us/hub/util/Util;->stringToArrayListByToken(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_d
    :goto_3
    iget-object v2, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iget-object v2, v2, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountInfoModify;

    invoke-interface {v2, v3, v0, v1}, Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountInfoModify;->onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iput-object v5, v0, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iput-object v5, v0, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountInfoModify;

    goto/16 :goto_2

    :catch_0
    move-exception v1

    iget-object v1, p0, Lcom/com2us/hub/api/async/a;->a:Lcom/com2us/hub/api/async/AsyncAccountInfoModify;

    iget-object v1, v1, Lcom/com2us/hub/api/async/AsyncAccountInfoModify;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "R.string.HUB_ERRORMSG_NETWORK_OFFLINE"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_e
    const-string v2, "errorcode"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    const-string v2, "errormsg"

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    :cond_f
    const-string v0, "result"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "errormsg"

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_3
.end method
