Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796949571;
	b=g5Il5ejdFjnt/3yb99qK4QSGYqa38UsEJYGcG2OxguUYeYSUxlEZnHL/AtYBN8GUiz4Z
	 UBsZ53nh9IvUEmUiELRQaDP1HM8QoI82fcbSL2RsiLsyw5KZ5O2iaWzlefhzyzEca8LKS
	 Zbx3qL9GLn6vdfGb+xAUuEanIo8pzW2VAO68I1LJI3cr0wy37UwXS2qX5dGVViPu5W/3f
	 oqg1M2LeN4JpJ18hsOoSnAk5WWAvJgnF7rroRcpbAFB2mxhA5GXw8fd4ud11hJ3MGr9xz
	 A9PC433jSSOsLgawEBm60ClnSaqPb2vDwqBXrVgPE2P6su4RgL0LU+Re4D/N5VBP64Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
	b=XETOBSqpCk4m5o6kRTvuFkoQrHrvANfKR5Vl0kGmoM647qKwnxn9ZWI88ZbIc2Qtruiz
	 UAgs13/re8NDI2NayMFjsTbusNgjk/fBWGJe2iJCM1Hg+P8AixUlTCdTKAAyh3+mnYVlZ
	 RtKxFFNIycT8SJ4gnO3pOQE1r8Fknz0QqPVq4Dsc91O/7lm2HSAfkTl3ataci15aEOrd/
	 gKX64TDCkMkit1eYgWELig/ZDbMUqYB87IsImsUsT0wh4Wd90ip3DKsEOhl8w4E7jfmvi
	 6obNdsyB8hbsxrKaCPfvS6ZVbLEru7SPk21YVe7PgM1SSdmCSZIPrbBdHrW2gkHQ/sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h4T2pu/z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8C0606A31A
	for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 00:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4T2pu/z
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-4f61e12e8e0so89544b6e.0
        for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 16:39:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796949570; cv=none;
        d=google.com; s=arc-20260327;
        b=GkY9j95NQ1bXWQkx7viXn7V0bYtPkFyt7AN6wWLhWgfWoUcMoGqE/+mfnXfqmOY4o6
         zsMJ9U9lWyzPETscAlXSVw7XuIn1YfMTT5hSiVLcmq/WPfAxKJEZW6HqsYpl8XIuRMzr
         8piMOwfuycAV8QH2ciE12uL/F6oehlXUFLP4Id2uGlKrVEeIXuSY0NZmcMP66g+51z5A
         8zGJi8iYfbCYO7bEbpkS4maWZdJYwmhfOTmKdWV76Fjj7kg28JBImilT1aPJdF95+74Q
         1Kw46rmt6tYzQIhBrItxC/4bbDwpuErXmk7+dbUb23OuS2brSivGDMzX9jEJ7IRrM9DS
         U5BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
        fh=vITPiU54AyXC3Ar6Sqz6g90QCA2e/+2ZzmZFH12Li6o=;
        b=bU0Wwglv2xd8YFx0/0P9ETOaEuuPUH1VB2QVgJdd+/xvGcnELBatpB67W/lXhcYcvx
         dvWFqT155UlMFEMUKEk1lI71fouuNT6T5p62EMkPO51igneK7dY1Of6JqOCiMSJ8Nb6S
         Wo7F7t+NP3skrfpZRqg9QutNyFrtZsE4yeP2Qfl+cSrs3F/xDf1g7r8GyK3N6E2dEiBz
         9PppTprsMZCM5JsC1ZU7OEkCnikvnweRVakdxz3b4RAP1GIe7V0KfxsDYBia9eYJ13W4
         SInLx72HMUZk//6nV+RvKrGLEyapmtZxGv2VQB2EVoesPx2Q2xCKXBRoJ4JSpzbSBOTH
         qbnQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949570; x=1797554370; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
        b=h4T2pu/z0jNEIJozT/Qyj4HRNe1gLlpAzXT6GBKzvDMEeWC9GPqPtPzShkLUdN+aq4
         hNet+KaxMz4/r/hjjnwkOM3U2Y33c0sJNNxIrvV00MF41S15/4KSZwnjesuxo11f63RW
         wCiQ4PiLc1tPU8hK4VZLrJjDV2eeXWa10x4zETeHZ7mv7aL/+A/x5ofO1prH4sGRD9P2
         3rtscrr6X4M+K7sKQYTKJF8C/mmTTe2V/HH3ozHWWziJkXrdsZBUit/kmSVyjX1Q5tT+
         cXwqJJR061Ob7LGPqhD4IxLvvroVvnkM0I5pJkC2d0e9AylqrtgZoVSGUORPos1LFNTJ
         WgCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949570; x=1797554370;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tZCowpFzkbXnjkC56HmVS1TXgmcAT5ycgMX8AQQ5NH4=;
        b=tTuHQA+E0S7RoVvC5r6bt39ZTVxFKvK4Se5dbOBKdE63YQdLstyZSdUscLKabsgNTO
         tDnRMm7aek4m19NE/hZs1WXorF9KCIUPgwvsoi6CucHkGla3/X/G7AAiD6BY0lHy8GPP
         e3daXLiFqeP5LhchCfGuqcrxow+JRhk21mC1ZRv40VzQtAOvzUkWVDMCmmJSGYy/dBbD
         Y9+EAAcG99+n25/VBUSEaWe2XDA31FNm0qT3xwb8JLwK5sAkUWM6V4IjgpmCu1KcC3kJ
         inr75YL+rAhI+mY0hrcx54tqfqhpxPO3RCKFDPsOF9onc4VsqcJ5ZpPlIZ78M2hTcWiV
         E+OQ==
X-Forwarded-Encrypted: i=1; AL+hErE0cuJG3ICHHeqGP3pSXm+tqs0X9tNwm9jp/qT4u54kXJIu0v+bpV0QGMIQnBh6XF3yAGXf6Kw5Xwwmkzuu@lists.linux.dev
X-Gm-Message-State: APuU4Z+TsO2n38cpg1Om0V10UuA38fUNrzsKcM5IZHJs4CjfxmhAgH80
	r8a0W0r3lYSBNet+hshF88UyRlLByqXctuKBZ4uzbySptVdhYBbNdtUFiFUVJ4e3PfPEsiWt2tW
	GU67rBQPGxbNaCop8IaczksMdPGYAk9o=
X-Gm-Gg: AZFdTZdnBkxGim7r4bm2FCDBYDsBWTK9sSqPYzUgoQj1L1b2HJ2hTOcGogNJDlRa8KU
	Oc7Ytt6sTVjE8Rs0Hdqh3NDcRbQAMihE6xoNcbz525n5MHG1Iik/moGvzzf+gFBdmjwHH/it8Bx
	1/ehhEO/Jgw/rmyHKYfz1l1RDFnyg/6IIwY1vDpK2YRD7FHvEV31dwvJhnwtJ4DzPGkJt0jGeaz
	WKHv7spwSUmnXA5/BNde1fcjOxycYtpoMOgnV/L7frUvKWBErk4gK2Lb/09uHjmuD9dLYpSntMT
	ET8NyeHmqGC9VGcU+fu/z0GXv01e78In+/1tNOnPgCDXYjVH4S1clcdhl9DXd49wFpvJKpmif1v
	sD4nCOIlhCtuwJQNyD28PddZrjC+nyrgp2r6iGT94jPPzj3lXxKO1TwfYaNZpOhVH/cRzrjfXOw
	wfvbhuCWwpHmz9CN2KkokHQaGLbG9oogQUued21CSzdiHwjR6CQf7xTEcc+8FUg7BFM5CqZOsjx
	w==
X-Received: by 2002:a05:6808:6c88:b0:568:d1f:5824 with SMTP id
 5614622812f47-57fc6395c75mr1174730b6e.62.1796949569975; Thu, 10 Dec 2026
 16:39:29 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 16:39:19 -0800
X-Gm-Features: Aa3M54qs8bBaM786TI1-2gSoeFdkITeqYOO-N_Im5SFTCztLhBm3HIQ7RHDs_yI
Message-ID: <CAGEkeHevXrmeuEAFgRCxxJwXVrc381cThS+J+wehLGM39+MiUA@mail.gmail.com>
Subject: Re: [PATCH] drivers/staging/axis-fifo: fix formatting issue
To: Arihan Bhor <dogestad24@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, ovidiu.panait.oss@gmail.com, 
	Dan Carpenter <error27@gmail.com>, gustavopiazdasilva2102@gmail.com, 
	singhigeet1729@gmail.com, linux-staging@lists.linux.dev, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 05, 2026 at 04:57:09PM +0530, Arihan Bhor wrote:
> The issue as reported by checkpatch -
>
> CHECK: Alignment should match open parenthesis

This was already done in 7.3-rc1 by commit 0c503edfcc03 ("staging:
axis-fifo: Align arguments to open parenthesis").

Thanks,
Hungyu
