.class public final enum Lcom/com2us/hub/rosemary/RosemaryType$FriendType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/rosemary/RosemaryType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FriendType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/rosemary/RosemaryType$FriendType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum All:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

.field public static final enum Both:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

.field public static final enum GameFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

.field public static final enum OtherFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

.field private static final synthetic a:[Lcom/com2us/hub/rosemary/RosemaryType$FriendType;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    const-string v1, "GameFriends"

    const-string v2, "game_friends"

    invoke-direct {v0, v1, v3, v2}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->GameFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    const-string v1, "OtherFriends"

    const-string v2, "other_friends"

    invoke-direct {v0, v1, v4, v2}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->OtherFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    const-string v1, "All"

    const-string v2, "all"

    invoke-direct {v0, v1, v5, v2}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->All:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    new-instance v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    const-string v1, "Both"

    const-string v2, "both"

    invoke-direct {v0, v1, v6, v2}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->Both:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->GameFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->OtherFriends:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->All:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->Both:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    aput-object v1, v0, v6

    sput-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->a:[Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->a:Ljava/lang/String;

    return-void
.end method

.method public static getEnum(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$FriendType;
    .locals 5

    invoke-static {}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->values()[Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-lt v1, v3, :cond_1

    sget-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->Both:Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    :cond_0
    return-object v0

    :cond_1
    aget-object v0, v2, v1

    invoke-virtual {v0}, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->getCode()Ljava/lang/String;

    move-result-object v4

    if-eq v4, p0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/rosemary/RosemaryType$FriendType;
    .locals 1

    const-class v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/rosemary/RosemaryType$FriendType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->a:[Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/rosemary/RosemaryType$FriendType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/rosemary/RosemaryType$FriendType;->a:Ljava/lang/String;

    return-object v0
.end method
