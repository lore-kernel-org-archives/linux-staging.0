Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829912;
	b=H7ful3o4iZxkF58pee7a5MydkHfOjYzkQVlPckRMNhesLYlo4yjVubUSA1gBfiQbqVha
	 uRKZInHnTMRcHNj+3MGOkJA1Ggt90eYdZKClubmBYjojfdVBXmhJiIpgvZ1/F24ynQdnZ
	 1C/vB5fI8Thrjo9IkIC3j/WkSK1FZLcG3GjqrBbZ2J1UX0MhkLuKjkAky879/6Ki89AgH
	 VWgGVEmuwtmXq203y11ROJ1rf8xIYFUZBMjriJonzQCutwrROtJtP7XFhyFM6KonbZzfj
	 LJuhAO36OxIDP/o2GI6FgwGsXWfDRSvd6DURWOc9suE3dw0SX0sp0tmBmJKvzKLjgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
	b=W1WUG4i8nnfucze4FPXR/ENOTrw8Ax9iWtzDaBX2yVvo0T+Bri/19QE4lL9FTlkU6VMq
	 MarbNQTZCwM7uV2wFHzUtzc2cY7tOE1F+MK6AaLxxliO6AVf4a79udQuZgJa4nMYLEgfM
	 ZX8oEscPf5fSLkBlYdg1C+188SQPdy074T2eH5maQCyHgAE/lvzABp+HUh6hM2xzYJgg7
	 mV34fETR3jnGH2eCUK925FfdXsofuragxC0V61Ko05TiP06WC+6w1oXdTTHOGzcVC8BAS
	 99lHIKV0t7quOT48BzrsUPleP8MMmmR1fvoXNshLyd3nEjx7wC/Ejgt/oi1jyewmrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzYG8DwF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326FE606A684
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 18:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326FE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WzYG8DwF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3601840f8f.2
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 10:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829910; x=1799434710; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
        b=WzYG8DwFMBCFn1kv1sYarohx7psoLRPgmxBzjG1FoXdUGlkUA2D1aLrVo4Q7cpOW/M
         cDGXA68fK9RDOb3l0uKY3pATS0ew5tWfKElBnqd1YjvIkoNqPvkxiUbUu1/JK/VMrvxX
         X7iOGg4SFOuqqy1rL0mXpP7uv4STnWunw9xyYwTVSTS+y+01TlazzL37iAZpYJCU0nd+
         IcHNTOBoJ7jUMeGI4FeIAjKeQJ/1YhWgZr57zu5Oc74ycUqOTu1OjQixMR2dBzG0uXnr
         azq/4Z3ql1XokbIrJXQx8r+t1IkI6oFgUXDQ6MJyvBQ3ijuEUS7hpI/dJW8dmI3pda04
         1jDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829910; x=1799434710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
        b=gzohjpxW1l2vusYL4Ev6wUpmXraNdOtfzEoE30+SZqqJ81xGNqV4HLh8SOH6xrnp8B
         lM5wzyva/YQMDQ0vqz58Mz1Dwp2aIJ4BA+inAic16ihLs1KIxJK05+YJ3V7oXqVrj47P
         jJUm4mh/m3IcdC6T692Z6pmup9lwLT226NGBADX6dNZ8/GdKZH0/LIdG7tBHJHma89kD
         lS+qNioiMYicnqklltoKSfDvX5/yYtbd2uExGD4S4kIyy8ZA8O4/JgjCVsDClx2e565x
         iM+My7/CGMEPnunrembTR5w1Njo9QKVZAO5RYLoX2FkkeWwgUfaRIGZP41wNBWXoOh+y
         pAaQ==
X-Forwarded-Encrypted: i=1; AL+hErHRgETIpP1S+Piy6DctbEBz2BUqAxTPLpufXQNI4icUAnvNsndw/Dj6+Mhe0dFP765xsyYLNjBYZdVuDvYJ@lists.linux.dev
X-Gm-Message-State: AB4q+uGyZt98QJPeN+/Xyhvq4+XS4JlyQKcA9Megm6TgQ1Zxi8x20QP9
	o0loMAY2OUxcQ2Fja2KJpvFDViwfbfLW8baidsZOkiApnUQ7a2thJFPk
X-Gm-Gg: AZFdTZcLKgKv9wWuxx1Kt7mV7GYLhzArI8wfzyIcKPQhglrTN1dC/YbcFr2aFezxvRN
	w/WSEr7dMVoM7mOHtF1TWCNlGV4RM3p2dbRYQ+3iPWuZTaua69SmQfH3UV6ruT5xH9vFe9DQc7h
	NNw66coFiPsrglILTJweh7DnBxMS188rilRXLmRJBrtvkJ3e7FUHN8uNM42mOVzlv1EaUvwQxbA
	P+PlKyyKY1u5BWqOyBQpw+Ncfs7Y15qP6zLPGqFmcm6cIUJnsLN/BSM4dGTuuTgmsVmIlcMF0gB
	jCEtqdC1qeuobkmDixNmqsyeamq/oxKUK1Z6Cw0pDQHCVhqVqm6xoP60ciy7mU0YlWo8NP2zFCa
	Wp7xjX02dgQyWkdwUYhi6VmT9W76ewrvaivYexxUOa/7ZT/EOom+85TKJujs9Naw8tvjVvmJHYO
	t769FYs5vjm2UFNsjdpPaLOsOJvOHDFxVfgIZEur8Ywpg4Ssxn+BCqLp7GHqNBYa/ObpJVAOdDg
	V/G1uL8/wQgzvkdChO5Psrps4hykBs5L+CfWWZ3HClnGy3ztxSC9UX8tB0Z9hIDWH53Mc7Aqwyq
	7+vvLiN2O0+emKnQ+nHz1DReDcMEjZHOm0OAXcaYrqi78mGXV91SGEG+yr0XwnXF0jUaLEx/DL4
	iOYzw/yq/9EC6QNKeJpEb0+DiHkHrYV9msydd/XAEoi4MSVHIp0y2GyR8SB5b476XuaVup3nqIE
	OH06Fn+nnUQgQRHbthCqvD8eIUic1OtaBlaE9jhOuLIXKf8NWIpqIGu5s7Q3rIzFazYykeLbjlB
	7fdexbaGnQtDHiM5XfBF0dmvqf0tQ==
X-Received: by 2002:a05:600d:2:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bdcf8b1af9mr399713665e9.23.1798829910146;
        Fri, 01 Jan 2027 10:58:30 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:29 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 3/3] staging: fbtft: fb_upd161704: use usleep_range() instead of udelay()
Date: Fri,  1 Jan 2027 19:57:05 +0100
Message-ID: <20270101185705.34878-4-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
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

---
 drivers/staging/fbtft/fb_upd161704.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/fbtft/fb_upd161704.c b/drivers/staging/fbtft/fb_upd161704.c
index 7288140e7c3e..94ae5bbf0547 100644
--- a/drivers/staging/fbtft/fb_upd161704.c
+++ b/drivers/staging/fbtft/fb_upd161704.c
@@ -32,27 +32,27 @@ static int init_display(struct fbtft_par *par)
 
 	/* oscillator start */
 	write_reg(par, 0x003A, 0x0001);	/*Oscillator 0: stop, 1: operation */
-	udelay(100);
+	usleep_range(100, 150);
 
 	/* y-setting */
 	write_reg(par, 0x0024, 0x007B);	/* amplitude setting */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0025, 0x003B);	/* amplitude setting */
 	write_reg(par, 0x0026, 0x0034);	/* amplitude setting */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0027, 0x0004);	/* amplitude setting */
 	write_reg(par, 0x0052, 0x0025);	/* circuit setting 1 */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0053, 0x0033);	/* circuit setting 2 */
 	write_reg(par, 0x0061, 0x001C);	/* adjustment V10 positive polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0062, 0x002C);	/* adjustment V9 negative polarity */
 	write_reg(par, 0x0063, 0x0022);	/* adjustment V34 positive polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0064, 0x0027);	/* adjustment V31 negative polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0065, 0x0014);	/* adjustment V61 negative polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0066, 0x0010);	/* adjustment V61 negative polarity */
 
 	/* Basical clock for 1 line (BASECOUNT[7:0]) number specified */
@@ -60,7 +60,7 @@ static int init_display(struct fbtft_par *par)
 
 	/* Power supply setting */
 	write_reg(par, 0x0019, 0x0000);	/* DC/DC output setting */
-	udelay(200);
+	usleep_range(200, 250);
 	write_reg(par, 0x001A, 0x1000);	/* DC/DC frequency setting */
 	write_reg(par, 0x001B, 0x0023);	/* DC/DC rising setting */
 	write_reg(par, 0x001C, 0x0C01);	/* Regulator voltage setting */
-- 
2.54.0 (Apple Git-157)

