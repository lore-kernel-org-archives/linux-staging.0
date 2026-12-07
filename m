Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609393;
	b=Gkl9JAm5r6vfdob6YItUVxy/+KBCwgQkHLmq86DqDm5/bbtgDIAqdbfd9eGds+Hn/dDY
	 9JN21NWshhT/G8PGZUhabGO0NgX3/xeL6O7OMRyRURUw4YDYmDkeI+5MENGaVfLOP54MB
	 aQrXCwKXhcz1wUZaQMq8cznUMkVvqDH3pgzFHtdtmwTfk1tf+zywEleMeAE2eHF7CnGWr
	 BUvdqCIyW9gxzLlWwRYTkgbbmUHLimHtEAy35w+qIwbnDHfzKb1RZOwhx0FRxs6BxKjrC
	 joI15HOScyOaxkzG0iLIZBBZ7XKjslD6H1pejQPLe5BqY5IVHU9QkAXUtJ3qq2RJMDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bHD2WInf/RktpxnOGBQMXgaQnV+b+pxTV2wfyKtwUmc=;
	b=ISAroyRsMbmRhA6UZl7EmA5q819mwFL7nfNhNmGm9FkQOodmwVKxY9ea9kwLKpfp5dhd
	 7vR7jeWLX3dwi0b1T9H9yNcaRHuOxS5OOswZdNoA4pU4kGE8rdfwncHaGwtXq6NJKUtRm
	 CSa1QpCEle70viJAjHOJK9GtAYtH/v+CDVttnwPGEuNm9WakS4n1bn8yeWw8AyHyeLLBL
	 ZaenCagloly6YApuZ1SRmGUHcXVQsY/c4/AgSuVOmK6O/ruPYI6/nIEpPhp+aZfVsuDKG
	 4YZW/XWLiHiHZAoGv6XOc7n/Eap7BdFy1toclA4e6O+qMuzzJILqWP0HG0pcMPHgyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtybQuS1;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A321606A31F
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 02:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A321606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MtybQuS1
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so6480571c88.1
        for <linux-staging@lists.linux.dev>; Sun, 06 Dec 2026 18:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609393; x=1797214193; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bHD2WInf/RktpxnOGBQMXgaQnV+b+pxTV2wfyKtwUmc=;
        b=MtybQuS1KmQdd+IMZSQRmY5mS9gr5wmyO+G7d6TaVNUPc3OthgviO6swuVqTNs93c9
         7sBLv0SkJ7FFqZYVKjHq3BjUpTINLIMznJRhN5XUCpWQrp3Et8WaakrpcR8wDg6B3FM3
         zwuLKCsD0/axpMsT47DEgXBtyCFmg5ipI9SGHLmi/2d34r934ajmNcFOtO6P4nZpAtPD
         i9u8PjQaGuoAdxIflRxzRzzOkVGCLmHXa9GT33ppNrnfJrvEjOEUQhFT5IQk3o9dPk7C
         YgAJpvL4hkh8OJvm1ab4wpSqht30gHA4dqviEv8FJX5bSlLk3LKrzmhI4AUD9TZ2ptrb
         WHPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609393; x=1797214193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bHD2WInf/RktpxnOGBQMXgaQnV+b+pxTV2wfyKtwUmc=;
        b=lcZbN+gxd9OhbqBbQ1cJgifbehoXrhph3aTergRnufY9E3VtnpnIahOdhLLTwWFfi0
         tNU6VSibvHvmxhGbKUd6NicaHG+Og74HFBhQtEzZwQcM6SUqjhfcJmVRyy8ovk4HnjPh
         e+5DA1Jj46eKzmBRrY24kzqwFqBmuAFDJ8e9p/B3KUvPAbuvtfriAFM+MWpEr5ldOaCU
         /Qz91wZaKzuZqkR30+6TmnSmiwTKtFIYkoP6yzUbdJVIBAOz56t1T6od2jWmo5eec+sC
         Ni2ByvySnGbVBf7dMxCOaDpXPuXAPMurixpNCyrjBLpcw+XhYbF/K8PHZS+1bjufZsmT
         FnyA==
X-Gm-Message-State: APuU4Z8Kp5NE/h0WACj0T9YkqexJmW8Q13jBTKcFBgKLfGGxIjLWYyJ9
	29heOOHUb7owDynC+K2neHMMi0FhFWExfbSr9p4sxvoZOgaY+N7m/9+M
X-Gm-Gg: AZFdTZd/dCuiruPkqwy3Rz7ZZAVyKO8fEqs62dtyM4tVP2xKm4HBs78a0m/adMGSKpM
	5C8e0HbfUeQFzSRvx2aGWtZ0kLla+ewIo3gqD2fyj/dfGqK8lsv1J6V7WPyjSjmDKLuUTOrOJj6
	4VpD9L6WsHU0vCj1BkRhxRQg0t3Yn2lyJrv0pkLU0l44re6r48rUO/pp2/2pVO0iVBN7ENU0CaJ
	Y0iUNjuvjJBnNOAEUhxkVW3wdyTUhDAjNy5NlntE+WX6vrFVxKG/cq+v0mg/MH1pkCi59NUfMwV
	xiOR3e+z05bAFHafAXrZ3F8DaDzZ3iIifArRo0y2E4h/vRYRJEAtUhZbKRRu3dCaAYbhubc+IjJ
	MpjhBuTzlDONVdzBf8BMGvcLUPOYgXpDPD14h/tbgeLNdoutYgi8EQQ5eEQY/H2/qEg19JqFas2
	8rr1JKOWo7pQLS4wASMJulrpUpHXUeBUG38agMo6sgzXk63aV0LB1loi6ibEVboiPHNt5SB+voD
	RR8cSuKg8G2ZLSz+Hj6gKrENDGZphKP0GAFSZJg9Mv7nY6bshAzvI77/Ow3ap7MUmqdPB9914gH
	VoBr9sElYVZbB1lL+0CTtZrwIUesjLa58qrGipzuSDXpgwLHefzXKoKCmPu0ZXDyKGDsJdSuUoX
	MyeN0xQ==
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5d70f9515mr8834703c88.20.1796609392520;
        Sun, 06 Dec 2026 18:09:52 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm30855276c88.6.2026.12.06.18.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:09:52 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] staging: most: dim2: fix IRQ and release use-after-free
Date: Mon,  7 Dec 2026 10:09:45 +0800
Message-ID: <20261207020945.3094752-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dim2_probe() allocates struct dim2_hdm with kzalloc_obj() and frees it
either on probe error or in dim2_release(), yet it registers the AHB
and MLB interrupt handlers with devm_request_threaded_irq() and
devm_request_irq() against &pdev->dev alongside devm-managed I/O mappings
and clocks.

Because devres_release_all(&pdev->dev) runs only after dim2_probe() or
dim2_remove() returns, two lifetime inversions arise:

1. On late dim2_probe() errors or during normal dim2_remove(),
   dim_shutdown(), disable_platform(), and kfree(dev) execute before devres
   unregisters dim2_ahb_isr/dim2_task_irq and dim2_mlb_isr, causing an IRQ
   use-after-free if an interrupt arrives in that window:

     BUG: KASAN: slab-use-after-free in dim2_mlb_isr
     Read of size 4
     Call Trace:
      dim2_mlb_isr
      __handle_irq_event_percpu
      handle_irq_event

2. If a concurrent mostbus lookup (such as get_channel() calling
   bus_find_device_by_name() on a configfs or sysfs write) holds a
   transient reference on dev->dev across dim2_remove(), dim2_release()
   runs after devres_release_all() has unmapped dev->io_base and freed
   the platform clocks, and after driver core has cleared pdev's
   drvdata, causing unmapped MMIO writes and NULL dereferences in
   disable_platform().

Use non-devm request_threaded_irq()/request_irq() with matching probe
error unwind, factor hardware/IRQ/kthread/platform teardown into an
idempotent dim2_hw_cleanup() helper called synchronously in dim2_remove()
while holding a temporary reference on &dev->dev across
most_deregister_interface(), and retain dim2_hw_cleanup() in
dim2_release() for early cleanup if most_register_interface() itself
fails.

Fixes: d445aa402d60 ("staging: most: dim2: use device release method")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review; not tested on MediaLB hardware.
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with
CONFIG_KASAN=y using an OF overlay and simulated IRQ fired on dim2_remove()
return: pre-fix triggered slab-use-after-free in dim2_mlb_isr(); post-fix
passed 10 unbind/overlay cycles with 0 errors or warnings.
 drivers/staging/most/dim2/dim2.c | 43 ++++++++++++++++++++++++--------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/most/dim2/dim2.c b/drivers/staging/most/dim2/dim2.c
index 0e2512d16..a8824d1bb 100644
--- a/drivers/staging/most/dim2/dim2.c
+++ b/drivers/staging/most/dim2/dim2.c
@@ -97,6 +97,9 @@ struct dim2_hdm {
 	void (*on_netinfo)(struct most_interface *most_iface,
 			   unsigned char link_state, unsigned char *addrs);
 	void (*disable_platform)(struct platform_device *pdev);
+	int ahb_irq;
+	int mlb_irq;
+	bool hw_stopped;
 };
 
 struct dim2_platform_data {
@@ -724,11 +727,16 @@ static int get_dim2_clk_speed(const char *clock_speed, u8 *val)
 	return -EINVAL;
 }
 
-static void dim2_release(struct device *d)
+static void dim2_hw_cleanup(struct dim2_hdm *dev)
 {
-	struct dim2_hdm *dev = container_of(d, struct dim2_hdm, dev);
 	unsigned long flags;
 
+	if (dev->hw_stopped)
+		return;
+	dev->hw_stopped = true;
+
+	free_irq(dev->mlb_irq, dev);
+	free_irq(dev->ahb_irq, dev);
 	kthread_stop(dev->netinfo_task);
 
 	spin_lock_irqsave(&dim_lock, flags);
@@ -736,8 +744,14 @@ static void dim2_release(struct device *d)
 	spin_unlock_irqrestore(&dim_lock, flags);
 
 	if (dev->disable_platform)
-		dev->disable_platform(to_platform_device(d->parent));
+		dev->disable_platform(to_platform_device(dev->dev.parent));
+}
+
+static void dim2_release(struct device *d)
+{
+	struct dim2_hdm *dev = container_of(d, struct dim2_hdm, dev);
 
+	dim2_hw_cleanup(dev);
 	kfree(dev);
 }
 
@@ -815,9 +829,10 @@ static int dim2_probe(struct platform_device *pdev)
 		ret = irq;
 		goto err_shutdown_dim;
 	}
+	dev->ahb_irq = irq;
 
-	ret = devm_request_threaded_irq(&pdev->dev, irq, dim2_ahb_isr,
-					dim2_task_irq, 0, "dim2_ahb0_int", dev);
+	ret = request_threaded_irq(dev->ahb_irq, dim2_ahb_isr,
+				   dim2_task_irq, 0, "dim2_ahb0_int", dev);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to request ahb0_int irq %d\n", irq);
 		goto err_shutdown_dim;
@@ -826,14 +841,15 @@ static int dim2_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, MLB_INT_IDX);
 	if (irq < 0) {
 		ret = irq;
-		goto err_shutdown_dim;
+		goto err_free_ahb_irq;
 	}
+	dev->mlb_irq = irq;
 
-	ret = devm_request_irq(&pdev->dev, irq, dim2_mlb_isr, 0,
-			       "dim2_mlb_int", dev);
+	ret = request_irq(dev->mlb_irq, dim2_mlb_isr, 0,
+			  "dim2_mlb_int", dev);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to request mlb_int irq %d\n", irq);
-		goto err_shutdown_dim;
+		goto err_free_ahb_irq;
 	}
 
 	init_waitqueue_head(&dev->netinfo_waitq);
@@ -842,7 +858,7 @@ static int dim2_probe(struct platform_device *pdev)
 					"dim2_netinfo");
 	if (IS_ERR(dev->netinfo_task)) {
 		ret = PTR_ERR(dev->netinfo_task);
-		goto err_shutdown_dim;
+		goto err_free_mlb_irq;
 	}
 
 	for (i = 0; i < DMA_CHANNELS; i++) {
@@ -895,6 +911,10 @@ static int dim2_probe(struct platform_device *pdev)
 
 	return most_register_interface(&dev->most_iface);
 
+err_free_mlb_irq:
+	free_irq(dev->mlb_irq, dev);
+err_free_ahb_irq:
+	free_irq(dev->ahb_irq, dev);
 err_shutdown_dim:
 	dim_shutdown();
 err_disable_platform:
@@ -916,7 +936,10 @@ static void dim2_remove(struct platform_device *pdev)
 {
 	struct dim2_hdm *dev = platform_get_drvdata(pdev);
 
+	get_device(&dev->dev);
 	most_deregister_interface(&dev->most_iface);
+	dim2_hw_cleanup(dev);
+	put_device(&dev->dev);
 }
 
 /* platform specific functions [[ */
-- 
2.53.0

