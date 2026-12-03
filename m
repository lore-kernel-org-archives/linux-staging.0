Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281132;
	b=p1m4Hi/r/VeITO4MuK9I7I7jwGegn5epqAaiopX3T38MGfG73LY4jCZCZMY1BPkXeaMc
	 HLaL7/UQOiqWaqhHpthZ1Ms3001hn5vhXQTZ0oLGIKNtb+pyeWqeW/dyUl4/ZC6+3KThm
	 gdB0WkwsPlgrod430ZPi17YktKpZWYYEmUhPkLG7ytzBVShJxOjeSpGwM0WKReYWuNs74
	 FgpsnFVzSOG913uTw5Xp6nhXOW5v7dvcocp3Jix1kI0XuMC1davnReoQZnpjsksu4gKb1
	 xbdIsKRg+R3VFXPMDRxkdFxYp/q/3tZMF4WS4S0Sm2QUnM9errUOB2CJO3LmQI5XaCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
	b=lDOJcHhXjoF9ACcvDOONLuD90mBelsrtAMF75wyNASdATDbV0E1S2szKJ6apWJRnXc5y
	 yEp+pPUQv41gjAPeZCOHvwtqZVDwdsL8DBh1oTec+BLosbtzrZWvWrUDFeK/13p7F92qW
	 xvFvkkCb1cDaGVpocE4zgZdJtfe9OEDamN2KBbLzOhYTYfUBr2o9tlQ917RxdY2HHNitb
	 VENVGar1myd9ReU6U5EKMXLnvzvPFkgF9r/k6YboH+9LycTzBM/VTCCR2RmEwusrPgivc
	 nuz2cr/uCXuMSJSMF2UTHKjuC2n1jP4XglJ6lv0qBrRBXYXNIlLkhoWd4xxMY30bQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9IcZk0+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134A3606A32D
	for <linux-staging@lists.linux.dev>; Thu,  3 Dec 2026 06:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 134A3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R9IcZk0+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so120773765e9.0
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 22:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796281129; x=1796885929; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
        b=R9IcZk0+6BCyZ3Q1nVz93JnlU6c4On1taxmn5YsV2D5vSNZKzn4zuUZAPXiXzp1agK
         urYV4DiaADY++1R5fl466FwiAUWEV1hgew+o2jcHYXzkrHdHyLFc6EgeYR2KMhRvpJ/Q
         7BJB6uzf9a3e2RDyGVHFLwvnOoQs6Z1EWqQjOxxrTwEV6Lv7Ux5wn7v87vFV4yW0YxTS
         dSz961iJtauQfzFb9lZUqW1BXMEY1sLwEF6aG9+2EDIJ7vmCQLb1IaN92L6L1lCsqmL6
         fHoPKpwxAek4fR2z60l84vPrJv8pbJlg2687GHecAspi/EOE5YkmscTCdTdF1Vwri8Gn
         +duw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281129; x=1796885929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
        b=nCLc7iWAa2Eaxlv5KL6jhfpGy1lZFjny5A5iIuPmUEaoKc+vCYJKs7IMMsOCAZSwBi
         lgjOPw1nLourHajk06uN/Eh4YjYwSnv+0OsgSdiTs1fJSw6itxIr2Cqh1kRzs3DcjTby
         WzNcZFJX/JpzyL6tyGg0g16Z9X9yzxX7cvlJJM+e0egy8T5ptQj1v9PMtxu72lEyl2I+
         o3mVcuUKXdfNd0IP+qIPyzx6myEkdSGcsQgjvZHAdrCTqCWaDAI3K7XhAuMyZXXndNSn
         YpIucabU4387M3t0Hi0kJpnqz2eFIf5/Q++uWq1AOHb7hDf+B3KVGkQONMpO6dWSNhuT
         grkg==
X-Gm-Message-State: APuU4Z/YYLjjcBtmEG/410q8dHy9zZ+1mUhQyc8eqc/L1dyhJLakBFmG
	Rlid6PCpuWRJ3wdORB9FBaAzkz3gvubgwQnD+pAvTEawX7nltUTBfpKq
X-Gm-Gg: AZFdTZfXlsid2rlAP/EcuaPjhvhjQ95xgHHpuYZhNzcvun7nXTA3j5Dy/9aNWAiBLKS
	8+qOq8Hj8ZB7Ixeas5l6QZe9LBB2CaEuK33cVi3Yi9i5hvIKJmIGPIeQ9CviLx0zxp9uRsFY2cS
	HgPDyB/0+Xjb5I7WR2wT42Tztce0Vk+cgaexiskgF8wT9TzVQD0Ut25bDHfo7kij0kCqC2dao15
	rwb6OILCgKekkCOoOynSt7fA9C+hrlPr7/Z9b7aFCbx+OLINRUu3va0t0GJPN4zSuUX9LTgUsdc
	NYN8H5NNaROkAPcb5RPV/p4Tu/gdKgyk9Uwh4WjySrIqjMVacB6KXXnM2z8xbaBBcuxHvwv+EYC
	7whL0T0QHE8vp26o7Ct1LxKmj2SXOe6CuwvaW8RelyvtGsXUr5jxE7Ieg7K2c+sV1Li+KWUSSOF
	tzAGkXVUsJdJEfY3IyJtKr2lL+7yt1xhFbk+wOQ2MBk7oaTGefqHiuUTYXeJ+bk5Fp+4j+U9wfe
	a7oR9mLqXaw+9tE5/8tL/RFeC1YVc6+n0X8FL5LDftf2aFETdd6dip9Zu7pK3ZNHP1kgrvDTSud
	JrPWO0sTZBKYuLvFRz2RjKAK6rZcnfgREAddrRoW2gYUcvHmnGjO+QI/drzjza2TypQ=
X-Received: by 2002:a05:600c:1389:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bb88924f66mr837662355e9.35.1796281129322;
        Wed, 02 Dec 2026 22:58:49 -0800 (PST)
Received: from archlinux (46-133-72-180.mobile.vf-ua.net. [46.133.72.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm805868585e9.0.2026.12.02.22.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:58:48 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	mchehab@kernel.org
Cc: linux-staging@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: media: av7110: replace msleep(10) with usleep_range()
Date: Thu,  3 Dec 2026 08:58:24 +0200
Message-ID: <20261203065824.10020-1-andrii2014hatsuk@gmail.com>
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

msleep() for values under 20ms can sleep for up to 20ms.
Replace msleep(10) with usleep_range(10000, 11000) in the PLL lock
polling loop to ensure a more accurate delay, as suggested by
checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/media/av7110/av7110.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/media/av7110/av7110.c b/drivers/staging/media/av7110/av7110.c
index 432404ece..8679d5cd7 100644
--- a/drivers/staging/media/av7110/av7110.c
+++ b/drivers/staging/media/av7110/av7110.c
@@ -1818,7 +1818,7 @@ static int nexusca_stv0297_tuner_set_params(struct dvb_frontend *fe)
 		if (i2c_transfer(&av7110->i2c_adap, &readmsg, 1) == 1)
 			if (data[0] & 0x40)
 				break;
-		msleep(10);
+		usleep_range(10000, 11000);
 	}
 
 	return 0;
-- 
2.56.1

