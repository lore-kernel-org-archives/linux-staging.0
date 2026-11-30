Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032317;
	b=jUN647HtVYbq2C/7gMNOfIolFqjmef9168k/uMqPG4O+5saxjm2iZ6oEHfPuz+VBc0aY
	 ugxsxZLDawUvXja3XHLax+qhC9JbZeyILSQs/f/+bcO0zX/ebvePLdQPTnJsBT6qFY+JP
	 fAhIwRw1Ayb9zvhx8/fqbpmJne5C7pB3eh5NqBOc8v5oi5XiRrRThANVCMIrZUt3Cundt
	 M3R970Rx0FJkiHJnJ+uKuY++nQxAGHGUBTiNVbwB9r4rdRo4z+VSnvhCOx9DfibawIYF0
	 cyuIhchxtSh7l2c0/kXzc3zaocJth3lCKXxWqGUzcddi1DqQEAxZNbMqCdXBWTwCZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:To:References:In-Reply-To;
	bh=TYwsYl0jzPqcd0twSuiLSZhlpvSargcAOjkAcUbQTY4=;
	b=U1kgwesjQTce2EYo7mdPl/kIi2dBFCZdlqRlN8MakQIKMLiyZ6kZKuPVQ2Ov1wShy6TR
	 XIEpQ/n8UtvqSw+qfZHZqV2SvjQKGLjd7bv5QZREvONQoByiPVjoYFfx4ye0HHfMdDzz/
	 VA1SU+pjHZZlYml7XhZ2XED49LZxvedJYWtLsb1ivrb7UFY71AdMoQdubQmBXsfA/Yf08
	 xn6adA0Ygp7X13H7iK/soNtITidXNXzWVqtr8v6QMatV0wMXE1dWG92Q4ReP6wbNI2pAC
	 BJ5o+sANJc7YgfY5mMsuwy3atI7IFUCBDysZYt05hPDo65NI9/V2mqr7epFdCLwo6dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L2qa+5ET;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E255C60A2606
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 09:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E255C60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L2qa+5ET
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so43151575e9.2
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 01:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032315; x=1796637115; darn=lists.linux.dev;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYwsYl0jzPqcd0twSuiLSZhlpvSargcAOjkAcUbQTY4=;
        b=L2qa+5ETi7Tr1ug4eM3zU0cIKP+Sp4AAN6s9rSxKm/yI7N/NoRlgJvwFpCheQPZ9/O
         YGUDq4/HOfsuKKo1tHLt+q1w2yJ7vfFJpzZ2XMFxSdMftfUnBa9mh3/TH0AsHljF8RhE
         kIiqIoHVTmjHWs5IfW/bbRvYBBE6VnkkdwgpbCAVzE3RkSWZ0v9ffTkieQM+i/W72STN
         iSwQ8wWtCLzXZmgasPhqC2lGG+IlYy6hWjNy7Wf8FqCDl3/Ecw5VPUtCA7aiZSiHKrZs
         cJjBD6vLTL4A43sdiBf8nol5sY779XbxAmy00UV40d/sr04lqwxwQITv+mgQFX6w3eQd
         2eaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032315; x=1796637115;
        h=in-reply-to:references:to:subject:cc:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYwsYl0jzPqcd0twSuiLSZhlpvSargcAOjkAcUbQTY4=;
        b=aC8RF6phWipCBsA71ABG0+OF/idA4FgMErMfSvzU83Dcn6TY4nV3NWdMNCy3KIO7vf
         QZMi/rY0E+ViEvc915CGLLBo32A2AgnBmiBppcIlM42+YisfdgdWizkOdvN4AoV/qPaL
         Q2ZoEiDkcT1Dxj7/G5gawLVjXVTTGFep7d8ic7EBO2D21qzPBhHrNrG8kK/3SDhuvo5f
         ow4MpqanyfWAafXqwdhIJTHy4T4isddE3zFhqupDmZe/4a9NCAa0h0/JUnjllNqwKDMe
         DUJhgzCaWnpTeMAgukPHgW/Ie8rlzkR/7+BdwBzbk3U2OGwXZEMbP9gS6Pzve1/ekeZ+
         P3yw==
X-Forwarded-Encrypted: i=1; AL+hErFhBSXuhV6z3Eh7howIPZfVKB5HlxyeNwkSNiyOHJ0eO+C8pjxTJqNH85jy5MjVS4VdJlUxStW8UugmC1kN@lists.linux.dev
X-Gm-Message-State: APuU4Z94F6B1Pb38SjqCBNeicp5UOnTJ+ypPmYbJd8JX+kuM+V02KAgr
	3qbkeqT5AF4xxBuxV2rWnjoijczE2j2OnjUK5+hZv+RucRvYb5E0Y6iELNa/SRFfm5M=
X-Gm-Gg: AZFdTZdng8dUNlK9OyPZz35jTCHoVByfU7ltvUAKyJVNgJaecrG8RTnMGRaJ9JX4jHd
	lOS9grvItjO54EQfFRxLWvpNh2wFFATRQQ4uSiwnzcXm+XPSk7T/rOaIwxmrv0Y7Jc/aAlxf77B
	fqhddV8W/j424XddIHZdbbzZx12m5lo9sUistxHPDffAPGfVdKDvd7rmJQMbRKyKULw710m8hxX
	JaSauhDK7FTKJTPDvybXesOyZIZB22wERl98OGdGXGzRPMLcKTmDPimvN2b1yjeeqbwNo7NmqJ2
	QhtccSMRctYnAI+xCM2t87b9xIiYDTNNeCHvxY3oWwtt1erxiJflye+NH0gODLK7hkuAbxX0X0v
	tDnmf6vOEVDxtGHnLJ04j++rJmhnt8SY78ZB+mPuwXqIvdIm7Jc/uhPL+KAzfWngdlZV/GKtRzX
	73B8TShqEtuUuyy4R58csRTdOX4bE3VX2EcajpFlFo49L30082wbyJImh+Bo6lqvgZEinrne6p7
	c7I8VJOUUeYV/52E8ERitNnC7xAlhJ3+GGTQTCSS6yhmI1XVyxw7QXuuGrNKqmuGMV5P3jwO2Gx
	EPDhaOVKSNVACvJfMjpvBA0082QV5g==
X-Received: by 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr657138075e9.2.1796032315242;
        Mon, 30 Nov 2026 01:51:55 -0800 (PST)
Received: from localhost ([2a01:11:8f11:bb70:17d2:d825:e2b8:2e8f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906cdcc1sm581122105e9.2.2026.11.30.01.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:51:54 -0800 (PST)
From: Rui Miguel Silva <rui.silva@linaro.org>
X-Google-Original-From: "Rui Miguel Silva" <rui.silva@linaro.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 09:51:54 +0000
Message-Id: <DN8GBIMO8WM9.Z1KCPU00354G@linaro.com>
Cc: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 <greybus-dev@lists.linaro.org>, <linux-staging@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] staging: greybus: light: use sysfs_emit() in show
 callbacks
To: "Vaskar Kafle" <vaskkaphle@gmail.com>, "Rui Miguel Silva"
 <rmfrfs@gmail.com>, "Johan Hovold" <johan@kernel.org>, "Alex Elder"
 <elder@kernel.org>
References: <179592911275.2222.17091269596651467903@gmail.com>
In-Reply-To: <179592911275.2222.17091269596651467903@gmail.com>

Hi Vaskar,
On Sun Nov 29, 2026 at 5:11 AM WET, Vaskar Kafle wrote:

> The sysfs show() callbacks in the greybus lights driver format their
> output into the page buffer with sprintf(). Use sysfs_emit() instead,
> which is the preferred helper for sysfs show() callbacks as it checks
> the buffer bounds.
>
> This aligns the lights driver with the other greybus staging drivers
> (gbphy.c, loopback.c, audio_manager_module.c) that already use
> sysfs_emit(). No functional change intended.
>
> Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>

Please look at the archives [0], this change was already
submitted several times and dropped.

The sprintf is ok in here.

Thanks.
Cheers,
    Rui

[0]: https://lore.kernel.org/all/?q=3Dgreybus:%20light:%20sysfs_emit

> ---
>  drivers/staging/greybus/light.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/staging/greybus/light.c b/drivers/staging/greybus/li=
ght.c
> index cab02b5d..2689f9a7 100644
> --- a/drivers/staging/greybus/light.c
> +++ b/drivers/staging/greybus/light.c
> @@ -173,7 +173,7 @@ static ssize_t fade_##__dir##_show(struct device *dev=
,			\
>  	struct led_classdev *cdev =3D dev_get_drvdata(dev);		\
>  	struct gb_channel *channel =3D get_channel_from_cdev(cdev);	\
>  									\
> -	return sprintf(buf, "%u\n", channel->fade_##__dir);		\
> +	return sysfs_emit(buf, "%u\n", channel->fade_##__dir);		\
>  }									\
>  									\
>  static ssize_t fade_##__dir##_store(struct device *dev,			\
> @@ -220,7 +220,7 @@ static ssize_t color_show(struct device *dev, struct =
device_attribute *attr,
>  	struct led_classdev *cdev =3D dev_get_drvdata(dev);
>  	struct gb_channel *channel =3D get_channel_from_cdev(cdev);
> =20
> -	return sprintf(buf, "0x%08x\n", channel->color);
> +	return sysfs_emit(buf, "0x%08x\n", channel->color);
>  }
> =20
>  static ssize_t color_store(struct device *dev, struct device_attribute *=
attr,
> --=20
> 2.47.3



