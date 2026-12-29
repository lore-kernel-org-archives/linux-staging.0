Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798538535;
	b=FAz3rNRZZ0S9wgW4qjPhfuTHkc/WWOvDaLg+XM9YMEnuGIUoAj+W4xubx4OkvBTYIqAm
	 FOM7EbxzSiFgHS+IJvLxmUUqePLtBJwlL2q1EOL2GE8kG+0z8vkLaRfhpwe6IxRnusoLc
	 yxrGDIeSZX5ybsr6EoRn8qsdzuZoOe8EO3lHdp4kTZm2j0IG8eErKbewhobvDE5bZDHE4
	 wri9KnD9YlFXQRkh8xEKid9E4uHneOJkCcd4FlYmKJshbhyCSOLh+WEOLn7HJw9Mgz1RS
	 sHOtKnEdMU/Q5RquGfPlzvc8OV1rVLMVU63zdfIuzxEuKPaTyk9077+RM40aLgHANZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798538535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ykzO7mk6P4MWKTZq56NfwEdbNbyrcrPvG8OSKlVwoco=;
	b=zmkhsX+ZcBRustq8Jw+FpcRZeCZEEO0aoUGD6YEpf2cGquoCu0iZPbGDaAmU988Z2xi5
	 Vzx4Fp0sHAa6kGUETDAHEO1082REOwN54px/LOXcw6wf6S9vGV7aSnUPK0mnPjcGrP6+a
	 y+pMtiVbuaov9m9v6shGE0CJHco9eRPbF0vbi5bCEFT0ov9UPoS8hy0SY4TlgGdpEUCel
	 jL1cuqRMRJaaHiS6C0g0X4VJgnuoiJ/ELOHFpFUm4L1sTxAe3ya9P5VZRtyAzJs5ZCqHl
	 JazJFLGqAYFZKFU4um8PotkrJTY0SV8COL6sIN5E1okvoIREo81MDJCpXIGeZrjmROw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/ThsFAF";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C38606A31F
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 10:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/ThsFAF
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10870486eec.0
        for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 02:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798538534; x=1799143334; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykzO7mk6P4MWKTZq56NfwEdbNbyrcrPvG8OSKlVwoco=;
        b=p/ThsFAFjaCZP1xwpMHTS80o0LOqmV56AWX7yi755/HeY7UqNxoJ3Oi62+ejEJJ1XG
         8ONE+JGBk0ZMdFHjm1dZ2tNxhmprXAlut08jSAsgRnUrvFbai+iwKNmdbnuePnthfXw1
         gyA1Z/gIcitk1C87s1QVg3DOdHU22GqyIL46hmADzzCnyiUpcSuZSdEVuYQN2G3/LSz+
         7N/EQAoUBmzEUL7VeBQUeHyr/dmVe9nUTIooB7q/J6wyaC/VcF3eK8G8BWUhc0yekVU2
         aBLG/SE1+2qUhtoIgMlqWuQCYLqa7CxnhAkcPrUsdftc7aQX6PsXuVQFrNehOxmrPT5l
         R0eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798538534; x=1799143334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykzO7mk6P4MWKTZq56NfwEdbNbyrcrPvG8OSKlVwoco=;
        b=FzBxDZYPeIbLMJF8hUm+liXnvvJSTTF5Md3Ninjw493v/Zg6unRIVBnsFE+ppgz8O7
         Qmc7I+oO56MoLN6p1IT7iht2PdJORSLEagswV4sJlyllhF6KhzUWB28pQpYPwyrRLrRD
         gWfJMs4jngGd20uYGo2WDQ8zcszj97ec0iPCwK5iDGgdom8Ki/9OvT1scJgfHHy9Alvx
         TxMOBPTfJjKIs+XFXD+jdtJD1Icu83+HlKqVyBsWqNphd7OPXGLcVBMP5i6JTe0GqvDP
         RYS7YB9tJJCzmys1lyNyYXdAPKheD6+xdCrouPVmFMqjo/PLzrVPR1mIGX3H6RvX6d76
         RxLg==
X-Forwarded-Encrypted: i=1; AL+hErGpmn1dpupokkKuUWlxxdVG19L0SfBxsc8SAL00JkrPWQkSx1/KT8H0wNpkh1uwdR/NeFtBef/bCAWnCfMI@lists.linux.dev
X-Gm-Message-State: AB4q+uHyINBt5G28B+voEFAfTPI2Hy7CkLZBdmUKnJhJIXMubX+tSzal
	KTry4+66AU19c1GDMQkvRkO7ORO7WFR8b9YVhqGJ1TNLCsN+5TUIoavt
X-Gm-Gg: AZFdTZfo/LxGhkA5v2elVeoqV3xXTaAdhNZBYjIzDiJs1hqXsHMwIbwXy0cOl/4Nm7X
	WI7/Yph4eqPgQx1+IAQJ7AAz21RUIfVQcoCLCabZwUhu71OrxQ+sv8lrWhVebJ5HgD7E32BIpeS
	2+FyCo5hlF9Pfi0iCprnCZ7QD0j6NY6wOAZHeZqv1Ziz2WJwFO4BUItgH7+3YhvYSycd+OHnl4v
	KWQJ3M7ic/5ZuB7GE+nSrnnd/GOyqQwcVf+OABgUqEtHjsLBoNubR2Vc8NXnLmT1CuAJ5HDTscI
	Jd6LJxlqOs0Ow34BAslvqXmD7GwMUdBkMs75Wf5JdpOevlJkjTeg6dYN9AUthNoTwGpiFgaqftB
	BAKP73halNmmYCNW1yREjE7PVYC9ofvwQDGSQ5iSYqCqz/lY4AIRahUjmJuD5Q16IpIf+uSrN5G
	OlEpKZUYAETAOMeFZJixKcEvVYew0kgdbs+wxV/F4XPw/07XgQAXeYSg7Rg6KZUyyJ4ofoREDLB
	nwECZWrZZHcFyFOXpaV93d9TZHz04H/qnzjDT8Q0pCyjB80sdtlIdVKN54b5SmRrmKwGlaLj6ln
	8x3RZ6P9H8DCzDKcGdCXgFtrETIhto7GZVWY991wVt8PrYbK95FvRy+rSy4yJfPlODtquxmu1Nx
	5B7YZ
X-Received: by 2002:a05:7300:d0c:b0:381:1eb7:938e with SMTP id 5a478bee46e88-38b181e7711mr35071862eec.4.1798538533761;
        Tue, 29 Dec 2026 02:02:13 -0800 (PST)
Received: from Anshlaptop.localdomain ([223.181.72.63])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102663118c88.11.2026.12.29.02.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:02:13 -0800 (PST)
From: Ansh Gupta <xevrane@gmail.com>
To: rmfrfs@gmail.com,
	johan@kernel.org,
	elder@kernel.org,
	gregkh@linuxfoundation.org
Cc: greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: greybus: power_supply: fix memory leak on probe failure
Date: Tue, 29 Dec 2026 10:02:02 +0000
Message-ID: <20261229100202.389-1-xevrane@gmail.com>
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

_gb_power_supplies_release() returns early when supplies->supply has not
been allocated, without freeing supplies itself. The structure is
therefore leaked when gb_power_supply_probe() fails to create the
connection, to enable TX, to get the number of supplies or to allocate
the supply array.

Free supplies in that case too. The rest of the function still has to be
skipped, as supplies_lock may not be initialised yet and supplies_count
may already be set.

The problem was found by code review with an AI assistant (Claude), which
also wrote the fix and this changelog. It was tested by running
gb_power_supply_probe() from a local KUnit test on User Mode Linux with
KASAN, with the Greybus calls stubbed to fail. supplies was not freed
after a failure to create the connection, enable TX or get the number of
supplies before the change, and is freed once after it. It was not tested
on Greybus hardware.

Fixes: 23f25ba6edd4 ("greybus: power_supply: free supplies at release")
Signed-off-by: Ansh Gupta <xevrane@gmail.com>
---
 drivers/staging/greybus/power_supply.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/staging/greybus/power_supply.c b/drivers/staging/greybus/power_supply.c
index 1eeccf452eaf..8a64688dc07a 100644
--- a/drivers/staging/greybus/power_supply.c
+++ b/drivers/staging/greybus/power_supply.c
@@ -855,13 +855,15 @@ static void _gb_power_supplies_release(struct gb_power_supplies *supplies)
 	int i;
 
 	if (!supplies->supply)
-		return;
+		goto free_supplies;
 
 	mutex_lock(&supplies->supplies_lock);
 	for (i = 0; i < supplies->supplies_count; i++)
 		_gb_power_supply_release(&supplies->supply[i]);
 	kfree(supplies->supply);
 	mutex_unlock(&supplies->supplies_lock);
+
+free_supplies:
 	kfree(supplies);
 }
 

base-commit: 56a798102047d888d67c291556c659daff140593
-- 
2.43.0

