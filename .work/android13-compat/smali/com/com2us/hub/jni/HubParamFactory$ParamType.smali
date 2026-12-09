.class public final enum Lcom/com2us/hub/jni/HubParamFactory$ParamType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/jni/HubParamFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ParamType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/jni/HubParamFactory$ParamType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubParam:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamFriend:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamFriendAction:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamFriendActions:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamUser:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamUserBasicProfiles:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field public static final enum HubParamUsers:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

.field private static final synthetic a:[Lcom/com2us/hub/jni/HubParamFactory$ParamType;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParam"

    invoke-direct {v0, v1, v3}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParam:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamUser"

    invoke-direct {v0, v1, v4}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUser:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamUsers"

    invoke-direct {v0, v1, v5}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUsers:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamAvatar"

    invoke-direct {v0, v1, v6}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamFriend"

    invoke-direct {v0, v1, v7}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriend:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamFriends"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamFriendAction"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriendAction:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamFriendActions"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriendActions:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    new-instance v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const-string v1, "HubParamUserBasicProfiles"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUserBasicProfiles:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParam:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUser:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUsers:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamAvatar:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriend:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriends:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriendAction:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamFriendActions:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->HubParamUserBasicProfiles:Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->a:[Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/jni/HubParamFactory$ParamType;
    .locals 1

    const-class v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/jni/HubParamFactory$ParamType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->a:[Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/jni/HubParamFactory$ParamType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
