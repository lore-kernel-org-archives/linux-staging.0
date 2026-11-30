Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035684;
	b=Ic0MyxbNkN3h65USP3iAyyJ6Q7SYJjLCFoPsDfvcBvP5NrQ2FhQ/VOlftMDhRRT0Klhu
	 bYRadT0MBkyXVLQLfo1eFZ0WIha+WratHrM2zWBUNKeqD0fpp1T5SihksjbqQQ2y8U3/n
	 eh2ZTfwXrKyEYovlZghb+hBcxprZVyoBE/vDz/zCaCWhHJxXiN70Hx2fsQ/mwmk5jbzr2
	 OF+yrhIYdYUey/fajugfZLBWZVNRHQI3fk9+Dp9bnDaCFQFn6bbTc80qA8ZFGvJosc6vD
	 xFC72CFfFeRwrSU2AKcCrt5LvrpE05WkfBscoUjwbjta+PvgHpth9behH9xiCUgRfog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
	b=wwZFlfLRGYBAtHIafNXWFKQHzvURgULhSoGtNN7HcqAH5XvsPHUVRAHdtunzYJxUPM/s
	 lfFcqdGvhC8rLqiOFQN5u2Unqo1dGLWcwKDX5qab1IdwgksBneNDC3jeJ2oXDg0oGRAit
	 5/192yDrfP/ufJbPHvXUxKlI9XLlYmQJiVQonFtYuO7aHLFAzJHh5eFLp0E75hbRkB/aE
	 T4NhFDn3Xn4Vh6fkU/hWABSF7GxPq7RWyEDaL+NjoAWuFnCTB5WKhXGV5DBbnc7fstxT9
	 Wi+TXyjNJTod57ln0hTy0JXvGRj3yx9BTgK8z41X78cCXfO60DwdnJoc9Pr2dLj405g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/GxnSiU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E71606A325
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 10:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E71606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/GxnSiU
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67da69e7c31so11274748d50.3
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 02:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035683; cv=none;
        d=google.com; s=arc-20260327;
        b=Y+4cX3iqHTY/HGFVf9R5hcJ4PQru3CnomHiL9I47ygzrFEPHSXnXNJiclugrZIxM9l
         sHek23nWQv0Rt0oz3cSPkvtJmLaYKQarsB1/Rot7H4J0GjBE4IDmY/IRNrbecvck2N7K
         PDhCL+4L2g/WZWb5UnmtW8C2Pdv7w3hOB6+Lh/MTVEGryoaFrD2ogaDthQmDwNbxegzd
         PDmzb4/HNlWhZoHtTn8poRxPTF8JX4aYlNH9CTY5QaC4/zYxu6dCco8CvRT+GWL81hs2
         W4hqqphKAk4+FLeBXBSoDptznLf/JykP6+7pufnhTh/28kOsRvIXMNwng5rCEhH/Tsmd
         qJUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        fh=eWMOckwLD1dyuGHy9RhdubKQJ8sclUItWuFy10VV/Xw=;
        b=RfWXebi4oBlHwI6cmgchQiyv933vY3MpC4FmD7xwawxp7DRhsHq8pN22UDgVSzMo+x
         SlvBxmLyl2QBfnAAg1xyT7O8heTPARZHyk/kS2hyrcjZ26+srCnePCyw9cCmhETjDAuR
         gMyxyErkP9754bYpTMRO5+gbLgmK29Gak8eg5ZNEolkdBRrZLr0z8G3XQdEGvU2dHDvl
         l+tIZrxmeg+xU4QuVizBGNQ3UAL0dqvchpRXzkEj1IKZvuLhMKjikDaZrm1ut00LIXny
         Z8FCtlIz6k15Y7PUGGHTVicMTc6ssamoh+tapXe9U2RqyPvRiXOucEaKtr4YVwCx2PyB
         Oi2g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035683; x=1796640483; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        b=l/GxnSiUG0gReeMhfGZj0DAkDXL1QW8Cod56S9iY4YwSx7jzBFkfnvjz3nK2Y0WEKU
         n/3sIh32zUSyo3LCSmBkXtHGoOANOvleA1Tc/BzepttyLJV54f0Amx2FxuDQMtjDvFJ3
         gJH6jxrfwNwu2yLFHEl1+EiVSIk2DHZCxN5B9tEjcWwvL0pTEWsnRrHyDXTaGbzh68W7
         ZvRLn5PppEqG0LUF1B8eT8/8fEogVOv8rSGjrM+nbKpaiJwwYNoxh1CQfYfUWmAvtUKx
         ynPfrM2+9ekgv+0j48TDvr6C9QxLd5if56NkLWkwWNpWYciJ9DWBk+1JWpXBkyYrS3mq
         2Zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035683; x=1796640483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        b=HxHyl4HASk+XWq61kaBec9CpgIlJHiOJTIskS3fX/ck64II1yU0+2gDbRAJHjBqtm6
         3DD8dU4seCpu8DA7nES6ZgWdGwyH+kDfphXNV5KzZuutTmxRBLWK96B5kXgLT6jJnLMZ
         RsrGRRequGSJcY8NTgNOkgL9E52ttga3Y5h1h5W9uc8sPutsy8OPlmUwEt/JGQvuQE6p
         XFsq6SQVqh66LEm45ekKxXKm04b98pSD3fEinFtuCKVdMrZ8AWszUTrqTod3P5dnCJl4
         jPI7Q+gf6HvfpqQLnLU247MafgAJDoQEJUa1dL3Ip/0Ymym/C9Ed5vPF62z9UXICkpK7
         ZSrg==
X-Forwarded-Encrypted: i=1; AL+hErEDR86X4sNz3UWMnVXGCsj1b1iGNAsSG6RxPNvTh1tvmAx+qI9ct2RwtkbCBpG7KxSFPqvWit5JzfG5gGvg@lists.linux.dev
X-Gm-Message-State: APuU4Z9+S3hgsAAZpy4ud2U4E/fO7LSUy/qNzOH1qODOmkLTLxeceF1e
	nYJKe2zmosvuSPyHRlpOj7LvlIX/xEY8mmIRVpPYFZ3wjuRIO8Xi9apxW9+/EjX+MzrC4h0eobE
	zNHueeYn5D+ExMmZmJPIn0ly2FfWl/3Q=
X-Gm-Gg: AZFdTZcWNvr1oQf8XbrWKcLLi8FU0oLJCEXbtI0RgokedDS0nU3k1e8EXEjcFWZVyLl
	bdZRA3atH9Qd3aUh8Qwalk6D6gVu8bdC+vqjAR1t3KGzAuOm+wFUnB84CyZdUf/wcgDp0h4YPY3
	qIH7fqJl7UAC6TcKW9XPc04+k+OWWnjh7xzgN4c69NGWDRl1cRINCPSrUtBcExGxggDOmuSHIzj
	AiW/md40jTahOUw4HRppTIvkrWqkCPEl474eWHurQbK7k2jnXLARHN8zfNnuIIm9FNPGeHXdWOk
	cYC822EJ0JmR38rx/hwI7IdaW/itMAJ6LeiGshf7dwG3Lp0ORqjUYC/m8jhYNYUIkOQk9CTesay
	04ajJqaYdHw417NKjQEPLQSwnyakozMVkPZpQcgqMxuopyYfNHDBvYqX/bdIU16rQ5Qv+jaQfjr
	hPOL2SQmCbcsS3lKSGLi0z55gls1W42N1kED6KQOnuJD3ZZLkCikLJ/IbRNTIlPAdDOpr//LmIc
	0mLKcar6hQyh/a6IHFwelErZkpNcPVtRAWGxlwbGxcYIL+R/peHuJY2dhz7dYznN5GaAxxvpqjO
	cqU1FGuI
X-Received: by 2002:a05:690e:419c:b0:679:f97f:fdf6 with SMTP id
 956f58d0204a3-67df448c769mr11535840d50.66.1796035682939; Mon, 30 Nov 2026
 02:48:02 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128160716.8753-1-antonio.arias@gmail.com>
In-Reply-To: <20261128160716.8753-1-antonio.arias@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 30 Nov 2026 12:47:25 +0200
X-Gm-Features: Aa3M54pbgKSh7gAHi1qKv85CywWXAAYH8zG_lsHcjEhb8MSuT8Q_-GwH64Dlxj8
Message-ID: <CAHp75VcrWc+vZswb9zn=HHd8i5s6R7r3fkjqyuobYA0AYviEvg@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: Fix trailing statement.
To: Antonio Arias <antonio.arias@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:08=E2=80=AFPM Antonio Arias <antonio.arias@gmail.=
com> wrote:
>
> Fix checkpatch error "ERROR: trailing statements should be on next line"
> in ia_css_anr.host.c:35.
>
> Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
> ---
> Hey, this is my first patch, I appreciate any feedback, thanks!

Nice and welcome! But please, study the linux-media@ mailing list
archive to understand what's going on with this driver and why your
patch is at lowest possible priority if ever accepted.

--=20
With Best Regards,
Andy Shevchenko
