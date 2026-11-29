.class Lcom/dsh/qiang/GrabService$4;
.super Ljava/lang/Object;
.source "GrabService.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dsh/qiang/GrabService;->scan(Landroid/view/accessibility/AccessibilityNodeInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/dsh/qiang/GrabService$Cand;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsh/qiang/GrabService;


# direct methods
.method constructor <init>(Lcom/dsh/qiang/GrabService;)V
    .locals 0

    .line 506
    iput-object p1, p0, Lcom/dsh/qiang/GrabService$4;->this$0:Lcom/dsh/qiang/GrabService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/dsh/qiang/GrabService$Cand;Lcom/dsh/qiang/GrabService$Cand;)I
    .locals 2

    .line 509
    iget-wide v0, p2, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    iget-wide p1, p1, Lcom/dsh/qiang/GrabService$Cand;->amount:D

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 506
    check-cast p1, Lcom/dsh/qiang/GrabService$Cand;

    check-cast p2, Lcom/dsh/qiang/GrabService$Cand;

    invoke-virtual {p0, p1, p2}, Lcom/dsh/qiang/GrabService$4;->compare(Lcom/dsh/qiang/GrabService$Cand;Lcom/dsh/qiang/GrabService$Cand;)I

    move-result p1

    return p1
.end method
