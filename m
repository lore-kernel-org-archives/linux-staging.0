Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798448468;
	b=e7udJNTrs59vL3H9bQda3+E7h12LaCuiGPApqmrxbLcMSgUynXWAWyB/BAO27d194H9I
	 Pn3Zd/JkxHlPXU5wuf2fb8bIY3Z3PZ4PYwOhFB7in7gcNjMDzNXegUuE+mDT7rVeRoY2q
	 P3DSpsgxPgFYPLkDWo8E1vdexL4CooEu8iykQVFH0QSNx91p0NnZmcDPhnHGba7IdWZIb
	 M58r5w8c2l1sRdDod7DehJbPn+qiLmhBjB3UIL7+HHE5F5jvcp0tGWaFKNenUL1+lVplg
	 Uj7Rl4qtrmzthuYOmhLjBg8iu+KoH08ItxPNbIPLO0yVOSRZGcTjFbhMOuZvV/6CLbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
	b=2TdZX2SGSiCaJHZsuZaiKkYBthCPDad1pTXP3YOR1hWQRmXqyo3HxiOjjHCAJvS2NacY
	 msd7rdVURzfBavyuhpBZnRsfQUoD7ygcPx2ZJNZqj2SSMFHaG96VJYqMZFSPkr4879sMF
	 5znWanjNchMBgj7o7L5BtFC7jTY8jyJKQIPUMlQRGJyRM6/snmpX/D8DruSAorB/e8byN
	 lBDLWr5ePPuN3M192/zk/S2WwZSGCNLl9oTV3HCt/zigVodqG1k5BkFXqM1rdnZt8wD8L
	 cSfUCtWRb0W99vVisxeoDc9gEzkayz5W3ORdU3K1wvXXPfXEEX7hF3IR+H5luZydmTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDcNnDW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C06606A6A4
	for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 09:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C06606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDcNnDW0
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b8f73b7093so46963757b3.1
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 01:01:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798448467; cv=none;
        d=google.com; s=arc-20260327;
        b=DTZHqQDwgQWgS0iet8XBfmaz3JB09BLEr3RXBSENRJAQdpIm7qyb1h5spNvzBGWg/G
         lZJ2JBI0muWbLxWCFJWran2/EhEVbex0CbL32ZzdzAVD0qTaMurLcj2i1JaeEUeVZbs/
         X/CpN9ZPFtwdHWCwovXdJvAGnjQjzsTnUAhBfcWj95K+eLpAjxODttWdD7bK5Wmg06rn
         PKl3pmXLorv8eB/00ZCRRtGFUJTnMCTTi2vt+HP1HX9RJLwmGLW4YvSmgM2HG/qaejqp
         isBfBn8CKzx3lUqDW9Gfn0j38ZsBJDrwfu23JZYAwsbdpTCdAjA4+G+ieXh6IpHw39v1
         tweg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
        fh=gexNt2Z0Pde/0JPpteX8albNlJbwmFUjvXwEcsaTegw=;
        b=JMkf9ZoeVlxey4EFhhWWSZzrPqqgJavzCvHPf1MrPwZFhEaVtL5OamWDq9uQSFnrf9
         TaPjJL3RvRfnjcNcC6SM1d1jJKze4jPMgDdeawt3AEJCeRwouWGnKeNgv01TAYrSi0mY
         lgjzihc55jUZ6YoS3cTfBoU8cFV2u6F4mA+sZhZSrJ/lSenWMTUSfGfw/6Wvs9eWgR6j
         QaSbyW2HZQvP9zUi9lhxLpND0uZVsYUE8jX/99zDn7iWS5r+WXflAaAva8KbP7dqxnET
         DcCb9bBPLMDcRNUD8ITT7DICew5fQl3Wric61ZIsAaoMX1SamhGjLPezD1/UMnHF0eQB
         Q3AQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798448467; x=1799053267; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
        b=NDcNnDW0JqlyaW+4tKAkk89ykrymce+u9tRELSBoWspQP85ZiKpf1yy+qHbOdDz8Uz
         KPScQV+4gcG9GiCDlLoHgLNWv2dXSobdzQQZfnA8tp/vAUTjVLfguugzIqY8EU3AhbBU
         V3R1fRq1yKGupXmsOOON+gBd8Q36Ary2jL5z42zpBSJTrO3h/EN5rTWjXz2W6EBwdV0f
         ghK5Tg6fDM5M8HFwTLo+V6ia1q41KGD5vZTIvdVcaBDqqiM4h0DbRE/tMF388e7PsPp/
         0CV5BCOoKykYXtA/tSmJovAywYu5eGyut9ao1K9f+FN+aD3u+Vb8bOcZta9kDYQOzUME
         nxaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448467; x=1799053267;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0adgO6V4f1VrNKsdAD4KGWYNZqwK7w0NJYreS/V4e3M=;
        b=W4JrnTczMstuWs+lLFPj+HGrSIaQxOPLw/xGRCv/prHUuTkO//kHqRl745GJQWP+dm
         LikB5dmk64dKZmsDeQDIzAIKAWTJ78CyEoK30aMvwMSUVhBQJhQ2ILi8kUE2+DqmznFW
         Uq4ij5fkjEcNq1ab1j/efCguQafZ9B3Ze4/JZ49VFdTVlK4HxTpRBkP12cWAjSDYDh0R
         xmMMDTCCOK5tR6b01xVc3tvB7PozuTR2PIcZnqIklCGQKg13N3HAxJ+nP3WQkit75pMG
         dXYXbe2Bzy2qWC1G1dbOy3uLjh3a48x0HV1FUoBMDlLokzwn3NNeqhAZkaE7AtCgo++5
         D+7w==
X-Forwarded-Encrypted: i=1; AL+hErHTkWhJqSP/qU74kfo3FrxRDR91av+HUSk02UIy3OvUS+x4nVnK0MXTSqmpvLrV+q+EnA7EY3tPsqWspwqZ@lists.linux.dev
X-Gm-Message-State: AB4q+uE7yscZbm/BNOOnGLIcDaKyvv44IczMbmcwLi6x9NGX+iMzYcGi
	e1K0QKdFDkV05xPASeGsk+2+L1DI3GU9s3O1MIltnweWROWoKRhFcdnnchv6TgxjZx8yWg9OJEz
	zRsuKG3YaodxOko+RkOc0H1baIhhHqJKzweRUL/FCIQ==
X-Gm-Gg: AZFdTZfBGMpYfMNwFAcPDvfwMcJSrnkaPv5FzuIpMEuB+ng8qk5UvKCP3WS49YU0Fsl
	aICcFnkRT4wYnE3XxrGWHyZGZt3EjQScAbXu2me01bkXgfIQPH7z2w1Lag1OLdCAUaIYsx4FGk/
	ckOk+TcMtbPOBCZd8lUJGH1lSYSRX3rxMiSxPk39RgokooY5skPsE/xGzFKIDHBzjqkbqfXF5tw
	Eu9ha9V0I/lBXoGx4rEQWCMPfWo+1bOsqSLiEq83pXAQgTtx/uO7DSFBDwtO1wJB5l96o4KLxsx
	ssBIG1ULIe7FBbIczK9rkyMXE3pxiWc5+UziW4jt82nUyIEkID261COlqoX0IViBxtfrWuB/cvz
	v8YW9mb9NNzEYKTvK1GuY9rQ/6vA5aDHuHTwqhWs1Qx5Cc37NGqck9+VCaK6fcrCfwS/EEPswSd
	AhFWfqIAuxcRaLPZ165j8+oUvNAJt9oY4ryo3A6y0ZXzr908WwPrEYOgbuSLRS4/Sz6VovUh+3f
	ZpT6FiFDWungmQ+aWDwH6WDHZ5G8n0Xf4SQpHagAjVJ6fL1bdoidwLi1J9nr1okkzd4RwnIVQ6C
	8A9NmiBcCR9RwfIKzsk=
X-Received: by 2002:a05:690c:d87:b0:8b9:3e98:ef02 with SMTP id
 00721157ae682-8b93e98f05fmr24433117b3.96.1798448467186; Mon, 28 Dec 2026
 01:01:07 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
In-Reply-To: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 11:00:31 +0200
X-Gm-Features: Aa3M54rVHl7vnvcuWpwypcwshUhf0yV94Y1L17roHQX8y5mL4hYMDVjpe5mImJk
Message-ID: <CAHp75Vfs=mJyT1cfUChafhupogcsGDxMt6+=U-a1MwWO4OFU=A@mail.gmail.com>
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: Yash Dodia <yashdodia.work@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, linux-staging@lists.linux.dev, 
	linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 4:29=E2=80=AFPM Yash Dodia <yashdodia.work@gmail.co=
m> wrote:
>
> Resending as plain text. The first attempt was rejected by
> linux-staging and linux-fbdev for containing HTML.
>
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
>
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.
>
> Build tested with CONFIG_FB_TFT=3Dm on x86_64 defconfig; no hardware test=
.

Why do you resend it? Where is the changelog?

--=20
With Best Regards,
Andy Shevchenko
