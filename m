Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557725;
	b=u7gN+m15AhoAMbgDMmPT/JCEJxZIGsiFbcgxvGwkX46GXLH1trMydJDuSDsBw49hqudh
	 WA2vKU6g30YbQJnKzLejteOwlyZmaIyiH5e3WovTkK7LHAv0m4eML/ss08Q9X//ShCY7R
	 au3+sW9mzylVM64OP/seD1GfwueCygRK8q9HdShHzoG4qKineLratQTKa1ZqrN5A23qnD
	 wKxddZ/WIq+0d87C0K1eoguTRhMQXn82s21NP09LjtKOEaRgh4k28tIeWH6TFtCPTo0lr
	 1AXBeUiJsnDagc/yG0WmYfAXYB4qG4XxFOw+SL1unx2mF8JWyDo8RiT/ry5CbJuwhaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
	b=z2KnVyQSEEkYWeMSNVWUOxCK40eNckKHS8/wwEvJNwOD8j6V4EBbI0VNml+NTIPHG5l+
	 M14Ao9n/+Ngkiu/Y2PHHE35/Qcz3aCnmj5lCnuWAj4xcfzL0WNn9TySwq8lfMqdiKEVDV
	 ITx14Mlm0F2n5bRyan6BAZ0ijz72Snry+HHNZ37IliAhfjhluxW1NEWEwM4IK7ljJMYDd
	 wARPT2gCTTR++UueZQEsubMC5aPVvWh6a61ipbl7WGGryAF+dod1JELN3BTbJf2lh7zHC
	 rb26Hv6RvwtiIe496vhe5qsDRsbPe05dnlCw6Km48tLO4DnQ/UsIfLL7bt5FNZ/NzDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODdabu4W;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E277606A32C
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 01:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E277606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODdabu4W
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so1659576eec.1
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 17:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797557724; x=1798162524; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
        b=ODdabu4WJ4A2MzIa6tJOnWttHlPjxPhOMPL52fjGXPat4eNFJ7ctbFJi62S0dL0ds4
         d446oBm9hKImZbhx6OHcLVV58qY6OECRz0R1+R/1ooDPKKUv1KENx/LweH05WoQhBmoy
         Gb5y/CF2zluy6lZTU+1lWIaw5irUH198nE2Kqk3Gmtq5USkpZ61MPB2/JBbDg/FQJZRS
         HVxPILsoqt/mBrVYTt+sc2TrCV8pen8J5u6tMEHJw+5Kid8Ve20unAdJmBqjctv5nFsW
         lkhD0G0CpYRKDSC5Qsiz/TTWtziLCKq/IHvLO6iyTnviakxbeaKGzxfw8zvYqXcd4FG0
         xj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557724; x=1798162524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
        b=ptjsC30nglfyGQ5tmmrICsz8SuTKExuQQOZmmaC8OppH/dW7RRKkuyriQgBcCmCSPX
         /1y6CycYroUa+R9iPjtVGK3MPjhLKCCQW+MQUn4Hpiyr+BGW1DDQpAbAn6wo0hts0T4O
         Bo6BdrlPNKse4IPK6zqfnwmR/xON7wE3WQFbmz8rzxnI8EgOiQFQU4Cvu0d84AIgLvG6
         J6WHm0xP70GPP3KHs+4O4FEkLwnb5XjhEgQmIV+QFVoET0AqV3IVWfw6IeYXzY0D5DcJ
         KDtN61WXAaoBV0a3VRsk0XASr41xD7PDYYxuNVibJAAYqRXynFfnfuyjpiwuqqawy3U/
         TD8g==
X-Gm-Message-State: AB4q+uEoWmg+6X8eSggrWqP2zvP2pdu6VyZN+Z+Ym+YVdvOrAsfzDSg0
	K8U+f88RHtLlgbnNJ66mJAO1ibkJv3N96tHaU4IsTi/TWs7oF4gLZsI=
X-Gm-Gg: AZFdTZeMkHryZQEuxUxW5F2es/vqC4gvM9QV7hAAxfkZs4SRC0bbWI8H134SFH7Bp8C
	sdIqFgaUoHq8cz85dCGd/ij2q6dfIjaUr5k2btdLTxDG+Wh2v5ZwLOk1jcO+hz7xqjLUsd+y4HH
	bZhkh+mfn0BDRwH6K37SCIvsJlwirSWGcI77qVVqbDwDYFgJgK/xe622JVC6gp5G9xbEt+8ic4a
	E7KhnIasX0JwaxeRTKy3Gopil61XgXuq59+B6cqSSnJ2EETf/VWLeh6Nl5PvlIw+staxxA4jFNQ
	hlbRpT4GgEBEnxVhuKtl2k5CQyeC/qO89hievAgWyYlUHCoKuHQpAGl/0QOmWbi/7hC9CxKKsE1
	lpAzrmBqPNxav7NzinZoTg0v5RVLitfD5mfYofC5dlhGfwzm0UDKmzyO3fB8ZNnH3u9J1l16kY2
	scbzPuav61rRk9bd5qUjDxzbZk7d1Nse0hXVBOc/va3S2fh3C/IwA2JTgEaTAClHpP5ozHERKxG
	R84bHtKgJ54ah2OjkMktxN5d7smYahb8pPfniNtDja8qSM+IJEk87VZ2gGiKgFco9NxAoeqV2rj
	2+bDrQwFXtlPVG3Evha5YQdu2ZTfGMHTZq6LKjwaMrIr6AeT9vGfXJflY5gqGD7mlRxt81MIHfq
	tajl65PewZ9rIAedDwpQ8cO0=
X-Received: by 2002:a05:7301:fa87:b0:38a:7abd:3c75 with SMTP id 5a478bee46e88-38a84dd6795mr702586eec.28.1797557724198;
        Thu, 17 Dec 2026 17:35:24 -0800 (PST)
Received: from ninhodevil-omarchy ([2804:d45:b02c:7700:d987:2f67:3580:4cec])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm16046225eec.21.2026.12.17.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:35:23 -0800 (PST)
From: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
Subject: [PATCH] staging: fbtft: tinylcd: align arguments with open parenthesis
Date: Thu, 17 Dec 2026 22:34:49 -0300
Message-ID: <20261218013449.34095-1-danielgabrielteodoro17@gmail.com>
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

Align the continuation line of the write_reg() call with the
opening parenthesis to fix a checkpatch "Alignment should match
open parenthesis" check.

No functional change.

Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.56.1

