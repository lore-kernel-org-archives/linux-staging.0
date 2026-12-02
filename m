Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221977;
	b=5BtFtC5yV1rkDEc+BaJ9MghVUFgUxf+bWynM0kVeskIKrFDgRHDIZVnjJ+4wpRn7a+N/
	 9xkZYyGM1mOG5zbfJYUz0ZPh0NPTTjEKtS35BM3Deod51/++v9qSb+OZwgl5Lpa0LG/Rr
	 v2AXGjUokJLP5Ky2PdMniJ/uNg5eTRE4QhFguf0aqIpoaiK60oYohwLHpnMOGMf3zG8Z1
	 DuLADV4RV1RVTCBEIhCp8HbGBNqZI2my4twlH6+Te1+Iam8RKcwAhsMKXBJCpYzHHgHTc
	 JcTnCAzU6RS8+sQzB0xg+0Ikf5VNEh1I5YQix4GfM+q/EfTA6KRP2zTtK5Po09m7UeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hKH31hrOzEXobO7+xSGOEI9pK4u0ueT72rFtkBkBqG0=;
	b=yQPBiAkU2YETwUq4uMAnQxcVqQzVQnaF9LmIoL8B8NCMsfFKzAsDFnM2wnC85RR8ZDHF
	 3FgSYufLWFmWRuvWN4rbxFy0vVHFAWX58QC8aOhXSYBOaVFewpdy2ifRoS2Z0f53OsS7B
	 ahaBKF+Uta+YV2PCcjKi2TnKgnn4MNiL2PwSBQKEhNW+CAT3+GU+ArNzTegx4trl7nzfj
	 qOH6QUfxAF/3vgz0Ey76efCLLo+hV8FPGWQFjEAvGjHcX1EF0hbii5T8M9tSybh5ZW/dd
	 9tMKiPsrFDj21xCsStUlmvCsiuvmqHzfZmEZW6bWA+TTlGTdyO+W0x06bHO3uZi97xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQWV3SLD;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DC5606A31A
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 14:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4DC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JQWV3SLD
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so5896571b3a.3
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 06:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221976; x=1796826776; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hKH31hrOzEXobO7+xSGOEI9pK4u0ueT72rFtkBkBqG0=;
        b=JQWV3SLDemzwZlIdJP3nyWSiBc9VtmfA05XFMliVmWRLRhf2dILLZ/rR5jb2S2JLyE
         X2Mr0+gyVD9h78TsNO6BOPTX5lp9Xdqj+fiugIp4c8lYYjuTqUo+IPTSsXpWA0pLc6BN
         RaQUK4Y6Uo0uWOJU7Go2Hq6ahvoplwuwP1hMIjy1cuL1iLFT7IZzhGCKfprafw6iLSRk
         J3ulfXaIQ62l0Joo/7Gb3oqokq+x8mizKJT88vzCUImusnvfX3Ke/dWEQd/fYPukTG9q
         OReGzhikY7abYqVKZK9H1Bxo4kdoXVPe279WFQPwfFKlk8XNtucJit7dGJGN+pkRHUYH
         U58g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221976; x=1796826776;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKH31hrOzEXobO7+xSGOEI9pK4u0ueT72rFtkBkBqG0=;
        b=F4ImT7Ktyh27e86GLcKh+wRlfXBeTN4aj0sxU/pfo3kopOsYbtU+XmiqdMYvB3YaPS
         OLX5y9lKTwsrB7KYtwYVAkYlCx0axXVIhdsGdQGmbFYy6kmipM9LBm5kqt+5ul7rTIHJ
         shWrDATxFAnCMfQICl7RgReyQw8APWek5J/kkAlUjZYwVVC8hWVObPiCegqfTql7DwXE
         eZRI44T9wY0ygOGe189UrLX6KhhPGWtkg/5FOpNdE38n/e6wybnengqWmfyOTA02qLXE
         1KgNAIY2/N08PNdv/gX8jqkyGRwfqwkevSWFOfSaqaZOUJ6nuMRcS1DBTqYtNt/TO5TP
         6puA==
X-Gm-Message-State: APuU4Z+2HUBegemq3qq/rFbspPv6Z9AkyuDhaQRSb2QEsXKxXvUsm6Ow
	jiqDpJKrze2vSr81fsU2g/ZtH3FR5rFUXF5oOK0qHxbs7aWgxFDEh8rU+osfCX0s
X-Gm-Gg: AZFdTZecIqYjEiJZSDADl6Wu16TF9Tpqzc1F1O9eyqyN85GZN/0ii6KeuL9soAq9m7/
	lMmBvzJTrKNbKXLtJmkQ2DCoM4wv9oNqGY20K0UpXvLP2fam2TnqKSCvgFd+kXkr3Dk+ZPtH8O6
	LYXm/ugCF6OiykCpSAbR0Un6a8BqCbVoQPiOc+lDRYQoElRK8JuXP9JtR8DGH3WDY5nYUHfjwsa
	6Vw6f3bj+ubn06EhT74uepMiywdSfdp7yGyNXgKs+fqxz8lv9Id9KGvuu7nl9t3fxUxRbofJLw8
	r9/UMNwcs/wat/eIG+3w7zvwIUQSyEZMoJBdQYthPUF5BoTqZoNFrPNpueO0rE2dXvM2M76dTBU
	Gh8aOIfvfNhNES+dJTS4PCSkWmjwYs0y7a5McKDmzcSU5XRKoPuFdC2vMTqcRyP3lC8eW9N8ZW1
	NPfmPQTsecCUDJeALssx8btuq6xjpIAv93XueiWqetQzZDk3+YXZfsHcZIfYp/ecTM2NjTBpOm/
	jxnugMjQbr6YtDP1B6PE8IJmUh/YsT9zeCifdozA0QREtwHuF70tsbjHIQLnDaV+eY7W5vNOCe3
	tTim9cdRzLK1wEz6yf/DKmqmyg//QZY0lpgTVs7SQMUtk3T9iX2udigpYiv3/N6eifKWL58plrm
	LVhhmttEuWIbCUxCMyyat9hcinUA=
X-Received: by 2002:a05:6a00:1f14:b0:878:34d7:69b2 with SMTP id d2e1a72fcca58-8c87d51d37fmr35349372b3a.57.1796221975941;
        Wed, 02 Dec 2026 06:32:55 -0800 (PST)
Received: from localhost.localdomain (36-237-253-206.dynamic-ip.hinet.net. [36.237.253.206])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b889sm22410038b3a.42.2026.12.02.06.32.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:32:55 -0800 (PST)
From: Yi-Feng Lin <yi925151306@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	Yi-Feng Lin <yi925151306@gmail.com>
Subject: [PATCH] staging: octeon: fix typo in comment
Date: Wed,  2 Dec 2026 22:32:23 +0800
Message-Id: <20261202143223.6531-1-yi925151306@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Fix a spelling mistake in a comment: dont -> don't.

Signed-off-by: Yi-Feng Lin <yi925151306@gmail.com>
---
 drivers/staging/octeon/ethernet-tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/octeon/ethernet-tx.c b/drivers/staging/octeon/ethernet-tx.c
index 44534b94aec..9f7bac69576 100644
--- a/drivers/staging/octeon/ethernet-tx.c
+++ b/drivers/staging/octeon/ethernet-tx.c
@@ -290,7 +290,7 @@ netdev_tx_t cvm_oct_xmit(struct sk_buff *skb, struct net_device *dev)
 	 * be caused by a bug in the following code. If some field is
 	 * in use by the network stack and gets carried over when a
 	 * buffer is reused, bad things may happen.  If in doubt and
-	 * you dont need the absolute best performance, disable the
+	 * you don't need the absolute best performance, disable the
 	 * define REUSE_SKBUFFS_WITHOUT_FREE. The reuse of buffers has
 	 * shown a 25% increase in performance under some loads.
 	 */
-- 
2.25.1

