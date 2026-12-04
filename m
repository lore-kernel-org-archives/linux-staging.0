Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400492;
	b=zLkqwZng6X7C372A8PhjvR6xQpobdXwJSxC7rYWthLQH7c5IBUyARULtcNUzGnN3/dsB
	 Jak1FtHa5uQUR4GVukJksWa9ZQD4Tw/pFKeT7Lf7IQTvr+KBhDX+RZkihl/nliLi176Qk
	 EOHHqwXE7it82ytySmFLZU206tfN0LPLHkqnw13ow2Jex7Cf7e5AQoGkEAbt1MST64wjw
	 mDqpYzOyVLI2RyTrHoI+8hhoiqljXWtTECQE6ItDJ7l9TNw75qi5kThgpkG+XosYiHUHL
	 Y4v/4KbkUSdm+VzzZxRWerQ05D6UCyznZzdgZzowbgwYgIMkoEh+A/2qT7QDO4tfWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=38tZl8RXd3UDPFTo0g4IG2l+/+x+N6G9T2O1/cmPqkE=;
	b=hQaD+B70ySdLY8p8yR2m3sErQ2xII+9x1t3aAWTRZ0W02YYZW5itUjSAB9eJ9kSj9Eih
	 IiJXVOoWTQ5LVEqE7FRZVtK6tjnTEAyMU0drXDKXTrYeXZeI5STUDnDmAZo2RYmJgoraT
	 gZzI2bREsdSnCbXVK4BjCsKhsY6PQBzu798JBKXJZnWMDA0r0w8VPwcmQBFFyGCdLIPtz
	 88JECX+ef2cQa9S4fTH/TvmyP7jbmyVC6EllSfejv4ur+BdRBa7PMvpEcwjzoS014dsBf
	 V2ddpBiDAqQw0ioY554CFc+MmRRpZEkk1mtFxkdOEFNGo5/bPe6fvXTZjFNyC4+CvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjAKxCwl;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EF8606A32C
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 16:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjAKxCwl
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so6425895e9.1
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 08:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796400490; x=1797005290; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38tZl8RXd3UDPFTo0g4IG2l+/+x+N6G9T2O1/cmPqkE=;
        b=sjAKxCwlDOFek9t0Ez6R00fhIl8n46Veo1vFjLmtsuYM2vyH2mLK+7azP+9FunzWlc
         eZ7edSuFWVe0rwYaukWrF/jtyS1nSpMIxSGvjbRUodJoadcInm8iGcqAocY6bfhdiw05
         o5dGJqm0Bxten2AlRGEIQb/xQ89hfsNWVYJ/GsbdVrKLxmlNrWmLEkkcZREAEZto5yyq
         Y9Q1718/EBEBq4jBcRqJBwPgSXZJ2CRQ+RsfT33NHTruBM1Gw86eeKbUmOFMYcgEb0wp
         vGwrbJhLxRNtYutaEPMCNfFBJ+YQMcNTKRulF+4YKUZhsaZVIoCQPmsoAs3a4w6V53lR
         fZ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400490; x=1797005290;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38tZl8RXd3UDPFTo0g4IG2l+/+x+N6G9T2O1/cmPqkE=;
        b=wACTOE649a6ivwUb+XezE7LSJtkDDTGDECyAfI6BKbUK7E6FZ6wMV3Et95eXda3zL8
         GmKf05f3GS7lf8yl44fdIWPn4RGExhPQ5gAlh57oo4p6ovjCK6iB8pYeDbl8P+ALjgPJ
         uRkDn8i2Aq1cE50GNid2OpClnv82cTXWbKjM2p1ZQK1etRnTxlS4hUl1TC/a+gUW/rp2
         oehm/GsmH/rKXgtDqgMtoM0dRHnmQG6LPfX3NDDE0R4B2Xpzjhztz97iQAQQppMEWdAs
         z0bEpLAlowLb0us1sYzHzzI41F/MBvzneAQ33Ig2oPkQJn4RgkNmnw0kj7cQ+847Vz3R
         OJvQ==
X-Gm-Message-State: APuU4Z+wHn4Itkqbj0LADD0uDILX/VDRsUIVdnkqND+6lYGy21arnKxa
	JEEznGOJEOU7+fO0JQVa9Ef3ffe++8T9alKv+fT/2Rch0Ui6Hu5jA3H3
X-Gm-Gg: AZFdTZfyQfi5WX22AT4619MakhjDgOSKDYh8rbWlCwiOdvzIUZz0uDaV6fSE3lqWa25
	k7QIuNSXI32Zblsl34jMC9oE0tj++p4wQDYR950+4eyWkxB5NaYmEDvVRmiEw8+asUj+bZO2yeq
	F6LBO0gv6mqHPlpKfs5jeIJGIJiRse5DaJQOibMewwMY5h+T1Aa8YlaVz9mJkmOBvhk3eLxhh5O
	NSs2wYCYxFo/dORZasrtJrpL4h1i6ZvejE2SvCh3vY2NhWMIKWk/P3hHKTu5JGO17n0xfUebuhG
	BzB+an7U+41fHcDIxZGqYx+bv5h6ezfapGqiATYHo4OkcS5X0hf4aJWGuQmvKbHhKrKi26Tdwak
	XJSKmHvy2h3onwNcAkFZwhMnpivdbW48Ci15wrFf4U9zmW/CEpU3fk8+GRlBHVpSyI3l8Vx4wQf
	uiJ6dpr6kLehqxrArOg0eBkgv8eHon3gRDKZqcz2Th1T1vWP+1ytP1WPg1BiwIhZ1VKX4DZ/cbZ
	XpNDBEzHavSqdx7D8n+aeQiGyaGT3f4b4F3/KwH2/4BxWzY98dMvIOVL4XVXeaVMApRDwDvDrJc
	VSdZoi56bTu8nJbfsnxgemetSrGM2lYxOy4v7h6v4IEOiu5AvvaJ
X-Received: by 2002:a05:600c:3acd:b0:4b2:61e5:b2f4 with SMTP id 5b1f17b1804b1-4bbeb8be3e7mr46865205e9.11.1796400489908;
        Fri, 04 Dec 2026 08:08:09 -0800 (PST)
Received: from ubuntu-4gb-nbg1-1.. ([2a01:4f8:1c19:b0ad::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm69543675e9.8.2026.12.04.08.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:08:09 -0800 (PST)
From: =?UTF-8?q?Rare=C8=99-Mihai=20Vladu?= <vladurares@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Rare=C8=99-Mihai=20Vladu?= <vladurares@gmail.com>
Subject: [PATCH] staging: octeon: replace printk_ratelimited() with net_ratelimit() helpers
Date: Fri,  4 Dec 2026 16:07:22 +0000
Message-ID: <20261204160722.3749740-1-vladurares@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rx, tx and rgmii code use printk_ratelimited() without a log
level, so these messages are printed at the default level.

In tx and rgmii a net_device is available, so use netdev_err() and
netdev_info() guarded by net_ratelimit(). This also prints the
interface name, so the "%s: " prefix with dev->name is dropped. In rx
there is no net_device at these points, so use net_warn_ratelimited().

Note that net_ratelimit() uses one shared ratelimit state for
networking, instead of a separate state for each call site.

linux/ratelimit.h is no longer used in these files, so remove it.

Found by grepping the driver for printk_ratelimited(). Compile tested
with COMPILE_TEST on x86_64, with W=1 and sparse.

Signed-off-by: Rareș-Mihai Vladu <vladurares@gmail.com>
---
 drivers/staging/octeon/ethernet-rgmii.c |  5 ++---
 drivers/staging/octeon/ethernet-rx.c    | 13 ++++++-------
 drivers/staging/octeon/ethernet-tx.c    | 13 ++++++-------
 3 files changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/staging/octeon/ethernet-rgmii.c b/drivers/staging/octeon/ethernet-rgmii.c
index 0c4fac31540a..9360715bc24f 100644
--- a/drivers/staging/octeon/ethernet-rgmii.c
+++ b/drivers/staging/octeon/ethernet-rgmii.c
@@ -9,7 +9,6 @@
 #include <linux/netdevice.h>
 #include <linux/interrupt.h>
 #include <linux/phy.h>
-#include <linux/ratelimit.h>
 #include <net/dst.h>
 
 #include "octeon-ethernet.h"
@@ -83,8 +82,8 @@ static void cvm_oct_check_preamble_errors(struct net_device *dev)
 			 * disable preamble checking and do it in software.
 			 */
 			cvm_oct_set_hw_preamble(priv, false);
-			printk_ratelimited("%s: Using 10Mbps with software preamble removal\n",
-					   dev->name);
+			if (net_ratelimit())
+				netdev_info(dev, "Using 10Mbps with software preamble removal\n");
 		}
 	} else {
 		/*
diff --git a/drivers/staging/octeon/ethernet-rx.c b/drivers/staging/octeon/ethernet-rx.c
index 5ca30f5b046d..ddd8361236da 100644
--- a/drivers/staging/octeon/ethernet-rx.c
+++ b/drivers/staging/octeon/ethernet-rx.c
@@ -17,7 +17,6 @@
 #include <linux/ip.h>
 #include <linux/string.h>
 #include <linux/prefetch.h>
-#include <linux/ratelimit.h>
 #include <linux/smp.h>
 #include <linux/interrupt.h>
 #include <net/dst.h>
@@ -124,15 +123,15 @@ static inline int cvm_oct_check_rcv_error(struct cvmx_wqe *work)
 				return 0;
 			}
 
-			printk_ratelimited("Port %d unknown preamble, packet dropped\n",
-					   port);
+			net_warn_ratelimited("Port %d unknown preamble, packet dropped\n",
+					     port);
 			cvm_oct_free_work(work);
 			return 1;
 		}
 	}
 
-	printk_ratelimited("Port %d receive error code %d, packet dropped\n",
-			   port, work->word2.snoip.err_code);
+	net_warn_ratelimited("Port %d receive error code %d, packet dropped\n",
+			     port, work->word2.snoip.err_code);
 	cvm_oct_free_work(work);
 	return 1;
 }
@@ -361,8 +360,8 @@ static int cvm_oct_poll(struct oct_rx_group *rx_group, int budget)
 			 * Drop any packet received for a device that
 			 * doesn't exist.
 			 */
-			printk_ratelimited("Port %d not controlled by Linux, packet dropped\n",
-					   port);
+			net_warn_ratelimited("Port %d not controlled by Linux, packet dropped\n",
+					     port);
 			dev_kfree_skb_irq(skb);
 		}
 		/*
diff --git a/drivers/staging/octeon/ethernet-tx.c b/drivers/staging/octeon/ethernet-tx.c
index 44534b94aec2..fbddaa4f6aab 100644
--- a/drivers/staging/octeon/ethernet-tx.c
+++ b/drivers/staging/octeon/ethernet-tx.c
@@ -11,7 +11,6 @@
 #include <linux/netdevice.h>
 #include <linux/etherdevice.h>
 #include <linux/ip.h>
-#include <linux/ratelimit.h>
 #include <linux/string.h>
 #include <linux/interrupt.h>
 #include <net/dst.h>
@@ -431,8 +430,8 @@ netdev_tx_t cvm_oct_xmit(struct sk_buff *skb, struct net_device *dev)
 						 priv->queue + qos,
 						 pko_command, hw_buffer,
 						 CVMX_PKO_LOCK_NONE))) {
-		printk_ratelimited("%s: Failed to send the packet\n",
-				   dev->name);
+		if (net_ratelimit())
+			netdev_err(dev, "Failed to send the packet\n");
 		queue_type = QUEUE_DROP;
 	}
 skip_xmit:
@@ -512,8 +511,8 @@ netdev_tx_t cvm_oct_xmit_pow(struct sk_buff *skb, struct net_device *dev)
 	struct cvmx_wqe *work = cvmx_fpa_alloc(CVMX_FPA_WQE_POOL);
 
 	if (unlikely(!work)) {
-		printk_ratelimited("%s: Failed to allocate a work queue entry\n",
-				   dev->name);
+		if (net_ratelimit())
+			netdev_err(dev, "Failed to allocate a work queue entry\n");
 		dev->stats.tx_dropped++;
 		dev_kfree_skb_any(skb);
 		return 0;
@@ -522,8 +521,8 @@ netdev_tx_t cvm_oct_xmit_pow(struct sk_buff *skb, struct net_device *dev)
 	/* Get a packet buffer */
 	packet_buffer = cvmx_fpa_alloc(CVMX_FPA_PACKET_POOL);
 	if (unlikely(!packet_buffer)) {
-		printk_ratelimited("%s: Failed to allocate a packet buffer\n",
-				   dev->name);
+		if (net_ratelimit())
+			netdev_err(dev, "Failed to allocate a packet buffer\n");
 		cvmx_fpa_free(work, CVMX_FPA_WQE_POOL, 1);
 		dev->stats.tx_dropped++;
 		dev_kfree_skb_any(skb);
-- 
2.43.0

