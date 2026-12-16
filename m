Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450923;
	b=msFvbL+2qF55gFNfVbOcYC93Io+VhfDpzOjN7Sr1NZt86Ub68OcTMlJ5wZ8cXJSK6uF3
	 EFzfLnb5DBuHUESAPmZRP5Hmut5X8ML7LPR78YCPkldEr+W9QzaMNz8eEgpmt1CIUqYFF
	 UIQQnVzVhOPn3/cgxfjbaxBOAJdIyreOCkxHA4BMcGQ1n8/A0mtelfU/VoidLuwDApzvR
	 J+/7UKlwZV0DsEXIkFkea4Ean9dMHK03ArrZaux/qxjJ1FgNVhdprXPBI7noLNYc3dX4f
	 vt/zeJw2zsGxwTrG4xWD7xLwAN4IY2ElUnItZ2s3N7iFslnHBwzdUG/0L/mceDPPkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lTuKGC7gDewD8WnIOCo2WBY8W6yGhgeRMS7kRcx3wW4=;
	b=T0qSLFSsb9XlGy9nSl9dn3frMvRUosD+jA2qmkRMKDYUwjfGrPQqbG6qan2R8JKRe4BI
	 ex4wCUAHUm4nRACKahJVVXtNQcfUKRYcY52n1CBHVMtjkWmXM90T8p7C4GvgKfgrTfCJR
	 nFaYmkik727SzHeb7gRHyftZrCuzUnIvBWEajwU9zVtKinNX+yfcYDWM1ZrRmtHwXJYZ3
	 1o0VYwPInBq5d2N/QbzbeSmd/Trouf3SS110vjrjPYGFkAP0A14u5G9dKhHrJ5LDQC3tA
	 Rm+3zaQUuGqC+vbjtGd1+6vbR3dfG+GC0xt5W3clO9+wF4sjBi2A823FHGgIMtJkCMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhM+fxkR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7541B606A324
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 19:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7541B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhM+fxkR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso443091f8f.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450922; x=1798055722; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTuKGC7gDewD8WnIOCo2WBY8W6yGhgeRMS7kRcx3wW4=;
        b=nhM+fxkRtUGBRLPSTssE1y32lrtdKyqtAAmBPvGPuruXXd+Xb24JanEOaWkZ6DRKzQ
         ZygxL24W8Ff//DJZfBciQsxpxd5HtIp53XxIfwfT88drFL027Llsnv4Yu8iaCO7hvdlW
         HtsLPV7MoXcUjfTgwOncc6vfSSqM+QfBji/5m2+Qv9Nw1nl576w59B+1qnvC5y43TqbH
         hoZzGXBOWaFWJNhKkuxWu0Y1T6x2zUK+WhSKN2LjSs021+rXiWRgFnRfduEr2K9FHZZN
         B+RRu9fXO7p6mDUzluSMOij3rT1+oJhQg9LUfzESxo7QKkmgcnyBA0/+jFHPBW6aTO1b
         uQLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450922; x=1798055722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTuKGC7gDewD8WnIOCo2WBY8W6yGhgeRMS7kRcx3wW4=;
        b=F212fpKjSPtUw+hHzLLvvxSyUgNXXktfoO8ZNKeCpTH7RP1gwmw53jNPhHMxEQdqg2
         eA10lQIn53TItGg/6rGQYBQge+F708rczxidsVZh7Ws+wE75K+OrFBTSHjv9D8wUPEY+
         igCVz8kDurBnTlQsUeylCRJzFcaALFBgu8IG+UXSD/7zCqNxgDsP91e8/bpv68lxOM+K
         joS5FQs/QgW2KhXRcxOSTNR2hhlxjKWgGIYPiTuGDzJbarr+GMoRFnHqBU8lmrc9zIup
         ft10BfBbqDo/FgUUCoyDUirAMTBvMMRqv8Ism7MrRcku5YWyaA1xgtVZ91thNJpW7pJd
         HlAQ==
X-Gm-Message-State: AB4q+uFh2k2p5IM1HAryKzmmwB/CgYKQ+S3FuYlmGyoES34bXcMfzLqG
	Xoj0u5bPCTnif6qQRBT9g8hVjfPPEUbsq5zKaFOJqIArQA3LS4v2ja+cA8K0tnCD
X-Gm-Gg: AZFdTZdMwJ2fIaU/kV1uBQ+zUhuIJPvuaIF1JrltNYPVzDd9VVy+lmsH3XPN3USpqMC
	EkGi85TlUpgZL1B8D9OS24OAaG5aVOOxMtLFINBbvEddcPGxlfl7JHZlLgkJs2QPpp8iKGri7X4
	oA07gBtYcaxjP4m2vkL9GY6gkwrkAFUW9NizQog6ZdK+r8cljSCHzC4k1YccYZrdylHCuBcPWik
	TIBTG9SMr0KiX8luLryuIcr6inXSEBnQs2tuAnw3OwUNJ7Gp37q4fOQDHQQPSHloiplKp3VQgLF
	wvncq6SqKkCy34IP8u2mr02aGtDj08jZYltbkikV57wN07D9UV11gXaOcf5fRhUdrQ0TxeRGZMJ
	MDMbdUtSOGjnw2U1SGjf0cnH2J1B3IP3Y4/ZcIR3AlrwtJBJ5NEuaZzdAKdE5JwmzLgArpCwEU+
	Sw9LnVdsptw8VJILEDz9gsIMKHbwmxmvxC0PZCBdSblbnTtvHKbK5CaXYaU2+TYsx72glWT7NiX
	ZkPeapsb8YNsMdMexb2EI0fkF208ZTVErRaCify+gE+33sM5my62LkgmRD68r/eRBbxLplSQ2Z1
	NDkpeC3K6ZPV1f0EQb2PuZKSRcs83pwOiawHI9NH5wtdULsen3BOIzjp2Pt8zizjdqNz9nZORx5
	BmZvNUmhd7f9Sq4ktxcc4UV3FNLqyObwZJcxZRbc33oHw1McI+Xc1X5E=
X-Received: by 2002:a05:6000:2888:b0:4a4:ee9f:a3d9 with SMTP id ffacd0b85a97d-4ea5bb7e265mr6388416f8f.16.1797450921933;
        Wed, 16 Dec 2026 11:55:21 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm7493658f8f.48.2026.12.16.11.55.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:55:21 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH 2/3] chore(octeon): fix style
Date: Wed, 16 Dec 2026 20:55:10 +0100
Message-ID: <20261216195511.49044-2-petr.nemec11111@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216195511.49044-1-petr.nemec11111@gmail.com>
References: <20261216195511.49044-1-petr.nemec11111@gmail.com>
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

---
 drivers/staging/octeon/ethernet.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index ffc38a89b849..d8546c469a70 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -684,7 +684,7 @@ static void cvm_set_rgmii_delay(struct octeon_ethernet *priv, int iface,
 		priv->phy_mode = PHY_INTERFACE_MODE_RGMII;
 }
 
-static int cmv_oct_register_interface(struct net_device * pdevice, char * pname) 
+static int cmv_oct_register_interface(struct net_device *pdevice, char *pname) 
 {
 	if (!pdevice || !pname)
 		return -EINVAL;
@@ -810,9 +810,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			priv->port = CVMX_PIP_NUM_INPUT_PORTS;
 			priv->queue = -1;
 
-			if (cmv_oct_register_interface(dev, "pow%d") < 0) {
+			if (cmv_oct_register_interface(dev, "pow%d") < 0)
 				netdev_err(dev, "Failed to register interface name for device");
-			}
 
 			for (qos = 0; qos < 16; qos++)
 				skb_queue_head_init(&priv->tx_free_list[qos]);
@@ -876,7 +875,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
 			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
 
-			char * dev_interfce = NULL;
+			char *dev_interfce = NULL;
 
 			switch (priv->imode) {
 			/* These types don't support ports to IPD/PKO */
-- 
2.56.1

