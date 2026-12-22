Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933996;
	b=Kr7PF9ciRBWXHX+kjBK5AAHpNX9oPHawSWAJlZYRfJ7QJBnaWd9EtxdBoKaa8y3gHoZw
	 6mkOiUtqFFJydB7JMKq3ZkqMbBQgMhNjA6ON5+Auc+rs5zKrZxsmJrEFDwWDlL1TKAbnL
	 eF03IA78ziI5iXOO8pR6/UU3yYb4cfHeY2WFZawIgmD03OOuJbLJ6hC9mtRsZizQo4nb6
	 qChgoSc513NAeng8ljfemyI5ZVtCy2nP0FVkuXBY9BbysfsAE8ejjpcNdEoVvKHPGgE/V
	 Dini+1gFpVVW4k8MIdrPOHOq/2acbj7LeRX6GRTIDZk33H7967JdyxcHFvU5dGuJCmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EtMwRZfgTEwOCUxEMartDFZ0O0AEkiulIhIntpKtjVA=;
	b=gXRsejA/imqnVNj38wNxz7R24YHLoiARAEMIKY1+I567YlWTCydXQzdehVDKHuuWv0IT
	 kYRHTWVsTgcErksDby2Bl2oH6K7I82AW2+eaNaXf/IIPwgargAfheBZlxOabBw8mf7VPf
	 CHJdKV2QvZkLwD/+A0TRq4nS/uG8gVDbhig3i273OTfNRaPs0oDE1Q6dt5tHdfrI+xpn0
	 vbMpDGmA294QJ2wsR/WE85UywuzvoIz4DRb6ytHpAcotDYfwnvIuXjIO5xXnCVVR68Xue
	 ekv5Qw0u0lmXXmYEGxLTb4OvpSmxKbYV1s8Tey8qjI9giSF/pB0NV6M4+fBEm1HeauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuH8CCuu;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECAE606A333
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 10:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ECAE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuH8CCuu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso443323f8f.2
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 02:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933994; x=1798538794; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EtMwRZfgTEwOCUxEMartDFZ0O0AEkiulIhIntpKtjVA=;
        b=kuH8CCuuC4pyrfUhwbUMyQByYLuiCPoY4BQ/zPe55FSaK3HLR/KmcFALMQMT6dJgpg
         16SGAxwFvvCaajpR8fe4XBgzGu0hB3Ei5Gdil3yRObKjI/4lJWtATLZfg9A36ftu/Nth
         77Mi4HjyTdpi+JIzY7NiwZ2SlkAu5YbD45pkaoB7gg6bB3S8jNCLCRifILWthEn1ENBs
         0edCllTH1uVEWB7bVt/6Y791Qcde/+iO/yKmNsTDiEAWB+jfpcptkbrCX445G5qtNR1D
         Mx+Lr/WXtuxQjjPnq3v9NLkW/ft3tIXsPhCcGOepBf86G8pr+kKza3IF5ZYxE+QEjXkN
         Gh0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933994; x=1798538794;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtMwRZfgTEwOCUxEMartDFZ0O0AEkiulIhIntpKtjVA=;
        b=rm2BgWy/usjPcWXMiH2ZqBjNKyZFDofTiPbM/yFVfIxbVWL22PJ7/KzaQe2K6Stv5k
         7BvpMoTQAQ3Qd8eWA3cw89jcFFMgYhI8wZAIf6natXnTdCA05fjz8t1xm2lGa1MRg88i
         oCkRO/Ei4JLKYAgV7ZwgaEx4lP08j3XvlAhDiOCE7smxdNSVqIKlF61aVl1RGiBARvMJ
         Xw5NyhsrjQ7Q2ghPbLU2giW5taEGkLg0wmz5UbkPkwu4+3rGW2tkVlLRHKeMqbE1cUnZ
         XPzvsaT/m8jB89fv4c+TFvJ/wzNfTpFBW0fuZjHJnwbzD/gwfL/kTgXsBTGqbivzOC4c
         gibA==
X-Forwarded-Encrypted: i=1; AL+hErGGD7p4voMdA6sPgk1Pfk7cqdEK+JGtDg/JXF+mDALqmic/brU+sjMRhmPtHI4MLVXW2upbmvrVn68Mjpv0@lists.linux.dev
X-Gm-Message-State: AB4q+uFmq7siI9BQpgEqek9TYl7bb84rFi3lTv2NTzUqUnneD943+76u
	j7muk/Tqa/cyfVS20B+onijKJSQIyWyHPGBqdMbfF3TlB01aCDnIAKNt
X-Gm-Gg: AZFdTZdDX3zx8ShCW4+gBLdtzQAlCrG2KF40ajW1SP3ccSN/Q6iqXFp0iS+2dQcROrj
	paPPmsy0DHqXy+EKBHOO5B9kEm9wyB6rP7tCGjlgt2M7IgOKk1Z5eOl5Qz0yzRIGzK1R80dqDTE
	QAHFbA3gsWrxSXhjCh/PqdQjZ62pjYcnmyt2D9I7Sx+eddkGBKawYRn+E02X8RYjW3GKbI9tb1Q
	nm6Cd6Xl2SWYd0r6Kh04Thwv/38FSwmtXGNQoPoFxLGKx0/nQ8ZRYtXGXhDtDeLQLRqaNgFsIO/
	nl8RAvB5nS0VpzyetI8nVCx/aYYPvVccEo/O/7F/4t5Zi+a9FDENX/rb+wbERXqMILaonJUXmIu
	oDCVSmp0wOj6u1lqwYIB4Gcjsq+hInrqZFXwzs6uNOA/9vEtv8+gR18CxxK/acEdKFN2NTd8MhO
	+gnxjlahE5eDhUy/uYktVaJA5QoCD7YU29iVjI5XeTZOMzqZF4NvHWMSQn2e6f09gRPS/nhx/c2
	v8uZoFTc0IczGAheRhyr90MPK1lqGFrBnL5lgNv90Vz/FETzjaU5PWIkO+YMiNrXLoSY9UBysBD
	ugMlgItPRU4kWZhojHbIfehaNKM0zXzUuhRMJZS3mWa86/1UZ5o/S4cbeAzfmVmL5eAb19D83w=
	=
X-Received: by 2002:a05:6000:40ce:b0:4ef:efa0:d023 with SMTP id ffacd0b85a97d-4f00dc051bemr2756519f8f.41.1797933994206;
        Tue, 22 Dec 2026 02:06:34 -0800 (PST)
Received: from mimi-cachy-NB.fritz.box ([147.78.241.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm22142964f8f.39.2026.12.22.02.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:06:33 -0800 (PST)
From: Mia Kehl <miasophie.kehl@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Mia Kehl <miasophie.kehl@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused VGA PLL clock types
Date: Tue, 22 Dec 2026 11:06:19 +0100
Message-ID: <20261222100619.19269-1-miasophie.kehl@gmail.com>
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

VGA0_PLL and VGA1_PLL are not used anywhere in the driver. They are the
last two entries of enum clock_type, so removing them does not change
the values of the remaining entries.

The unused entries were found, removed and compile-tested with the help
of Claude Code. Not tested on hardware.

Signed-off-by: Mia Kehl <miasophie.kehl@gmail.com>
---
 drivers/staging/sm750fb/ddk750_chip.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/staging/sm750fb/ddk750_chip.h b/drivers/staging/sm750fb/ddk750_chip.h
index 685fde67c2b5..c47f7b289382 100644
--- a/drivers/staging/sm750fb/ddk750_chip.h
+++ b/drivers/staging/sm750fb/ddk750_chip.h
@@ -35,8 +35,6 @@ enum clock_type {
 	MXCLK_PLL,
 	PRIMARY_PLL,
 	SECONDARY_PLL,
-	VGA0_PLL,
-	VGA1_PLL,
 };
 
 struct pll_value {
-- 
2.56.1

