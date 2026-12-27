Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380131;
	b=j0Rlald3LznYuTaMx/P1tVzlt2iYXFilAuG4FmRghpMivstvGzsR1HXIP2JQve8/69Rd
	 f8Pq9j236x12iidJga1fVWKsq6wjlLwKInBm4vDELE+FnMLdnlXrX5jq4OlD9CjbHloOz
	 G5jNFdbVbsAUzjOtvYiCETHlnJRCO/KY7mjWTrHEDaxUmQqVwqBcnnNdg4jGdcnipkcqy
	 OvaeqntM2jQ8IRyIJsG9ZoGNqg+iYMt4aTKa8aTRuAIJIendKbOL0Dd53F7DYKgLwrG8N
	 U8dHwm40uK3z9D3MAG/4FXSCELPg/Ga5V7b8+kbAI9noNRDLyM1oR5ngx6gDMz+DhJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
	b=urgWvHAOjMKQgVHebl5+NiWrg7PstDNWqpFezD8IU4WGqQtibQaAIqDx4rC/Tfk3ce9A
	 ectvEjXEpiKYMQ0zJZNH8K+shsdpOB6s6FYsdOCEOlyCoZSw7Q23BKb/YYzNrLGk7offk
	 MaLLHpPMPVdyjhtGtXR+22kAnBNPgaqmxCSEIgqVYBDMxlK4bjP4PN+uz5eswxDCm4YE4
	 s9NCcyjIKs3HQwLXrsnXtSWDLIGhUuS0QXGz8fwRv5HzZ21UYoiA3BSnkzctOy3Yub+q9
	 nIPw2Q6mtWHcCYcjRGCk1OhoglzdTkzQbgCHEZW6JSnWWTTlZuDzudvfcx0dixE7zQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCiSY9x7;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28400606A31F
	for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 14:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28400606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCiSY9x7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f1540b4945so907641f8f.1
        for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 06:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798380129; x=1798984929; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
        b=RCiSY9x7BVSaAbsggz93sjRGeC4RZspFbzh7/YHKrd3MCITVjKMtePPeLVhdhkFThc
         7qkzyZh9lJKlPAnNbf2med0CndKfECrSZ0a0bwx4p8gaz3pdq2Y6TxVLKdnrJuCO6E6L
         w4iKEtWaShUl2j2mlpIuqRp/0VyN4DjxJ894EJ/JS1QZrtKYGAULd2EjzihY/YMxKIOa
         FnOm/p0pBudVFbaRO+0PHa9XAOPGmv4zpWBgUyZyvZ6Gj9BtK/GeUoxvOtDnh4BjawLJ
         0ckRdZ7wq8tl6BA5qN4qDG0rY+uQ+klZ6uz/LZwE7mgMBQGifpd0o7xRYsa5ij4/pWY4
         vktg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798380129; x=1798984929;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L8NDOynLLhbMBUCTf3rNPBoOrDLEqD/ZLEL9qf/9pJQ=;
        b=MyCx2d6m6ENvput7jGztRAMCIADW/ge0/17391u1eOF2GlPV+e8yJJqYfg0jvePAfl
         oyON9MSBM1A3vfumlPVJhHZeEqw+JdSNuRHrbjaQJiRN9xBeJbZsVnkApdojgVJqIV6g
         4IO53n4Hjcc6JZs75KlXBtE9pRLFKFG08WxDDNj93sVbpCQEokwm7Tq+WtzAQAZF+mcA
         +LbeBkJ1a19XADsYfTdgQEmiGaFQz8YeneNSf4TqIvaXVNPtHVT0bqWOOni+/1GLi59X
         Qb5xEzS9kAWAwDcgv/iShuTM1kv4YErNCD0MhcAKAr4i1OBzGkWRYeeb1UMfhs2xTW7O
         uXFg==
X-Forwarded-Encrypted: i=1; AL+hErGsBD5AjdrYzzPR0V+qthBJNrfHRMQnZ01RIBS2wM5MVM9Pnd2x/CJ9Ub5S+pwe6AZPd9Yku/vN4C75zuCz@lists.linux.dev
X-Gm-Message-State: AB4q+uH+m2V2IS6nQ+5XeCh56yA4N+VQzikRJKL+a8hMviq4xDvF5sAY
	08DKMOAQjM06bHXU7WqnvE7glW0xWpb34D+OzDDTiJgLmgevxgh9Tfym
X-Gm-Gg: AZFdTZdzo5rQJNR+/ImRRbh3L99c3aazRHaxI8Njm/9IGeXFo0Ozux9WJV5udX68jpa
	cav8K26xt1t0kQuzDhxl29G1p+0TenhMkZY0dJR+eGDZUVrjDj9l8UfPXBzyiTvKFKAkoZV/I53
	uSYLnEWd33Owns/9I4lknFZs9fzpwfjx6FvXsv3eei+daH/HMOT6i2kjGB7edOj51JaisSbCGma
	Xk7QpZTBcRl+e4Dq0ATEKizmlQ6RlX49ZcdKyFtHETcRzbAofwFBPxyQ7dL+8oIesSWtbSOsVd8
	2mguC02FfflaERERXXO78QrmNHakUEH+SO66mjAe6BatNUgeut1T3ynwZ+iWKCPHAcT822Vnt9+
	VpkhAggKsTMgbEbHGNjbrqovJW37nzn9h2GSr10TjuTJkGUVl0NHC10X0h6AhVamu30E8Jm+p2I
	tCY6+mywmuyE8OlBLdKa13txceduY07OMZeRG5MMmetNslcYeh5MxNR2vdUs2pnMAmb+mE41BVJ
	MyL83TME2cxY1SAk5CduXRJKeQaFkb5RRZUiKOM48N4x9MxG+ACRS3CqQlza+WLVXuS4IHW+MW9
	yEWJoCrZioIbYO6jhpwoLrdQ3S65ajsZ0hFwOw6xTXCi6Li2NmRlNkM7u7/g6B9pslfnAE5b26u
	GoXnLICu3MuKPNBVHpGuM
X-Received: by 2002:a05:600c:3111:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bdcf8c1317mr275632595e9.35.1798380129479;
        Sun, 27 Dec 2026 06:02:09 -0800 (PST)
Received: from [192.168.1.119] (189-117-107-89.kamensktel.ru. [89.107.117.189])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm402038775e9.1.2026.12.27.06.02.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 06:02:08 -0800 (PST)
Message-ID: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
Date: Sun, 27 Dec 2026 19:02:06 +0500
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: ru
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev
From: Nikita Rusakov <nrusakov079@gmail.com>
Subject: [PATCH] staging: fbtft: drop unused argument from FBTFT_SPI_DRIVER()
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The _compatible argument of the FBTFT_SPI_DRIVER() macro is never
referenced in its body, because the OF device ID table is defined
separately by FBTFT_DT_TABLE() in both callers.

Remove the unused parameter from the macro definition and its two
call sites (FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER())
to simplify the interface and resolve the checkpatch.pl warning about
an unused macro argument.

Signed-off-by: Nikita Rusakov <nrusakov079@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b703..7ad3d0299a 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -279,7 +279,7 @@ static const struct of_device_id dt_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(of, dt_ids)
 
-#define FBTFT_SPI_DRIVER(_name, _compatible, _display, _spi_ids)		\
+#define FBTFT_SPI_DRIVER(_name, _display, _spi_ids)				\
 										\
 static int fbtft_driver_probe_spi(struct spi_device *spi)			\
 {										\
@@ -319,7 +319,7 @@ static void fbtft_driver_remove_pdev(struct platform_device *pdev)	   \
 									   \
 FBTFT_DT_TABLE(_compatible);						   \
 									   \
-FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL);			   \
+FBTFT_SPI_DRIVER(_name, _display, NULL);				   \
 									   \
 static struct platform_driver fbtft_driver_platform_driver = {             \
 	.driver = {                                                        \
@@ -363,7 +363,7 @@ static const struct spi_device_id spi_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(spi, spi_ids);						\
 										\
-FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\
+FBTFT_SPI_DRIVER(_name, _display, spi_ids);					\
 										\
 module_spi_driver(fbtft_driver_spi_driver)
 
-- 
2.39.2 (Apple Git-143)

