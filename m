Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845771;
	b=Dpb8Xsf5F2koNRhsIDn6uOf+Z9K/Crk6Sb7I9U/HlbXFeLNXZk8GfMg50jWr0Tba6tUX
	 UiEyGPfmeJL/NOcet8KPOIQjVvo/SxIX/GCMHERqyOg58hw4VLh76KI03JMEcS0aljIf1
	 R3iJTADkFjkfdN3p4+hQm9BPrLOorxuoJR6QEpRdUdQlmWbIlavyBNqMD2rd0vNUIkzlW
	 eE+72nUpHRTnjXK/qWUaE/7xHyEdsacDtAThyLbctNuRqCY6pL/pfoWiItJmVvPLHQ9yp
	 e0vQdHH2hToJrni20N6sl++VSJx7NgPprf5GvOIs4pcgAB6cmLPsG8TrUx23YBhwlvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
	b=XMoyxBHb30/0uLaXrw14iimK24X0JY+W2Se+T646W27l0JJlNAhYyINu2DQjlpExe8F7
	 MqBfRpNajMj0ZefMlpLivt3jj6+VFsN2lPlAlDpvJSpmbcII6QiYoghEeZyQ/u3bGcNQ7
	 WDIaUABeKETxM6tjCCl2UFlOo/OemYqJuvGxJZkYiYFv/EqKpM1Zis8jvDncBhjiC00GQ
	 H7nO+gXPRH4TxiwOgyktOEfBINOT94VBsmCrn1XvKgIP4RRYeL9RCKfKwmxRz6+mgJ8dQ
	 vhltSDJnKpIYXyzo9aCZQB5Y/TMSTZlev0UU+xftXHu5SHMYl+OrLvT6/nbLn+kd9Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTclikTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D90606A335
	for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 09:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D90606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTclikTj
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952e66f8555so144872285a.1
        for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 01:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845769; cv=none;
        d=google.com; s=arc-20260327;
        b=hkV3Z1fOpKTZk60suI/F26twnTjDL9yY4Oy0aNWeIFU8KWGUxtY0SHIB5Ez01zzAQt
         dHWnQ3K2fNYKkxd1js3SL0fplbfAnLXfcOmelgtaQlUo1IhsU+LlZiSPpzZoQe1AFnBi
         1723QLSKOOF/7lXuIuQl9eFmacCy7m/0zPnibiUlB3dovNFEdq3km8mqf5/SGrHOTmdx
         rPsFnIMtzhiIp+iSlrbFaxl+zu4AFBLM+NER8yFEcUp2LPkbDzwiy4i/RApahsA1xywy
         rs4FXvga+SejKr2TawbJSnqfzW+bS1l+sLUrUoP+gNwdpaicmk2MFqQVIh3kRkolPNgp
         hsew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        fh=DK4A+pdPJjZ1GvvJFhmdvffjvJjswrJgiaVdGQjUygo=;
        b=bCz2X2ECN7UkQqE3H62F0KzGnxht+Nbp8xL2sUbwDUZ1H/uq1g3xg/CjcLarS4r3zG
         Ennso9PEhYiIB456kGhQOf/1I683F2F45X+rT9DlYxf5cP7xGYczrwIwihICduZzxmR9
         SY+02vmdXcNpqg7JG+IneTpljRDKXrCfqdbNY9+EMLZ2Jmia+O3ajdKNjyFXJ6/+AxOF
         bfItv63IGOaDRBclgHmWislzP9Jt3TGSlAwhEstnp40I5rT7X70Y/DoXA0bB3k0fVJaK
         d0N52I80Ddir3Qpw0HdVqAKnC2TYXBAw9i2sRC/ljak8E3A5i3j0MmHEgt4urCL+dtOo
         +1YQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845769; x=1798450569; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        b=eTclikTjQCmcpHVj4Jvt4tcaiBDqTed7klC8YfmUAU4SpMQU0xrXdCyDQPQ+6vhEcm
         NsZIomnMTqAnI5Ec5CO+GCXOv3dQxXgIL8lr63K0PD/83+w59Wtax7+nwqw4ZHNf39cH
         uNDGQ3UbxHiHy2PknmX5iCim2zcqQ42pRR44LL2q20V6SIAn0PZikphQHA09ogU7WkXA
         vXYKuTuQujoVpwviyIWgZxBCRqBy8uOdOsA6gD2yBBHFWi1lb1bWz2B5+7mLJNCJlV+P
         NbDGtwBlKKRlIWJe45s5ARFPgRkIf/K80FWlFbUTWUHRDXvvHvkpV32IMUf5PHHbhFQi
         9nPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845769; x=1798450569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BqBNU9JPG2gNL5yk9BcDNhGm1Fq7zFOPrEFUW+1h3Fg=;
        b=rxIKJ0v/7r04JxnKr1RT7ueocvuMcfzIYwDEH5FcwASqmqjbOMmBSNbsAQD3MtEcAo
         md83x8GGano2q3f2Ry2PJOcXQGu4KD75K6R6fJeoxMLoP+Zw7nuWeefMGF4rhl/+MlbP
         UW7IQWpcMZfV83vZGRifzrnM3GSFJ+aQPGRRgMNQ1RI7BZ1r1EExGKMbUQX6mDt8sclz
         QUPLCSmC+MpdXF9Z6ez8g+N9GZOI66Yx/duSA8dZAA+REmA1R/8mELwGelp0fLiFdQ6L
         McWdgdQboXcrnsGeCV1QSRFg1SfeAkt44CPBjWVl7iZOzepSMmTYDLBXx3gaKZtNfhdm
         JtFA==
X-Forwarded-Encrypted: i=1; AL+hErGJ/ukbLXTYhXk2vOL9krWBiPMTwKD7hN8+/QCFF3Zt1zZWySJpbVp/IkPoWlPFkRHpZRzaTGnDqwpjYBiV@lists.linux.dev
X-Gm-Message-State: AB4q+uHG+RxbshXQbIiCNsRcuDo7RUwPOGtklKhF7/jaHmeNXjw5Qjw/
	/y/ixK+GDQhu1fPqoIpclaePiU0LIYa1UkHIEUmnEjZYCvlNdvHo4VDQLRTxfkazLUXAdcCOFrR
	gsaY7lAZ7B5GG0bJGbnTxea3Y6UHmw3E=
X-Gm-Gg: AZFdTZc5tRDTmRdUqdcRW7c53txy0+1jlcg1Nl8v0Q7QVIrTBklRf3a55DafULDxRU3
	2spSZPfuyUaIdLs3oyY8v8OmC4sWXHRUbTN5x9vlKXXt4B2Rivjq347fUUhDKVKNXFvMwT186ZP
	exZA6LMukkg263tgOUKcz0bF5Uz4CTWfPEN8/+Ela1sCOM1I5p1jRDXbBxTQ1NaePeNdqrTK6io
	Vifyj1dJA82PQAygtVf4F7itlj1P0k8cM4WpkQul+j9LDholSKFPDJEeI+84GmWyD4vt7CiMJYW
	DiVpl6lJhcZPo2rkmmHgmLU36bGNYNP4LcJxcgBHqY5tJCAWrCy17PeVO/vwWcFS52HiLDb6NQ6
	zBAVj8LlLqjLleNPbKeLim/PBYkHa22jo4eOjKu3oS/fiNCwl8jMg+zfNQtM/gf2hIsyfWNgTzl
	XcSIlg2t2eqBu9
X-Received: by 2002:a05:620a:390a:b0:94e:22b9:10d8 with SMTP id
 af79cd13be357-951dfbf0296mr1223151885a.38.1797845769531; Mon, 21 Dec 2026
 01:36:09 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh> <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
In-Reply-To: <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 10:35:57 +0100
X-Gm-Features: Aa3M54qHp9CRTS1OQF01dSUm15rm9k_9mdjv6fN_02rLOhMXNAJIZQr7GjUOyzI
Message-ID: <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Sorry, I checked sh_css_frac.h again after replying:
there is a signed counterpart sDIGIT_FITTING() right above it, so the
"u_" prefix actually distinguishes the unsigned version.

For better readability, I'd actually prefer to rename them to
unsigned_digit_fitting() and signed_digit_fitting() (or just keep
u_digit_fitting() if you prefer a shorter name)
.
What do you think?

On Mon, 21 Dec 2026 at 10:14, Jessica H. <thedirtypanda001@gmail.com> wrote:
>
> On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > Why is "u_" still needed?
>
> Good point! I'll rename it to digit_fitting() in v2. Thanks!
