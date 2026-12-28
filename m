Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448766;
	b=YGSwFBKBANUchhHC8YeFN3QhaW8J7hCz0SjITuul6h1o363wODVd/VyXZuuuvWA+JGI6
	 zwvgougMJGBj/cw8NYbZT3zAQt+xGhRA+C71SImzVb8CmsAQcVRpwq1mWt2xCJeHiQufT
	 Y2UG64I2w2z8KHLLv/A6I9XUjiFcUZRfPhxsL4ZS3x99aC+L7hVDofjpGrjT4WVMZPRxP
	 aVie6cnO8qpuq+O4O0mpukHtblN8WFTAzg85uEai3s3x+9wMLD3rV5i5HkzxP4ts6u5eH
	 sKLdF7pd9195mQNCliZ+IMqYMMZ19ClW/P8V7WoZlEFyIWlL0gduVTiPRpPktY9ShZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
	b=MNpH48zqV7zhfuyJTvdJ8jNHzxrfBOTuZHbLWPOsxYTwt4BYc+ch2vpKGTazWO9yMgeO
	 92bMputoFlzSqemN00TOdmUzf2x5K2Pw06hxa/KKwisHtMeLZTquibnMgLPf/718HOlyZ
	 9E6hyxxpvVHYziaSGUH1fmPLQJTZ9nIMH94qMws0hVg1idnuhWc72HDSo/VrK70I2Dbvt
	 uqpO0zQVrnuRnSzLPnHDVM5JpHrMqHFq9cOxSjArRvmWxyvNNyvN0AOFBXi0rKfXwtMx0
	 ss3ANaLjYE6e+niwLn4fqmodO1ANp67DbaDCgyXWGN9ZT/VD1ogzpzIcxxenp/nRfYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WcHw1BNl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3AA606A31F
	for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 09:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WcHw1BNl
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-6821834c848so3410541d50.1
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 01:06:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448765; cv=none;
        d=google.com; s=arc-20260327;
        b=eUWF+ZdzBiQaOM0m1f0HPI7wC7+Q/gfQARE55wXpQ2V9MBZj5CF6bsck3A6kr8CyxK
         8dcJVTxmmeg3Zb573j9l9DJg/TuT6D1vHbzBa7U6QS16C0th74SuD3b/VGSlbn+e2X8H
         8P4ICrG0VrKsDhx58CqxwDO9Z6JkggdXTb56ijGTAA7wyjxEfvvoy4WInk7h5rT4X83g
         bgrSu8ymlixjPFYmy/KA1Gj7wyXix/cL6D7AXtfTDM5FdsWsDKVfzGtJ2Uin8XKuS/vr
         jRL/1LB77r2t3FE/wZFruENefmXDvJV0DkKhS4rO2EMj3XeDBmmn7HN8iTUDBcealgzs
         Tohg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        fh=dUvz8l+fpxzhNk0K3ZFbsIs0pP6mHSq3pU7GzcK332E=;
        b=ADWkM+JHifE97AmfrpIoTx9DWLqPO37+WM5JmhEGmWqJ2UzB+hBuG78atDnlp0jBYZ
         UZ9X4dm1ajeSRxyvoXD5FNPlLaJ3djs0PeHg6PRZLuSj1NMd07uk7QuvTYbvqFHzKyJ3
         qjgLBKsn5XbIYLmnkjjo6ttmcpmhMkGZy8Vt9UvxXQ/bRrCrAZIW+rPe08IeVt5KXDS6
         24xgayj4ewgT6rJaJs9NKgN6uJq0RLqItXS3pjE+VamFDZ2eHLCwgoxJL30JVJKmCe6c
         j1XAmwZFRAvJB9ROzs+fhb0L/xsWFY7XllB8asqHYmaik+7aNuLKKp8+LLDJ2IOleJ5I
         Yvgw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448765; x=1799053565; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        b=WcHw1BNllUD7ETzpbz145Z2ceXqFW5wD7UWUoN1zaZiP93am/hUIrC3UxazErGXm+G
         8zQx1He+1hukMz3+uGRmofqWqcR9Lf51IynM2ISuT5AviqB0MfCAJZ5MQ9jfv+igzAxb
         2j/X135biPHcX8Lwa+x0XFgiQqaDFxLKKb4oF93TzhTNMHJzxAYFxKKKdkU3iiYA9LAi
         LJQC/ED7mSVsuePuZdQDuutbRWBLb9hOyJKXNhhdYfib3WFSsY06dydhnLGkDl01yGDB
         zFwXkqZOeai+LKWER45FBFu7ueHSZy5BWd6NIIps2BdmgVrMDQOcKqGQwfDNQGrxvVSF
         idPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448765; x=1799053565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oAxqldv6E0Me18owcnTcuBVzAcOV92sAK4O55dOC8a8=;
        b=KvXSDtfR3Puq1OingHJj6hdwEqJyEjQ6971UUPGIqNNMnWXVBlCQ56r3gK0RMqpyyy
         fcD4Itp8GmF2Vn+5K5sA0aoijPxHhVEySPq5zH6ZaOk5JhzpKdJjKP1t+T171C0qUCun
         Gqe3TUvXXOW20n4PvUpXUHjUPDhm/R671jRiRd6Cd/7eyYLk+Pf9BqUT7eaQmKPEniVJ
         N+v8usp8p9z0F6HQc9b/JSP+rAsg2+rgrXcJAJv9TfdU0flYzbBlcpBM4xVXXv9udoNX
         9a5XhiJxoidpVse8Z8Z64rm49M24adEfsEVz4MZXujtm38B+xD5PNgzDOOeL+WioIXxU
         HBfQ==
X-Forwarded-Encrypted: i=1; AL+hErGTFO+c3PJy++ZDzz80ngvfe4W9hZM2SwcN7sPuuyyrKXYs8h+w0+sELDzxoQQcnsW3AaxDT1mlBMhT9/TX@lists.linux.dev
X-Gm-Message-State: AB4q+uFFcTWDszXKCG6+zVYETJfHRkfGe7OPNmZKcTPq0a5UQ+bLmRq4
	o6F1oppGdbDPlHGc0upAHeeIib5mj2ewLCf1ky8wpvyDpxU3Ll7DkdP/WyDE+7pb5HCqMhO/DSi
	Kl+rgfwwALT72KaH693E+eeQuC7OdCFY=
X-Gm-Gg: AZFdTZdsf6wtVU0epu4XsYDPMliF8EistpxTDylXqiy7KUp9i7OFN+i0fZIjKu70X2p
	xtt8dUvtVLcWqgVMrgIION8ehoVWAHoSmsJTu3mi31JfCYyq5OPF3T1uTtpo7RgMLOWG9a3MyKT
	j8X8Pg9hAS70U6QukksafwFCJCbmqeDqorcLKGNv/1LryWb0uP50UErfi/ieNR+IfRcIqp3DZKp
	G4QIOEiSh83hRyAw3slsM7Ti2H607FVKAKTIUm8e7ya4XnnigzC95B8gHCwas1KaRHoVmQEzuC0
	KOjTnEjOsMVhOFMt0NmCbGhodiKLZrWNh+13gHX7uhBRODTy7uaiAvGCJYc8MLb32bQn6BrBZs0
	8GW2x3+ldUiEcBlXAIjUI19Y2aRSRlNW6DwrcI8QvITHOL2BfSLuT5jnFXR7RrFHbOu7SU/URk5
	wbTpwB1BRNLcn/htFyP8E4osnMfqRg5f+3Zj7rZfd6PB44cjXIXz5mzkAMK/TkAvfCzkpZ8G49U
	zcH4EJg/iDChzJ7PN605927+1tVAwodGmnpe+PUpUbi10CRvOzD93Nfg8/m2UXEBSulsRyzhdUf
	353fINdiZDNxsht4cg==
X-Received: by 2002:a05:690e:138f:b0:682:1ff3:3888 with SMTP id
 956f58d0204a3-6821ff33bd3mr3466392d50.42.1798448765623; Mon, 28 Dec 2026
 01:06:05 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
In-Reply-To: <20261227-kernel-fix-atomisp-remove-redumdamt-return-v2-0-da81acff33b4@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:05:29 +0200
X-Gm-Features: Aa3M54pBzztHPYNCTCvQU6L9fVx05vJoZhKTIx8k8hTWNAsTbexvomHguOC3fTU
Message-ID: <CAHp75Vd70fCe2h4_MsFHmyBc=nNg_4-Ly+5i85bCg9FNOuALjw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] EDITME: cover title for kernel-fix-atomisp-remove-redumdamt-return
To: thedirtypanda001@gmail.com
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 4:28=E2=80=AFPM Jessica H=C3=B6ck via B4 Relay
<devnull+thedirtypanda001.gmail.com@kernel.org> wrote:
>

Obviously something went wrong with the cover letter (see Subject and
missing cover letter text).

> Signed-off-by: Jessica H=C3=B6ck <thedirtypanda001@gmail.com>

The below is fine to be put before the SoB tag as it is a cover letter.

> ---
> Changes in v2:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v1: https://patch.msgid.link/20261221-kernel-fix-atomisp-remove=
-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com
>
> To: Andy Shevchenko <andy@kernel.org>
> To: Hans de Goede <hansg@kernel.org>
> To: Mauro Carvalho Chehab <mchehab@kernel.org>
> To: Sakari Ailus <sakari.ailus@linux.intel.com>
> To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: linux-media@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-staging@lists.linux.dev

--=20
With Best Regards,
Andy Shevchenko
