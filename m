Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055788;
	b=A4h3s7yieLLwBvZrUU0TErW5w2bL+5U5hscNwInqMog7QBLdLPDRtXTss53hT7389W/C
	 jdP/zvPmP6irUko4GGCDfFNgzctGF0qLi1+IEx3vEkZOrWM70NWrW2IvW2916ku1EjI5i
	 QyDj0OYUWrLhTqgbd2/eY2h7DuR5XMZ9/B7KaiWls68hjJa/Gse6PMepO3pCK9NbcU3Iw
	 FajRdtajMfFD/L1f3yi3YYCNapLfETQ+6PcVVDOREXGRedDX5y/Av4iTwbjD7Ny5O/PTR
	 GJFA+xaa3qEZDFoh16ZLd7Mih5ImB6fyMJA9cEB0pHGbSenjbcYbTOPzf+V2Eel33dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
	b=JazY6lzp7FzOtwBsds1UlwsuM1QzbW8ZezFyHDreIFVjPGc1OSiynEyt7lUBEZEUUAzN
	 WBeQ4LP3htVEWwWRXklEKAEsBuspevxB9gM4AHZh+AHhssUosEf54KkmU1PQF31ZkLIei
	 FvlMjm5i2JT+8Pi0FsGqrmRCkGHCg258lTL3ss0nqrRJMOj1ZjzsMh+RmFNl+D6WmMrvY
	 Sro63kTaGXqKUqPWuvAEXhZbALwBm3YIekaut5dgkYcH1TK7W+QCw7NJk4pnNv0KE9H0d
	 AOr6MKei4GllT1n/2t5MgqirzhDe3aYukwNLvtrAxKXiipXXf6rJxeMBkJAFcJux6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knuTto6u;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98428606A31A
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 19:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98428606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=knuTto6u
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1079239b3a.0
        for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 11:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798055787; x=1798660587; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
        b=knuTto6uznrBiiIAq3uKsasYLF+xmyF333IEnRwn9ZmMfEjpEfT5QF1uyEfawKSDez
         IHOmNk4HC+RCkusx84c/1S4G3ynmJ5SbTgM3m+G5EGWDD9BsZj0iR5V33j8sz0Xy2MTW
         9Vq1cPQNwAQtKKFO/DaSJCgoOnbXW8ngqNS5g7ikxlPbK23+dMQsbaLlK0uN63OiCaje
         101BBJ3eIe/mSdX0VPI8YRHCU9HvRqVpvm7gRZ53VbEquuJJEG3TAMBJCXh4WOzhE+hM
         PCYBe0u3kgPadXRyfGDug5TMbE+fZ6KtKs96p9neV6Td6TaDtAnbxaLFeCrtivN4X23p
         qBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055787; x=1798660587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
        b=pVt/fGhuyan7kMCYixbw9MfPdrmG0Q2P7s405CiJ6Y9KsN3OksHzyw+mRc4UtfDD/J
         zHskem9lJkJB6iqqFZXNS0+VSw363P+eEA1XIUgYPO+h8m+R+YPOHt9Fc0AcO7Vyr+5k
         9/9ua7WPsgyaKg7VPdBlu9BOHFlmYjEIjUcOHSRKgi6vScZeGq3ao6N4v35jo7Hmjn+N
         8XaB5D9t49RN2jRyokorNEAaq4YCm/P5pFOR5zxN+8yI94CmoEyCYs6kmCVxduqQZhYX
         xBKpiJ3TbLCPHm8OILyTazI5qZ5RtTnDl8FK8G30Woru+JB0hDZSHF7Y0kf/4bA2djQ1
         b/ng==
X-Forwarded-Encrypted: i=1; AL+hErFD/cJ8bxVbjVNoQazChSCe7XYcHRT77ctA3OYzPVle7F0S2bpxIF4NOLyw9wG2RN70Mk4xrtVkBsm8278h@lists.linux.dev
X-Gm-Message-State: AB4q+uERJPprvTfCrr5UoDPjfWpkUEbcX1FbN0k5q3gCWlyI65fN2bfu
	mDDmbnobw7JUECQbaQOnpvN8nsIl+S8c/BpDiatV8ZoWkYuLE2kqQBLh
X-Gm-Gg: AZFdTZdFWJYwDjMoftXKR7w2U/RvMW/W0u6hRsfdu9tT/fzha+58oweD30Sjmhc06OT
	QJgD+yQIeknsurWMEzQx4nNUX8kTmz5d1i3aXkEJrOXUTje6a5hcfIvmZ6NAJwi4xxWTE76ZMi3
	qLz3osQca6ndodJoTtJkNM6hIE/Wgbt0yCvmnpmqHYROumB84RIV9ytad/jUMFV4f6vPB/CXOdV
	/7lAe335xLegSKq7J7dG7OkLRH2o28zV7lTLdrRI/1woHYipjG8nN1OK5mg2+OoVLDzmuIZ2+Pg
	PW/ZtuMhVYNCxAyNZyPlCfgOiXAaqzW3oLsETDLLtFDtgP0gHIWt7xcdvPdGy48csqBaK8Qybpn
	Yss7GKcAhp9yXNCaV6D1qn7L00LStyeIIBUTRhDlrEIUiTALL8NGrMkW6ba9qSA16qDJyowlFcW
	+mrlt4Rc9gFIf9PVeZwXxXTpE8+6WzuksGTPtrOAdXCiKdLAWXWXoVJ7DCPkTcg4lmStpyTqqyp
	39/IxBJVp3nYfCYuDhfMnO8TRocfBjltzJydi2VN0aKS4itRAUq4Q4+Lj8XRvRtN3khz22Kjdze
	1w5UI0/LSc80NLWglIXMkTx9GVNtODl5l+8Qwb7qFiEAhylxYwfWYWv0F8q93/wXnhIf7wUOhES
	zNquBOxbrteQEm1+xg/uwrzVaVPUh4iAFBKAoWvkwypYLFJT1918E2V0XP5QKgVSuwFAO8Ie+g1
	xjNJV9Hzc7uhyO
X-Received: by 2002:a05:6a00:2293:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8f274b9f4bbmr5767703b3a.2.1798055786621;
        Wed, 23 Dec 2026 11:56:26 -0800 (PST)
Received: from prim-reaper.domain.name ([2401:4900:1c0f:b786:5591:c151:ab6c:d656])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm11385233b3a.6.2026.12.23.11.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:56:26 -0800 (PST)
From: Tegan Jain <teganjain527@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Tegan Jain <teganjain527@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
Date: Thu, 24 Dec 2026 01:25:33 +0530
Message-ID: <20261223195533.698589-1-teganjain527@gmail.com>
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

Fix two missing backslashes and one missing newline in dev_err() messages

Signed-off-by: Tegan Jain <teganjain527@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..ebf9eb3b5c6c 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -143,7 +143,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1E, 0x00);
 		write_reg(par, 0x1F, 0x01);
 	} else {
-		dev_err(par->info->device, "display size is not supported!!");
+		dev_err(par->info->device, "display size is not supported!!\n");
 		return -1;
 	}
 
@@ -204,7 +204,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	ret = par->fbtftops.write(par, par->buf, 2);
 	if (ret < 0) {
 		va_end(args);
-		dev_err(par->info->device, "write() failed and returned %dn",
+		dev_err(par->info->device, "write() failed and returned %d\n",
 			ret);
 		return;
 	}
@@ -223,7 +223,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 		if (ret < 0) {
 			va_end(args);
 			dev_err(par->info->device,
-				"write() failed and returned %dn", ret);
+				"write() failed and returned %d\n", ret);
 			return;
 		}
 	}

base-commit: 56a798102047d888d67c291556c659daff140593
-- 
2.56.1

