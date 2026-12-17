Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525911;
	b=tTnhCxFLNsoPMfgFJvnMLKwc8+QxLxQF44J+pXwkwYy73iC5jAbkYMBcQmWiCI/zuXir
	 srwNI9+rox3ADglkdd9A7YkgT8Rc/qou39wA+n1/dKZEDg4qv6wYIHnKmzaz561peYKm2
	 Z50kOWsEjqW9mZqQfN4J83LTYy8OijM1pthc3aj2TnKJp2mzavBFhXpVEJF33Z0zJzuYu
	 JXkCH4JxmTraz+WDsAOofSxRdoYea3KU8KSeY4GPPKiaI9hy2bqGorQNRWwPXJ3LNBzPQ
	 EJsJohDw2ivOc880cDRkrivvAqF98elh0P2FBKwmC6XfTiSveH58sDOcCjDQbhFVCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TOJP1Eqhjth883cUyq9hlAv4XQkSLOs5zpO5gaxv7lM=;
	b=wn4yL/yiBsM6UuEht2uIB9WYJ97wGj+2q7LQX/XjnP9qj34C6xbDWYgZ0iQfKVCV6iAa
	 x0wCG2oQgCkjyWSOnnn6+SDhl1lLwXW42es9QFuUV1mK3LS274ukoeCP1aTqsP8mwh8dx
	 FEtqZrI+0EUnVpGn14G3r8Jvd641X3D8KxlYIilr4kprGl011zEKunAjDRYmDPT7/vC55
	 LApeisb6sQxXLw+QE1BhlV1ojn/5CUKQEsM8Bm4e/W1FBy6r5viNX7x5BYgTkDkr7Cnsh
	 cfVb8m6MQmrBh+I3maWMGEd4drqoc0NBTB5F6Bj5sYLZFXn3y6uctEtFeqQZSBNvqgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jM04emhq;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02F5606A333
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 16:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D02F5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jM04emhq
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec860521d9so637018f8f.3
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 08:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525909; x=1798130709; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TOJP1Eqhjth883cUyq9hlAv4XQkSLOs5zpO5gaxv7lM=;
        b=jM04emhqzrwI2YRtks9JT0TbWvbCdvdjqvZTS5TjCJldotmmooMRo7VgbRa+Y27QvG
         PuTHfNc4tuYFJjoqA2LcYdsphXTbaGLL9WoK1p/ndwwtk+jL5G59BPHWj7gvql7s0MTx
         mp6USyhWg/qEqxf8FWLOx51zl58co+9hY9dozGgb0pjpNkw25c3g+emZt4YsILaGjSoS
         B2A129p+LW6ijnGjfrjk8moeyxA+LE32P1KD3dqMXlJBZB8JkoK+IT9wT1MTyuT6znCQ
         6FZYAGN8DNNxh1mwA+2/HzVgun2GwmMsP7A2Ea8McwjFx/GDJzD9DcLU3+PkGNWEimjO
         oUgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525909; x=1798130709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TOJP1Eqhjth883cUyq9hlAv4XQkSLOs5zpO5gaxv7lM=;
        b=117GjyQIJD6I4fWS+Ig1718cgLGSDZ7LO8/jp60lR3Z/+w4AHIkuXTReMV7t5g4P/3
         o0mRlquvenV1lj5yFPyoLDb4jeYkgA88bxJrxovEMJrhlKfTUbf+6H9eAPa6z6t1cooc
         +SfsQOn1npFWusBB1SBOew8HM2mdPPQ1V7RwWpupijJr2lDC/UyW2mQXU5tDoX2i4QVZ
         X3VR1EzU5fY9bUqAUZk1PeZbF7dkU+n85Ep46D48xJJhyzNtYq9ogLn/WwWgK+TKcdBB
         WyPxEgBcKe5SzNe2YIgn4q6F7oKcqHvRLWinE4Y1lGzd/vUGfV1P2HSaX086ERycQpKV
         JoWQ==
X-Gm-Message-State: AB4q+uEBJEDow1wxW1Gbgu+VpRl7T8NkpIHn/0XK+/JRM7RLl1KaYwNu
	F5qoCSg6ojLjBxNX/8aoQecVdHrNuP28fsKKxvH0CCaejvJJ/zgAra3g91sWdn+j
X-Gm-Gg: AZFdTZca3zNivbJzf/9oHwUIlGIec/8R4IfvZKOB+daSi2QCLdDdVYoaCU4eqdFbANf
	m7omjaw/Xfd7y/nfYdVaea9Hn+vh/UCwrkWFvCzyrHuSAoHJyTPkW/Fi4dipRVJK2WesFs2df1n
	V0JwiSlxgg0uLHbrg+XZA4LwBurd0MZZneIc/iXrD+yft4DMFQpoDJEeGqYKkyRAtEnRpilkmXv
	bPY61mLu5+14IJUjsTdvi2LuTNhuxxFuxVHGjf+OEVYrMio77J+ZxQe3OE84770C3WfM8XH/pc4
	ZwKrNiP4tzjClWEJpsDodm3DKbgp5uXMKD0PhFNT/Ih2IQ77oJbL1s4sztQkRI4bFcAfGyakLlk
	mJZ/YXFOxo3J+u4UXF7G4v64kn4SnEdxSX7xU12/lSXTuRRfC3ETQa0rAVjK3N0bfd60dbVV2/H
	sqjvE3WOoRcOSEvM5S1B0Wf9egzQ7e3CaVx379oNr+qhUO6sYVsg5bH3ZlO4LA3jREljKSEcClV
	29CL3EFoppOt7mJRV4rArg/0dQF9jglOKVy87LMd/rHvKbgi6H9eB3f/vbU1TlhYu13uwaQ1azZ
	gkBExY+iKyhA0paPlnYdsWp1OQLwtrFR3KuCDpsVfMFgVyHca6QRB0xiOlNpYKcXH+i+6wpLHND
	tOaaOcHizxp1g88spKUFXyytQQnGamjDt+sVpPOGvy/IF3cH4rm3dPJs=
X-Received: by 2002:a5d:5c89:0:b0:4eb:3bdb:4426 with SMTP id ffacd0b85a97d-4ec1f67a8e6mr3926395f8f.52.1797525908979;
        Thu, 17 Dec 2026 08:45:08 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:5071:aa1a:f452:2063:8cbe:6982])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm7487789f8f.18.2026.12.17.08.45.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:45:08 -0800 (PST)
From: Petr Nemecek <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	Petr Nemecek <petr.nemec11111@gmail.com>
Subject: [PATCH v4] staging: octeon: remove duplicate function "strscpy"
Date: Thu, 17 Dec 2026 17:45:03 +0100
Message-ID: <20261217164503.53191-1-petr.nemec11111@gmail.com>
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

- Remove duplicated function "strscpy"
- Create array of char with length 16 and set interface name by switch case
  and then execute "strscpy" function

Signed-off-by: Petr Nemecek <petr.nemec11111@gmail.com>
---
 drivers/staging/octeon/ethernet.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index dea5696a6642..96c19d8524b1 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -863,6 +863,7 @@ static int cvm_oct_probe(struct platform_device *pdev)
 			dev->min_mtu = VLAN_ETH_ZLEN - mtu_overhead;
 			dev->max_mtu = OCTEON_MAX_MTU - mtu_overhead;
 
+			char dev_interface[IFNAMSIZ] = {0};
 			switch (priv->imode) {
 			/* These types don't support ports to IPD/PKO */
 			case CVMX_HELPER_INTERFACE_MODE_DISABLED:
@@ -872,43 +873,44 @@ static int cvm_oct_probe(struct platform_device *pdev)
 
 			case CVMX_HELPER_INTERFACE_MODE_NPI:
 				dev->netdev_ops = &cvm_oct_npi_netdev_ops;
-				strscpy(dev->name, "npi%d", sizeof(dev->name));
+				dev_interface = "npi%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_XAUI:
 				dev->netdev_ops = &cvm_oct_xaui_netdev_ops;
-				strscpy(dev->name, "xaui%d", sizeof(dev->name));
+				dev_interface = "xaui%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_LOOP:
 				dev->netdev_ops = &cvm_oct_npi_netdev_ops;
-				strscpy(dev->name, "loop%d", sizeof(dev->name));
+				dev_interface = "loop%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_SGMII:
 				priv->phy_mode = PHY_INTERFACE_MODE_SGMII;
 				dev->netdev_ops = &cvm_oct_sgmii_netdev_ops;
-				strscpy(dev->name, "eth%d", sizeof(dev->name));
+				dev_interface = "loop%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_SPI:
 				dev->netdev_ops = &cvm_oct_spi_netdev_ops;
-				strscpy(dev->name, "spi%d", sizeof(dev->name));
+				dev_interface = "spi%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_GMII:
 				priv->phy_mode = PHY_INTERFACE_MODE_GMII;
 				dev->netdev_ops = &cvm_oct_rgmii_netdev_ops;
-				strscpy(dev->name, "eth%d", sizeof(dev->name));
+				dev_interface = "eth%d";
 				break;
 
 			case CVMX_HELPER_INTERFACE_MODE_RGMII:
 				dev->netdev_ops = &cvm_oct_rgmii_netdev_ops;
-				strscpy(dev->name, "eth%d", sizeof(dev->name));
+				dev_interface = "eth%d";
 				cvm_set_rgmii_delay(priv, interface,
 						    port_index);
 				break;
 			}
+			strscpy(dev->name, dev_interface, sizeof(dev->name));
 
 			if (priv->of_node && of_phy_is_fixed_link(priv->of_node)) {
 				if (of_phy_register_fixed_link(priv->of_node)) {
-- 
2.56.1

