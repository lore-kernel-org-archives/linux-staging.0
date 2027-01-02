Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798868154;
	b=m8j57zamuT884aspHgzCfW23As/Qh8Da8Qv1qPceRZBPA6RWKizcbTvG78FUO9xJ1Tk/
	 k0CWno99ynTimMxZ/uDwypRDMiQD+EohCs29v0RGOc/cDQykqPKoPHZoRp8e08E251pNk
	 mTFJS/lfvZ4uOAcShWNqxS+AZy1v64M7nnvQwQwKIgIqzzJio35SRe98vnPPqCNVsNPNT
	 iQp9kB+0S9a45yHHuwLScW4zRwZB5ny0RnbMbVe82YiHJdD9Gs4kgY6NnUZMKdfywEEhE
	 oYBSJ0AcKS61I6NZdqV6lB3X0O3tA/3fDYr7OBXbQ3hMrH/w1mp0XZJ9+4xmq5vvjug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868154;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nP1+sMW9MFLz4YYjBs2G0gIgUFKy8NlW++q93o5eQcg=;
	b=KTLsrsen06fmFSQ97PAbnyUVo7SZ3mQX52ptWMQCJhNeOawfS6iK2mAIW6X7+Hj5wcYT
	 qZTCXmXx+nJ1RhZ2IFoBhT/qJuE8Q2QClhdAzpjPGQjmsY1BC3C0PKIly5lGxMum0TciM
	 45mez4TSX8L7Xd8fbUwpLaajFUYGDumkHeI4pUgIMX77kT2TkNASPgsLNT7ZBUirY0ZWn
	 /rEIc/qcPTRsaW05FlKs0T2e1Qv0gW2RE7QPzNHlzuk7CUSDZp+j7f5SCQbGhOpyvshY6
	 k8u5qozV4UjuTjOH2fw4ZYcUYriha4ZN7Ey0h8RtZPScXEpvTpm5hn8rOAUcQnDFDqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBbkwuPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D04606A31F
	for <linux-staging@lists.linux.dev>; Sat,  2 Jan 2027 05:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBbkwuPb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798868153;
	b=YeJJNLTPL3SBPrjMjIrws/CwrxJwoWx0OXvlIHDDe6NxXY2ErQYd1E9OwQRcTKc8Ny8R
	 5aShIoSWfDy085OhOJBA4CGHnBkLX3/B8IIxPVjC7/cNy6rJCnI/oy4QqIP3JT3o3ML6y
	 Q98NvqfLASj49CwkTQuGYv4ImsFNs+VLZC9htvZsXrTyKcECItQWIqhj/+HW+FNd/dDiw
	 +lU9KbH299qd4l7q66/7GriqjLAHAXKbv8YxddgdxgZewhPSLJeEaVz3Xc+zZ+9I/6j10
	 e1HX6YWOX78AAURVxy0JxjK4q1zNFIIeTzpNXESxgbKbC+lVSXiavFsnbXdxebwOy3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798868153;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nP1+sMW9MFLz4YYjBs2G0gIgUFKy8NlW++q93o5eQcg=;
	b=g7XhO0PoPOpjTdUATCy8KyBZOxgb0IeHvjyl9lt4tRtMebSSYnVMA5+SykvOYjSHxHpf
	 c9HxP8RX/jqJ+EmRq4CApGvbJtkIZNxue4nvHXv1TVJAL+zcVHUUa0KtXSCP21MaVMvxd
	 M+Gwbl0rFd2d1h3s5HMm8a6QK1Z4+EAUSCEVa9tij1zasc274RvCMjYhe5B0+Eoz9QxsT
	 tzYE8him4i2iBA1YkVwT5zws4qsSA3nGhOoIVBhiNHxMsYYi/mjCWOV2VQer85zfghAsh
	 k4ya/YfDFi3Hy1PIUQZfTTu73udxrmqnCWy3u7c0p9KlpzehyEm1ig5HUXgzD3FJq/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C4CB91F000C4;
	Sat,  2 Jan 2027 05:35:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798868153;
	bh=nP1+sMW9MFLz4YYjBs2G0gIgUFKy8NlW++q93o5eQcg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HBbkwuPbv2GSTP8K1wVyfh/MzrvFxpJH9wzEEQe81Ea21lfedg9eLz7XBF2qNAav+
	 7H0Nh3Q1VTVG70+Lop5e0w9Z04G1NDTRKIopSd7UkDzfxmWrCPi7NHrcruPRGqaud+
	 lAiPcyX38RljcXiE4BrBgrYmDsn0fkkxjzX/MLxt2tzUJo6wcqzbCOn2pLkfNr00hn
	 hh1JUva4kLiM3jKmzPgVifyPW4fRGcPaMHJRft9J9LneJwndZnaTxdwQPZ39WECNTU
	 Ud4hWCBrIn61DUnbG5931/22sba+MRMQx3NVM/5Dv66958KHHTiWJR9i78mc420HmE
	 q2RW7H/zzDmJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2044B5947A;
	Sat,  2 Jan 2027 05:35:52 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 00:32:33 -0500
Subject: [PATCH] staging: most: net: use guard(mutex) for probe_disc_mt
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-staging-most-net-clean-v1-1-03bba02725b9@mailum.com>
X-B4-Tracking: v=1; b=H4sIAPCLOGsC/x3MMQqAMAxA0atIZgO1KIJXEYfaxhrQKE0RQby7x
 fEN/z+glJgUhuqBRBcrH1LQ1BX41Ukk5FAM1tjeNMaiZhdZIu6HZhTK6Ddygq33LYWwzHPXQ4n
 PRAvf/3ic3vcDICmOCGgAAAA=
X-Change-ID: 20270102-staging-most-net-clean-4cc4eddfbb57
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Christian Gromm <christian.gromm@microchip.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev, Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798868151; l=4447;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=jm5hU359+qYCBRridOdKq7+nNZvXZReoX1Afw2Wi+/0=;
 b=Ho7CwUd9tcSHkD84GNUpKafeccJSfI7orhDcVBLRBg6zCjmpQCYoqooKawlC/81t2Virb96wb
 5wvSNQWJ7A9DYcXSfqDseN0Ktal4oIK2sclG6D5f9d89+xwkBmqnK6h
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Let guard(mutex) unlock probe_disc_mt when we leave the function so we
can stop jumping to unlock labels and just return errors directly.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/staging/most/net/net.c | 56 ++++++++++++++----------------------------
 1 file changed, 19 insertions(+), 37 deletions(-)

diff --git a/drivers/staging/most/net/net.c b/drivers/staging/most/net/net.c
index e6e4498d33ab1ae54f7fb53449f21895425f5199..1658adeb4a5582739c0b1ccf3b1e8d3dc3dfff78 100644
--- a/drivers/staging/most/net/net.c
+++ b/drivers/staging/most/net/net.c
@@ -7,6 +7,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/cleanup.h>
 #include <linux/module.h>
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
@@ -175,21 +176,18 @@ static void on_netinfo(struct most_interface *iface,
 static int most_nd_open(struct net_device *dev)
 {
 	struct net_dev_context *nd = netdev_priv(dev);
-	int ret = 0;
 
-	mutex_lock(&probe_disc_mt);
+	guard(mutex)(&probe_disc_mt);
 
 	if (most_start_channel(nd->iface, nd->rx.ch_id, &comp)) {
 		netdev_err(dev, "most_start_channel() failed\n");
-		ret = -EBUSY;
-		goto unlock;
+		return -EBUSY;
 	}
 
 	if (most_start_channel(nd->iface, nd->tx.ch_id, &comp)) {
 		netdev_err(dev, "most_start_channel() failed\n");
 		most_stop_channel(nd->iface, nd->rx.ch_id, &comp);
-		ret = -EBUSY;
-		goto unlock;
+		return -EBUSY;
 	}
 
 	netif_carrier_off(dev);
@@ -201,9 +199,7 @@ static int most_nd_open(struct net_device *dev)
 	if (nd->iface->request_netinfo)
 		nd->iface->request_netinfo(nd->iface, nd->tx.ch_id, on_netinfo);
 
-unlock:
-	mutex_unlock(&probe_disc_mt);
-	return ret;
+	return 0;
 }
 
 static int most_nd_stop(struct net_device *dev)
@@ -299,7 +295,6 @@ static int comp_probe_channel(struct most_interface *iface, int channel_idx,
 	struct net_dev_channel *ch;
 	struct net_device *dev;
 	unsigned long flags;
-	int ret = 0;
 
 	if (!iface)
 		return -EINVAL;
@@ -307,15 +302,13 @@ static int comp_probe_channel(struct most_interface *iface, int channel_idx,
 	if (ccfg->data_type != MOST_CH_ASYNC)
 		return -EINVAL;
 
-	mutex_lock(&probe_disc_mt);
+	guard(mutex)(&probe_disc_mt);
 	nd = get_net_dev(iface);
 	if (!nd) {
 		dev = alloc_netdev(sizeof(struct net_dev_context), "meth%d",
 				   NET_NAME_UNKNOWN, most_nd_setup);
-		if (!dev) {
-			ret = -ENOMEM;
-			goto unlock;
-		}
+		if (!dev)
+			return -ENOMEM;
 
 		nd = netdev_priv(dev);
 		nd->iface = iface;
@@ -330,22 +323,18 @@ static int comp_probe_channel(struct most_interface *iface, int channel_idx,
 		ch = ccfg->direction == MOST_CH_TX ? &nd->tx : &nd->rx;
 		if (ch->linked) {
 			netdev_err(nd->dev, "direction is allocated\n");
-			ret = -EINVAL;
-			goto unlock;
+			return -EINVAL;
 		}
 
 		if (register_netdev(nd->dev)) {
 			netdev_err(nd->dev, "register_netdev() failed\n");
-			ret = -EINVAL;
-			goto unlock;
+			return -EINVAL;
 		}
 	}
 	ch->ch_id = channel_idx;
 	ch->linked = true;
 
-unlock:
-	mutex_unlock(&probe_disc_mt);
-	return ret;
+	return 0;
 }
 
 static int comp_disconnect_channel(struct most_interface *iface,
@@ -354,23 +343,18 @@ static int comp_disconnect_channel(struct most_interface *iface,
 	struct net_dev_context *nd;
 	struct net_dev_channel *ch;
 	unsigned long flags;
-	int ret = 0;
 
-	mutex_lock(&probe_disc_mt);
+	guard(mutex)(&probe_disc_mt);
 	nd = get_net_dev(iface);
-	if (!nd) {
-		ret = -EINVAL;
-		goto unlock;
-	}
+	if (!nd)
+		return -EINVAL;
 
-	if (nd->rx.linked && channel_idx == nd->rx.ch_id) {
+	if (nd->rx.linked && channel_idx == nd->rx.ch_id)
 		ch = &nd->rx;
-	} else if (nd->tx.linked && channel_idx == nd->tx.ch_id) {
+	else if (nd->tx.linked && channel_idx == nd->tx.ch_id)
 		ch = &nd->tx;
-	} else {
-		ret = -EINVAL;
-		goto unlock;
-	}
+	else
+		return -EINVAL;
 
 	if (nd->rx.linked && nd->tx.linked) {
 		spin_lock_irqsave(&list_lock, flags);
@@ -390,9 +374,7 @@ static int comp_disconnect_channel(struct most_interface *iface,
 		free_netdev(nd->dev);
 	}
 
-unlock:
-	mutex_unlock(&probe_disc_mt);
-	return ret;
+	return 0;
 }
 
 static int comp_resume_tx_channel(struct most_interface *iface,

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-staging-most-net-clean-4cc4eddfbb57

Abra cadabra,
-- 
Joseph Morse <still_@mailum.com>


