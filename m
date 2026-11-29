Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957934;
	b=3o9hnmcBwXSyAWbUsDsG9GyQ5tYWrFuyI6S6bSgI78AQDWvR+M0KF3GuZ2KGbx3hprRU
	 Tyc3C0gxUt+g+NjC4EG+VamKDv752A4sXy4E07qWDHAWeqZd2E/tfLt/UoU+Lg1oNb7UM
	 hj+2/S1OXvvJ4BUhsSNJ1MiBXi5nAOptFoR98qQrnUmo7KgxLOE/A68BLAR/v9p7Q+lDw
	 ATIJISMG5Rj+YJguHnsOp0b43Ycxru0UbIxV3fmZ+ffBTBUaX3s81VbJ2szB4jak2k3ZG
	 onHd2R6jMn2Y183qkCl28CXiMzB0PC0xYdiwPiNxPu4GyK/TDFrpXXWPsna+/lbG8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
	b=RaAtBRoWdEu/kZZoeBqnX2/+GapilrvDqLTLDKRuPa9Vfu8IyavVUqQ0VyXqkPbcac4O
	 D2hB/YrKdtSL8AIqw3lHeR3dEs0w9o9sg/4BYrIwx4VXC39S99LqfkOagVHM6mNxtSEdE
	 Qgy/eJKtZUnWlgxxeoYa4RxHrBCbFP4vFpT4ra7nrtGMbtSiJL58L63JPk0T2k0jmdO5I
	 O0x2QMRnMX1IzLp+bbGysS/IUUSA0uV9285maQ90glZ1BldFslxNwL3CnYDf8QScpPfir
	 LPqWNzo2dlq0knb51/dRjItR/Mbki0VFUFceJLP2NsshBQFtkpMx4TyWE4OjUaFFT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxf77Kw4;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC71606A325
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 13:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC71606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxf77Kw4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38644aedba1so15797269eec.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 05:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957933; x=1796562733; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
        b=qxf77Kw42bLG8FOFbRuuE4wOn3YiBs1F0S3GYXaEslseldDtVDtLyMRU7x0CtIvW6V
         12WjH4ldEPHzV44PbQO4HPtdeLlr9AphzlMjaxYGJ+oQjyEtEgoYOH6RPvs2QeZmNdwP
         cZ2rhVK/byh9DXODIT0PSogCP51ePmPI4O5orfEFOWsXiahIOpKBi9I5UsXd+kp99cTU
         eO2IPhdNJTh5PZ7HXpSf99vip/U/u6fx7wL0Rclncyva81BRJbYNt8hlh0ljG8t1SfSg
         JAOWbcL14SuMhr82i1N3eaTf+esplf9Qha2H6JGDbDQflGdeIeT5wuILUKAL4dF6EkwS
         VayQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957933; x=1796562733;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
        b=wiDj3WgW+6u0+HXeKk38lxSZoMiB+ehv8mXx0ihnU7NcBd9ET5zcMqkJkVrxnpk5CE
         FIWcJTPNGXlKDR5dKXn8l6YDy0fp07hbWQ2XVUISfT/bzfr8xyRgKtgpBEPiwvJVTQ11
         gL8uTHNEgkEsKORSNwOQohuWr/BMjjZN1fOqCcUoQYilA+Gox0gWzpw5lHcDPVx4zUPT
         gU1FWrLZQIPQduR2ItofU9RFcxZJpaF0ENWsUlcO8yAZcw62ltHYY/6+YED4XvPY8Qhm
         nd5rhrV1QDyc3hruvppRlMFMvV7E6gR/90+5pH6t0QPkjpp+4FV4jGNFib2OnSL6oODR
         TgSQ==
X-Forwarded-Encrypted: i=1; AL+hErEIshpOE/qZBtiTo1IRiqA+m17N5kS5eUpdSuQgcACtMOZLQeteATAlY3A+GZqJk1f8rX0wcZvbOeGOxCJP@lists.linux.dev
X-Gm-Message-State: APuU4Z+zrlkp9LwroXXNsy2Gu67fIu3gaJ1irMcmixbpbemAB1tbnVbp
	a3YfAatC3Jp2xDA1FJFz3vZtPDXbYsXZNPt4FVf7jGnlNshneq2VXdgw
X-Gm-Gg: AZFdTZdBqFBSbkUzVEKifcH1Y10YbwrppdVLQR8Kn3t5TwNsKsGaWdnbxfeakuD4Jty
	Nxu1Y2A/0fM8kARv/dXiRUZ0p5GOdIlPsh8DS2lUY97ZJ4FsB+UkOuXleH1hmuLrbTvNVm8Boyx
	jFVF75o6FkQ4dfDS1x5U9WcVjULQDJG5Oitr1KKlfmTca5qzsUiEumL5S+H/hhbf07MxoPMvODf
	t/+gpe8dZ3GKFWkHTJh1y0CXaxKU70yYHpLFkXN+oMV9+yESU4fhlGloTf4sA1zAmx0c+y15hSP
	iI/MWjIQw0qtPQGEpKRVzqIL5MIOAyJoCCh5kw+LhXDQUeFJBXJOLeYld4yZtQIi1PEaSSkdkcx
	uWCh8Nc7htmwJzG6SltKFSTs78EGoXtmN+jWCzqQ3Q9UCSXcOoXljx7W7Pr1iloE806Qi6/yd7s
	JpcEof1C0H99qGta2pwx+DDL/xzMXQrGN0UZCAv5Zr+hk161VxVjsGvuWW/0P2CWLkOctDtuEwk
	TbYMTq5OeEe2ArW+mzkHNGzhHjq+3qDfsQkkBa4zMOBaL7goEKm7gcYFxOuhqbHacVNb9FkBRcV
	P7M+gPNu9SJ8hbu9x+w8yuFs+d5D4ZqzJYnbedWGpre62Of5wE5m4w==
X-Received: by 2002:a05:693c:83cf:10b0:386:b526:24d1 with SMTP id 5a478bee46e88-386b52638e1mr21516915eec.9.1795957932888;
        Sun, 29 Nov 2026 05:12:12 -0800 (PST)
Received: from localhost.localdomain ([106.213.83.188])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm155799412eec.3.2026.11.29.05.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:12:12 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: gregkh@linuxfoundation.org,
	andy@kernel.org
Cc: error27@gmail.com,
	dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com,
	himanshu.bakshi478@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5] staging: fbtft: remove unused fbtft_init_dbg()
Date: Sun, 29 Nov 2026 18:41:49 +0530
Message-ID: <20261129131149.37642-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

The fbtft_init_dbg() macro is not being used, so delete it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Dan Carpenter <error27@gmail.com>
Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Changes in v5:
- Rebase on staging-next as requested by Greg KH. 
- Add Reviewed-by tag from Hungyu Lin.

Changes in v4:
- Add Reviewed-by from Andy Shevchenko.

Changes in v3:
- Fix tag formatting as requested by Andy Shevchenko.
- Add revision history and testing details following review feedback.

Testing:
- Built the fbtft driver successfully.
- Verified that fbtft_init_dbg() has no call sites in the kernel tree.
---
 drivers/staging/fbtft/fbtft.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..16459e4e0ba0 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -420,13 +420,6 @@ module_spi_driver(fbtft_driver_spi_driver);
 #define DEBUG_REQUEST_GPIOS_MATCH   BIT(30)
 #define DEBUG_VERIFY_GPIOS          BIT(31)
 
-#define fbtft_init_dbg(dev, format, arg...)                  \
-do {                                                         \
-	if (unlikely((dev)->platform_data &&                 \
-	    (((struct fbtft_platform_data *)(dev)->platform_data)->display.debug & DEBUG_DRIVER_INIT_FUNCTIONS))) \
-		dev_info(dev, format, ##arg);                \
-} while (0)
-
 #define fbtft_par_dbg(level, par, format, arg...)            \
 do {                                                         \
 	if (unlikely((par)->debug & (level)))                    \
-- 
2.56.0

