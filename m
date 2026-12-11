Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008800;
	b=vnOq+3IC/jeaOhNywzOb4O3AduqNCyvzKKCCnZwrOUSN4lWBTCKEotiX+kaQfl//i11B
	 IHe7XQWeoKIZgJd0m7QUEPwi2wUwJkOcjcjIcuIc8Q7fu+6DkoNwjOl60y/TLsNI6e70O
	 VAAGYISq8vBrHNC+WEqUx8CqHrIzgSl978CN5XXybfHKx8Q66BEUL4RFQBzAqkon5+vt5
	 INMRD69Oyxu76hX4dtwCYUxBLxpdsWrcSUUdb6kVz0kjm8YHUL6VPOuZcwpys6UfUm8Hk
	 yci5mbUr6+DoPOa6vYXH5Ek11YBx19AYN2qJqkEqfRs8OfXe5KboPfoNyVodplPYLuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
	b=aDzlw1TqIO+0NhM0KZ3o3x+y93G5MfOG/QBmqYg9PSoXhT6ZivuMXLFNXaqn07+lH3eB
	 4BE1ifoH7n8fuS5s1yvH+tPBZez/4RpLWw4i1VHbq2qfumDvTf755118NbBIhB6gnP4CC
	 GQKFKibPcdzxn7aWFd6GLGU+Zc2MD7Y7cyI0AlHFEFSI7Pbyc7pHiAg6gp5LE9nSDBfch
	 9/rpGp8gMTYzp1+5ek+Ozd8tvkjVKtL29EnEp1tbQCFuoq8ZofnMk1G4jGkMAuVEAPdOU
	 niO46tdga6vW2SzXcO27S1gxDENle75Qa7tDPaOqdW1ZtO34GutdY3urIQOfJjF6j5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPQQuPE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B55606AEA5
	for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 17:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B55606AEA5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPQQuPE4
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68025ff7ea2so1047169d50.2
        for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 09:06:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008799; cv=none;
        d=google.com; s=arc-20260327;
        b=mbw9dLm2nXs6pU5vgPvdZspWfee+1dh0IrPjRnRh3pci6atPLEaJekDW5jWtSTrwfj
         1jL33rJlzMocIHCZrQ43tGQc2k4RO1+qgresZwO9XYGbySUdG0QxdvpnygdndlW3eKsA
         nKFV/9W8O6n+WOzcnXgdaA7mvvwP+9AmrJ8ClizltuS21b3nH8Lltb2ZMfa9ev+nPZPz
         Fp+b7x/bBoeCajMvJB9xcEC26F2OUWhCQVQUVPx9dpMpLWxPEmZJgRMvegjpgHlBEJKd
         gZxcnzIasTrPRyqEHLtoX34PK/2Z+eMkIW0DBXSOCdEPafGwmSdhCI/nM/dY4rsKLYQM
         SjpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        fh=FQsdbiLV0Qw85uTdFeKF59MYWU6UPSqhoYJj+9Ic6kE=;
        b=TSgzxfWLmrrDbqnZZk6EooATTfZBSmrMa8+BaBMIbwLtuh+OJuxYhbe652x5fKW8V8
         PepV4DfLZpgMOhDNwIZf3B1sAZYKJLoFf9UuntErXRYt16zlAjMQA8lbgNDbqfqq3Y3U
         KfcC/spKdeQaUCL0EiV82zEIjEmkrs1ZpfRhrSTF65Vu0aivj+i7Y9sMmEpMQTLhzXsd
         0Rl9E5a6deOuBtqDSkNTEaty1wTaEak5Ign4D9rJ+XZqDT29CUty4tNlTk46HnSwgPrq
         n83waoQ//Nz+Q0KzgvOAod7Uqk8h8jl44Ff/LQOnZ2CqHhTdb8OhzKJo1tbkxv5TiA94
         lzVQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008799; x=1797613599; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        b=wPQQuPE4n+tvoCmYVbpP68DNYnHQ//w/ibhP52iGunZgCtupzsynBz4Oo6vHuv+Fjr
         BGUKSi6ZfCh4zrPifJ1UhYH4I5YM0m3CIq4jTQtsok3L4YpBRRyMruC/zj2M8TyY/4w8
         uxHdaUwP3yKm2DoWppPHZc4HbgVOl6HpJooU4IfaDYNe9lM4LLv5d6NxfP9griqfW0t1
         CEGHiS9wSEGOtIQWYqr9B4gntGIh1xKKYnxPahLwoiZJhtI4A34mgDgdPJ9LEd/y0Ymm
         d5E6MyNOEr/rGBM9m3nBvfoEzdGvgjLXamMMgDpZGBigHZ1Kl7oue3EtmCnbrxt0Qddz
         EUOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008799; x=1797613599;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8dDatk1gPA/EHCdemuuZSsnKiEKyz1pIBgk6EK+S2Q=;
        b=r6nK92s4zzkBViq3ftEZUPDB5l+JYxZUNiTGYvw83f7bnAmP/5NEYfrLrDE7fizmAa
         hElmE+snhkTgHqXz1pm8rLkg6PUZ3pXXgTNwcAALUne9cHhnnQ+Cmf/5AN+3KnyEHavf
         TAPLCHaGmQokdCcLyosjqNM2Vc7/+nPGWdQDcK01gp7sAJqwX3IsVERNxKMcB9ZTA04A
         hti46TBvxOQbTzqwxc+zC56nnoM2zs2bcmDbl26w5draYDRnWIjAIXzBSiAZhl+qhNm9
         nLwpaeCK/5ExD1NSYsKZ9qc/bYcnIrM551TDP6ZaheI0lCKje0zDF6JF2/m3tzI6wSLs
         qAAg==
X-Forwarded-Encrypted: i=1; AL+hErGOZh5Qx7G9pSk81U/2xiYNeFWPxcu0rIPAO5SrPD+4Mj2IbheB1KKFesj39MDSM/g6ZTSGeZitX/moTwgs@lists.linux.dev
X-Gm-Message-State: AB4q+uHEpo4uDFkmAZObcdQbYUKFVuLl1yGQZv/0UeQMmNzuyvnf8ihM
	k+ObNfqmv9nKvu4RuuUcQ/5kV32KvY+vPC22cqYdAzMXTSSvUFn9rEwB1n4nT8jtoLxIr93dPEl
	MF85nXvO2Qxpb8F+gsPWAiaVTUkUmwsY=
X-Gm-Gg: AZFdTZecBk0+TNqdGMtvXnOAyxuTJkxa0HsGHoy0Gi9WS2IwlevhHBiX7Ut4VzZ0x6e
	JMxgFjq/SAqj6sxwHWbQq+IWxC/7M0v/5kX57QgivaO1ZmeoFi6Mmvl/qqwt8V1XL2IGKr+H2WU
	30E3R1gZdvIMBZfrQpG2WqRRYrmR4tLTIaeaQ5JMnwG/tpri3Luper/oCG+kLBL/M1sJlONM/N9
	qOHtZiXAwa4qLre3WAw54fTffcl8rxiFV2xC81VH6UBfW/WMc8Wc2ukzNmlkfNRbHqgYAnjhTG9
	SWgNhvZlnLogRm5BWC1ir+m6MDrBFYC1iWxCm4+amlRGyvpirxpYjhdDJV20jaWQnCjpIdAMHBO
	y8vh3qO6Hi7GJLka09uD5mJocLOhEXnkDRMoayYl83SwVYz7n2PSwXNpJZ00p+q4Nfkd7/gVwkN
	dqxknSAYQPI8+HfRAMSXHIvuXybQMVWwK5oYq0RGKILZhBbSgq8ysP0h+GRpoDbl+BsyEnCrWGA
	16EnkHDSbWauvV9S9Rfcw6hwYEp1fxCPAsjqedDJkuMwxhHRAyNqo1LGQisUQ==
X-Received: by 2002:a05:690e:191b:b0:67d:a0e0:1c8 with SMTP id
 956f58d0204a3-6805007b5camr1463433d50.40.1797008799041; Fri, 11 Dec 2026
 09:06:39 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211165208.492117-1-13343032355@163.com>
In-Reply-To: <20261211165208.492117-1-13343032355@163.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 19:06:02 +0200
X-Gm-Features: Aa3M54r9Ukz8mwhxf7VWxFmYh7bx1CNT_QeT-6Ows0-z-ZC6G0LtRDzgJnWTI7Y
Message-ID: <CAHp75Vdrf7-crXNDSWJpq7-Qg90aT-+ZAJ8hGtMpeaxN07jenQ@mail.gmail.com>
Subject: Re: [PATCH v2] staging: fbtft: fix unaligned access in define_fbtft_write_reg
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andy Shevchenko <andy@kernel.org>, 
	linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:52=E2=80=AFPM Zongqi Liu <13343032355@163.com> wr=
ote:
>
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf =3D par->buf + 1). For 16-bit data types (e.g., u16), this results i=
n
> an unaligned memory access when dereferencing the pointer.
>
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
>
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.

> ---
> Changes in v1:
>   - Use put_unaligned() instead of direct pointer dereference for
>     potentially unaligned addresses.
>

Wrong place. This patch may not be taken.

> Signed-off-by: Zongqi Liu <13343032355@163.com>

Besides the above, have you tested this on real HW? We need to see how
the problem looks like on the device.

--=20
With Best Regards,
Andy Shevchenko
