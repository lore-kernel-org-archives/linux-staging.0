Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524236;
	b=uqlLZSB4hQygj477pJZx7Aa/xk+u8/2uw83Vt5RPi4VXuEdV07zj01iw6LLYiDwnAtEh
	 5lF6t9PGj2LfRO81r97farIaagMd4LQQcStqhHwIyaRY4qm2Cx66LnwYawDC4Up73M3Nl
	 m8UH6EOHMpq9hoczk0xFxgga0OUAGexl8RGqab21Lwi5tZGibk4sxe0f4vTrwVLFcjhof
	 aQbNantUKcOHJ329xnYkSqPJhS5ge/vs72V3KPEEwwpPFjEF976MbM4MLFWHJUfAmqubK
	 4cWwOWbyaa30yrdEedKzNm5WUChH0HL44oGTiQjV9hSrFljS7wKyqTG4pJPf3tM/vNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=toP52B2WTRL2D/haj76wV/vE/P87m41XY6QMjV/gCQw=;
	b=gA7EOQSrY22nbPefhy3kfT/o/IeopunYM/bZG7A9bTXbHyZ28vB/uZwLovMV1L+yCRlt
	 aiu8JL8NhlFXNsxVI6owc21JnVP1hmUtzY+6RLpBR7eZyEV2dEqTUdHv9uDzvZNN+p4UH
	 z8Zb9o0Y/DUvnECQUDV2uksTqEHGrUc8/Bk5EniULnKfIgEcx3Eih5JoFmJsVX1/DjPfl
	 vEGa3pV1zoyzrKtguTOvN2T6VykrcMz9ZgIut0WFShCyntol6VeI4dS8IZryrXagC7Ky0
	 2J4tXfBi+SdBAdg9afxYJ0Ls3wECTv+UTPfcoXvIt2nPRhGCvCO58GFJ41zB3y1DKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEqUM++u;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3572C606A323
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 16:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3572C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEqUM++u
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso887997f8f.1
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 08:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524235; x=1798129035; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=toP52B2WTRL2D/haj76wV/vE/P87m41XY6QMjV/gCQw=;
        b=XEqUM++uIu/4cbaie9we/mkKXYX9l9h1/AOnh/Hc4WA3WurgNs7Iq8d45ElIT2Fp44
         c8lYXYOCIEZDhb0led+cTYMZgBUsUwMpJ0z8UiFQy2jwe3d5YLEs3iJasqt8A8MZSyfV
         t8LhnX4UpwvM8KoccRoEu+jaATWlLYQFymxAxJ1q3knqxUq2Nk0mBc+gI4dZQV1PjPBs
         hX/LqO4Rdc2sduBKWLNzSr5kym0llfk7SSWCYAjbnEc+/bxrCtWmQFqcCd+49LyvnI1W
         7F6uPbABOI/k1iZtiWe9WlhHJL0wESGEVxP4aLwyJh587DZs3Er1V1NFyWzKWgeGOpCj
         oMLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524235; x=1798129035;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=toP52B2WTRL2D/haj76wV/vE/P87m41XY6QMjV/gCQw=;
        b=oVUFH7KTcuCqNCw4zm+SeLHod8WoXOFf9jY3afqJlKO6qbL5aCo1sORvNHWypKBwlJ
         eUlyW4gzOkahw6PwP/9XrFa9rfcH1kEpLFYxT8c3u57DVGDVADZNrnB3a0NvFCwUuqOt
         PBRtk6Vf3nYM/4ANpJlBnwPAY8NVh2jrkL9MEApFMffqwv8rMZVoGdkSu6Y6T9D7c/mZ
         bwztWdJUQdA/qpWtzdnevx7ZJQBIPbZZh7OIRmvb0EldNsR5/rrd752ne1r2wORgmla3
         ugKMvekAXGu6SStcwNgn6eMHuQfBHg0HTKJMLGyLndr+Fzjmk4rSzFrbfVacZ8ERyEiR
         +Kow==
X-Gm-Message-State: AB4q+uF2SmQZ9f3oZoEG7hN9LBiHlQwHjn0bPnYgl81UlTUIxan5zOyp
	5ewFPSE16n4EL/VHjAzzq6cHBKwlR2GEdEfehF9X8hT7U6/h16hh6TZT
X-Gm-Gg: AZFdTZcAw9nM/XRRHshhxvGHD6STJZs9DApOEVgEUQgCcoBmtRYMUb8FfcV95D/sMjo
	qejbnl11vrRF/G0/4u3Ksq1CYOM5YDHuX9Dc3F5yG3zcqOqfIpP21pwd0pOr31kJszUGDQrkTfw
	fNfChy6j+TBJ//LXKWYZSSIXcoRgOUnr5MKejYOkMnZKf56dARxMxJRIR8mqBQ+OMnJQpkTZPZu
	PTPzH+bWCSbmU6UXPga0cqUp4+5Aow0yNS1fJW5ZbqL0VBJApLhAkl+FVD8N/gyyNhsMVsmMggS
	iLmX5A4EuOBBGOsrwn9bFcpF1nTtxKjrnr7aIGbounvOqeIiNZ2Z76XpTHoSotgWTUHS79EG6Nk
	QHPWXDt9hnzN4me/sj8neAY2LxUj4eymg6pngEUcaFD0mkF90Jt6sjfJMhqeSzlbi/F1zVue+cn
	KOtjYOAKfLHzWwIJc28k0TFfa+Qkc1wEpFuFVXG3EmcX9nzgxaq43sIPx4ESW2W0+jDEYd16UcR
	2/5ZVYXOYovtjs628dd015qRCay/iIrQSsZlw3LruvOUh8GenWJwzuE9Gooh94unD2uS+Jz8THj
	HiMjvJNpbq6lzPZ18X5YqJPur+x6awkRug19c9IQN40IYnqBtO4st5mXq7ToyFgAioAZegeKPCk
	YgoFWHNiM9Dn4BJilpqj6UDDzlDlXkprCA0/YzZn0VsdgJLen1E55JJwb0Yjowogh8UDgSCK/AW
	75
X-Received: by 2002:a05:6000:61e:b0:4b8:6c3e:95f5 with SMTP id ffacd0b85a97d-4eb860447a6mr7869618f8f.30.1797524234588;
        Thu, 17 Dec 2026 08:17:14 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:5071:aa1a:f452:2063:8cbe:6982])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm16618957f8f.29.2026.12.17.08.17.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:17:13 -0800 (PST)
From: Petr Nemecek <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	Petr Nemecek <petr.nemec11111@gmail.com>
Subject: [PATCH v3] staging: octeon: add interface registration helper
Date: Thu, 17 Dec 2026 17:17:10 +0100
Message-ID: <20261217161710.34714-1-petr.nemec11111@gmail.com>
X-Mailer: git-send-email 2.56.1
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

- Removed the duplicate “strscpy” function

Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
---
 drivers/staging/octeon/ethernet.c | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index fcaf78e84a20..f7083a1eccdd 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -684,15 +684,6 @@ static void cvm_set_rgmii_delay(struct octeon_ethernet *priv, int iface,
 		priv->phy_mode = PHY_INTERFACE_MODE_RGMII;
 }
 
-static int cmv_oct_register_interface(struct net_device *pdevice, char *pname)
-{
-	if (!pdevice || !pname)
-		return -EINVAL;
-
-	strscpy(dev->name, pname, sizeof(dev->name));
-	return 0;
-}
-
 static int cvm_oct_probe(struct platform_device *pdev)
 {
 	int num_interfaces;
@@ -809,10 +800,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			priv->imode = CVMX_HELPER_INTERFACE_MODE_DISABLED;
 			priv->port = CVMX_PIP_NUM_INPUT_PORTS;
 			priv->queue = -1;
-
-			if (cmv_oct_register_interface(dev, "pow%d") < 0)
-				netdev_err(dev, "Failed to register interface name for device");
-
+			strscpy(dev->name, "pow%d", sizeof(dev->name));
 			for (qos = 0; qos < 16; qos++)
 				skb_queue_head_init(&priv->tx_free_list[qos]);
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
@@ -875,8 +863,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
 			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
 
-			char *dev_interfce = NULL;
-
+			char dev_interfce[IFNAMSIZ] = {0};
 			switch (priv->imode) {
 			/* These types don't support ports to IPD/PKO */
 			case CVMX_HELPER_INTERFACE_MODE_DISABLED:
@@ -923,10 +910,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
 						    port_index);
 				break;
 			}
-
-			if (cmv_oct_register_interface(dev, dev_interfce) < 0) {
-				netdev_err(dev, "Failed to register interface name for device\n");
-			}
+			strscpy(dev->name, dev_interfce, sizeof(dev->name));
 
 			if (priv->of_node && of_phy_is_fixed_link(priv->of_node)) {
 				if (of_phy_register_fixed_link(priv->of_node)) {
-- 
2.56.1

