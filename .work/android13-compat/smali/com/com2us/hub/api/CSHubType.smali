.class public Lcom/com2us/hub/api/CSHubType;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/api/CSHubType$CountryCodeType;,
        Lcom/com2us/hub/api/CSHubType$DisplayOrientation;,
        Lcom/com2us/hub/api/CSHubType$HubAccessLevelType;,
        Lcom/com2us/hub/api/CSHubType$HubAccountInfoType;,
        Lcom/com2us/hub/api/CSHubType$HubCommandType;,
        Lcom/com2us/hub/api/CSHubType$HubDMReadReadTargetType;,
        Lcom/com2us/hub/api/CSHubType$HubDMReadReadType;,
        Lcom/com2us/hub/api/CSHubType$HubEventType;,
        Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;,
        Lcom/com2us/hub/api/CSHubType$HubIconPositionType;,
        Lcom/com2us/hub/api/CSHubType$HubImageType;,
        Lcom/com2us/hub/api/CSHubType$HubLoginViewType;,
        Lcom/com2us/hub/api/CSHubType$HubMainStartType;,
        Lcom/com2us/hub/api/CSHubType$HubPropertyType;,
        Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;,
        Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;,
        Lcom/com2us/hub/api/CSHubType$HubUserBloodType;,
        Lcom/com2us/hub/api/CSHubType$HubUserGenderType;,
        Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;,
        Lcom/com2us/hub/api/CSHubType$HubUserListType;,
        Lcom/com2us/hub/api/CSHubType$HubUserOnOffStatusType;,
        Lcom/com2us/hub/api/CSHubType$HubUserRelationshipType;,
        Lcom/com2us/hub/api/CSHubType$IconPositionType;,
        Lcom/com2us/hub/api/CSHubType$ReadTarget;
    }
.end annotation


# static fields
.field public static final M_E_ACCESS:I = -0x18

.field public static final M_E_ACCESSDENY:I = -0x24

.field public static final M_E_ERROR:I = -0x1

.field public static final M_E_EXIST:I = -0x5

.field public static final M_E_INVALID:I = -0x9

.field public static final M_E_INVALIDDATA:I = -0x41

.field public static final M_E_ISCONN:I = -0xa

.field public static final M_E_MAXCOUNT:I = -0x42

.field public static final M_E_NOENT:I = -0xc

.field public static final M_E_NOMEMORY:I = -0x11

.field public static final M_E_NOTSUP:I = -0x10

.field public static final M_E_SHORTBUF:I = -0x12

.field public static final M_E_SUCCESS:I = 0x0

.field public static final M_E_TIMEOUT:I = -0x14

.field public static final M_E_WOULDBLOCK:I = -0x13


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAvatarSizeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarSize;

    move-result-object v1

    aget-object v0, v1, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static getAvatarTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;->values()[Lcom/com2us/hub/api/CSHubType$HubUserAvatarType;

    move-result-object v1

    aget-object v0, v1, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static getFriendRequestActionTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->values()[Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->values()[Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;->values()[Lcom/com2us/hub/api/CSHubType$HubFriendRequestActionType;

    move-result-object v1

    aget-object v0, v1, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static getImageTypeByString(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubImageType;
    .locals 2

    const/4 v0, 0x0

    :goto_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubImageType;->values()[Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v1

    array-length v1, v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    :goto_1
    return-object v0

    :cond_0
    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubImageType;->values()[Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v1

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/com2us/hub/api/CSHubType$HubImageType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/com2us/hub/api/CSHubType$HubImageType;->values()[Lcom/com2us/hub/api/CSHubType$HubImageType;

    move-result-object v1

    aget-object v0, v1, v0

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
