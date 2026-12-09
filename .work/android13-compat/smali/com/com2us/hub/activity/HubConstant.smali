.class public Lcom/com2us/hub/activity/HubConstant;
.super Ljava/lang/Object;


# static fields
.field public static APPID:Ljava/lang/String;

.field private static a:Lcom/com2us/hub/activity/HubCallbackListener;

.field private static a:Lcom/com2us/hub/activity/ie;

.field private static a:Lcom/com2us/hub/api/resource/GameDataManager;

.field private static a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

.field private static a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

.field private static a:Ljava/lang/String;

.field private static a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Ljava/lang/String;

.field private static c:Ljava/lang/String;

.field protected static hubOrientation:I

.field protected static isForwardingActivityLogin:Z

.field protected static isHubInit:Z

.field public static isShowChangeAvatarActionSheet:Z

.field public static mainActivity:Landroid/app/Activity;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    sput-object v2, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    const-string v0, "com.com2us.thirdblade.normal.freefull.google.global.android.common"

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->APPID:Ljava/lang/String;

    sput-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    sput-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isForwardingActivityLogin:Z

    sput v1, Lcom/com2us/hub/activity/HubConstant;->hubOrientation:I

    new-instance v0, Lcom/com2us/hub/api/resource/GameDataManager;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/GameDataManager;-><init>()V

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/GameDataManager;

    new-instance v0, Lcom/com2us/hub/activity/ie;

    invoke-direct {v0}, Lcom/com2us/hub/activity/ie;-><init>()V

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/ie;

    sput-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    sput-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isShowChangeAvatarActionSheet:Z

    sput-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    sput-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    new-instance v0, Lcom/com2us/hub/activity/hd;

    invoke-direct {v0}, Lcom/com2us/hub/activity/hd;-><init>()V

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static DMRead(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 6

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-static {p1}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;->getEnumByCString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;

    move-result-object v3

    invoke-static {p2}, Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;->getEnumByCString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;

    move-result-object v4

    new-instance v0, Lcom/com2us/hub/api/async/AsyncDMRead;

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v5, Lcom/com2us/hub/activity/hL;

    invoke-direct {v5}, Lcom/com2us/hub/activity/hL;-><init>()V

    invoke-direct {v0, v2, v5}, Lcom/com2us/hub/api/async/AsyncDMRead;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;)V

    move v2, p0

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/api/async/AsyncDMRead;->request(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static DMReadConfirm(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static DMWrite(Ljava/lang/String;Ljava/lang/String;[B)I
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/api/resource/dm/DirectMessage;

    invoke-direct {v1}, Lcom/com2us/hub/api/resource/dm/DirectMessage;-><init>()V

    invoke-virtual {v1, p0}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setOpponentUserUid(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setMsgContext(Ljava/lang/String;)V

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    if-eqz v2, :cond_2

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setHubgameitem(Lcom/com2us/hub/api/resource/dm/GameItemDM;)V

    :cond_0
    :goto_0
    sput-object v5, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    sput-object v5, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    array-length v2, p2

    if-lez v2, :cond_1

    new-instance v2, Lcom/com2us/hub/api/resource/dm/Attachment;

    invoke-direct {v2}, Lcom/com2us/hub/api/resource/dm/Attachment;-><init>()V

    invoke-static {p2}, Lcom/com2us/hub/util/Util;->getBitmapFromByteArr([B)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/com2us/hub/api/resource/dm/Attachment;->setImg(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setAttachment(Lcom/com2us/hub/api/resource/dm/Attachment;)V

    :cond_1
    new-instance v2, Lcom/com2us/hub/api/async/AsyncDMWrite;

    sget-object v3, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v4, Lcom/com2us/hub/activity/hN;

    invoke-direct {v4}, Lcom/com2us/hub/activity/hN;-><init>()V

    invoke-direct {v2, v3, v4}, Lcom/com2us/hub/api/async/AsyncDMWrite;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMWrite;)V

    invoke-virtual {v2, v0, v1, v6}, Lcom/com2us/hub/api/async/AsyncDMWrite;->request(Lcom/com2us/hub/api/resource/CurrentUser;Lcom/com2us/hub/api/resource/dm/DirectMessage;Z)V

    sput-object v5, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    sput-object v5, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    return v6

    :cond_2
    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/resource/dm/DirectMessage;->setHubgameinvite(Lcom/com2us/hub/api/resource/dm/GameInviteDM;)V

    goto :goto_0
.end method

.method public static DMWriteSetGameInvite(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    new-instance v0, Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;-><init>()V

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v0, p0}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setGameappid(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v0, p1}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setInviteiconurl(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v0, p2}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setInvitemsg(Ljava/lang/String;)V

    :try_start_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setInvitevar(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v0, p4}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setDownloadurl(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v0, p5}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setAppurl(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameInviteDM;

    invoke-virtual {v0, p6}, Lcom/com2us/hub/api/resource/dm/GameInviteDM;->setWasAccepted(Z)V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static DMWriteSetGameItem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-direct {v0}, Lcom/com2us/hub/api/resource/dm/GameItemDM;-><init>()V

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v0, p0}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setItemappid(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v0, p1}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setItemname(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v0, p2}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setItemdesc(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v0, p3}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setPaidItem(Z)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v0, p4}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setItemimgurl(Ljava/lang/String;)V

    :try_start_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setItemvar(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/dm/GameItemDM;

    invoke-virtual {v0, p6}, Lcom/com2us/hub/api/resource/dm/GameItemDM;->setExpiredate(Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static GetUserBasicProfiles([Ljava/lang/String;)I
    .locals 4

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    array-length v0, p0

    if-gtz v0, :cond_2

    const/16 v0, -0x9

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/api/async/AsyncAccountSearchUid;

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/hub/activity/hO;

    invoke-direct {v3}, Lcom/com2us/hub/activity/hO;-><init>()V

    invoke-direct {v1, v2, v3}, Lcom/com2us/hub/api/async/AsyncAccountSearchUid;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateAccountSearchUid;)V

    invoke-virtual {v1, v0, p0}, Lcom/com2us/hub/api/async/AsyncAccountSearchUid;->request(Lcom/com2us/hub/api/resource/CurrentUser;[Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubAddToUserPool(Lcom/com2us/hub/api/resource/User;)Ljava/lang/String;
    .locals 2

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v0}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/com2us/hub/jni/HubParamFactory;->GetDataCount()I

    move-result v0

    invoke-static {v1, v0}, Lcom/com2us/hub/activity/HubConstant;->callHubAddUserData([Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static HubCallback(II)V
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hR;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/hR;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static HubCallback(IILcom/com2us/hub/jni/HubParamFactory;)V
    .locals 2

    if-nez p2, :cond_0

    :try_start_0
    invoke-static {p0, p1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hS;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/hub/activity/hS;-><init>(IILcom/com2us/hub/jni/HubParamFactory;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hT;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/hT;-><init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V
    .locals 2

    if-nez p2, :cond_0

    :try_start_0
    invoke-static {p0, p1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hU;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/hub/activity/hU;-><init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V
    .locals 2

    if-nez p2, :cond_0

    :try_start_0
    invoke-static {p0, p1}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hV;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/com2us/hub/activity/hV;-><init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;ILcom/com2us/hub/jni/HubParamFactory;I)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static HubCallbackGetOrdinalByString(Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->values()[Lcom/com2us/hub/api/CSHubType$HubCommandType;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, -0x1

    :goto_1
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->values()[Lcom/com2us/hub/api/CSHubType$HubCommandType;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->values()[Lcom/com2us/hub/api/CSHubType$HubCommandType;

    move-result-object v1

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->ordinal()I

    move-result v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static HubCallbackGetStringByOrdinal(I)Ljava/lang/String;
    .locals 1

    if-ltz p0, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->values()[Lcom/com2us/hub/api/CSHubType$HubCommandType;

    move-result-object v0

    array-length v0, v0

    if-gt v0, p0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->values()[Lcom/com2us/hub/api/CSHubType$HubCommandType;

    move-result-object v0

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubCommandType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static HubCallbackSetListener(Lcom/com2us/hub/activity/HubCallbackListener;)V
    .locals 0

    sput-object p0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    return-void
.end method

.method public static HubChangeOrientation(I)I
    .locals 1

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {p0}, Lcom/com2us/hub/activity/HubConstant;->getAndroidOrientationWithDisplayOrientation(I)I

    move-result v0

    sput v0, Lcom/com2us/hub/activity/HubConstant;->hubOrientation:I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubCheckGameDataExist(IJ)I
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hq;

    invoke-direct {v1, p1, p2, p0}, Lcom/com2us/hub/activity/hq;-><init>(JI)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubDownloadCompleteGameData(IJLjava/lang/String;)I
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hu;

    invoke-direct {v1, p1, p2, p3, p0}, Lcom/com2us/hub/activity/hu;-><init>(JLjava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubDownloadGameData(IJLjava/lang/String;)I
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/ht;

    invoke-direct {v1, p1, p2, p3, p0}, Lcom/com2us/hub/activity/ht;-><init>(JLjava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubDownloadUserAvatar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 7

    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/com2us/hub/activity/hP;

    move-object v1, p1

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/com2us/hub/activity/hP;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v6, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hW;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hW;-><init>(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;)V
    .locals 2

    if-nez p1, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hY;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/hY;-><init>(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;I)V
    .locals 2

    if-nez p1, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/com2us/hub/activity/HubConstant;->HubEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/HubCallbackListener;

    new-instance v1, Lcom/com2us/hub/activity/hZ;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/hub/activity/hZ;-><init>(Lcom/com2us/hub/api/CSHubType$HubEventType;Lcom/com2us/hub/jni/HubParamFactory;I)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/HubCallbackListener;->onCallback(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static HubEventCallbackGetOrdinalByString(Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubEventType;->values()[Lcom/com2us/hub/api/CSHubType$HubEventType;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, -0x1

    :goto_1
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubEventType;->values()[Lcom/com2us/hub/api/CSHubType$HubEventType;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/com2us/hub/api/CSHubType$HubEventType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubEventType;->values()[Lcom/com2us/hub/api/CSHubType$HubEventType;

    move-result-object v1

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubEventType;->ordinal()I

    move-result v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static HubEventCallbackGetStringByOrdinal(I)Ljava/lang/String;
    .locals 1

    if-ltz p0, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubEventType;->values()[Lcom/com2us/hub/api/CSHubType$HubEventType;

    move-result-object v0

    array-length v0, v0

    if-gt v0, p0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubEventType;->values()[Lcom/com2us/hub/api/CSHubType$HubEventType;

    move-result-object v0

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubEventType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static HubGetAccessLevelType()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;->HubAccessLevelType_Everyone:Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;->name()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_1
    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;->HubAccessLevelType_FriendsOnly:Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->auth:Ljava/lang/String;

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;->HubAccessLevelType_OnlyMe:Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubGetAvatar(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 8

    const/4 v1, 0x0

    const/16 v7, 0x64

    invoke-static {p0}, Lcom/com2us/hub/api/CSHubType;->getAvatarTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    invoke-static {p1}, Lcom/com2us/hub/api/CSHubType;->getImageTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v2

    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->HubUserAvatarType_Public:Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v4

    const-string v0, "HubGetAvatar"

    new-instance v5, Ljava/lang/StringBuilder;

    iget-object v6, v4, Lcom/com2us/hub/api/resource/CurrentUser;->privavatar:Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v4, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    check-cast v0, [B

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->HubUserAvatarType_Private:Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Jpeg:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/CurrentUser;->getPriavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v7, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    :cond_0
    :goto_0
    return-object v1

    :cond_1
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Native:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/CurrentUser;->getPriavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Png:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/CurrentUser;->getPriavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v7, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_URL:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, v4, Lcom/com2us/hub/api/resource/CurrentUser;->privavatar:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Wrapper:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->HubUserAvatarType_Public:Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Jpeg:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v7, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :cond_6
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Native:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    goto :goto_0

    :cond_7
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Png:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v4}, Lcom/com2us/hub/api/resource/CurrentUser;->getPubavatarBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v7, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto/16 :goto_0

    :catch_2
    move-exception v0

    goto/16 :goto_0

    :cond_8
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_URL:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, v4, Lcom/com2us/hub/api/resource/CurrentUser;->pubavatar:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    goto/16 :goto_0

    :cond_9
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Wrapper:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v2, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :catch_3
    move-exception v0

    goto/16 :goto_0
.end method

.method public static HubGetBloodtype()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "U"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->HubUserBloodType_Unknown:Lcom/com2us/hub/api/CSHubType$HubUserBloodType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->name()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_1
    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "A"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->HubUserBloodType_A:Lcom/com2us/hub/api/CSHubType$HubUserBloodType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "B"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->HubUserBloodType_B:Lcom/com2us/hub/api/CSHubType$HubUserBloodType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v2, "AB"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->HubUserBloodType_AB:Lcom/com2us/hub/api/CSHubType$HubUserBloodType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->bloodtype:Ljava/lang/String;

    const-string v1, "O"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->HubUserBloodType_O:Lcom/com2us/hub/api/CSHubType$HubUserBloodType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserBloodType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubGetComment()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetCountryCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$CountryCodeType;->CountryCodeType_ISO3166_1_Alpha2:Lcom/com2us/hub/api/CSHubType$CountryCodeType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$CountryCodeType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->countryCode:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/com2us/hub/api/CSHubType$CountryCodeType;->CountryCodeType_ISO3166_1_Alpha3:Lcom/com2us/hub/api/CSHubType$CountryCodeType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$CountryCodeType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$CountryCodeType;->CountryCodeType_ISO3166_1_Numeric:Lcom/com2us/hub/api/CSHubType$CountryCodeType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$CountryCodeType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubGetCountryFlag(Ljava/lang/String;)[B
    .locals 5

    const/16 v4, 0x64

    const/4 v1, 0x0

    const-string v0, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HubGetCountryFlag : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    move-object v0, v1

    check-cast v0, [B

    invoke-static {p0}, Lcom/com2us/hub/api/CSHubType;->getImageTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v0

    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_URL:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    :goto_0
    return-object v1

    :cond_1
    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Jpeg:Lcom/com2us/hub/api/CSHubType$HubImageType;

    if-ne v0, v3, :cond_2

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iget-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_2
    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Png:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iget-object v1, v2, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :cond_3
    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Native:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v0, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    iget-object v0, v2, Lcom/com2us/hub/api/resource/CurrentUser;->bmp_flag:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    goto :goto_0

    :cond_4
    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Wrapper:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v0, v2}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0
.end method

.method public static HubGetCountryFlagByCode(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 5

    const/16 v4, 0x64

    const/4 v1, 0x0

    const-string v0, "mj"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HubGetCountryFlagByCode : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/com2us/hub/api/resource/CountryFlag;->getDrawableWithCountry2Code(Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v2

    invoke-static {p0}, Lcom/com2us/hub/api/CSHubType;->getImageTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v3

    move-object v0, v1

    check-cast v0, [B

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_URL:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-object v1

    :cond_1
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Jpeg:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Png:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v1, v2, v4, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    :try_start_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Native:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v1

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Wrapper:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0
.end method

.method public static HubGetCountryName()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->countryName:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetDefaultLanguage()Ljava/lang/String;
    .locals 1

    const-string v0, "KR"

    return-object v0
.end method

.method public static HubGetEmailAddress()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->email:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetErrorMessage()Ljava/lang/String;
    .locals 1

    const-string v0, "error msg."

    return-object v0
.end method

.method public static HubGetForgotURL()Ljava/lang/String;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/api/resource/CountryFlag;->getInstance()Lcom/com2us/hub/api/resource/CountryFlag;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getSettings()Lcom/com2us/hub/api/CSHubSettings;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/api/CSHubSettings;->apiCountryCode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/CountryFlag;->getCountry3CodeToCountry2Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "kr"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v0, "ko"

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://m.member.com2us.com/redirectinputuserinfo.c2s?lang="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "mj"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "HubGetForgotURL : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " -> "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static HubGetGameData()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/GameDataManager;

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/GameDataManager;->getGameData()[B

    move-result-object v0

    return-object v0
.end method

.method public static HubGetGameDataSize()I
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/GameDataManager;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameDataManager;->gameDataList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public static HubGetGameDataUploadInfo(I)Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/GameDataManager;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameDataManager;->gameDataList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static HubGetGameDataUploadInfoEx(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 10

    const/4 v5, 0x0

    const/4 v4, 0x5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eq v0, v4, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    const/4 v0, 0x2

    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/Locale;

    invoke-direct {v3, v0, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p3, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v8, v0

    :goto_1
    invoke-virtual {v8, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/GameDataManager;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/GameDataManager;->gameDataList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/com2us/hub/api/resource/GameData;

    iget-object v0, v7, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {v0, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iget-object v0, v7, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    const/4 v2, 0x7

    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iget-object v0, v7, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    const/16 v3, 0x8

    const/16 v4, 0xa

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iget-object v0, v7, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    const/16 v4, 0xb

    const/16 v5, 0xd

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iget-object v0, v7, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    const/16 v5, 0xe

    const/16 v6, 0x10

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iget-object v0, v7, Lcom/com2us/hub/api/resource/GameData;->date:Ljava/lang/String;

    const/16 v6, 0x11

    const/16 v9, 0x13

    invoke-virtual {v0, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    new-instance v0, Ljava/util/GregorianCalendar;

    add-int/lit8 v2, v2, -0x1

    invoke-direct/range {v0 .. v6}, Ljava/util/GregorianCalendar;-><init>(IIIIII)V

    const-string v1, "GMT"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v1

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v1

    int-to-long v1, v1

    new-instance v3, Ljava/util/Date;

    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTimeInMillis()J

    move-result-wide v4

    add-long v0, v4, v1

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    new-instance v0, Lcom/com2us/hub/api/resource/GameData;

    iget-object v1, v7, Lcom/com2us/hub/api/resource/GameData;->id:Ljava/lang/String;

    invoke-virtual {v8, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/resource/GameData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :catch_0
    move-exception v0

    :try_start_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v8, v0

    goto/16 :goto_1

    :catch_1
    move-exception v0

    :try_start_2
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    move-object v8, v0

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    throw v0
.end method

.method public static HubGetGender()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "M"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserGenderType;->HubUserGenderType_Male:Lcom/com2us/hub/api/CSHubType$HubUserGenderType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserGenderType;->name()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-object v1, v0, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v2, "F"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserGenderType;->HubUserGenderType_Female:Lcom/com2us/hub/api/CSHubType$HubUserGenderType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserGenderType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->gender:Ljava/lang/String;

    const-string v1, "U"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserGenderType;->HubUserGenderType_Unknown:Lcom/com2us/hub/api/CSHubType$HubUserGenderType;

    invoke-virtual {v0}, Lcom/com2us/hub/api/CSHubType$HubUserGenderType;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubGetLastLoginEmailAddress()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/ie;

    iget-object v0, v0, Lcom/com2us/hub/activity/ie;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/api/CSHub;->setLastLoginID(Ljava/lang/String;)Z

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/ie;

    iget-object v0, v0, Lcom/com2us/hub/activity/ie;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetLastLoginInformation(I)I
    .locals 3

    new-instance v0, Lcom/com2us/hub/api/async/AsyncLastLoginInfo;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/hv;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/hv;-><init>(I)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncLastLoginInfo;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLastLoginInfo;)V

    invoke-virtual {v0}, Lcom/com2us/hub/api/async/AsyncLastLoginInfo;->request()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubGetLastLoginUsername()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/ie;

    iget-object v0, v0, Lcom/com2us/hub/activity/ie;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/api/CSHub;->setLastLoginID(Ljava/lang/String;)Z

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/ie;

    iget-object v0, v0, Lcom/com2us/hub/activity/ie;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetPassword()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->c:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetPhonenumber()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->phonenumber:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetSessionKey()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->sessionkey:Ljava/lang/String;

    return-object v0
.end method

.method public static HubGetUniqueDeviceId()J
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->did:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static HubGetUniqueUserId()J
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->uid:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static HubGetUserAvatarData([BLjava/lang/String;Ljava/lang/String;)[B
    .locals 5

    const/16 v4, 0x64

    const/4 v0, 0x0

    invoke-static {p1}, Lcom/com2us/hub/api/CSHubType;->getImageTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v1

    invoke-static {p0}, Lcom/com2us/hub/util/Util;->getBitmapFromByteArr([B)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_URL:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v1, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Jpeg:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v1, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2, v0, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    :try_start_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_2
    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Png:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v1, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2, v0, v4, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_0

    :cond_3
    sget-object v3, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Native:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v1, v3}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {v2}, Lcom/com2us/hub/util/Util;->getByteArrFromBitmap(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    goto :goto_0

    :cond_4
    sget-object v2, Lcom/com2us/hub/api/CSHubType$HubImageType;->HubImageType_Wrapper:Lcom/com2us/hub/api/CSHubType$HubImageType;

    invoke-virtual {v1, v2}, Lcom/com2us/hub/api/CSHubType$HubImageType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0
.end method

.method public static HubGetUsername()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/api/resource/CurrentUser;->nickname:Ljava/lang/String;

    return-object v0
.end method

.method public static HubHideHubIcon()I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hX;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hX;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubInitialize(II)I
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x0

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-eqz v0, :cond_0

    :goto_0
    return v5

    :cond_0
    const-string v0, "%d"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Lcom/com2us/hub/api/CSHubSettings;

    sget-object v3, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    sget-object v4, Lcom/com2us/hub/activity/HubConstant;->APPID:Ljava/lang/String;

    invoke-direct {v2, v3, v0, v4, v1}, Lcom/com2us/hub/api/CSHubSettings;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;)V

    new-instance v0, Lcom/com2us/hub/activity/ho;

    invoke-direct {v0}, Lcom/com2us/hub/activity/ho;-><init>()V

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {v1, v2, v0}, Lcom/com2us/hub/api/CSHub;->initialize(Landroid/app/Activity;Lcom/com2us/hub/api/CSHubSettings;Lcom/com2us/hub/api/CSHubDelegate;)V

    invoke-static {p1}, Lcom/com2us/hub/activity/HubConstant;->getAndroidOrientationWithDisplayOrientation(I)I

    move-result v0

    sput v0, Lcom/com2us/hub/activity/HubConstant;->hubOrientation:I

    sput-boolean v6, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hz;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hz;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static HubInitializeJNI(Landroid/app/Activity;)V
    .locals 0

    sput-object p0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-static {}, Lcom/com2us/hub/activity/HubConstant;->callCSHubInitialize()V

    return-void
.end method

.method public static HubIsLogin()Z
    .locals 1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    return v0
.end method

.method public static HubIsShowHubIcon()Z
    .locals 4

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "com2ushubbutton"

    const-string v2, "id"

    sget-object v3, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubLogin(ILjava/lang/String;Ljava/lang/String;)I
    .locals 3

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, -0xa

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/com2us/hub/api/async/AsyncLogin;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/hf;

    invoke-direct {v2, p2, p0}, Lcom/com2us/hub/activity/hf;-><init>(Ljava/lang/String;I)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncLogin;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;)V

    invoke-virtual {v0, p1, p2}, Lcom/com2us/hub/api/async/AsyncLogin;->request(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubLoginCreate()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hj;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hj;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static HubLoginDestroy()V
    .locals 2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->logoutUser()V

    const-string v0, "mj"

    const-string v1, "HubLoginDestroy"

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hk;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hk;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static HubLoginEx(ILjava/lang/String;Ljava/lang/String;IZZ)I
    .locals 3

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, -0xa

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/com2us/hub/api/async/AsyncLogin;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/hg;

    invoke-direct {v2, p5, p4, p2, p0}, Lcom/com2us/hub/activity/hg;-><init>(ZZLjava/lang/String;I)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncLogin;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;)V

    if-eqz p4, :cond_2

    invoke-static {p2}, Lcom/com2us/hub/activity/HubConstant;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_2
    invoke-virtual {v0, p1, p2}, Lcom/com2us/hub/api/async/AsyncLogin;->request(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubLoginWithSessionKey(IJJLjava/lang/String;)I
    .locals 4

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, -0xa

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "com2ushubbutton"

    const-string v2, "id"

    sget-object v3, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/com2us/hub/api/async/AsyncSessionKeyLogin;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/hh;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/hh;-><init>(I)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncSessionKeyLogin;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateSessionKeyLogin;)V

    new-instance v1, Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/String;

    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, p5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/api/async/AsyncSessionKeyLogin;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubLogout(I)I
    .locals 3

    const/4 v0, -0x1

    const-string v1, "mj"

    const-string v2, "logoutUser"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v1

    if-nez v1, :cond_0

    :try_start_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->logoutUser()V

    const-string v1, "mj"

    const-string v2, "logoutUser 1"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "mj"

    const-string v2, "logoutUser 3"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    invoke-static {p0, v0}, Lcom/com2us/hub/activity/HubConstant;->HubCallback(II)V

    const-string v1, "mj"

    const-string v2, "logoutUser 4"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return v0

    :catch_0
    move-exception v1

    :try_start_1
    const-string v1, "mj"

    const-string v2, "logoutUser 2"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "mj"

    const-string v2, "logoutUser 3"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "mj"

    const-string v2, "logoutUser 3"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    throw v0

    :cond_0
    new-instance v0, Lcom/com2us/hub/api/async/AsyncLogout;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/hi;

    invoke-direct {v2, p0}, Lcom/com2us/hub/activity/hi;-><init>(I)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncLogout;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogout;)V

    invoke-virtual {v0}, Lcom/com2us/hub/api/async/AsyncLogout;->request()V

    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static HubRefreshSessionKey(I)I
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hl;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hl;-><init>(I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubReleaseAllCachedAvatarImage()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static HubReleaseTabResources()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static HubSetDefaultLanguage(Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static HubSetForgotURL(Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static HubSetReleaseGameTabWhenMainClosed()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static HubShowFindFriends()I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/ib;

    invoke-direct {v1}, Lcom/com2us/hub/activity/ib;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubShowHubIcon(I)I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hM;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hM;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubShowJoin()I
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hp;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hp;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubShowLogin(Z)I
    .locals 3

    const/4 v0, 0x0

    const-string v1, "mj"

    const-string v2, "HubShowLogin"

    invoke-static {v1, v2}, Lcom/com2us/hub/internal/CSHubInternal;->log(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->isTemp()Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v0, -0xa

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/id;

    invoke-direct {v2}, Lcom/com2us/hub/activity/id;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    sput-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isForwardingActivityLogin:Z

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/he;

    invoke-direct {v2}, Lcom/com2us/hub/activity/he;-><init>()V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method public static HubShowMain(I)I
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hm;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hm;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubShowMainEx(ILjava/lang/String;)I
    .locals 2

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/hn;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/hn;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubShowMoreGames()I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/ia;

    invoke-direct {v1}, Lcom/com2us/hub/activity/ia;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubShowPrivateProfile()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public static HubShowPrivateProfileAndChangePublicAvatar()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public static HubShowUserProfile(J)I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/hub/activity/ic;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/ic;-><init>(J)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static HubUnCompressData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "./"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/zip/CheckedInputStream;

    new-instance v4, Ljava/util/zip/Adler32;

    invoke-direct {v4}, Ljava/util/zip/Adler32;-><init>()V

    invoke-direct {v2, v3, v4}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V

    new-instance v3, Ljava/util/zip/ZipInputStream;

    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-direct {v4, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_1
    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-virtual {v3}, Ljava/util/zip/ZipInputStream;->close()V

    move v0, v1

    :goto_2
    return v0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    const/16 v4, 0x800

    new-array v4, v4, [B

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/BufferedOutputStream;

    const/16 v6, 0x800

    invoke-direct {v2, v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    :goto_3
    const/4 v5, 0x0

    const/16 v6, 0x800

    invoke-virtual {v3, v4, v5, v6}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v5

    if-ne v5, v0, :cond_3

    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->flush()V

    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_2

    :cond_3
    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v5}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3
.end method

.method public static HubUninitialize()I
    .locals 1

    const/4 v0, 0x0

    invoke-static {}, Lcom/com2us/hub/rosemary/RosemarySharedData;->unInit()Z

    sput-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    return v0
.end method

.method public static HubUploadCompleteGameData(IJLjava/lang/String;)I
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hs;

    invoke-direct {v1, p1, p2, p3, p0}, Lcom/com2us/hub/activity/hs;-><init>(JLjava/lang/String;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubUploadGameData(IJZLjava/lang/String;[BI)I
    .locals 8

    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/com2us/hub/activity/hr;

    move-wide v1, p1

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/activity/hr;-><init>(JZLjava/lang/String;[BI)V

    invoke-direct {v7, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    return v0
.end method

.method public static HubUseTestServer()I
    .locals 2

    const/16 v0, -0x10

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_0

    :goto_0
    return v0

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/com2us/hub/api/CSHub;->useTestServer()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static a(Ljava/lang/String;I)I
    .locals 3

    new-instance v0, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;

    sget-object v1, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v2, Lcom/com2us/hub/activity/hQ;

    invoke-direct {v2, p1}, Lcom/com2us/hub/activity/hQ;-><init>(I)V

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateVerifyUserIDPasswd;)V

    invoke-virtual {v0, p0}, Lcom/com2us/hub/api/async/AsyncVerifyUserIDPasswd;->request(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private static a(I)Landroid/widget/ImageButton;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic a()Lcom/com2us/hub/activity/ie;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/activity/ie;

    return-object v0
.end method

.method static synthetic a()Lcom/com2us/hub/api/resource/GameDataManager;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Lcom/com2us/hub/api/resource/GameDataManager;

    return-object v0
.end method

.method static synthetic a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/com2us/hub/activity/HubConstant;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(II[Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/com2us/hub/activity/HubConstant;->callHubCallback(II[Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic a(II[Ljava/lang/String;II)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/com2us/hub/activity/HubConstant;->callHubCallbackWithParam(II[Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic a(I[Ljava/lang/String;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/com2us/hub/activity/HubConstant;->callHubEventCallback(I[Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic a(I[Ljava/lang/String;II)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/com2us/hub/activity/HubConstant;->callHubEventCallbackWithParam(I[Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic a(Ljava/util/ArrayList;)V
    .locals 0

    sput-object p0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    return-void
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lcom/com2us/hub/util/CryptoAES;

    invoke-direct {v1}, Lcom/com2us/hub/util/CryptoAES;-><init>()V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getUDID()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-static {v4}, Lcom/com2us/hub/util/Util;->decodeBase64([B)[B

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Lcom/com2us/hub/util/CryptoAES;->decrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static native callCSHubInitialize()V
.end method

.method public static native callHubAddUserAvatar(Ljava/lang/String;Ljava/lang/String;[B)V
.end method

.method public static native callHubAddUserData([Ljava/lang/String;I)Ljava/lang/String;
.end method

.method private static native callHubCallback(II[Ljava/lang/String;I)V
.end method

.method private static native callHubCallbackWithParam(II[Ljava/lang/String;II)V
.end method

.method private static native callHubEventCallback(I[Ljava/lang/String;I)V
.end method

.method private static native callHubEventCallbackWithParam(I[Ljava/lang/String;II)V
.end method

.method public static createUserList(Ljava/lang/String;)[Ljava/lang/String;
    .locals 7

    const/4 v2, 0x0

    const-string v0, "AllFriends"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v4

    new-instance v5, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v5}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_1

    invoke-virtual {v5}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v0

    :goto_2
    return-object v0

    :cond_0
    new-instance v6, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v6}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_0

    :cond_1
    new-instance v1, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v1}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_2
    const-string v0, "GameFriends"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfGame()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v3, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v3}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :goto_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_3

    invoke-virtual {v3}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_3
    new-instance v4, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v4}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_3

    :cond_4
    const-string v0, "OtherFriends"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfOther()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v3, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v3}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :goto_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_5

    invoke-virtual {v3}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_5
    new-instance v4, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v4}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_4

    :cond_6
    const-string v0, "ReqByMe"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToYou()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v3, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v3}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :goto_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_7

    invoke-virtual {v3}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_7
    new-instance v4, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v4}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_5

    :cond_8
    const-string v0, "ReqFromOther"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/FriendsManager;->getFriendsOfRequestToMe()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v3, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v3}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :goto_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_9

    invoke-virtual {v3}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_9
    new-instance v4, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v4}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6

    :cond_a
    const-string v0, "SearchedUsers"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance v1, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v1}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    :goto_7
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v2, v0, :cond_b

    invoke-virtual {v1}, Lcom/com2us/hub/jni/HubParamFactory;->GetData()[Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_b
    new-instance v3, Lcom/com2us/hub/jni/HubParamFactory;

    invoke-direct {v3}, Lcom/com2us/hub/jni/HubParamFactory;-><init>()V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->uid:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->comment:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->gender:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->bloodtype:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->friendtype:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryCode:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->countryName:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/resource/User;

    iget-object v0, v0, Lcom/com2us/hub/api/resource/User;->privavatar:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/com2us/hub/jni/HubParamFactory;->AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    :cond_c
    const/4 v0, 0x0

    goto/16 :goto_2
.end method

.method public static getAndroidOrientationWithDisplayOrientation(I)I
    .locals 1

    const/4 v0, 0x4

    packed-switch p0, :pswitch_data_0

    :goto_0
    :pswitch_0
    return v0

    :pswitch_1
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getFriendRequestList()I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hH;

    invoke-direct {v1}, Lcom/com2us/hub/activity/hH;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getJoinTempEmail()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static getJoinTempPassword()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/com2us/hub/activity/HubConstant;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getJoinTempUsername()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static getTempUserUniqueUserId()J
    .locals 3

    const-wide/16 v0, 0x0

    sget-boolean v2, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v2, :cond_1

    :cond_0
    :goto_0
    return-wide v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->getUniqueUserId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_0
.end method

.method public static getUserProfile(JI)I
    .locals 6

    const/4 v0, 0x0

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/api/resource/CurrentUser;->getFriendsManager()Lcom/com2us/hub/api/resource/FriendsManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/com2us/hub/api/resource/FriendsManager;->findUserByUID(Ljava/lang/String;)Lcom/com2us/hub/api/resource/User;

    move-result-object v3

    if-eqz v3, :cond_2

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/com2us/hub/activity/hI;

    invoke-direct {v2, v3, p2}, Lcom/com2us/hub/activity/hI;-><init>(Lcom/com2us/hub/api/resource/User;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_2
    new-instance v3, Lcom/com2us/hub/api/async/AsyncFriendProfile;

    sget-object v4, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v5, Lcom/com2us/hub/activity/hJ;

    invoke-direct {v5, p2}, Lcom/com2us/hub/activity/hJ;-><init>(I)V

    invoke-direct {v3, v4, v5}, Lcom/com2us/hub/api/async/AsyncFriendProfile;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendProfile;)V

    invoke-virtual {v3, v2, v1, v0, v0}, Lcom/com2us/hub/api/async/AsyncFriendProfile;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;II)V

    goto :goto_0
.end method

.method public static hasTempUser()Z
    .locals 1

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v0

    goto :goto_0
.end method

.method public static hubHideLogin()I
    .locals 1

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->close()Z

    const/4 v0, 0x0

    return v0
.end method

.method public static hubIsShowLogin()Z
    .locals 1

    invoke-static {}, Lcom/com2us/hub/api/ui/Dashboard;->isOpen()Z

    move-result v0

    return v0
.end method

.method public static hubPause()I
    .locals 4

    const/4 v0, 0x0

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    invoke-static {}, Lcom/com2us/hub/api/CSHubUpdate;->getInstance()Lcom/com2us/hub/api/CSHubUpdate;

    move-result-object v2

    new-instance v3, Lcom/com2us/hub/activity/hD;

    invoke-direct {v3}, Lcom/com2us/hub/activity/hD;-><init>()V

    invoke-virtual {v2, v1, v0, v3}, Lcom/com2us/hub/api/CSHubUpdate;->changeStatus(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/asyncdelegate/AsyncDelegateBasic;)V

    goto :goto_0
.end method

.method public static hubResume()I
    .locals 4

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    invoke-static {}, Lcom/com2us/hub/api/CSHubUpdate;->getInstance()Lcom/com2us/hub/api/CSHubUpdate;

    move-result-object v1

    const/4 v2, 0x1

    new-instance v3, Lcom/com2us/hub/activity/hE;

    invoke-direct {v3}, Lcom/com2us/hub/activity/hE;-><init>()V

    invoke-virtual {v1, v0, v2, v3}, Lcom/com2us/hub/api/CSHubUpdate;->changeStatus(Lcom/com2us/hub/api/resource/CurrentUser;ZLcom/com2us/hub/api/asyncdelegate/AsyncDelegateBasic;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isExistJoinTempEmail()Z
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->b:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isExistJoinTempUsername()Z
    .locals 1

    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isLockedTempUser()Z
    .locals 2

    const/4 v0, 0x0

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v0

    goto :goto_0
.end method

.method public static isLoginTempUser()Z
    .locals 3

    const/4 v0, 0x0

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/CSHub;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/CurrentUser;->isTemp()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static joinTempUser(I)I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, -0xa

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/hy;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hy;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/TempUser;->join(Lcom/com2us/hub/api/resource/TempUser$AsyncDelegateJoinTempUser;)Z

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static loginTempUser(I)I
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v0

    if-nez v0, :cond_1

    const/16 v0, -0x9

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/com2us/hub/api/CSHub;->isUserLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, -0xa

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/activity/hC;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hC;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/resource/TempUser;->login(Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateLogin;)Z

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static postHandlerForCallback(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hw;

    invoke-direct {v1, p0, p1}, Lcom/com2us/hub/activity/hw;-><init>(Lcom/com2us/hub/api/CSHubType$HubCommandType;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static postHandlerForEventCallback(Lcom/com2us/hub/api/CSHubType$HubEventType;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/activity/hx;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/hx;-><init>(Lcom/com2us/hub/api/CSHubType$HubEventType;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static removeTempUser()I
    .locals 2

    const/4 v0, -0x1

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_1

    const/16 v0, -0x10

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/TempUser;->isLock()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/api/resource/TempUser;->remove()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static requestMakeFriend(J)I
    .locals 4

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_2

    const/16 v0, -0x9

    goto :goto_0

    :cond_2
    new-instance v1, Lcom/com2us/hub/api/async/AsyncFriendRequest;

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/hub/activity/hF;

    invoke-direct {v3}, Lcom/com2us/hub/activity/hF;-><init>()V

    invoke-direct {v1, v2, v3}, Lcom/com2us/hub/api/async/AsyncFriendRequest;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequest;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/com2us/hub/api/async/AsyncFriendRequest;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static searchFriends(Ljava/lang/String;)I
    .locals 4

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v0

    new-instance v1, Lcom/com2us/hub/api/async/AsyncFriendSearch;

    sget-object v2, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v3, Lcom/com2us/hub/activity/hK;

    invoke-direct {v3}, Lcom/com2us/hub/activity/hK;-><init>()V

    invoke-direct {v1, v2, v3}, Lcom/com2us/hub/api/async/AsyncFriendSearch;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendSearch;)V

    sget-object v2, Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;->HubSearch:Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;

    invoke-virtual {v1, v0, p0, v2}, Lcom/com2us/hub/api/async/AsyncFriendSearch;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/rosemary/RosemaryType$RequestFrom;)V

    const/4 v0, 0x0

    return v0
.end method

.method public static setFriendRequestAction(JLjava/lang/String;)I
    .locals 5

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v1, :cond_0

    const/16 v0, -0x10

    :goto_0
    return v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/com2us/hub/internal/CSHubInternal;->isUserLoggedIn()Z

    move-result v1

    if-nez v1, :cond_1

    const/16 v0, -0x18

    goto :goto_0

    :cond_1
    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-gtz v1, :cond_2

    const/16 v0, -0x9

    goto :goto_0

    :cond_2
    invoke-static {p2}, Lcom/com2us/hub/api/CSHubType;->getFriendRequestActionTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;

    sget-object v3, Lcom/com2us/hub/activity/HubConstant;->mainActivity:Landroid/app/Activity;

    new-instance v4, Lcom/com2us/hub/activity/hG;

    invoke-direct {v4}, Lcom/com2us/hub/activity/hG;-><init>()V

    invoke-direct {v2, v3, v4}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;-><init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateFriendRequestAction;)V

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v3

    invoke-virtual {v3}, Lcom/com2us/hub/internal/CSHubInternal;->getCurrentUser()Lcom/com2us/hub/api/resource/CurrentUser;

    move-result-object v3

    invoke-virtual {v2, v3, v0, v1}, Lcom/com2us/hub/api/async/AsyncFriendRequestAction;->request(Lcom/com2us/hub/api/resource/CurrentUser;Ljava/lang/String;Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static setJoinTempEmail(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/com2us/hub/activity/HubConstant;->b:Ljava/lang/String;

    return-void
.end method

.method public static setJoinTempPassword(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance v0, Lcom/com2us/hub/util/CryptoAES;

    invoke-direct {v0}, Lcom/com2us/hub/util/CryptoAES;-><init>()V

    new-instance v1, Ljava/lang/String;

    invoke-static {}, Lcom/com2us/hub/internal/CSHubInternal;->getInstance()Lcom/com2us/hub/internal/CSHubInternal;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/hub/internal/CSHubInternal;->getUDID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, p0}, Lcom/com2us/hub/util/CryptoAES;->encrypt(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/util/Util;->encodeBase64([B)[B

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    sput-object v1, Lcom/com2us/hub/activity/HubConstant;->c:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    sget-object v0, Lcom/com2us/hub/activity/HubConstant;->c:Ljava/lang/String;

    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    sput-object v0, Lcom/com2us/hub/activity/HubConstant;->c:Ljava/lang/String;

    goto :goto_0
.end method

.method public static setJoinTempUsername(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/com2us/hub/activity/HubConstant;->a:Ljava/lang/String;

    return-void
.end method

.method public static setLockedTempUser(Z)V
    .locals 1

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isHubInit:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/api/resource/TempUser;->isExist()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/api/resource/TempUser;->getInstance()Lcom/com2us/hub/api/resource/TempUser;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/com2us/hub/api/resource/TempUser;->setLock(Z)V

    goto :goto_0
.end method
