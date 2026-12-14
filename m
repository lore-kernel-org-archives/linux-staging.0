Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289985;
	b=kvwHVPxU98WB5AzgrO6+1TClDNRm7m9XFHMQVM2Tzo8L1CzuVl955RNPQd+mSOa0+HY+
	 taav28rpuWtrVMdWLeqfYOiCcaO7JvkJl865YS+h0ISrJWUGcV0cxPHQBPMCsDMf9UFIF
	 /8k5A03yJqsrAPXQM7VLLCpISgecG2sNIPB8P/tqOZ4pM/t8SJppR5YgxhhheCLRcqICq
	 4Wtl+Csn65+xbL3FGXSDGchQ/O23d635+pZ7pJTxvTondtFhJDqW2D3/pK6Pw4eZXNhX6
	 lA3U3pup3aChwvTyb4kE/ZE/ZoHyLgK3/1PMJkcRo9H51J8OseRvMYF03GbCrkaNPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AuG3+WEXILIohm0ExIY50lgDE1FmWHeZ23T99jy+S50=;
	b=pUB9o3rqvk5YISKIZMOrd6PXxvoVae4EsWQaFMPnP2lHvuGY9FH/OVKl2Vi8y5+Dm9nl
	 MoZe+PFQPoK0HW/GHiWjLNy81x3JqSMvX5Patz0IUf8eaCH3lR05DVB51rD81MsKLXjzB
	 kuue1S8P3jJSK76dodviux3ccADTWGAJ5VpYdDx9wJa4aO79xMuY6Rq9ufqMov9tajOc5
	 fG1SFV/K2I6zUfyobTqVDoHxg304SDrC2LH+7nKeRkPxo1T3s0Yf3+6l5YZJZGCwLq7Et
	 YnUqr1P8q/kUswmIpSj/Nhd5DoxD9iEGZHmP//bu6RiGIKGcKLDeHeIcRMmTlqjwDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dO3rPU/A";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D767606A31D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 23:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D767606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dO3rPU/A
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so658495ad.1
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 15:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289984; x=1797894784; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuG3+WEXILIohm0ExIY50lgDE1FmWHeZ23T99jy+S50=;
        b=dO3rPU/AiUJGkYNFIVR3vTur14EK3/u9N0aDl9ABHrRYI7nXf38X0+SHd1DNnqCp2k
         dYPzDxeJQK9PhRhJqjYb6Vwtb/gSj3b36DlRKUPj/2m/SfbZQ2jmRZh8NICZ0pmmcX1t
         2bwJa1CtYIAnCDjrXHZreT9glfkBNj52ZOutDElzpD4iC8/lKCX0Xf397k8Gv1s3DvB+
         a8BpvxTz4ZsXq7aJ1RPahccWctbcxmzdEfDa/kasw9mMuah3NvJ1XxCs1hzG60mydDoT
         7ecHkJ7/RuqLiILd8gyzqW5vj8pBamMzV5l3vrGvbvzHP++ftREovGtaObQhKAQBrqcT
         TTuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289984; x=1797894784;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuG3+WEXILIohm0ExIY50lgDE1FmWHeZ23T99jy+S50=;
        b=hwagx3LKtPjMZobSsFaDsLzfdqiHh0h0HIfv2HSprF9SrFU79uD8fCz1NPNCM6yBsa
         pUjXwKosXsvXbWX2XGfpqAGV9JGVrWjT4+yab5MS34O8cfQCtl6e/gBdxqSdozoLblN3
         lBKVi0V1OuI5/gBAhnZMBV9f129qWulJPXY9ze+9f/CNOUyNRhkqJ8ngbuX3Pj084aQj
         o4No2u8FrUKy638ugY2q1NJwMJTre/aNAGz5tcnkqBR3TrtsnH/zYUlRVRbBoVIrP+xz
         PJUB3P2YLZ4ZvKXg/n5PUsRA5/HpAk41rg6rZ1gPiYsIox4hrIn2le896WvtA0BZ48b1
         ZguQ==
X-Forwarded-Encrypted: i=1; AL+hErF4ZuR8TVmV7wjsUFcQC4GFISjr3apiOUYaW81PvhwPeR6X/PgyvZQ/P6fHxMyD+V0iHnCQzohQTwhpjp1c@lists.linux.dev
X-Gm-Message-State: AB4q+uH5n6k36d4SsMJlULHs+cc9Jv0uFN1HTfSNdyoxQS7u2TVqH+fM
	uw2TmfMmCcl6/9tIldw+w/YaFro41tYwuWYDDdixRZYvkfnuGdQKc3VJ
X-Gm-Gg: AZFdTZeDO75NGqHNUMieZWknVvI2O+UuL66Nhi2X1RZDjqi2RZqt3v2JdogPPGZ4bcb
	7HkJAj9eF2IOSa6eP5O4lHiRX/oZksHSUYkLHAOgWVirkKe6RK3/TLWOeTcjVyLG5t5LN/ov+mO
	+S/UqiYopmEmUCzW6MCX7AEvq/GLRFalZ8XP+Hvu5hpuaW8dCze/YF+E0z6D/xfiVe3L+Xg7/ok
	mWrA1MRx73Zh/miida/Xg2IFlIsFCDzBhXXs/J2uEr3+09KB/1pwCuI2DAvvdbpERO4eYUDyGTl
	QKOJF0ZCqwodagq+cuL1CbdVfeL3cQms7MvdPJOwDnLIvWxxfNNRG344jDU4baGwoeG7yhhfwFy
	QZc95dMEdBC2Uh0u9+VNPnGwVHtGQ47u76qLFLTIMm2iRHEQpoT6+u4BF7kRHaqIDyY2svAPC9N
	pKNhIBNCY4MS7FbLYMmTpBB65d6Y1tUYwKLzb2rhbZwZMN90Xx5Ze/pl4bFPl4ZOUTccyuiRC0q
	5qRvZSKtoFgJ/ETfv9nn3IKtCICruDwGqBIGhYYGMPIzdw3ZVaJUl/RMFV501zbPBQjIsUWhOeM
	c4zrZRwltYJdaVWFF/Rre8UssaXeBvfvAFs+5bXzGnvX1UWiGcAM64w1kTs+UKUnU/NBLkyfDGb
	iL0iCsAqa03A0GT/afpGyEJFo9ESYAstP
X-Received: by 2002:a17:902:d4ce:b0:2e6:5ef:abe9 with SMTP id d9443c01a7336-2f5046b4e40mr2906725ad.37.1797289984408;
        Mon, 14 Dec 2026 15:13:04 -0800 (PST)
Received: from archlinux.taildb3d7b.ts.net ([188.75.207.222])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f508588829sm886685ad.59.2026.12.14.15.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:13:04 -0800 (PST)
From: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
To: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matvey Poloskov <matvey.poloskov.dev@gmail.com>,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] staging: sm750fb: replace busy-wait loop with udelay() in sw_i2c_wait()
Date: Tue, 15 Dec 2026 08:12:53 +0900
Message-ID: <20261214231256.58043-1-matvey.poloskov.dev@gmail.com>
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

sw_i2c_wait() currently implements a delay using a loop with dummy
arithmetic on an unused variable 'tmp', which triggers a
-Wunused-but-set-variable warning and can be optimized away by the
compiler.

Replace the loop and obsolete comments with udelay(5) to ensure a
reliable delay for bit-banged I2C operations and fix the compiler
warning.

Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
---
 drivers/staging/sm750fb/ddk750_swi2c.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_swi2c.c b/drivers/staging/sm750fb/ddk750_swi2c.c
index e63f3b00ec4c..6de475304803 100644
--- a/drivers/staging/sm750fb/ddk750_swi2c.c
+++ b/drivers/staging/sm750fb/ddk750_swi2c.c
@@ -7,6 +7,8 @@
  *  implementation.
  */
 
+#include <linux/delay.h>
+
 #include "ddk750_chip.h"
 #include "ddk750_reg.h"
 #include "ddk750_swi2c.h"
@@ -80,24 +82,7 @@ static unsigned long sw_i2c_data_gpio_data_dir_reg = GPIO_DATA_DIRECTION;
  */
 static void sw_i2c_wait(void)
 {
-	/* find a bug:
-	 * peekIO method works well before suspend/resume
-	 * but after suspend, peekIO(0x3ce,0x61) & 0x10
-	 * always be non-zero,which makes the while loop
-	 * never finish.
-	 * use non-ultimate for loop below is safe
-	 */
-
-    /* Change wait algorithm to use PCI bus clock,
-     * it's more reliable than counter loop ..
-     * write 0x61 to 0x3ce and read from 0x3cf
-     */
-	int i, tmp;
-
-	for (i = 0; i < 600; i++) {
-		tmp = i;
-		tmp += i;
-	}
+	udelay(5);
 }
 
 /*
-- 
2.56.1

