Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796467901;
	b=I9U85wO/lyJYoHCLsBc6Y0RjhN2kOpV9eYvRM+0M+mWdAMz71TqM9B8SZ+SS7yM2j1QN
	 Z+EAqGYeUsPy7aO6R1Dg72ob2yFF0T3lbUGXzN67VXZTgvETlKls6pvY+4VKnhl9sQIEw
	 fPfUgC5fpUEJM3FtKVTzzvHkzaWpr6LfzZLfLmBN/h3EIc0gv07DuByUlJ4bPNCZ3iWWa
	 T2EQvbcge3OEXeDZOlo0k04QBgVQDbagOeMHtc4tirx/EBcbPR2sW45FQhmCkG+4RUFQR
	 C8TDuRpv7wrOCQ7LlWFzUOM0zszWxzAdfbQwSwlQRfnhFTs1dPD9/YYWCOld2qqBIxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
	b=qeYfasw4ioFNOyQs2oqAvf7Y8pdXoeKxI0fve4z+AHygiAS+UWYoSBYw0666GjL4n/vW
	 x1oJ1JjWrUOOO/kJSZOQtPdRnamrnkUydWtFhEfEQ/9ilKjcwJR/VSuBaUy3aeSASGP3V
	 kvCN6Kn7gFJMsU6vaGo+2r2UT6zvgMLQrPYb7CfqT53O3oXVeVCAfhwCWb9uyQ8BFpIQa
	 dAwbcxmV25LOQK6KPj6MzwuUXlneXfw8UY9HgJahZ4uwhhXin3jl70ywCitc4kRizHG2h
	 W+2sHue7umY4KFOWnbufq7ptncB1ifte+kG7W6zq3ixxucwahrH8ufirfrXrVzYsF1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChtNqOiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47FA606A322
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 10:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChtNqOiT
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1967344d50.0
        for <linux-staging@lists.linux.dev>; Sat, 05 Dec 2026 02:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796467900; cv=none;
        d=google.com; s=arc-20260327;
        b=GhZEFTvdust54QUKnHaUPjc8EOg6bmSGeJWIX+xJU6pru1aKdGGn0yzcAtdkQVAx79
         7h9VnsTiN+cG4MSWZYZJJqdD3B9G0lr3dtdR8yru3BMvsjZ2rYl0pLETtn1M7DqQR6W4
         YW9Esh3mQSzDvoGaDgwjcGP6gaE0bBiN0OB8nWG1pm0uYYoNmAdhJRyULVQwIFtFKdRe
         Gt5VyxVKngMjMZKTbk+qP5scjbj/Ed1ZA2MC0n7WZz3uirEvti/9KvsAoxqjGk5FuQKq
         oB8C7Cy4kt0+CI1R0kfTOK0lAu3d6aYkAX6uwmVxK14VqNvkeMoKbr70dS+WSswszjKq
         X99Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        fh=JOyCOt/ataXMtYSdczA1FMATzvSUrmruVLoIaoWMvww=;
        b=edPph1Mfb/ZtC/tfWr22rdaFTdBSeRl2mo7rLvLthe1IJmZNsShKOI+w2SFv06SADo
         dg9UW1OoB4vVxFRSbzHFY0CuDW5zZHGIDeLOu9ZUotfvAlkRMY5XcVtSeKVbflrbSrhA
         FFlQo4HDg0H4KRe9vGNaHvHDgoocyUk1QJ9CNFrk5t422+NDv3Q2yMnAy86iIUa8PP1L
         Hdlx9IygdOfO2slmPUcySKJMA6rFh4G4yhJg/Vi4q7HU33T6qrZsVyWDXZvkBbjdnJFw
         S6yCMOFVPMxSM/Bavq7xqm+/IMwlDZkzYDJ+jwIhWt3o81VB4QCQ9mTU7mhBoypdPq2x
         4lYA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467900; x=1797072700; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        b=ChtNqOiTwG3+AlIXD9nGqGAQw7NgiOhnUu4xx9hP5cLctly99YrMBJE2P0JoDZsvEe
         zYjgtaM/D0LFMkYYz0sfoRDzJyJ1ZuzUmaGdKSEHgQM2E9hhZ/DahHWUZ/URLUPl0fIk
         lsMZPO4Fszbmgpz1Oz+flw9Y9MIquCB9T9iQoxkzwiGl0XO5tw6y4aXyOa7aeP4+Aw6d
         ULbfT8M3/acKIJ3eVdjvEjjGdfPttGetMwmHs7/T6do6o42NBNZFngjkx47TNL45J8mE
         IhTZbglTPeZgBpJ6vPBKVn2W3jShvk87rhI4ohnlVW1zlBjgrlWCfPjar6xZEt+SyHlo
         AdTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467900; x=1797072700;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgfkVsP8mj9uBFRgEKYL2C+52kHX3N9/Z0KVP+FgmA4=;
        b=ndxwAW5JK4Mzk/W63sacFLaujG1AvnCIe33aBObjxBITzbfL0TT6TYjB6HYZr6PtEE
         SMoGePnj0XhHy3xmz8t9r+geD/cvO/uzsUTTdQnUjE2Y2/rkWgN9oxjHdu93Bk+OKtGx
         I1+9p2mv4pvWG8FaVC5XyRS8ogC0016PDygbER8jT3yK3ZiuDSZV/Sn3I0SvHGqZx08D
         F/dcwxk61DYKn36TlPA9Ok2P168X4JF9W/2lZde9Z960M16kI+Ehe90HhgmaLXk2DsFN
         vL4M6OcbO5NMrmNzLsofVo/bKqQDO9HHnUHDJJs8m0HglkPDlWXv6/YYDL5hW3N9R/Rq
         RAHg==
X-Forwarded-Encrypted: i=1; AL+hErGldy7tpmsercUDMLaIjigb4YE3zjulxPAddaJgN0UD9uOgBNGoJoWKfch2z2X1Qfyz+M27TbMtQ29xTWG1@lists.linux.dev
X-Gm-Message-State: AB4q+uFz+np1OXiwg4twbLnYwf4TsaUIK3MO7qaCwgOI4Ln0txhdYMxA
	9dn94ZZWWaX2rPHzhN6JDL8Zual0m3W/aLtZii6MBZQUiC4U9wA/qFuRhKYaTAL2S+cqnraqQ8z
	CvFmh85TGaEhclXVXYMUcX/ec66N/jVSSt/GG418=
X-Gm-Gg: AZFdTZfM9hHKePynuHqB0Mgw7YrbNkqab4S3CF2WAWWejzeVV3e0LFo11xeBuO6ffDs
	Lf3YrIJCu+m0LGZjJ/1gkxegotnAW2FLezdc4ryR7jceGQ6dK6Lhshgy7AWVEyr2R1pKjewPsrh
	wXqS2CLtEAV5Y0YslOIC2Y0EuePCDOFVXh8UYBq66lMU+st1NQfLY+wuA5i3Lo/2rVOopL8Ocqb
	trwUXh9bVL7XxOakgeKBoLVV9sV1ciiKypMsN58RDVYQbr3vv/h0tYIldPMX8QkxEu+nLLAVc1b
	gir5/mzzCiWhHxQ9TdaHiu13pBNGz57AUdf6LPdtyaQD4MFQteVY0vF4fpFaJl4Ew38XsebdNZ1
	s+GuuXm4Z02HqYNG/4Pb9/ifbCYQ8gmJ98jon0y1lnZ0/00GfkByKWPDqRQdM7IwXV5s9jrizXY
	KmSi0Kl2WayY5LHPVrKw+BWhfliWWvn0yJUTrpSAWNw8Ia+Tu7xr5K3IaCZILwhPEQpiN/R2zMY
	hrvuez4IzyEZ7UUgrjOkUnMDl8ACYz7gnTHesFY3Q6xxULKabBqtJsbDezo4w==
X-Received: by 2002:a05:690e:1248:b0:67e:9d74:7fdd with SMTP id
 956f58d0204a3-67f6a3b8b0amr2393881d50.1.1796467899910; Sat, 05 Dec 2026
 02:51:39 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205065735.382138-1-shaunakkdatar@gmail.com>
In-Reply-To: <20261205065735.382138-1-shaunakkdatar@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Sat, 5 Dec 2026 12:51:03 +0200
X-Gm-Features: Aa3M54o9ue1MegFU1C0qhJvhhtRbvOSf81No_bjIbMmFG79ntpuBnDUbL6vVmF8
Message-ID: <CAHp75Vd1=vMJYyatavye4WMVO03e+g=nd4iHpWE5qh1Q=6BYJA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: use kvcalloc() in ia_css_refcount_init()
To: Shaunak Datar <shaunakkdatar@gmail.com>, Kees Cook <kees@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 8:58=E2=80=AFAM Shaunak Datar <shaunakkdatar@gmail.c=
om> wrote:
>
> ia_css_refcount_init() was using kvmalloc() and memset(), update that to
> use kvcalloc() which returns zeroed memory.

Hmm... So far we don't have kvcalloc_objs() or alike.
Hence this patch is good as it is for now.
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
