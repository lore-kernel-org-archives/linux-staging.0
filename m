Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316423;
	b=EsW/US/StZaJjzsgWOR/BuFiHiSZIHF5NOJOmFTx9DUa3I7OSiq3fGDWxOLX0AxCyZEj
	 CFx3D38wptTvRfu5B/m+GpdWrT0O34xQ+Hy2tV4DFdJHsfdQ58+ZASuIDXckHsgQcMiN/
	 dtAZcsGO+WLwedyW+Lv4Kvvu6/0QXVdkNx0SI079Orbh4vR7MIMQpABzI2Pa4zzvfSjXP
	 XhgVfcx6bvn/b0F+v69bQab6/Wf7yDSa0wm2xpuwezq0losswE1BjvpSXUMfrmJjnxr0S
	 BHBHBHVq7FYSZ9iD653/UQN+zp+6D0bhe+lY5arIQYlRRVUs5T53qPQfMrVV97ehrHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H9DwUTcZp4J1FQeMmimceNaBbrDxBb1qu+VibkGWuJ8=;
	b=J5NHVgN1d0oCPFBlCQqEyd7q4Kqgq0syhllWhG+WEk+jVEICt+BekMTDIVlDAnuTr4KX
	 nrE5F+tQFUyIBlOUCwb0fNVuY6I8+3O7ZQambZ7jTBQMqXQ6bYCp6TOLNNnAbOygWdoC6
	 tJVa4a0ZKd5GH/QtFG8AE/F6ORLw5TF6bj1jhJbO+JIlMmfXRVYGFDPPTDt3na75qfcyJ
	 YwRpJyiCjIpQuup1W5ZxF3sbhY8wdUNxdYLGQ5+ArRvPTfQ8P7YN5dtikTs3rwlrtyFD4
	 0JJktyDQODjHGt5LP1q2k+LvSpSVmpmUG04o9BKeSRTw3EY6f/AYlj0xiPtnzheUkjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBIpfNUS;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E80F606A31D
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 06:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E80F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iBIpfNUS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso2011055e9.2
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 22:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316420; x=1797921220; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H9DwUTcZp4J1FQeMmimceNaBbrDxBb1qu+VibkGWuJ8=;
        b=iBIpfNUSCDjqAry6AA2aPHPhagvG6lxzrSh554pL9qMXEy5D1cVdauVQx5l9t0BKmv
         eyVwjHdMWHTVVY/TYzs9+JsjUVstVSwQipeTlqUIPduekZmb0kD3Q5x8+ZQzMS/LSWI6
         wsC4ZEeGkl8k9sTCdBovQDMaBagArx1sBJ/6rYNcQoCOE8SSYaPFz1jk+d/LrJtDxffs
         D17Dr42wDZb0nGBZsc8DhTYdVKLoYMwr99GDd/jz2pWgfyfdUwyq1GcsBwD/9UTN+6zB
         iV1tmNZIfYSm7C0Vnqtc1lPr/5qQlBvhmcQpGfqedTvb7C9QgcUDqWa3SWBx+cGoO7ec
         QHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316420; x=1797921220;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9DwUTcZp4J1FQeMmimceNaBbrDxBb1qu+VibkGWuJ8=;
        b=2Vnq3+oMnkvD7UypFwqLs1THURkq9USZP/L4S1WvSV+0gfeKv6vV2jekQGEKcETEJh
         d8Rw58GYoaJ6HzqDLg2Xn3yNrovEbh0wx5Xob1yQWUYOT07OizWyV02B+wEGQi5x7duo
         DTgLviX9DMoxV//WI3bjRphTzmzFh8zZWpwe9HJDDtAenzynQJscqfg+fx0Kvth6c05Y
         HfVPwfnARWJduYY9Ynqesmi6nJAOvtMG8c+Q0ikmb8eb7Dt57D5RYgwVpfTzpNBc7y1e
         VaHyKOakCAOCC6jdPPPdTeW82Ylh89hAm6xjTqf5h6hDBkt4N7TkVW2buIchoJ+n4i4G
         ZukA==
X-Forwarded-Encrypted: i=1; AL+hErGkSJsuapS+wBJTZtXziM89+DCsZqDxf6aMjSg3w3YjD/978qIgX7z5q6fsk40YxTC6udDZpN720cbRYgH/@lists.linux.dev
X-Gm-Message-State: APuU4Z+fZ6BO8+MksS2QhptFMo5v0/77GZAws5EiIhwcdPjjXtBmFKFy
	mTp0mJ1CNfI8pV9Y96E1Uy9vTwXxn3bcWIHZOnW12hM6FSpbeujQSFzxMZbmHBkxSiY=
X-Gm-Gg: AZFdTZere4cWsLpu8UAcuYci3UjhXjmIz8D7RSerpOhQhGMNSXilQEM1e/GSzZEZSfD
	t01Jmb7a1DSvjQffwWo+LDxABzW+PA3xU7mAUo/QdKAF190GfA4kAQzri+jlC/KBsCpLyAno67r
	zCEP/wm7AryzONF2RFZ8vFbI1o2qzvKcJL8pPjBM65F/MY9EDWfgyunl18mm1fGE3xaWDf5Zza7
	wCnwh3eklEUHAaV3/6iyptXIToJzBMedKWrO0o+/sx2Jtzu6AueqOFr2qHlJFhHT6k6ntexVs/8
	fO2atbd7jiAK1NEKEQXpWbAaj8bFOJJHqZHp0RiFPcbMbUeHsALmYrbOpcAR5C3KnTFwAAwvqwZ
	2YkmSSsPv6yhapLdyy3jtzal8gc/7uO8RaXbYxbFL4MAA4snNc2uX+t45dCOc1uYh1bD11ybSvd
	9QWM3DveU1kNdk78Bexue20v1M4om9DCX94rnEZt1qM9ZiWTjTxCcCpnRJBnxdw335ulWpiwNYd
	WW6wmej3ETVexCI2d0aBJRDHW3iY9p+b7z/Us0xNInmOa/j7Rle8cbytnQw/RFEb6LUIjR1DOnP
	GbuonI6j4ME7mBz5MMBqMJX9WWhhmw==
X-Received: by 2002:a05:600c:8519:b0:4bc:1e57:f884 with SMTP id 5b1f17b1804b1-4bd8c195e30mr15135055e9.8.1797316420242;
        Mon, 14 Dec 2026 22:33:40 -0800 (PST)
Received: from mar ([39.63.123.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm59529405e9.0.2026.12.14.22.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:33:40 -0800 (PST)
From: Muhammad Saqib <saqibscientist@gmail.com>
To: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Muhammad Saqib <saqibscientist@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused variable tmp in sw_i2c_wait
Date: Tue, 15 Dec 2026 11:33:32 +0500
Message-ID: <20261215063332.118721-1-saqibscientist@gmail.com>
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

Variable tmp was assigned inside sw_i2c_wait() but never read, causing an
unused-but-set-variable compiler warning under W=1. Remove tmp and its
assignments while keeping the delay loop.

Signed-off-by: Muhammad Saqib <saqibscientist@gmail.com>
---
 drivers/staging/sm750fb/ddk750_swi2c.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_swi2c.c b/drivers/staging/sm750fb/ddk750_swi2c.c
index e63f3b00ec4c..55623ad35be2 100644
--- a/drivers/staging/sm750fb/ddk750_swi2c.c
+++ b/drivers/staging/sm750fb/ddk750_swi2c.c
@@ -92,12 +92,10 @@ static void sw_i2c_wait(void)
      * it's more reliable than counter loop ..
      * write 0x61 to 0x3ce and read from 0x3cf
      */
-	int i, tmp;
+	int i;
 
-	for (i = 0; i < 600; i++) {
-		tmp = i;
-		tmp += i;
-	}
+	for (i = 0; i < 600; i++)
+		;
 }
 
 /*
-- 
2.56.1

