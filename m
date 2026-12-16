Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450928;
	b=NF4X+Aoaqwh5JMR8VfPum0JvTe4ffDLMYGeyUf67t/53ZP3+BPsF2TwwXFQ7KDCS2v+B
	 GOUWhyZ9EOlqadFYsEO1y78OMG6QdUY4omkYXZh6qTKDscYu5JOpsKaLnrNrlo5dIy+Yj
	 44ee9Y1uNipAS5xAJ4Vr+7BnaXNiI7JgJ20g1XTOe1SnrwcRzZcRDScHUcNFM6Ty0MEeM
	 fljZ5RNVP02Qytu8/cg52UHGB7mI7OMiegYyMnrEVZioOMXiCEcuc03Pr4QM8F4/oqHFi
	 ya3jW7o7VvNYaclyRtRiStXaaFW942ei8HOgLD53UAvM+rN5bT9nq6sghS5vlYoWPHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GtYVhxijoQw/GKaFilLCX3CZO2ooPKqrO3nWR0NH9a4=;
	b=1Jq4ROF2V8N6jY6Y8IUFv+MIsKjt7DwjSaiwLeaJ6xS3TCBATJOQlwhGH2fM8/RwPolP
	 34D1XMY996UEB1M6yTz1D1J8ef4aG49AjX9A5lNAeAMAQTsXJutPaE4SKX3UQRg1EhT86
	 K/eemAjesNjsNkMlf1+k4rd/7dm/ln2Y6jp5vEgT5buIJHxsYqFZH+vHKgC5Vneq0gXCK
	 WYiVZo4JnydLzlACQ7RhQ50hfE7BE7IEfdZX5rYyNgRscNq54g5r/nE4qDI0ceJ7Sg7Zg
	 3oQiGcD7lcN2xXhIbjcOfB5wXQIMqlh8afrxzS9REz38tKNZsmuVHB7vm8bX3dlO0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLQKP6Zg;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB853606A322
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 19:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB853606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kLQKP6Zg
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1870416f8f.2
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450926; x=1798055726; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtYVhxijoQw/GKaFilLCX3CZO2ooPKqrO3nWR0NH9a4=;
        b=kLQKP6Zgk/P37wva9FG/qvVcAdcWM2CMPfMLl2MvxqTHJoN7wgQiy/EHyM2kBmHRhb
         0zkEX/k8sd8I80C+80hxZBLP+D3JnA4bruigR9MKut4MitBn9L1vGosczSTbfF+OKVu3
         DLe8DWLrkUj9VDfRCeCAUT1/Ox7bqpi8qwhS2vEr0b36aNsIQenl/WwitHr7tBhNHiw1
         5ZQgT8aluwhxPrWTtSaxkWSjiA3DntKOIpIMeFINZwha4ddBEsA+qypZI6ddXcxYCkVv
         yfOw32HXyGQcmFi2neFIMdHMJMNXpl1yTOT5MK/1zsSwJTUJh7bsm1vnK0w7aUUuNJLp
         nxkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450926; x=1798055726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtYVhxijoQw/GKaFilLCX3CZO2ooPKqrO3nWR0NH9a4=;
        b=m/m4WwOgmg67qq+wY4tar37IebvBdH1iN4dUZgIg5BBW4jOkdTElUiA4bVCY07+xep
         H1jzutHwzbu+1TnVG1bqpkr1jbCnfeM4ElNbW8rmeTB55SMU3KjkbvNrwljMmMsSGg50
         hjX8AtjXXAYXs2W26Q+0RZ1HwAYMzfCioUQhLe23eZxM8W2TQCUUGqo4aF1oF6EkyGUR
         OImBRbsAJn1vQE6GQ1Y+qyRAmcyBJg+7X48BF51uPWEFhSGD/ec74+t1eN40C7lAnmMv
         nPCg6nMp3IUDbMSZ/dvy8CKO/goxL3UfvGEL5M9HLv/Ts0WdOpX82pyw4K1pYCXzcJIY
         WMwA==
X-Gm-Message-State: AB4q+uGNiU2bTMKmDAtMnVn//02ynQVFV4Ie38CKgfaJexUKagXR0uof
	Z0qw0W6Zs2docZSKxsMG0drB67qwcq3AMZp3RVVA/ftC8SLs4voFohv4
X-Gm-Gg: AZFdTZdZuIzhjDRso3OLeKZwNenLrxQvxiqsY91cGlpXLq9nUUagojiveUcxhgQso4M
	31f6cWDYHBIVJuXMen1lHPnlDS++339iZ+HdHdCq9p1nV/TupxZYp0m/4I+TFxPCl85vI58BP9d
	rQjwT2GDUwtLKVpuP1ZQsnYzcLsY7VbOBPLp2mQ1KKxlts1BMYFKKZ+iTPJGw0NjuRjN1hnWJPj
	Qm0wRtWiYh90zscbO/wpDIhoqCUY89TSnP4mM20eCkboTZRv260UD8wmWMvsUWQf9iiVanuO/V2
	nMB4XnwBr4D+MyVvZ9ENGW0OpRIjjhN97uqcBFEMJAm2CYRz1HPHObXkFFsKS5bXCJRk5U3P8bK
	ZtysNKxFNRCCRRZYeHNLlm19eFlfawy0CBclNHTpNswHPeovbbs94wGe0pal6/APVVX+PrP11GX
	58t1cEqTLWNxenF8QlTlAfhTooAyU/BUDVSlkpN2hHvZhecTGgJQ4gbLYnr5ABCdikGEpUl9q5s
	eu0i/i9K5hstpAx5UGwLpo+o6Q/rjeXNTdn5siinG3qw++4ING38oPpR0BD5gUXPqI9iHDpuMXb
	eGzc5a0pwuSXvjtnsn9DK1ldMCg29SfZjCMKfG/PZNBcg26xz1FW8vcisgJO0PR/NWM6mH4y56E
	FW1yIu8QEZzyAbpssq5LZ/yGXzkwE55hhVxE674A5NjF7wKYhgMNZ7Xw=
X-Received: by 2002:a05:6000:2886:b0:4b7:66fb:b098 with SMTP id ffacd0b85a97d-4ea7e41f07fmr6278140f8f.20.1797450926241;
        Wed, 16 Dec 2026 11:55:26 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm7493658f8f.48.2026.12.16.11.55.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:55:25 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH 3/3] chore(octeon): fix style
Date: Wed, 16 Dec 2026 20:55:11 +0100
Message-ID: <20261216195511.49044-3-petr.nemec11111@gmail.com>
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

Signed-off-by: JustDrven <petr.nemec11111@gmail.com>

- I have added functin to register interface name
- Remove duplicate code it message for your changes. Lines starting
---
 drivers/staging/octeon/ethernet.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/octeon/ethernet.c b/drivers/staging/octeon/ethernet.c
index d8546c469a70..fcaf78e84a20 100644
--- a/drivers/staging/octeon/ethernet.c
+++ b/drivers/staging/octeon/ethernet.c
@@ -684,7 +684,7 @@ static void cvm_set_rgmii_delay(struct octeon_ethernet *priv, int iface,
 		priv->phy_mode = PHY_INTERFACE_MODE_RGMII;
 }
 
-static int cmv_oct_register_interface(struct net_device *pdevice, char *pname) 
+static int cmv_oct_register_interface(struct net_device *pdevice, char *pname)
 {
 	if (!pdevice || !pname)
 		return -EINVAL;
-- 
2.56.1

