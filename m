Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450918;
	b=bVqb/JSig4K+Jp2hrRnU/Gp6BkCoFBeQXgMYkR84h8CPiv4UzIRvUZ3Dd49VK194dDE/
	 tAD8r7U44HzlqJi6W69hVh4o3fZkmbU2dBCCz1+cCmi1/EUjkGFoyO6giAES6wmC3pO64
	 McpXWEZh9uRSpPA6EStHEs6Y2qpMkcYs8Ip5Ah7BIyut+MBeX6hJHsP6F23uF/35+9qPP
	 NwO0bVyzZVdnxdOucSCHlypFLpKUZSt/4zcLUupesPDDi6/45Z4FL5t1RgoG+MeESyol+
	 7uk+Bpg6cdSscg1TSqR/n5EaA4C2b6iZHi3enrW3aasotQL68lu5/fgP1+jMbD2lojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=J8F4GhUxAIzFmHsaX+++cAzTmF27EsCJStAt+AKpPQk=;
	b=4b1esSp1QF1gM80Jx6G+SKXpLvNm1fK8edH5sqgnwBTbXWVV9tSczpzYLdCIrDLNbLNi
	 fv3BATf1SIzgiotbacYand142ldsouG9PgEHFjWuKF0IcRQZ+qEmZULWUwyl9hTccXD3y
	 QSuk2Ud6f1M4+ML+Hik5oKKoWkpy0YsDj8Y2fWf4q1OybX9ggSMTpezSdWn/rl4Lj9fL0
	 L0fLIL4ECvQj/oHeBIh2DU9zAYkRhbQPUOexzzfFwA3wX9Qp9jOZ0RLHEbVsOvu5tgMfQ
	 3YP0MKGOcsYczDMOgnHW7jJOBbry8VL5iBLuveK0h/Yzeqc8a4fnn7X/v8GdhTkFOKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMV9nnHi;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB3C606A334
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 19:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB3C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMV9nnHi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4e8cea62795so234695f8f.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450917; x=1798055717; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8F4GhUxAIzFmHsaX+++cAzTmF27EsCJStAt+AKpPQk=;
        b=hMV9nnHi8htQXFZih9UyOHYoUb308iy1Cuz3wMcEhDtJIEmFjJ5IaVy14r7IiWW1xG
         v5GQqZ/wn1sNZps7bFOvhr/sit82rUUbGoSKaauwG93yPbs6BYyjD132Wi260Tsla6n6
         +Wp5PdKkese3VsOSt1ltDI69DK/J8wkL7EtppzG8GlWr0dyZkvB2u5BdcYIY4vbRhdX7
         b+0Di0Vd6dwVTPyUXfBbpsiTt1Eic4xHDV46fjGXN8tZMCcIpcIDo4yXRHlHAySxanKJ
         J0NLgqxyb2VRNWJlMib9eVqoMMcCJhwisBp/aXpTuKF2Tkq/2MYtFglj9JRxSwMzdXf9
         Z49Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450917; x=1798055717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8F4GhUxAIzFmHsaX+++cAzTmF27EsCJStAt+AKpPQk=;
        b=Rc5POGYstgY3z9uNt7boS29jAZdeOg4XuvXWs4brsC9gegD3z0KEjRKFEig5+RmTT9
         q1crSptdN8FetVuiBygLbtDwKaK8XthOVSoBe5UrsnVyj1E3f+tJpvwjTHOuRhQWn8iT
         aYLQqRsI0fqDO0PVQQmuEr4BEdfXbmuDRHOsWPMCR4iNDy5PqcmOBMt1Fdfenmax3grg
         sUEpGTKy1DUtr2/x3lNPikzSo/krilKVyM6DlnpYtjF0dC3WExADhKpWnmTJjky/q58H
         SEDPrWjGNGHFPTJKiZ9OjnfJtn6TosMxKNPMnJR2Q6K1HyX/EBKLQaxcm83eMx50QMUX
         X1wQ==
X-Gm-Message-State: AB4q+uFlWI6XApxdLfdQ2M/ZhpulK4H4bEoJylfuedxh3zmbCeFC7F7h
	qPqxJlsmAB4b43D7qIWYX11kxmVKDyaw4iTnLco9sBySrczodbqqKCMWpJ5y/Bj+
X-Gm-Gg: AZFdTZf4TB57nNm3D3WpGoG+bE4Kd36pt1WhrWSzDua6W7dIZWi55dyVN20+nRehpps
	oOUCRZPfpvhocUsuGn32+JQIEdITXObMONH7drbMZedJxzzb/UOUiB5nmyVpl5PAzk1dcM0bZ1b
	osl6Ca6R8RSvSZDLUX4jmhdnmINfnxgSYvpGEjD8q47N2pdPKzShoxzXJqroquRN+7RBbTIzCnI
	jWNUAVVEmRuSdTAF4E4pPQVU/WgMj2WdQv62HCE8scgikOONVZ03oAPApgJU0o12fZw+812gwhI
	YetvbsgKwkhK484KpTQhYlgYEOmwj2dzfRgBsg2uYpUkWf2FirNhEdDzKKRmgXxVLdC7kc+MjV3
	ZaEha2au5xMvKLSELkPs1vLMDs0GJbUAMBqw7bOBgX5b80McHbmTnZcZmcByfOHloak6JIP8tRE
	ueuAPlkeDHIulAvZEKdYpnhaDSnX8Y6NoEOEwwg2ZgdNpYFjVVyPzWi9WxkbMnzHr94Bu2AdORs
	LOJ4gcABarqTF61w/Alsbwi6MmRFHE26joMRP4n7yaI+7CGlp5B1Ni9nF/yWEi3sUNszx3Ccta5
	xH3zeS+W6PjxFk35OMm88CEkTR+ZBSE+DplQxI80UfLbbSdeLC32PTYULQGo8rCmyN3zy/9vKX8
	0rpnggTZC7W3GYvp4gvVRa+qJ+bWh5cmK2wkLTP/9Q85T/6M9UUaP/4M=
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr2119896f8f.19.1797450916557;
        Wed, 16 Dec 2026 11:55:16 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm7493658f8f.48.2026.12.16.11.55.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:55:15 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH 1/3] chore(octeon): add common function to set interface name
Date: Wed, 16 Dec 2026 20:55:09 +0100
Message-ID: <20261216195511.49044-1-petr.nemec11111@gmail.com>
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
 drivers/staging/octeon/ethernet.c | 35 ++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index dea5696a6642..ffc38a89b849 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -684,6 +684,15 @@ static void cvm_set_rgmii_delay(struct octeon_ethernet *priv, int iface,
 		priv->phy_mode = PHY_INTERFACE_MODE_RGMII;
 }
 
+static int cmv_oct_register_interface(struct net_device * pdevice, char * pname) 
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
@@ -800,7 +809,11 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			priv->imode = CVMX_HELPER_INTERFACE_MODE_DISABLED;
 			priv->port = CVMX_PIP_NUM_INPUT_PORTS;
 			priv->queue = -1;
-			strscpy(dev->name, "pow%d", sizeof(dev->name));
+
+			if (cmv_oct_register_interface(dev, "pow%d") < 0) {
+				netdev_err(dev, "Failed to register interface name for device");
+			}
+
 			for (qos = 0; qos < 16; qos++)
 				skb_queue_head_init(&priv->tx_free_list[qos]);
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
@@ -863,6 +876,8 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
 			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
 
+			char * dev_interfce = NULL;
+
 			switch (priv->imode) {
 			/* These types don't support ports to IPD/PKO */
 			case CVMX_HELPER_INTERFACE_MODE_DISABLED:
@@ -872,44 +887,48 @@ static int cvm_oct_probe(struct platform_device *pdev)
 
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

