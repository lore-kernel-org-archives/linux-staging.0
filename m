Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514604;
	b=WYMpbqYrTRJ4clYE63cBGpHkstl00xUauyfLQZYD9VzybOuGijFxPiiYhFU8URw+MnLy
	 9tLMC5vL3/pvhJA/h9RCTXeR2ZxWkfyYVlIymXNKU4y3U5Mx+L92XpQ6WLIm1D+hgUGh+
	 +Lq/LZVrRmHhATN66QUWgEEAskQC0E2hy+WnqLJKwbs2YpYQ8mfkAIpSyXHEcG7nPq2YN
	 QLbkYOl4zSUeChWFiFc8EcxXlKtXhcgJP+3qsOUAO5gUFR0cH8UEx0VQea42g+qUx1tEA
	 7Z6pK9Zf6FqKejK6TulqwGiC159eKHJgY80Wh1tw3qBPp2kLcvkHhtp3usHuTeMgFzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wF3vkF0xLFqYv73ebVTn8G0ksYc6h6tTygEMMAn8guQ=;
	b=LBpa+q3RjzU8f3CBwmeLwIwEXGMS813kUe06vnzfnqP/faiiXgWUzSYWWFoqgjVNuMMa
	 9T9r+uBr/MYajTSudf1NyIaFtwCjjXBQewbdByTTxQDRJdopBDNWnWK09NGJzlwuIisIa
	 L8yZ7ag1oOrzBrYAC3+wHibVK0SMY8joiKNuWf4SmU4V8xu7SK8mR1FZjGUxyeOho3zlq
	 XuIxWXJ9LvelNMz5lSVZRYa0Fe037K6uNOhyPnuZSgAKeaI+QyS5RLuTYjx3Dvc8uyN8l
	 ERRnTxxZgu9G2Yzt+/BeJU5QVgTVlPMfUcWxCGMRAAAoJd1RtgZm6YH9+OrKD3L/rLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5ibOTTs;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F60606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 13:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5ibOTTs
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so9974595e9.0
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 05:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514602; x=1798119402; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wF3vkF0xLFqYv73ebVTn8G0ksYc6h6tTygEMMAn8guQ=;
        b=j5ibOTTsQ9UgGDyA92W0x31fBedIWLbeyVS/7hdmKAMOOx5KfOIehccudBBZGjPCkV
         L2ojaRtQ/jwOT4mW+Q15aSZRfpNyS9nPQICBI5uYIdX5q1adW2vBPtFWFsGnhzGTaHDU
         PVuFsfl2ynaLqaK4rm8ffMcoeccp5RLuiLlx1BxKdd0G8JUK8MaXZXx449S70rxNQ1mE
         6dDIklazt9/d0wmbjEcl0r8SHxFsqvhkoUEo5K/iJfegUU2ZFRVoDFGWf25Q+2yo/3vs
         I+sfBD9XQUpRyBkjdqn/M7+RjdoLzeaWMuoVsFwmTX8Swbcp2fxuwZhx2Twl0cSvJbvd
         my4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514602; x=1798119402;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wF3vkF0xLFqYv73ebVTn8G0ksYc6h6tTygEMMAn8guQ=;
        b=F0/CEuU1ki06iVv7U20TA4JAZsAy64cAHnbS7USLXawx5wZ/of/egF0yt/L+CBzA5B
         gj7E2da1+GskZxPbc9ENK5Uxe6mFwgwfn4SA4czdJF1806nxT5XgHbed4NVnip8ZeLHS
         xI6QOhSqwSlH1b4GEjzXVnYk7blJHQ3eOx9L9I00Un5HCbuxWjFncMqnHkQqPzpc2PbU
         Io2ZkdL8ntUjBncCeET8mi+iqa6aRcC3XUCuwvOEvqfMXNtJhqB69wMo/wSYPxb68XU6
         MrXGVzc7TwUiDZzsxXZTIMi+BlCBB7BVsGvuD5j5Tk2yyU61ibn941IPiGYWNBq9IMPV
         8CHg==
X-Gm-Message-State: AB4q+uHE3VfRAjPRuur/hA0gmeRuCHhuSxUEA/rW+lD71IKKfLjlYvC3
	/UdeQwDrsTpA9pmat8G9ooIlkPwtGxIo3+myddbIMLwTG0HfJ6ZysMjg
X-Gm-Gg: AZFdTZclnfR9mLlvCJNzOtTbUT+7GYd+tCB631Lvjv1xoLs+XjC+c39PmTTTWpBEpZS
	EQSJ0COc3UYEepu8GaUwzw13xq7Kve/7k9v7Mvhr6I4OBcPCR8HV/rbpBBmlfJKFrlaBr+dkT3R
	OlRt7yKDc7Z+pT+Dnv6xDupBOcTRK9yvHGH2P5tdcKA4b+uGnBJHflTzRQhZ/Ura8aF4RCjLbvc
	3VSQs5fF3r8GpzA2ippSgUoEjMFoWg4MjOfIeIZ1NOuu+ZjNVoKSXY1ebVqVxJlmWXLzlkZknOo
	N1RQvnlPs9GYEhy/VwnYfiT43AZVx4l55o61exmCqiDhSue2O8vK/fRbt76kSVaU2V94Kliotik
	gXqmWFTsYNSo7TBrmq9bqkxvHbPYip3Z1s8YQnpTHC+T9MVMAjZT17yvHQc5cMxdLEPXX+VemPo
	ns2gy98wzv4mDpOGS1jdZfJcb6dFbdX+72iYY1AxDX4KucccUXKD/OovBSJhtZjxGuALHjuWpNK
	CYNP+grm4wBeFBS1IpXBOx78zIlyFPqIWQzCi9VXJ0anWJ0EkdDVe31pSGMEtttm6FoCd/p3AkY
	AyaaDEIOYGCZ+9zArvFDkqYpztRWJYcdphay3eYCKFDrA+xcIftpPUQvLHZo+Nptc8mYCmjij34
	N+CBKrrnNfD/uoZZG8M15GYqX8jb5HXzMFQxjnYiWSLMj3qS7JhhKaD0=
X-Received: by 2002:a05:600c:4708:b0:4bd:9148:8525 with SMTP id 5b1f17b1804b1-4bd9e0f3413mr35017295e9.6.1797514602102;
        Thu, 17 Dec 2026 05:36:42 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:5071:aa1a:f452:2063:8cbe:6982])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm187064045e9.4.2026.12.17.05.36.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 05:36:41 -0800 (PST)
From: Petr Nemecek <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	Petr Nemecek <petr.nemec11111@gmail.com>
Subject: [PATCH v2] staging: octeon: add interface registration helper
Date: Thu, 17 Dec 2026 14:36:30 +0100
Message-ID: <20261217133630.94763-1-petr.nemec11111@gmail.com>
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

- Add a common helper for registering OCTEON network
- interfaces to avoid duplicating registration logic.

Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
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

