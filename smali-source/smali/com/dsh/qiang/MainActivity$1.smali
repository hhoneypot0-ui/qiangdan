.class Lcom/dsh/qiang/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dsh/qiang/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dsh/qiang/MainActivity;


# direct methods
.method constructor <init>(Lcom/dsh/qiang/MainActivity;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/dsh/qiang/MainActivity$1;->this$0:Lcom/dsh/qiang/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 53
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity$1;->this$0:Lcom/dsh/qiang/MainActivity;

    invoke-static {v0}, Lcom/dsh/qiang/MainActivity;->access$000(Lcom/dsh/qiang/MainActivity;)V

    .line 54
    iget-object v0, p0, Lcom/dsh/qiang/MainActivity$1;->this$0:Lcom/dsh/qiang/MainActivity;

    invoke-static {v0}, Lcom/dsh/qiang/MainActivity;->access$100(Lcom/dsh/qiang/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 55
    return-void
.end method
