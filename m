Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423998;
	b=4BmDueWdkt4JzHcKjdwS3vXrvF3lPaHBOXqNpEb8L+Q+IAXu0CAaWgsiGLQoTj6SlX9c
	 TfOBFb3leEgOTMUwxSnoV4tYtg8RaM0OdzGKQ4N85zXJwtb2n/0PywXLCdAt7rNq1Eoqx
	 XfJVQb5JOiI1cjPdiGtXVyD6yAAMUFptogocxwQoEkQxzbpauntS58cDHxKKtWkPn/9at
	 Uh0BdpmnmT3N1XkClTjjPZH7Pu5JxS48f1xznaiLd0EdjTIAA1/caLQiVpyZwRISwUB1Y
	 HXrLaowKQl06tObuwqbgm7km4Nqj1wAIU1k6FPBlqZ0qz3aggewK67SykVtitMAgoOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T1cumo0Z0vsaCMaf/4QVPz6gznHoa5HjKFbCCi9N0yY=;
	b=S/5AwVROUmRd9CpJkRDUKiD84ELqteYs0WL6RFe5qnmv6dcItbZav9xJbg/vSQER/SDa
	 dTM1Vk4F/O0Hw/6fNNKM+udxyPnMwwQaVbEczsTgueNnje812H2sCOIVOoI2iHDq8kqlz
	 O39lQpDKUpmgPQKDqn9tCUp452LFaiaOKyBVxAtj+M7zSGZ+y9jaZqbfDq1u+7RyclDNA
	 nTw1S1oxxVKG37pZeC0akeisZWYEoGWmrHdzhYrB1q3N/l342Nj24IXrf5HjsPIFueLET
	 83iHe3GlR5GAFYQnLW9CiFP/LivyGqi6xjZIOgXWHxcYUbxWQm1M224nhE/wfe7xtug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqCwkHGC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99A8606A68A
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 12:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99A8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqCwkHGC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1334063f8f.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 04:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423995; x=1798028795; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1cumo0Z0vsaCMaf/4QVPz6gznHoa5HjKFbCCi9N0yY=;
        b=gqCwkHGC6M2w5jQOE2wAUoc7oXIep6hEHiHzh0XgkFw7Bth2eN9daUE611O1pEyTNn
         yld2Orae//u5p1lBUyJhfxbXeQpcFcExKz235WrSyNS5gQpZaaThfGzqvkyP+GDIZA9x
         nrsj1pZIqq1tL6/M3se//L0UrOSW0Rwxe2qpJ8EOlu0pi6iAYyetH8URvIK0zmGZZ702
         8fsY4o8cr86HLhi9z6a5t9hYML5MGAEZK+q9+fD95YKs9Fk/C2yUZusP0LanajLLQsEp
         mjpF2T0yYSu+PmQOQKV+xWvCg9hnroK57e1mQOWy5PzdnwDkxyNx6DXkUQk57XYD8TGG
         uC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423995; x=1798028795;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1cumo0Z0vsaCMaf/4QVPz6gznHoa5HjKFbCCi9N0yY=;
        b=dhblS0jp1fE55W5p6JLDZ4QfoF/ikkDYJPVcsfXnNvTJcwM9MUGzEqr+hc1SZQB7xJ
         axlBYCkKNH85wtcGbrRG/pFNe8G4nv1oOlKetgrxNHVTwS7am7vg7QdsKjF5dvqDJZty
         EVy8VFhxya0otefbyOF3IbwG7J/AG7E9BlbvW2lWfJmGNcfU/d0sHkfwIL/R9g57QcFD
         Qdagb0K7rbDjdp4mnhOVuthrfOQjANG3HgjK11PmxPf8t7yarwJp/LloHyg7/TNrh+yN
         drGu/3lyfyAz+fMTjOQgoUezr18hefO+vcrWin8iOX4BYJqWLewkwZe5EVuJZPRgHIXD
         DYOA==
X-Forwarded-Encrypted: i=1; AL+hErEKtfw478UKb+GSyNRRPUO17jEHUfxmYD1oaCRFd2qLqOPR9q61W6s5Go8caCWKaY6h28TgFmtU1U+4SOuw@lists.linux.dev
X-Gm-Message-State: AB4q+uH3ZZSPPYHFCkyAZ0tbfxA4KKEDFUYxEJO3bKOrqoBTdSVgM1yx
	z2Q8EXa3dsZ+zClmJmO9p2k2uybCGDlzmO69vbork80rdW/YcBnX4BUg
X-Gm-Gg: AZFdTZcbYX/7C8a55KzOJF9YBcqaslQo0gTsjcKiXF21lejxS/90wRltPiUJHia7gBP
	CDJOroUcEat2Ubvv6cnffzASP0wLq/8Z8XAfBMU1PSVin9kSFfjbemLSKKPgLW9YXZ52J3KCNNs
	GsAXvE9f/FrFpyQBcQAaz60Ces1Z+GYyeTzZoBBnYXeXS8p0ixYQW6jwBFsse81W37Ikn2F/crG
	Ydl5ObJPzp4wZ669STElo8HH4vqgRGGG5NhGGd2AwhOl1VJBaMyAhsFCZdhDO0pnrG8Uf8a1xuV
	naoHhzUQtdxYKmcj32ysB66JT/MEKMan6ONL6/qT32l2APt0H1nCOCio71asKFz+WDhQWqzAWxu
	S48XMVjliJXR+GYOW8/BNUoUgXgcrGxe6Rf2gY8y0wRckcAn7JidtE2Hn+ETLDZPQzl0aAfZuIA
	EsDpVcQa7+OKpBldZHhatvSwVBzxxGOVzV6VCP6R2Zwh7fOIpcNmV6hYgJOOfmCIGpepjda4lRp
	CLhYEK5uvetiju24qLt2VGgrd0JZpTNF4fjUVw7I0vMxO1u+q2kl1s8i/zTDudQqcbJlLwIb9ni
	QwGZOv9bm1oGsgcHlQq4+HR6mamy0c9JYbbuQXG55//zrvvzhRzX0nyLFXmL4MBnsPebgtXZH5k
	p0Q3NW3afcGiFJ6xLuBBH5OPIAQTzD+UG+aKM6Er5AqnN6KHbg7ze7Tf7Yk0rqoXdNwFLdwF91i
	nNsrPfH5Wbcrp7dg==
X-Received: by 2002:a05:6000:178b:b0:4aa:842f:5f78 with SMTP id ffacd0b85a97d-4ea7de5ef81mr3763441f8f.46.1797423995251;
        Wed, 16 Dec 2026 04:26:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm5651567f8f.59.2026.12.16.04.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:34 -0800 (PST)
Date: Wed, 16 Dec 2026 15:26:30 +0300
From: Dan Carpenter <error27@gmail.com>
To: nihil-sum <pxyforeverlove1314@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: Re: [PATCH v1 2/2] staging: iio: adt7316: protect chip state and bus
 ops with mutex
Message-ID: <ayKDdhCShSnVmU7_@stanley.mountain>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
 <20261216111122.166865-3-dylanliu050903@protonmail.com>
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
In-Reply-To: <20261216111122.166865-3-dylanliu050903@protonmail.com>

On Wed, Dec 16, 2026 at 07:11:22PM +0800, nihil-sum wrote:
> Add struct mutex lock to struct adt7316_chip_info (initialized via
> devm_mutex_init() in adt7316_probe()) and guard all sysfs callbacks,
> PM suspend/resume helpers (_adt7316_store_enabled()), and the threaded
> IRQ handler (adt7316_event_handler()) using guard(mutex)(&chip->lock).
> 
> This prevents concurrent read-modify-write races on shadow registers
> (config1, config2, config3, dac_config, ldac_config, int_mask), torn
> multi-register LSB/MSB ADC and DAC accesses, and interleaved register
> pointer transactions on the I2C/SPI bus.
> 
> adt7316_event_handler() runs as a threaded IRQ (primary handler is NULL)
> and no code holding chip->lock waits on or disables the IRQ, so locking
> in the threaded handler cannot deadlock.
> 
> Compile-tested only with make W=1 C=1 drivers/staging/iio/addac/adt7316.o.
> 

Why are you doing this if you can't test it?

> Signed-off-by: nihil-sum <dylanliu050903@protonmail.com>
> ---
>  drivers/staging/iio/addac/adt7316.c | 113 ++++++++++++++++++++++++++++
>  1 file changed, 113 insertions(+)
> 
> diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
> index 86aeae66f5af..4336af6f46ce 100644
> --- a/drivers/staging/iio/addac/adt7316.c
> +++ b/drivers/staging/iio/addac/adt7316.c
> @@ -17,6 +17,8 @@
>  #include <linux/i2c.h>
>  #include <linux/rtc.h>
>  #include <linux/module.h>
> +#include <linux/cleanup.h>
> +#include <linux/mutex.h>
>  
>  #include <linux/iio/iio.h>
>  #include <linux/iio/events.h>
> @@ -180,6 +182,7 @@
>  struct adt7316_chip_info {
>  	struct adt7316_bus	bus;
>  	struct gpio_desc	*ldac_pin;
> +	struct mutex		lock;		/* protects chip state and bus */
>  	u16			int_mask;	/* 0x2f */
>  	u8			config1;
>  	u8			config2;
> @@ -216,6 +219,8 @@ static ssize_t adt7316_show_enabled(struct device *dev,
>  	struct iio_dev *dev_info = dev_to_iio_dev(dev);
>  	struct adt7316_chip_info *chip = iio_priv(dev_info);
>  
> +	guard(mutex)(&chip->lock);
> +
>  	return sysfs_emit(buf, "%d\n", !!(chip->config1 & ADT7316_EN));

Like if you hit this bug, then you deserve it, right?  "Ooo, look I
worked really hard and I made the file show 0 instead of 1 depending on
the timing but now I have changed it and it shows 0 instead of 1
depending on the timing."  The before and after have exactly the same
chance of being correct.  What's the motivation for this change?

regards,
Dan Carpenter

