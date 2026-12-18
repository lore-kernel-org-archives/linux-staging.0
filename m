Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587231;
	b=Laj3MejDPQHFhkQx7mtcaBwJsqAVEwN1aUGopwuELyu1PjV1I8Xg1B/e1ytldIhWHsnW
	 2H1Kh2HibF38k3OQy9ybe2OBdCg+KyQVYwu41xcHveESUxJ27H/7EtROQZ3s0YKZJTZgv
	 3SXM7MfndNHJSRhSDX1g7RGkio3E5ndv27UARJrNcVwan1i59UUt8iNJ7JBXUH/a/Fgp8
	 sNMgHPfZ+6hRjJEHhAtVwzD4z/u/jWgoaEsp3hVsu/gQ/bLKT0Zrdd7xRDsBbgMphsy0T
	 J6tOJilOhHqfPVpPCu80U1pG4sVcS5gqcXHEFI5xA797CDxQGXBbeYdDSTN8KYeyG0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=73b5GIzWxnGbD6IXmIwD1PH23mPQyGbN5J/XwWrt6UM=;
	b=RpAUaKCmeOR81YRdw6zQs9HfPRBVEAiSvWpX45ielTOq/CXByZeRJIWxQB+eV7Ap8OU9
	 tSIzS7TiFZmoA6pPLtRN6VPoMYfINW6Qhn6W1Ce984dqVeEZspZWdpqI9X0rnfJ7RIzSJ
	 QiURGumGYWia9C6CU8ujyY2+ofaFwcjRvkoDI3kg+Q+DUmhhkjqkzF7jr7b45iW164/xu
	 nm+JzKwqjvLkaPVgNm/zOo7fM+kGgbng6Vaol66s8tiYjUw9a6Qe33JoQZsGl2ifXNzBH
	 a5DlNxa1JITVF2nZ3SKDjY9kC0RzOsGierNmEPUFdOnyMBEuC/EraglBgJFzVU+ngwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1UfuPHC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C67606A32E
	for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 09:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C67606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1UfuPHC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso3783285e9.0
        for <linux-staging@lists.linux.dev>; Fri, 18 Dec 2026 01:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587230; x=1798192030; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=73b5GIzWxnGbD6IXmIwD1PH23mPQyGbN5J/XwWrt6UM=;
        b=E1UfuPHCgQaDD5FGhRZvDicc5cz2qJHwFoNwuie5QKDLbX9S6fvLK79IpU66ascQJX
         4K4aib+EcvaL2qDRCZVGeXImvfKAbBks8D/0mEBf/xvXyZYroyWSso/ZwmiCPMGplFZY
         oztetgU6bBUmp8OjGPWnFUsTJartYWubcs3Rd8+K1AQFKAgwHtC1Istgpmka90ZXw5co
         C1KvqRfsvIGPHFloUKGHRd3CBzDEAso8BR2Bih8mk7jwsE7tbu2TjK0urxSs/UP0Icz6
         o1MjZTqtu7u1/73SC5Jvj/VQIlnKRGBswcygXtJCYJtutTJ76abYiQHLLs0toHWMCmI2
         rEqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587230; x=1798192030;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73b5GIzWxnGbD6IXmIwD1PH23mPQyGbN5J/XwWrt6UM=;
        b=2LX7rGs7jm9rsq9uuT/SBBd4GJd8qWIj8NxrXQI74IpQ7SMpMg3y2dYDlBKWwvWMzc
         UVFKlq2pR9QKg9sXAdgFfJ2QCemTh9gwmorVOyLrMJF2tuQb7pobsc58FnyOpAMOPY/n
         AW/wd71RED0pIkBHoa5xxTsgj30nVNBtursyLg9sDeGZThTAUZp+RXgJ24aGbh8IrhAq
         WFAGf3YvLujYoYnUaHhUvS/KhZ48XNiV+6v5na53NaVANhxCx6B4n29g9NZ2RbjkzzW7
         VIrv1UbPzO6QnExUFTptwyQDxjYL47LNTJEm9P7Ox+/Y2IR4m+//XViOaDUnr0MZXxrT
         FsrA==
X-Forwarded-Encrypted: i=1; AL+hErH1K3H10iDOEZev3jimo6TfxPyNMc2eF4o40I5k9D+2RZrEiJd/709yDf8w4igkUIa9l0WUMYPE/nd1zieq@lists.linux.dev
X-Gm-Message-State: AB4q+uFf6jKJmYho81Q5NMPLVZs6IE4QwC73QSIf/USCATO+dvBf7zSA
	KWiq78/lYlxDbJJ2J7IKiFnKhnC1gpCudUM2PAxpfeKudMQw5EiKON2m
X-Gm-Gg: AZFdTZfg2Mrxeb2a7Gp+3ye1NRXf1bdvfhfgEae+EbM+n6ZPiNJJFsSrG3dgR76RezP
	DsYpjYok70VvhTRIkHvaQmAGddLIAyGVK2AlvO2B1ntYRwNZu456DrBtsxdT6n26UR8qQyu6pTf
	qwqqvPGAm6+XIceHfmeduf8gXGgQHJkeDv1fG/5dEfZGdv3OEkmqgrp4Rv17jYA81lUzMhCbDbJ
	jVpFeBmIdQS7qU8mQADgSDmqaBI5bNuFCskRb9Lusboo47oe0cVzY//ZSxpSE6VDWyDdOypPWLj
	LVekFJtMr/KyS6ZfW1Z7VN6iM0VFl4g0wwU6vZZSd+mKjzHlnO6d9bUX2BCImFzmQhixsxDbJpJ
	ua+E7cth77+FJc7BSRS/yoYpHbEJ+XzRSBeIbmQXX7hp6HJK1yD3tBkMfFShp1aTw3z6q2tjn3F
	spPSrmSYnBJKZKkS42Ycwms2NGioSJ1PQBgohB5qluAJn2fXMUqFoY/8j089RlPy8kNwNqc44Ji
	FcSxlfIn+Ec/ymbjzsrAJ9vaMMyiWha/0PW6r1FMckUe/zsLWjcVHJasKf7/yh3uDTlKFc/9Ht5
	q2rKjFaj8R0dul+8kmSxm6Mpv/hZOIf3/XKG622rLPNs9l2I19tPOC9q3jxxgskd/NON1Zh0jMT
	xsyNWZbhue2f00aKhDAEMSIutndyWbPel8JJSSJkbj/nmFM4s5Zvtmxqsn+2DzTrvv/SLG0f27M
	CQgyIX+KvFaAi38w==
X-Received: by 2002:a05:600c:8706:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bd9e12ab2cmr77083685e9.17.1797587230019;
        Fri, 18 Dec 2026 01:47:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm269562285e9.12.2026.12.18.01.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:47:09 -0800 (PST)
Date: Fri, 18 Dec 2026 12:47:05 +0300
From: Dan Carpenter <error27@gmail.com>
To: Victor-Marian Albu <albu.victor.m@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev,
	parthiban.veerasooran@microchip.com, christian.gromm@microchip.com,
	Dan Carpenter <dan.carpenter@linaro.org>
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
Message-ID: <ayUBGTeVzzSsqExm@stanley.mountain>
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com>
 <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
 <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com>
 <2026120720-lend-circus-22be@gregkh>
 <CAE5KA-MocHaNSRiaoQytC_6uW0SJZLw-45asObYmkERJ_vo8Pg@mail.gmail.com>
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
In-Reply-To: <CAE5KA-MocHaNSRiaoQytC_6uW0SJZLw-45asObYmkERJ_vo8Pg@mail.gmail.com>

On Mon, Dec 07, 2026 at 04:24:53PM +0200, Victor-Marian Albu wrote:
> On Mon, Dec 07, 2026 at 14:26 +0200, Greg Kroah-Hartman wrote:
> > Didn't Dan have comments on this? Why not address those?
> 
> On Thu, 5 Nov 2026 08:11:25 +0300, Dan Carpenter wrote:
> > These line lengths are too long.
> >
> > Normally we would just say 0 on success and negative error codes on
> > failure. Spelling them all out like this will be hard to keep in sync
> > with the code.
> 
> Yes. Dan said the lines were too long and hard to keep in sync with
> the code, so in v2 I shortened them to "0 on success, negative on
> failure." where I had listed error codes.
> 
> v2: https://lore.kernel.org/linux-staging/20261105202110.1081296-1-albu.victor.m@gmail.com/

Oh, Sorry.  I didn't realize this was held up on my feedback.

Reviewed-by: Dan Carpenter <error27@gmail.com>

You may want to just send a v3 with my Reviewed-by attached because I
bet Greg already deleted the v2 patch a long time ago.

regards,
dan carpenter


