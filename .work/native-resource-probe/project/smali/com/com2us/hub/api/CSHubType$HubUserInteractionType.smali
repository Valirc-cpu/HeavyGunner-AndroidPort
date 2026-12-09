.class public final enum Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/CSHubType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HubUserInteractionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum HubUserInteractionType_RemoveFriend:Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

.field public static final enum HubUserInteractionType_UserProfile:Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

.field private static final synthetic a:[Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    const-string v1, "HubUserInteractionType_UserProfile"

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;->HubUserInteractionType_UserProfile:Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    new-instance v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    const-string v1, "HubUserInteractionType_RemoveFriend"

    invoke-direct {v0, v1, v3}, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;->HubUserInteractionType_RemoveFriend:Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;->HubUserInteractionType_UserProfile:Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;->HubUserInteractionType_RemoveFriend:Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;->a:[Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;
    .locals 1

    const-class v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    return-object v0
.end method

.method public static values()[Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;->a:[Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    array-length v1, v0

    new-array v2, v1, [Lcom/com2us/hub/api/CSHubType$HubUserInteractionType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
