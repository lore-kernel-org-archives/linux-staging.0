Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451058;
	b=KJbE8wPj3mNbc7tCjGnn6PAHmxaLBHoip4dWW1QQTn2e0NcvX3VaCBzscj4MumQWRv+J
	 ugSIuBPTde2lfJrKU963O8znz7vGD9LOf9fwI83uvHOMXyAJl7aE2FfP0aLonzZlWu5qQ
	 d6H6VkOB9vh0lSqMDWJaXfCHnwUeEH9/R9TR7OLHN5tMEOiWQtI6jhbt7mJ6p91oFEDQZ
	 d20I/SlEVrb1sDt62U3l825yKdfYDLTNyQHRw51Llk5p3C4/o0AFlJNWRYHuKhNKPHycO
	 lUvecm3BjddvEvbtoD/Cnh/i1jagvYGoxe29w15KAmbvUCYgC0QI7+izwHOjjsqw6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v98HqBQgttdYNR/r7o2vy5Cz9q90L7xOJ0ElCu28Vhs=;
	b=LytfCS/5MWzDpUbClprghSJ+J3DRm4waSAW0B+q/h+J6pxI08EqOhpSStlnySRQ1JLZ1
	 q9I8/taK84YmrmTKo+//K2/b7G6n6ZXzu/NvrZCwnpsPx4dg1fEoKcH0WtgCBILXHThrS
	 C37ln4qKcYAs05unJh/cUGOF3vgdeqVuPlqnbp+WwdHKmQNnfFE2uWO+2HZJ5gu5vZwp7
	 QuPk3RsPFJWifO5MjQdavYrG8Pi13cmyU5T/LNP6UsPVrESPnWwcPR6hqpI9/wkZWYtnC
	 GiGz0im3NCnhHL47hn094Dh1He4MsVU9gz072L1T/xUcq9StWFlh2xnmfV2Ra+mlwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/VhmfDn";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73256606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 19:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73256606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/VhmfDn
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so3713505e9.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451057; x=1798055857; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v98HqBQgttdYNR/r7o2vy5Cz9q90L7xOJ0ElCu28Vhs=;
        b=B/VhmfDnkgrm8JvPGcUOBx79D6raS1dtMVx5ioL7a/1vxdgc7lMzn8lWVxi74+rsIl
         Ugz5xWORrIeu9p+c8HakeABWvTX+/GN1sQrjS2/JsyBNEqjWThnB9jaUWf4PNkPwuShW
         FssowqJEBxSNTmI7R90LmrAQ4r92/xhWZAqvRiQliUr9D+m5BG4k6MgABq/EpSY8kNuq
         rQlGwSO1nqGcj6Fj/go1ZrmQlPIkvDvtSHTdfPp9+mNDgZop4bpA+D/h9Ge8FzZIEIos
         kBT6hi/gZtONgjyoJmHmm97o2aBzbpf2ZtxgOsqcA0CjuYqFJaQJc15rQMFMJWgqNeD1
         SM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451057; x=1798055857;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v98HqBQgttdYNR/r7o2vy5Cz9q90L7xOJ0ElCu28Vhs=;
        b=bncZaYzaz1dsbfBrjjzEqRCgpX9HNiooSVw1BR+JQEx8MdhRdrZeddxemYWVSqShqL
         SS8U5eDS4aLdvVDfxoW2bN1AcVU3sU5Di3MNzt3MShDc4YCr89Rh5uVKwJ8NeN0+iq0f
         xcGb19zBuYKDwx4EkvUShhHekNXkhLkMNUbrcMoDOVVDrTwPoo9AWNBcFf6He1RoNV7y
         EE2zQPjjpy2Q8xdkXy6BlcyH3OmY3MZJ0eCpU18DUtbA4z4nNo+0IIhhBWcdEgfqPNZQ
         JI4t66inZDwtE8h3nUR2BXnBcukHHtxL3hkJygQWHRaB2DTAK9DlvorNB7k0C+vwEJ7n
         Z0TA==
X-Gm-Message-State: AB4q+uEh6nmDyPOqLP6IiAT4/1aJuI5QRBpUOhPmTS4uMvY+RAJI375q
	r1jYJ6IWntNak9QTikHsTw0p4fmgMAHj254DarOHbOVFo5k2z4+j4fIEuY+Y9Kve
X-Gm-Gg: AZFdTZecK7GqnManaCakrwjdcvSB4di8gpB0iuOrI+PkAty3jRG1MvbqDAU1AJYfK/E
	gTmgtU1BgYuv3jXVxPCCt/mHGLxaSSn1Sv+DOPhbrsyASd3PAZKcGhvW73jOAMVWB6Uo7wKEo3c
	VQWffNlEorp+GgiG+lua6r4qVFRXPtmLQhVD43W43ptJyGhpzxrWXEAi9AZHSe3BjSt1A6FC+/U
	qPKIdVd6ov+Yuve5bUQTaEh0Ywdg2MBThFuKXqt5lThzHYRKaT/YT/1vLa2DHVKCtygnhU1fiVo
	3A5QV1ntLi0+gGQddp6D/+puMg4UB8BHjxSsf9WTWgLEYwEt8PedA36ODAQYov76/5fEc5pc2B1
	OYODbz5XV8IcE5krWQ5FKdKvxj/zCoMqwU8Req61Is0s4hr3stvTgGhdPuzaXa3evV4pZKdJoHF
	H2a0KQW95hYclYIzd2nCKRZ2oBKq+K0bFhjCeEs1tbhzzqxv+aK249+sJao0OC159fMp/ix7thj
	CXhcBRV2g7tj2QjaVCXIUxGBMN7q/eezSfW83onsmdJ6dmga74ndlscnU3/gUko1N6I2Ke/RQZn
	d9zqkRRpQEJ70ksr1HwHKvgMDfMb6NcZodCjvq49GZ00qDe/OvHUPcYSgjwS3l/GswGGUfvd7w4
	Qc8HiKFFozuT2NBa2rvF+0E20YnvlzJjAd6RA8Q27QZa9sD5yeGkacJ8=
X-Received: by 2002:a05:600c:8b16:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd98fd8587mr21321055e9.16.1797451056726;
        Wed, 16 Dec 2026 11:57:36 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm191672595e9.10.2026.12.16.11.57.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:57:36 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH] chore(octeon): create function to register interface name
Date: Wed, 16 Dec 2026 20:57:31 +0100
Message-ID: <20261216195731.51251-1-petr.nemec11111@gmail.com>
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
Content-Transfer-Encoding: 8bit

---
 drivers/staging/octeon/ethernet.c | 34 +++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index dea5696a6642..fcaf78e84a20 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -684,6 +684,15 @@ static void cvm_set_rgmii_delay(struct octeon_ethernet *priv, int iface,
 		priv->phy_mode = PHY_INTERFACE_MODE_RGMII;
 }
 
+static int cmv_oct_register_interface(struct net_device *pdevice, char *pname)
+{
+	if (!pdevice || !pname)
+		return -EINVAL;
+
+	strscpy(dev->name, pname, sizeof(dev->name));
+	return 0;
+}
+
 static int cvm_oct_probe(struct platform_device *pdev)
 {
 	int num_interfaces;
@@ -800,7 +809,10 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			priv->imode = CVMX_HELPER_INTERFACE_MODE_DISABLED;
 			priv->port = CVMX_PIP_NUM_INPUT_PORTS;
 			priv->queue = -1;
-			strscpy(dev->name, "pow%d", sizeof(dev->name));
+
+			if (cmv_oct_register_interface(dev, "pow%d") < 0)
+				netdev_err(dev, "Failed to register interface name for device");
+
 			for (qos = 0; qos < 16; qos++)
 				skb_queue_head_init(&priv->tx_free_list[qos]);
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
@@ -863,6 +875,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
 			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
 
+			char *dev_interfce = NULL;
+
 			switch (priv->imode) {
 			/* These types don't support ports to IPD/PKO */
 			case CVMX_HELPER_INTERFACE_MODE_DISABLED:
@@ -872,44 +886,48 @@ static int cvm_oct_probe(struct platform_device *pdev)
 
 			case CVMX_HELPER_INTERFACE_MODE_NPI:
 				dev->netdev_ops = &cvm_oct_npi_netdev_ops;
-				strscpy(dev->name, "npi%d", sizeof(dev->name));
+				dev_interfce = "npi%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_XAUI:
 				dev->netdev_ops = &cvm_oct_xaui_netdev_ops;
-				strscpy(dev->name, "xaui%d", sizeof(dev->name));
+				dev_interfce = "xaui%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_LOOP:
 				dev->netdev_ops = &cvm_oct_npi_netdev_ops;
-				strscpy(dev->name, "loop%d", sizeof(dev->name));
+				dev_interfce = "loop%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_SGMII:
 				priv->phy_mode = PHY_INTERFACE_MODE_SGMII;
 				dev->netdev_ops = &cvm_oct_sgmii_netdev_ops;
-				strscpy(dev->name, "eth%d", sizeof(dev->name));
+				dev_interfce = "loop%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_SPI:
 				dev->netdev_ops = &cvm_oct_spi_netdev_ops;
-				strscpy(dev->name, "spi%d", sizeof(dev->name));
+				dev_interfce = "spi%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_GMII:
 				priv->phy_mode = PHY_INTERFACE_MODE_GMII;
 				dev->netdev_ops = &cvm_oct_rgmii_netdev_ops;
-				strscpy(dev->name, "eth%d", sizeof(dev->name));
+				dev_interfce = "eth%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_RGMII:
 				dev->netdev_ops = &cvm_oct_rgmii_netdev_ops;
-				strscpy(dev->name, "eth%d", sizeof(dev->name));
+				dev_interfce = "eth%d";
 				cvm_set_rgmii_delay(priv, interface,
 						    port_index);
 				break;
 			}
 
+			if (cmv_oct_register_interface(dev, dev_interfce) < 0) {
+				netdev_err(dev, "Failed to register interface name for device\n");
+			}
+
 			if (priv->of_node && of_phy_is_fixed_link(priv->of_node)) {
 				if (of_phy_register_fixed_link(priv->of_node)) {
 					netdev_err(dev, "Failed to register fixed link for interface %d, port %d\n",
-- 
2.56.1

