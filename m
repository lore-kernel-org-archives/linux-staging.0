Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653512;
	b=1FaarVgFL1mELqtxz/eWsYpCVv7WDRLYY4LemzlHUX3i6fLrdpznSfO2LCRpgEniozE2
	 KJzOpRzYelT+ZfIRx5BonzZy+J5I3CXLsT872XZXpnE/kCfMGLrBYjn42e3Cs4wtWvk/b
	 40P3/jOX2VWobrMdvtbApWnrmwkm2kCc97SkUtz5fb5SQhDgVHlPvzOYCPLqFJL7QfCkq
	 TLNpvoQ9nZNRx5sAaC7Q7Eyyj9jGGwuy2le4zVtspqNGOLAJMX5TuFaOA9l76reWLSLK0
	 gNIh/aFO5FP+WoJsGmB/ehqPYvZfNWlQqPocI5H39Jh+ecxbQnQtu2+eVBKa7Yz+RyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
	b=lROKPST3tNiqDfDRn3YQh1rzhU+FT2tCD7tDEhHh6V+LBypjH8bW3ZIYW+HMJPvjYlpu
	 W8IacQh8dw8hTOT84qYEd4ikzvEap7EDLswO4S7CwKr1JNLSeLFAA139fXs+REk3mb5Hm
	 UZeAFMvZKO20MadkIf+6GxXOmvk+KuIZB7QNCndKs1DepFZZYpxhPDdL5Artb4HxNf0Hc
	 Ekf5MDrOlq/C2ThiyuKzrBUCQHKaZSuqreKwZ8ZzV/wlnLtmctIfAkRz9oRzo9yMIZqo3
	 FS05ZfVsVQF2SWOZo2Zyey0tz28M8lHC2Wid5QZG6lnHV4oOz49xLlbMLVW2A7lce9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0E5Wc4q9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A041606A330
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 14:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A041606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0E5Wc4q9
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b315dd057bso17101547b3.1
        for <linux-staging@lists.linux.dev>; Mon, 07 Dec 2026 06:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653511; cv=none;
        d=google.com; s=arc-20260327;
        b=MENAOGKs1S+/98WvnsM52mteNMIRn8Qf7G12zD/xYkhAFTeU3gC9aohcK3scZ4Jtfo
         JfT9+zKbrTKwOlh58NNbjd2ntJXOFqS4w/5HDiuwO3qIZOkEEy6bcrMyYYhCMd1oZ8i1
         RcO0askvOnIRwyKPyxHV8M0RA+cuXLWTRkwi7to1FEgVuhje+C6Qq4AfeySYCNBYO7e/
         siUWUKLKWnsSNWGBvA5zfCQDj4HFesuHfFpJ8UnrPwZwlQoMdDDK/F390NUrjb23at7K
         r7MiHGdBLPlx+p0xeBJ2W92YoRZDF7qb5O1V5KZSSBewZF9SS8cs0leeSMgZn0hACAKf
         xMbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
        fh=qb+xErFfIb/gQZpILfJUoJPQ0+Brpx+NrK+M1R/K4xo=;
        b=YtQXSmqMcxNRP+iQyWw77tDSzRrwmmEX9dS0amf/q0grb9RisswhcFSpMWR7/qdMLU
         U6HpumFgcdM1WCwTHO81Q9BnPThAlEv2IsDqPBdLofC6GLDnTamFoLTSKg50s/zI2b52
         YfKhsbwueTVrhxcf8Gfox+lM2wR39IVZRG3JsrZ6WPgC0PRjxJ4Ehoeib9qpjx/m2gmd
         XEUKPJV6VMvUkfhE0vJtC51qaNiRjhj5NzWGsRJrunFoSNJcego58nbm7o5kWKXbgph4
         vZcR2liEHef8o7oHnb6xkkO/SGVhBAvgjsdWHj1OVgpQ5xpo91zXc9j4izuvV59pKz66
         YLwQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653511; x=1797258311; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
        b=0E5Wc4q9BiqaM8rkwvEtsZUQidX95u2qnduBXzkrDOGD6EX8HTEfQkIdON6kZTIltm
         0eolo27J83f03kIjxs417+ciUPd2yEmDbqQDxX9ZHMKZZV1iHIOjoH+THBWe39O5S4JF
         B8Vd6rW8sgSVVgnINF3UtJFa4Ag/pX6+plqG8nIW82LU05K2/Tiu3M56BKYhUdWL/zmF
         QCt9bg+qXMAzdAxG6EHxyFPtxc60dQssBNXWR9S6LIaM2WpZSP1esMcETzI+sn5k65Y0
         BW0npWrtk+ngR4qp7TRqmBT10dI6QvL3u1gO5krgYtRA3r+Uz2H+PXCRi0DJvAL8yPdu
         40sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653511; x=1797258311;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cKbC74vKPfCwf4t3FTn/xsV1FsuWJP5X3C/b5G7+Qug=;
        b=eQSmz5SDLnI9XI4LixbEJ33JX0LN6z87U4tqNGmqpW/av8a5+XJgjz2hp1DgOlvGy4
         m6SMx3djSzm24icDN9vHDnr8ZsBRwt56FhnZF0VkWHgFskoXgD2Xf2L+pxAXMaYIIbf9
         bF/bXOZ46PMLDzMm0ZaLzWvY+iiR8xGPsNloiU5oUJlLzqQuXQCf49IPgrrDtOwcqlnS
         xfM/AFMcj3MvgncuiGJnxHMF8hQNYwb4XaDSDnCmGF05PBhjOrlzdyj3bQE1pyNqk4bY
         bLgbcG9YOSLEYxKzM8EszlDYtk3ZAbGooLs4iRlcYmxdtumr3RCd+8Q31TzMIMJtHNt3
         EA9A==
X-Forwarded-Encrypted: i=1; AL+hErELjNBde6cFPnVoN3ewyKPLHsx/4CPk1s7UMEWjrzqPqbCqPNvIjSMBnPnBgjv1U8Zdl6y0YyDhPqfVVR9y@lists.linux.dev
X-Gm-Message-State: AB4q+uENf554dThx+WLhaoR8xRg43MgPTMDTJ98PtPFOnbCfoOiEOufn
	mSxPdSXFZMMsJYSnLZ5oXk/NaXm4GweeaWIoUHZDjwr1RxP4ugBgcMLNNU+PV3LQu8mqLIl+386
	NxmTPQw2mkKRc5n7ovqb3lfXKKJ9CLOI=
X-Gm-Gg: AZFdTZf7qbnbBRh9JrSjvJZSGU0JibxUJ9an5uRBq0ML7aqzZdvnxIWbAB53OZDHfjW
	9zjCjfydX/X/Mg0MIX1I4M8sghBct7MxhhYEVzgQlcmzAJch6FFpKb1t3TI6rRCtB0yfd07Zq1B
	c1dJaHhO2yNgY9vOfU6da4zSTdgIoOOpDb4Js4UA5eBoAYSgxUhKc0XH528wTawWcVHe/0bN81b
	IUvD6GuqcGbvgQFrhRjf1MzBo2ifKUFZSQxcF4/UkiDboqAMNBhpoRFj/0+US/RSIULUpQo/1/J
	xuOyMDzPuOVPk2OB+NTgnvN3GBvKXf3FqqfRNM0rM8csvIb33eep9Sj3qd6OQ7MuxfBKEVYixwZ
	R0zqxToUfGbUj1rMofCRsqJzqW5DZ2lf3YFyC
X-Received: by 2002:a05:690c:6813:b0:8b4:d584:6165 with SMTP id
 00721157ae682-8b660636c4emr51405307b3.21.1796653511239; Mon, 07 Dec 2026
 06:25:11 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com> <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
 <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com> <2026120720-lend-circus-22be@gregkh>
In-Reply-To: <2026120720-lend-circus-22be@gregkh>
From: Victor-Marian Albu <albu.victor.m@gmail.com>
Date: Mon, 7 Dec 2026 16:24:53 +0200
X-Gm-Features: Aa3M54oPBbRInAcekSvpzh12LcKPAvSIxw1Xa5Y2KTUHvXfGkUoa4kdS8qekgW8
Message-ID: <CAE5KA-MocHaNSRiaoQytC_6uW0SJZLw-45asObYmkERJ_vo8Pg@mail.gmail.com>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev, 
	parthiban.veerasooran@microchip.com, christian.gromm@microchip.com, 
	Dan Carpenter <dan.carpenter@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 14:26 +0200, Greg Kroah-Hartman wrote:
> Didn't Dan have comments on this? Why not address those?

On Thu, 5 Nov 2026 08:11:25 +0300, Dan Carpenter wrote:
> These line lengths are too long.
>
> Normally we would just say 0 on success and negative error codes on
> failure. Spelling them all out like this will be hard to keep in sync
> with the code.

Yes. Dan said the lines were too long and hard to keep in sync with
the code, so in v2 I shortened them to "0 on success, negative on
failure." where I had listed error codes.

v2: https://lore.kernel.org/linux-staging/20261105202110.1081296-1-albu.victor.m@gmail.com/

thanks,
Albu Victor-Marian
