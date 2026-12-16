Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450514;
	b=nHliCVwn9CA0fx6Dym+n6PA8tlQG/JXI5AEqfBW4LiQxKERVt77GENyzyQ4I79/JtCf4
	 Rui+Q0y/WfHfntxbRy0MQAEhcEVSKnu/lpt9H6R2jBnXM2RHLFPWm0UJrol9APcVeWRdI
	 9+Tq/O1Odg78TP9qD+TTMjFqKL/MVZOdGcM3tUutVQ/3bC5G8Qf4ZsAVNFPR9otJ7jsl2
	 gds7++zvWo1ByfhyPS98WbuTIBz3z+bOzCIWRvJakyXcoftIM84kB9h9HyfcXlZPB9KAa
	 DQzuabowt4eYX9q0oVr3cDfBlmmALWclwUpMBxx3DEPXtm16RyUPNwTJKIq14VoS/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GtYVhxijoQw/GKaFilLCX3CZO2ooPKqrO3nWR0NH9a4=;
	b=c0CIjKqeXu8ZK+GpIzKyxMRO2gBdAjs914PMPteGq0DhcSexi9i/WiwPiLW3fxYO4qUC
	 B5rUIVYu5h1Cjynav9qGxNyWXX5Xu3sEfX2vKOVeyvpjaop+qJJvNy9187nw9K55/meei
	 w9AJH/fur/mB3dgG3zGcgUxN1HNyorFF3WAWQFpQVR3lDEv+aLWG6jseKmx3JL3Mzs6iD
	 JqsHyVlr5q0YoMnMAuvLFM/OuMpENn0D70OOAIFkoMgoMTCFoeBKPVUGqmjKR1b98cj/Y
	 +lDqqNWHrQT27jS+oAlriM8yV6hZ5TmfEJDbKeRIAxwS6AuWp5S91WEb2RAKoT4u40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leySTx+Z;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEC9606A31D
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 19:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CEC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leySTx+Z
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1589680f8f.2
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 11:48:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450513; x=1798055313; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtYVhxijoQw/GKaFilLCX3CZO2ooPKqrO3nWR0NH9a4=;
        b=leySTx+Z3FHwKKGad8NwOUokIK/T/B9c2iW+rdlcmSlSXjYuFUJAY8dmJVNr9lJ9wR
         DJxZTagshM9F3f2w9jE/cbP1P9M3C5oPVZUXV4uEcNI1cSsFCMGdvJSSKzCos8gv1DdN
         l+1u1gLFvJUJOSNuz0B0zhgQaDqux4jpE+vC5EvCHc2C0/qxD3Rpe6fvEzHPdChkscmU
         Y/hLlT96dtpN73r6iEuv7Q+qs/4/76NCY73hlGphg5mTlsshicGW0moxBXHs3r0jBZ9k
         XNEu8vjSRbauu0/n8vEeOOEsBT3ZfaascWRN/c79cPhj9Zlk5K/hZKqhxnXC33e7uRC9
         SS0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450513; x=1798055313;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtYVhxijoQw/GKaFilLCX3CZO2ooPKqrO3nWR0NH9a4=;
        b=FtOMLUZniDbb7FfV4VAAdX2PObvCvxDzSIModJRqC9WHyIAGf0TQVxrdKvL00PokFB
         ETIGuK/rZrT0JxHzBvphPMdEEAS/JhLjMuQSvBH2e0YQfSqm7GakfC9AZTNkiUSzKvcd
         lfQlMjobtw6qYq7Nj9iFRfaZeeR5/rbVN74NYB5NFAju+zA1C39EsGCqH5dz6YBf+7Oy
         Es8aj4QXhV4Lcoe8CUuPK1GkSXKpw/m3UrjZd+ntNzEWYmV1FlDXCcGmkV2gbLLZ0lpl
         1ut/P6EcD9ePyBa/tCf/qoWiPIOmDeP131YGnL4KBpt34gehOo47rr3xffw5XjQ+ZpVy
         dtgw==
X-Gm-Message-State: AB4q+uEXE+bRSv76YLxuLyEFhY3bthZRxcLCBnxoWtcEuwtrJD1hKik+
	vrfrwRCOMWOEZEsrNEhkRAkPOeJusN2KOk7NxS+9rdXlY4PLr/BiApp+
X-Gm-Gg: AZFdTZeamvqxmEWf9IR9Be7Kr3/HmhA9yXNV84uOaK/JnvQvMNfy62mRVF/X/B+X5+U
	mcY7DHNTIRjqZwP7edL2HS2ivrwZmPU6M2Bww8z5zGvnMkL3kRS1DCj2WdhRKXFXPlJUw+00qgT
	Uf35Tr19ghDHa2UQ4Fio2znMRzbqRZPtBwEv/Rgqxii3H80F71o8cTp5vQs8QfZQGnR4+2dqWr9
	yVhN7p0qKoggiaY72ITN4N8qsHWPUQQy4xPTa3dioFSqvoT8nKf9n5VCBc7ebBvhP4rVePvjnib
	XAQ5dVDhDtoj8RaSlUwvK1sWl79V7hw7YKXRgPGVsdypLmVSMJhz4l24aVOY/J82MxFZO62APVN
	sB8Fo++lUxkyHhJ9u3nu23tWgt90aPThUFnP5iyvnZT6PjLWdPhJsKgmpSlDvhkTwM+DdnRoPFQ
	0ynz7iNF80JQSTMFzoC+K0kOecfwXyag6MP8xZGqU4MT2JYufnL6F52zdn02x3MDJLCa4N2HBaG
	BN/jeB4ufRpn1bkBHxOtx0JYiAu0QOOaCzhCNnojv0HxmVaP+nk+3JGTlhJty6Zjxc91amfCwxt
	O842jUiFKGkDH8IJ9Cr5wVtIX0wiZcK/K++KlIkYxWO2S9TKe1JZnP33GFj3R9v8z7sbqV7ZVcG
	Go6/kV/eAOgkHp/Q0db7HPCgvTg6KLB/EAi+XFIeh3yRpA7gNb1ayMvQ=
X-Received: by 2002:a05:600c:4f44:b0:4bc:8888:bee6 with SMTP id 5b1f17b1804b1-4bd936d21d5mr65920105e9.30.1797450512683;
        Wed, 16 Dec 2026 11:48:32 -0800 (PST)
Received: from localhost.localdomain ([2a00:102a:406d:ea1b:94b3:efa0:9711:3601])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm189548955e9.12.2026.12.16.11.48.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:48:32 -0800 (PST)
From: JustDrven <petr.nemec11111@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev,
	JustDrven <petr.nemec11111@gmail.com>
Subject: [PATCH] chore(octeon): fix style
Date: Wed, 16 Dec 2026 20:48:26 +0100
Message-ID: <20261216194826.42686-1-petr.nemec11111@gmail.com>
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

