Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192342;
	b=fecppgO+B5KxU3M+I6Cmc2NMkfN/ZDY8GtrX/f6g6UiIuUhynEsONbYMItFEQz3A8htL
	 yM+gi7GLopjWLYtBMrp6Pk8L9Bsgp3gRxyY1HGZ3Raa/W+/VCjXfUshTTAzb1mo5A1+lX
	 0uBgMRNNLLb2R97Sd5LPhS+ChEh6Z/qkjdEGiPxzO3FEFJn+s5v/au9df6C965b7kj03n
	 n4Gh5n1wrNZCOltj9GBToYZuprjxsaje/BMPwohKpg5NhhDSvcdiaMk2q0tz8jmc0+vae
	 tehpyjDMUOrCTixP1ESNjsIiiwVgZDNX/7FAQa5YHUu0EDbDU2fCjUpLBXFqc696dNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
	b=txh+aZSA5/tYJmr3Q/vFDH1k5u3Ty6dX2utuFbc7u6HeNvH+MH+rfQXSLpLv2or+C9hW
	 lZFLmjzKFbdFtMq0pNMsxx91flnP2QmR3XwPDwYPq/OEEw1GhIxM0YuOxTF3h76DRse7R
	 kllOiz8yggf3m3tUs6t4GASk+IfJCYTpkj0SEjmGe0FKoydSbrOuOyLxi5CiU5Nv7tasT
	 E8w36jV6TrOB5zJdOQ/4dh9Yb14XzKr8MDAGmMew95xU7xvmgsschItraoN+8k6A2vwgj
	 s1IIc8mI/RdDGurI1+gUEz2DbxIlXpvlFCFG5GFYl1QBEyLH+P7ZKGK8huhPZdRbspA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuuWJ0md;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482B5606A327
	for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 20:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuuWJ0md
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1995640f8f.0
        for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 12:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797192340; x=1797797140; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
        b=IuuWJ0mdzZUMzIz2T8wy9zo901YgLeZX5Xt4ISO7kNtZ8/fCkrlbgSpBbRtbEWaLQ7
         Txr0DdTIdlk+gSkDu68MsDxi+wW+0EnCNeDIaP/SnVyNxqaqBiohLc8LHMCGF09kV3/m
         ld3XpO2aDLoyO8f8uxP5t7NBX8auuELHxMtfP7Fc4jM1GupiLIg5hg7OiKOLI/SWCufK
         LnRG+5A+tF/GrfiCAhjlQyDhdtKIgIeaG51caQZtJx98FGu0YWJOi+nzrbgVkk05++YL
         RVW5Yix8QKdWH5y95AyXEvmEAFR9wdHYNEZkVEdsfb5IMXc8ACYpx+WtnsO4bs2wNbAn
         l10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797192340; x=1797797140;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
        b=llZD+GX3xlooO6eHsk6UPykYS+TGjc4GJ2kYuXi9YAOp1c5IC8N58UH0I+z4yfBV1N
         pW656AxMHm21L4CuvNhgsSrc70rmm9Ue6bHc3Oe14xbFdi/lrnfSA8T+YTm9wSf+zsg+
         GVovBajf9DlCn/3HA6evjWhDi+aAkAeiR66uAJCczsk05xacWXpet3zhqsV++4XywiQO
         DUGaRgT4h0S5hZapsyWA5xT+oHU8Sx+FEFHDOeUgU4boBsUFLAluzC24/2vLY8sj8Ywu
         DsRQwVJGCBqbysJKb5DoG/iVgSKi90nzjLgltxlbVdnuvigNBmXcHHITOMrYB4ps6JYQ
         qiDQ==
X-Forwarded-Encrypted: i=1; AL+hErF61pcbkANRz9sy1Uhz2qO+UBwBOEVI56cob5s7DH65CTelX7YOI4PaOenarcuxTqDVDP3PiOKZIQiJXQ4V@lists.linux.dev
X-Gm-Message-State: AB4q+uHWwY5Iq+isWdbC6NMGX9DBvpUlqyOibqtmkQcHWmGu4pax10Wo
	f3zFx5oDB3jIGLKEUnZUu76AbCHtQsIUEAX5IAu8GIUURfXvL/HvIZIf
X-Gm-Gg: AZFdTZeunh7epLTM9vxmMyo8Ex9f8BtKLOn0qtpHskQdnOy2UBUK58GIXJDDc5LbDNB
	p7RVhu/sGgwyhSU8C3UXp0tFsfQYFgbpdrgluJ0xK/u/wx+zG/fvT3T7D5vPYZlNCBC2U7Dk87F
	Yhgx3cCj8QQDdE8buwXTZi+rlQBxLvIVHbVz/QhowiLu9uEd3TJHvz70K9W9GLX976ePJa6t55c
	zrKGLHx2VfT7bpTEfa2BFhM7KRY3St3UthunGtbErWTS6z84k6jFf6VoVPLQqqUoKyGRFfoDtlt
	4EfA+sr4r4k08jpYsdid4Wl+9C8XQpW0gPjIiLb65xMpGGJUy0qO2RzAE4zoluUAQc45FMtgzU+
	N9R7z+k7ZJnV3fxibayQQw1OC309IE/aN7oF7cegqeGZpZSrRoXGKySWNzXG1g/IgiKwaQkGVLu
	OyIlbXMr13rMyp0MVZFInh5C99Wpm30WI2s1SfKdfOOz6xJhu1NGYuRxs9q83BDHc6zEpM9N3sj
	Yqs2RrwaMcTzGZAo+oMZgxOaDQ8MRzEjgsye57G6eBSs0geepnETPBFckdzjtdrI3eV/2pqZ9RS
	DQEtSMs9fTXQ9h1zIg09TnUC1hWpisgAK94JzIz5/CS9ai2F50S0kVXfvYJIgpZLXii/SjnVbkc
	/NBo8hZnxlIlKcDqbFAO12ONJFG2XGPFRZ/7M5i5onJP6hDv2hlFhmRKaeCLHyrmzF2p8VExbAX
	6wL494bWmWEyJ9Rw==
X-Received: by 2002:a05:6000:2210:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4e55a2125a8mr6438382f8f.24.1797192340467;
        Sun, 13 Dec 2026 12:05:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm5884065f8f.8.2026.12.13.12.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 12:05:39 -0800 (PST)
Date: Sun, 13 Dec 2026 23:05:35 +0300
From: Dan Carpenter <error27@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <ax76jzT9b4hV8Dc9@stanley.mountain>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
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
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> @@ -363,9 +363,9 @@ static const struct spi_device_id spi_ids[] = {					\
>  };										\
>  MODULE_DEVICE_TABLE(spi, spi_ids);						\
>  										\
> -FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids)		\
> +FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\

On this one, why did you add a ;?

Be a little bit patient with us.  Normally, wait two weeks before asking
for feedback.

regards,
dan carpenter

