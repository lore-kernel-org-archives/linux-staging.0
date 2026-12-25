Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228153;
	b=y8sJAp16IzC8vLzw5hU0vbmccuV09X3DnrweiXJIFNTYxFfw2I19wanoP/sAHqaUXccW
	 8KgbzrLZMSzZZtx6/RmkLfb/IMDyY1j49ZtBgaYQUiuixjcp2SaejmTW/qfL92UTNN6MW
	 P8ADTHW0Bz/2Li4T3pXAZfFtRD3/yNEPu46+D4Rnqdj+RIzg8FbkbQOABiEm/VQKjaR3S
	 QqLePlyJdI0GgR22b09xDG6xzKqed6ddqInRIWBlPPf5wdCTe39M7mdStxwgI3vIIgeXI
	 yAqaHvYjEtrWZUtRyYLMTXSwiyVRBqUExf5DAclA0YcCOs6iLdnzM8LMtK6G9ga4Y8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pl1PblrWRw1DiaFV/vQPVe29xvcX4qmXd92ZPeGLj5c=;
	b=xC6prThzGkqkai3YGRcsGqZ+Jv/d2ksYQaRLeFrZ6NYYODGbfEHxKdV9C5caGcK9MOz5
	 611QJYivvpC8zAcY0qb9IwYnpf/lS8uyscNU6fmv051+zWz+8eEfrMTAp5KlLfYND4Lr6
	 0qBH8omIK7VNiaprfwCIJHA8XH8K79kbxAtUEAMcBXiN/n/qfuDWifeLah5WLpzePcSwy
	 5lmFIP6ejm+MValPUI7kAkPv0JJSNR7ZQL7X0H+PDPC+egGsaCO3bKyiSaSyE/K7HvWSi
	 YVQdxmP1soX7J7nLG3yHt3RBBtZEx3PpgxCRYjhSvFbgGrn5eTiSwBhY0wWDV0c5lKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruBCl12i;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B250606A31A
	for <linux-staging@lists.linux.dev>; Fri, 25 Dec 2026 19:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B250606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruBCl12i
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2518326b3a.3
        for <linux-staging@lists.linux.dev>; Fri, 25 Dec 2026 11:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228152; x=1798832952; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pl1PblrWRw1DiaFV/vQPVe29xvcX4qmXd92ZPeGLj5c=;
        b=ruBCl12iPENB6S7W9tJDxG1TADO+UGYkOZB/JPgfuJ5gCHwJxH/F6O6SY1mDSVG4vC
         CMNWqBh6NRLkLB5JgndApEStdSFiWlCc5Yrq1FuZxOEneQ3k0HeidLOj3CquBewtqxoP
         hcOgCTh0ihgTHNqYU+zKKLSU1BVe14dFRUvPsal2CssZtgm1kpe2MHJNIFmX2MBFb3Y+
         25id1I8GNlNunyXL3aB/Y7cQ7I6JPkDOCUMzKjEIdhYrBW8wpJpmlcCXDxVYBkJ7NmTD
         gQziiVtsnTN9c/pVrmdop99kXPRWVjNtAZsHWfHBk0KazfsGo+ElDr8bK2o1r3It8mUv
         tX4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228152; x=1798832952;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pl1PblrWRw1DiaFV/vQPVe29xvcX4qmXd92ZPeGLj5c=;
        b=bDySrzt7pxaIVaqKzGZXvu/d/kmRt6grTQeTXU8dtToqkbNWAdZDaWqleaDnGKvB4Y
         h70LcWnB6ZjeKyjIYirnNk4qBhZpdGeT2K86GUTI2Ad35LEEjYxYqCGFsYWr7ERqsnP+
         ou8fPPGsRVM/bvKWM/XV0BeiQJk6YTf4U/LEPli+LQPgRgBu/Y1IzYkemfAibm1lxipv
         tTUyCoaBUjpNFp86MXjkjK9mNBSnIOKF7ezF6DbqInouwDI4na9sntpMgLiRMnYZvTvT
         YNmTJZN1MHnzuXv+epPEvdQrHwQuLiKmO1ymDtp/LZjdfIb4ETjqxUil/4Sl3jkgrPw4
         ie1g==
X-Forwarded-Encrypted: i=1; AL+hErF5o1q2/pOwvG8zSGqbf5gvxXeRr8YPCsutqDNHgPTpE65iK0h7wq/5tP85HxxrvtrzyNfToleLeto1SfoN@lists.linux.dev
X-Gm-Message-State: AB4q+uERZcGfFXMkJZ0aROgH5vO8fSIk20Gx5m4zPIBrGVxTjCDU1S4N
	x4EAfqHSXU2nWv/i4j9Es8dc26Vfi/YiB9+AsDbDK7ODjSyRuw2N53yt
X-Gm-Gg: AZFdTZcdQd1cqL7FdTe1oM3G500BmLwU7rJ84l/lTVg6PnH2o1MdkihqQ+h/tSRWhqH
	25uZPUlMNpHJ7UYcZ+DDoEBW6tWPa1dn+hSxqxiqlix/Kp0rPAV0DG3wQCeNRtGluJ5dooVVGj9
	rLcwm88vSsgk/WrvzUAH5sL80zCGPX4m9bJ9moURVdqdikCyDb/dpAYJcGwKs0WvsWN7bEjszd2
	omTw4IqDwXCQ17P1Mcd6pD/yvi6ujhw4DrpJYShUUGqb/6zwPzhn+gEisSTePm/uXLBJxhHBesM
	IA6pm5TylfjqRcZfxyeeDGIXSWzZ5kwsPFWionDR3I9Rklp0orvRZE50/HrfVGE0dcBcNdWISfY
	gAv9aNmTUhbIQXzLMJIgl4BlSpKvTSQHUiQVIHooRZKQ76hvR3Qlafrhc5WAdT0wemuhJwkT+j8
	o/38NE3sl1eeYeZWzUoOSzqGC26tkFNa0U5CMUnnpUgTqOQCHqmMuvSpcguKdoPTHzuznYxzQuJ
	sLihR2c3dv89rzmaHzwXFn6DJIJ34n5j9iyHAfd5G+n2t5Idfeu34ZCFnqqU2/Pn8s0b61qkqR9
	URTxfnFyehXxPMxGRWZc0y6ZXG/p6kv9ZQKh5JSfmVbVdlWvz6L7HbMKkJ0HtSgv0+Ltu9pWkjm
	iDCaCs3Jhgtq318g2hLE2DnfghQRW543mbmw2a/ioHyXk4W7G
X-Received: by 2002:a17:90b:1a8b:b0:3b3:ab75:c940 with SMTP id 98e67ed59e1d1-3bbbb44f27emr11086344a91.18.1798228151722;
        Fri, 25 Dec 2026 11:49:11 -0800 (PST)
Received: from Anshlaptop.localdomain ([223.181.79.82])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm26176410a91.3.2026.12.25.11.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:49:10 -0800 (PST)
From: Ansh Gupta <anshguptavortex@gmail.com>
To: rmfrfs@gmail.com,
	johan@kernel.org,
	elder@kernel.org,
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: greybus: power_supply: fix property change detection
Date: Fri, 25 Dec 2026 19:48:47 +0000
Message-ID: <20261225194847.55140-1-anshguptavortex@gmail.com>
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
Content-Transfer-Encoding: 8bit

check_changed() looks up a property in psy_props_changes[] to decide
whether a new value has to be reported with power_supply_changed(). The
property it looks up is an enum power_supply_property, but the table is
filled with GB_POWER_SUPPLY_PROP_* protocol values.

The two sets of numbers are not the same. Only STATUS matches. The value
used for ONLINE is POWER_SUPPLY_PROP_PRESENT, and the value used for TEMP
is POWER_SUPPLY_PROP_ENERGY_NOW. As a result, ONLINE and TEMP changes are
never reported, while PRESENT and ENERGY_NOW changes are reported by
mistake.

Use the POWER_SUPPLY_PROP_* values in the table.

The problem was found by code review with an AI assistant (Claude), which
also wrote the fix and this changelog. It was tested by calling
check_changed() from a local KUnit test on User Mode Linux: ONLINE, TEMP,
PRESENT and ENERGY_NOW were all handled wrongly before the change and
correctly after it. It was not tested on Greybus hardware.

Fixes: 47becc556d4e ("greybus: power_supply: convert greybus properties to power supply properties")
Signed-off-by: Ansh Gupta <anshguptavortex@gmail.com>
---
 drivers/staging/greybus/power_supply.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/greybus/power_supply.c b/drivers/staging/greybus/power_supply.c
index 1eeccf452eaf..68860744b7b0 100644
--- a/drivers/staging/greybus/power_supply.c
+++ b/drivers/staging/greybus/power_supply.c
@@ -89,15 +89,15 @@ static void gb_power_supply_state_change(struct gb_power_supply *gbpsy,
 					 struct gb_power_supply_prop *prop);
 
 static const struct gb_power_supply_changes psy_props_changes[] = {
-	{	.prop			= GB_POWER_SUPPLY_PROP_STATUS,
+	{	.prop			= POWER_SUPPLY_PROP_STATUS,
 		.tolerance_change	= 0,
 		.prop_changed		= gb_power_supply_state_change,
 	},
-	{	.prop			= GB_POWER_SUPPLY_PROP_TEMP,
+	{	.prop			= POWER_SUPPLY_PROP_TEMP,
 		.tolerance_change	= 500,
 		.prop_changed		= NULL,
 	},
-	{	.prop			= GB_POWER_SUPPLY_PROP_ONLINE,
+	{	.prop			= POWER_SUPPLY_PROP_ONLINE,
 		.tolerance_change	= 0,
 		.prop_changed		= NULL,
 	},

base-commit: 56a798102047d888d67c291556c659daff140593
-- 
2.43.0

