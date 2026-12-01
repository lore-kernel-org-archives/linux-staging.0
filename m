Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125926;
	b=DRayZ1EWW7SPSRJ6Xk+hQbcSY0JZZYiW+x9RVOBL7k2FaTsrsGL/SibRXjAjRVylk4u+
	 CbCcLTEIe05Zow4ZhvNAiSCsA0cypUzil9LYDzEFXMNVcES+8pJ15sE6kYHFeY6+bQ+nz
	 SRoyLB89v4NNDLBINehujVhetfiN781XEz51QTvEurB/SVIWaFXk/zpyp3Y/ZMAvzyVYu
	 XKzYiiq8+BA6Rb84BBH83fTnQRs4jpiaZg+qM0P/xNCMfFov1wZfxmpptgkmA1VtdPHOF
	 dZMUoGq/hbIcBEnitkaFXKAbAkxpJoeZ1h0U9EStMeszKStryXrFsKrRu5k956p/HeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
	b=xSq9a5NeuHElHoM2LH+wzYWYXWWJcP1z0i0VXACH+cpuEhLl7zh5ptwhwvKwjpsiC9QF
	 wwVEzU7fkd+upTBMyGYfxJNe+alajAs75FJuC7Xg8yGAU17FfMXavC5cWJlJoocTvv9o+
	 2WS4tXkZharQNCWNyYA36+iQJOYgJzGWbLXbkGzqe/6N1p/FQYKAAOn21W9njI8OzIJhz
	 6rdIirk+5oiA1UTO939y+nLvt8lKedBW7pWJrBdxOPTxF+CYEVphEC9uT+QnSdKWzEZkw
	 V7Gzb1orwOfw5bB9EJ219wr/E9nR8R2fiX3nI7NgYQHFb/FK8ofxUnpoCqjYhRRYmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POQC07fL;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD386606A320
	for <linux-staging@lists.linux.dev>; Tue,  1 Dec 2026 11:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD386606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POQC07fL
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so10485497f8f.1
        for <linux-staging@lists.linux.dev>; Tue, 01 Dec 2026 03:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125924; x=1796730724; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
        b=POQC07fLJWDD9X/2JWPc2yq3K1IHl0SExQJiRgveFC8zTRPiZ7gvXNlI0cgrmBly1i
         U/UMeYaVnW7Uzq5qVOaUKHgchQIRd+yRKICuF2kAgjxUI3dCp4dcCKpHrVK06wqFabfD
         KdmkJI68oDsY26qVJPPPdXPdSIwSHSOczZDd5Ism4nwQMpj6QOPFg3c7S0qF7LTLyvLO
         FIX+arIVCvVHHZV0LIbvBKjPUARIB8/ja/xzYhU3Mmu0PFAq7TmFSyAB5dXAg38gh1U3
         U3T3Mn0F9lIpTNqfnQGn7bUhPxaOr9Y8UMDz3/6p3FlKYTPwaT9qCBbwk9Z3iS64g2D3
         K+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125924; x=1796730724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMdpAuiMJbWe/PxsfvLt1Z2oBHvDK69v8JcEv9NJ6LU=;
        b=ZftMw1PkdAehFHljOSBC+5NxZZHxBbbRwt28CJMsu2lTa0I67ntYVm2i97H/JyB8or
         4fNjjecCzGwPFs1124+naNWlc3M+V+ic5C8pSYroOoNRHTHF/SZaj0TJd9HeE5hWlVx6
         0uMJV+K6udqhRi5GF0eURDnum1ykfrQUmsaSualz7xJtVKDsUNdhqaKub+1vcUE/aWgI
         mKGxAaEBwOeKItm0Tbje2VnQG0QewFxZaF3IAE7TbgCLK1alIg+AoPBYHA7oTWLv35Fi
         iy4L5PnAPNcHMoNVs6ppR1/SX0Q5D0xt3bNbVPAWx68YPgQ+Avhwz1fHI9uxDoE855uT
         F81g==
X-Forwarded-Encrypted: i=1; AL+hErGMWSAp29QDAY2Vl1mU9dX/oAsg9Tjsbe9Ui3nfo+yedPongs813gCC8ve7HaTVK5BJ/LVYvAK+LhZ2PtTo@lists.linux.dev
X-Gm-Message-State: APuU4Z+/VA6yf+0MqhVXtq4a353bqs/I1/nYdSDRqIhEQ7zyU9LoRCLj
	1L/gQQlqD6ZYQRXEUqMbCXAzgl6dWaUcJKNA1KrQCj3+v3VyDte1YulUw6hr2iJK
X-Gm-Gg: AZFdTZfPgy4nsgBw41UVd/3TCRrBCNvXF8dY3nc9TqfJpHDJGbpoFicqBfutR0BkctT
	ZdmmiMV6vsECRVQBtioECLXl/Wyf8tKRd0h6sXXOD3bg+GYnKIObzfk7kvihAzVQjfRNUKwH3Bn
	T2Aqk5fBFPmoBL4D+Wam9qeYGHzoR2HCZftqZm04r4mmdJlcPT4aCvP+bVTtHxPMAcd/u4w34tC
	gk09nHBHEm3FvGMFvIqM1e1S6unVq+L7kIOiPQizGop6Xo6+ZdcRP+L5QlWziiL0Oc+T0BfFgE4
	Ab2DsN2mMVQYQXCMwnxxQ4zLtWjI3U+AXBhV6F06X/wymoyPvsENxnaPrT45AIXyE8l8t8Cn5nD
	aWmoM0OQfvVf7NBDirsTTLPESxTJgrDm/B0iH98kxECtT8Hk593c0evpDjxSmdLcaUgnQCTu7sa
	AkvKqCsVl977I8zUf5iH6Mmhg0NrYoqvbcnpwdWYfbK2i5PTC01DXtsYvGsmPmh1IlfL7Lv06RY
	uRYO2jPC5cUWLw+f4KTli7VyWMzupBYQXmEqwN6wcpdW2L72g67bpwHXVY8v/2K5bItROftxvKU
	M6QQ4NcYpK7ju60YwVvBioxnA0cJ87pxVCKNH/U6lM9RRQJQBP5Zjkk4eAaxRAFYg/7G6ZgWEn0
	+upeYyn9BCbAvtwSE6JeXRgYn
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr449581555e9.9.1796125924177;
        Tue, 01 Dec 2026 03:52:04 -0800 (PST)
Received: from windows (mm-184-41-213-37.mogilev.dynamic.pppoe.byfly.by. [37.213.41.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm72731185f8f.20.2026.12.01.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:52:03 -0800 (PST)
From: Gleb Titov <dexield.community@gmail.com>
To: gregkh@linuxfoundation.org
Cc: dan.carpenter@linaro.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	ac100@lists.launchpad.net,
	dexield.community@gmail.com
Subject: [PATCH v2] staging: nvec: use dev_err_probe() for reset control error
Date: Tue,  1 Dec 2026 14:51:57 +0300
Message-ID: <20261201115158.1271-1-dexield.community@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <20261130193540.1510-1-dexield.community@gmail.com>
References: <20261130193540.1510-1-dexield.community@gmail.com>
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

Simplify error handling in tegra_nvec_probe() by using dev_err_probe()
instead of dev_err() when failing to get the reset control. This makes
the code cleaner and properly handles deferred probe errors.

Signed-off-by: Gleb Titov <dexield.community@gmail.com>
---
v2: Add commit message description.

 drivers/staging/nvec/nvec.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/nvec/nvec.c b/drivers/staging/nvec/nvec.c
index b4ad6cb27..7f3b39e7a 100644
--- a/drivers/staging/nvec/nvec.c
+++ b/drivers/staging/nvec/nvec.c
@@ -823,10 +823,9 @@ static int tegra_nvec_probe(struct platform_device *pdev)
 				     "failed to get controller clock\n");
 
 	nvec->rst = devm_reset_control_get_exclusive(dev, "i2c");
-	if (IS_ERR(nvec->rst)) {
-		dev_err(dev, "failed to get controller reset\n");
-		return PTR_ERR(nvec->rst);
-	}
+	if (IS_ERR(nvec->rst))
+		return dev_err_probe(dev, PTR_ERR(nvec->rst),
+				     "failed to get controller reset\n");
 
 	nvec->base = base;
 	nvec->i2c_clk = i2c_clk;
-- 
2.56.0.windows.4

