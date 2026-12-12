Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080364;
	b=E38EQkeZN2YPKYcY5OOJWcr6IqXgAdPLor1RaJmuB2rTUwoL+Ew8qfsyUlyCvzwIhgdU
	 CYj00LlF86VjzRGsOkwaGdRagJNy5WIdl/2GcvJdwQYhO+9A9uN4fukZ+d81sD1/GkLq7
	 HwwIirLh/7tfTysE02DuTDJDbCoXjr2M9H+efnEFdOFZqYSOWEUJ6Y53mHKHJAnqBb+Xg
	 poPBiPLL+y831suZQzeyPZ/bG+QNaVo1FHYNhFuoowZAoJwOz2wi+O13fj03kFnocPik0
	 po4AiVGsKimSOxvG0zgfir4rjWBT54tyXli398HLydOD8QdFf6PZYTSP8mxXw3e+yWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
	b=IZ7gjML/B1NTdMyxdQtcNX6qScsyOAar2y8sW5d6F6pU1y1/UBuXxI6P3CjEKMK2AEiO
	 WEx2G6QIoEhT5ohZ5+jEvQsxgwlJSgKH1tQ2SVikY0r/zbmDdqMpI29zu/ETIxcdAADxY
	 MJvOiT2vTiRIeaBsWp9LDmP9oBvizD+WzOsFAiPLT3iEeYeoCRQm56SDeZKiZ8uS05hNW
	 APc2IAVRpado1tioZbjiQHp72dZvwY0iXMwTjAFUCbbSkgkUv5pDNkBAmkPFpFLJDjrDy
	 5JX36jZ7uv99tGiMEqVdnwlUhCJk8D/YtzIkr+W5cuyDcWcY8Kk0quVaSy1F4K6xaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wpXmaUH/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5A1606A31D
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 12:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpXmaUH/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so9539685e9.1
        for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 04:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080362; x=1797685162; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
        b=wpXmaUH/oscrxOFDUS2r5YV660Cds1NuG+1VUocx9ZQ8xwsVEeXu+CAzujiPEyYTYY
         575RgkHCSUenF9F4hO2lsotk5wrz9v6IgeFsbfrn8Sg1yN+QZDFKfp/LoNrDkah6YEFo
         OcUhuDIXqurYvPWFvLETBottV+cK3HgdGXPCflXZ3G2TgxWnX/mN88FyV5rFZwpQjAlh
         ToTTVJhtd5glwIW2ebpGe+1ZAkChwieKhDC+0pG0bNhPYRlT/BPryuBqir3KqHjsXIES
         lZ2uLtbGS6NdE+xiNI1UuK6VSIgHr0OGDnxwNxjUiQWZRuEmxCB0AKYk6xF4udUMlI1d
         LMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080362; x=1797685162;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YWpGUJnSqv1jaz3O6UnYWUoYtnagVVg7Fpj4tVQpy48=;
        b=F+Wtg5Eawv2G19wGAHyXABfPJrUZJa2N/xXpMwao8U1MUlYs+XqbekVdSfBaUpBXkk
         e9LgIk+QldkLqTX2rR7jAAZS7LWe2k5UKnUEx6CIujoI/xPnIOxhigWvxoixOSceq3pc
         LWzSgE+lsZDf5kpXlsxTDe3MDbfa3FXMT+/tv+XoFiqaZMssNXR0nVlj2AGWe+niRd/9
         +oLGtCsAb8D/0eEX+9kIwEFj5niO9eU0+gHzlF8nhFoVQrzcLeLBc4j+vFVJisF8gaa5
         WhtBapo3fQma6aYLpnJCn9pBxNRWry0jW2BDLF4jWipICKDCZ05qOWcR9i0NoyKgaOif
         mJFQ==
X-Forwarded-Encrypted: i=1; AL+hErFi2ni4NvaZ5TMI/hnoGoT8WzCZ/Uj7oYk10r1H00gaoEcsdm5J1gWfVocXwaBCWJc9V605muwkPM21pDVZ@lists.linux.dev
X-Gm-Message-State: APuU4Z+u/wA3GFVXP7syXU1lFBwIhVzRyf7Ui+FJrHHb6iCb9OmlaH8c
	oJEhhOMdJlFgow47E8FG2CoWheT81SWWcR+KUUcQ8tkU9og5+l5oijms
X-Gm-Gg: AZFdTZfHfopCV68+ndRPtbgDZ44pxx/ykIOTP5fA9iKDVX1mB82tW5kBsM2bXalwIjD
	GVGbTKSaDBWqnhoZgMSzTGrLrxbTFm36A64xW0DPuAEoZlhLyesWBIQBDhBgXYHoRsd3fjf/D9B
	LhG+eL7Sx7m31DejCWKdji7K+DHVX22liJhAfnoE95Jmxvflsw/KEDNaE2BinuLBT8wTQWDJHeL
	aXpCXOh8ebhYJqDsk2AzbQ8NcaiIB+JzFEANSxCuTyxKJ6UE1RESkPmbW7J6ey6mxkkVKC/9Tex
	HCbVmjmefbNfHSF8xXTQSXRn3h3PP629OwkrsetJVk/lwNtN589/2adsM5de7vf88Vzm/d+cjBG
	oeuM5kFRZQS3qM77aK5mWBVQ5RkbKDmQSY5pclGihW6xS98A8PfSiNL4wUu/S0Dg60CWqBwI4kt
	mgnw9mxofOj0tBrusWang1W7Oh3tIPOy3tl7GM8gT0JyiFAo2IhT1uZJlwJQ8LWvYiIqcLvt4vp
	de+nMLJQ+NvCijrFMuKhl8Qvzgf0bSj9JcIqgBRSFtqlK7zd5gEB2xwKc4XSpH9MdsHzw/WGDk2
	kxH70XRtUKG1KSOkGvYa0EKbXWgcq/TXq3ozWcXSuWjoLS/Dw0sBCAlqyp3hPZxJdHlX5sTbw6a
	0rjhazyU3bwQ1NNFIUahjSSVNEXLyw4SDFSRNrA1FbHRnpWJaKdYfblIasRfx1ab7H4IAONdkvQ
	j8O57EBhAROGCEDg==
X-Received: by 2002:a05:600c:34c9:b0:4bc:2406:bfc3 with SMTP id 5b1f17b1804b1-4bc36876bcamr19250655e9.8.1797080361806;
        Sat, 12 Dec 2026 04:59:21 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm13579611f8f.55.2026.12.12.04.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:59:21 -0800 (PST)
Date: Sat, 12 Dec 2026 15:59:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: Ashmit Kumar <work.ashmitkumar@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
Message-ID: <ax1FJUgJaZDjTYu7@stanley.mountain>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>

Let's add Mark to the Cc list.

On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
> buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> controllers may perform DMA directly on spi_write() buffers, passing stack
> memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
> when CONFIG_VMAP_STACK is enabled.
> 
> Replace both spi_write() calls with spi_write_then_read(), which uses an
> internal DMA-safe bounce buffer.
> 
> Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
> ---

The problem is that spi_write() needs the "buf" argument to DMA-safe
memory.  Claude suggests that "there is already a helper function
spi_write_then_read() which uses a bounce buffers and that the usual
upstream response is to move callers to it rather than add a new one."
There are some examples of people doing this such as commit abf221d2f51b
("gpio: max7301: fix driver for use with CONFIG_VMAP_STACK").  I suspect
that new vibe coded drivers are doing this for sure.

I don't like doing the unnecessary read.  So probably we should add a
bounce buffer version of spi_write() like spi_write_bounce()?

regards,
dan carpenter

>  drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
> index 459dd7416b1d..92836075e2c7 100644
> --- a/drivers/staging/iio/addac/adt7316-spi.c
> +++ b/drivers/staging/iio/addac/adt7316-spi.c
> @@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
>  	cmd[0] = ADT7316_SPI_CMD_WRITE;
>  	cmd[1] = reg;
>  
> -	ret = spi_write(spi_dev, cmd, 2);
> +	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
>  	if (ret < 0) {
>  		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
>  		return ret;
> @@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
>  	for (i = 0; i < count; i++)
>  		buf[i + 2] = data[i];
>  
> -	ret = spi_write(spi_dev, buf, count + 2);
> +	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
>  	if (ret < 0) {
>  		dev_err(&spi_dev->dev, "SPI write error\n");
>  		return ret;
> -- 
> 2.43.0
> 
