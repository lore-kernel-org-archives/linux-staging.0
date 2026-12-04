Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372046;
	b=g3RIGUaEeWeqD9XQt+jNBHzTHytN7PKiP2aEvrkWu+kSrv2OLq9WbtaQjfSskVcoHjWf
	 1B58s92j1gpKetAa2++4pOjb3oZrqZnixglrQhgIsH4h7DUnn4T8byeAZdNe/u0SVh81y
	 0tGQ/VzwXDPmxjayUL7fD2iOpqoNrZSTH7Q5PhT6xGxd7Ez/VwaCEBAD8C0jtEZ1sb4De
	 fQIF8mIK7dHjahpFCvC/DpC+v/8J27HVY8fZS4lMVWvqE4Q4Urc6m6sygBSbSX/dz7Tfo
	 vReQUsX9Y3rDk/mCVFvEt2r9/ZK6hPlkBU/iShZ49lbQlqDlJfZScs37lPUc8B8Mayg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
	b=nCZwI7nWlk0EhY3ZzEQiEsE/eMeNqQo2v6+N5YE6s1FuS/h3TpXPAtPvDdlrF8MDfvyH
	 WyVjnOL/wlLFwOcUHIaHBtTPo87A20qIwNZKa/+9Vzry5ynojEDG+yF2e2o2OkgRG6cdH
	 VOe1otgeiddfxc1R7J2xZXZgf762K3iQ430t1WL1G1EScl9dg8nPFtJ3HDW785SjCFAt3
	 eImyKvd4XiEk4P2FIZF4DeAkXH+a9H2kVrkLQm3/MFmaAT6hDVQfVY6p5PX7BT3ykgVX8
	 5T+vnz6JX0mwZuDajYIK0A2+XqecP41IDCaTJJE9hqE8t0BG1KaF5lBGSM1uzHVSoFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pt8LmkF8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B07606A682
	for <linux-staging@lists.linux.dev>; Fri,  4 Dec 2026 08:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B07606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pt8LmkF8
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2949630a12.0
        for <linux-staging@lists.linux.dev>; Fri, 04 Dec 2026 00:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372044; cv=none;
        d=google.com; s=arc-20260327;
        b=B/Rm/DxKJpfYpdcQEzXD4/mKUqpzdhuUE4pI6HtWwC2GEQTc5lIGTa1eot1sO3Kkta
         hUKq7kT9uWM/1R0Z6ynMUeDSCotRjryLZWRYYOXvSxyHYK5gDIcFRMFga6tAmRV+rTng
         0FjmXQ3OcEaUY6+HmHwO1Wl0djpLdMIGorcj983g/DgTRNtZJJvKThOusNXZDm+iWa6E
         Pa79cgyHgSSQbjWS/8sB/GRvrdy1MJD9fSf3waDqjUFyUpCkdK3zVizZ2TNG9vaTCKDL
         eVuiXv6ek8ezlu3icuaDX5fKmtMMdR/UdXVWKhWB+dIN+eGgBP6Fng32giNPFSJLB27j
         bK1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
        fh=h+93YCJEY7FdIGZiBdgNnhs3mO8KVSnG7AxktEW7y7E=;
        b=P5pBHWiu4B41MSJ2cJFh1dW7E3IZSarKbL1rjkdfCmU5hNAD2QNIFdqLJDzU+1EhOL
         0BpFzaqWhWqu2RDW55moqV0HHlHShCpBkglbl31yjKPW9Dv99m4vNuY/8DMRWZdgSYRm
         8nzt2zpGnM7vQt5tJ4lpqp+5P2kHHVxW6lriZP6SkjxpLNp+Y/5tSkqnZxjFBHwgKKDx
         J56WRSI+4W4s4kOR5co8xJLThrYF8MLhAEgfgMgwpUZyOUWOVoziLQEpjOxwfDP/OQc7
         6IOlg0fkze1SxAw2jC2XZLYuv4Eouqu5++Ue+wO1dKJtVWNqgSH3GxggYEVLnm2XbZTU
         0qMg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372044; x=1796976844; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
        b=Pt8LmkF8Q0TDAKygRU3pgmQEQJ0LqGzERd+bPVheXOwN6qgyyjaX1XD3DMsegzOp7E
         hJl2j0BlINdA1I0lfoz+iwMPeOd/dCjAGMCmJAJl4mA52VDqQJLSrvrOvoQ77xPir/DF
         so7j8qbr/qC3s+D23Bx0bVY3MzHnLhWgiPszQMJPVTdRTHFn4s7sy3D8RFnmi3FePbIh
         vJUouKf5tfcXc2KlGG3rZDG/P/4URi3QrzgwMo0RpCmTu6uUrugpze154snKd6RNYbat
         Pa0C3+uwjBOcZ8ZbkIWrQtq9ETNPk10xGbwQ+TfY/TYU/UesoNjwSLr482G+D+ogyWIC
         dyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372044; x=1796976844;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ln5radJRQ5/Nv+TVPJ8n3aZURUOZI9iBdZkGPDD+6Y=;
        b=LZDloNXYLeo4gQItXPKLPIicuD0GvZ22HLoPT7hPKFk7FYZdIbOah35rk7i2YLJcCv
         iUanqXs00oCNyYq+HsMWjnRxTjKzweg9X16O1pqt6TigqqqL0SlecZOD15RcdkOGY8aQ
         321JAuxkiTvyB/PEvmZsWvixairdROikUttQBPOL+f/MI8Td9Av1zYKMn+u62dPJA0wN
         nE9zAyZRJqAykN50xFglNHLAVfaEJNlYQLjYJYjGsBq0Pb1wzYx7JbYbc7soVOQ1UREP
         Owq7z2bf3XK1qmdzd009pjRn3CmsikEnfEtOryXDrlZIvwcfgd8r+vo5c6sIcdhmY2Cx
         Qanw==
X-Forwarded-Encrypted: i=1; AL+hErEJqI4yU6c/2mBou5qu9DV50VXBpklNueH8jbwExIuqs+PwnI9sqWFY9cmxiyq5JEORDQhjxpoa2mr9X5Hn@lists.linux.dev
X-Gm-Message-State: APuU4Z/7jWAmvWhprttuehwq/NxqZhGoCWgXdRxIThf0zhuP6U7VEa6/
	msAgrYxcu0m5nFaGRpUGLDJmqBqUWUIz1OY3oIGY1XOPt4qMBFy2kJCUsDPd3cjV0owKqBiltBf
	vjtTufvudMH35zo8t56L4EMdImFfk3T8=
X-Gm-Gg: AZFdTZdMS3ht0asmnqhZukwSwbrY1n+mjo/MhiIb2RXP2u7T5HHIGhBDwxX2BOtudAB
	Z6u34AmA5vIlAxG0g/fvqoDjhI0PF6iltBl0TEQLx1o/M1knPsbZGtjnvqpARVqHPbWmeFJeHbU
	tBtjEBcLQ3j1r83Y/u9PHfKe73kVGAMxWrd7G4cUbx1lEUQXMPDeDd//kGww5+20HvvS3aHtHen
	DtlswKTFotMlj2TIsZxW93Qe0jKwlbb7d2392Vw6f4XE7EBirPqIeb+93nUAty/l8bep+Iv0vFk
	UH5FR0UZ58q+vyBSGrOSXyBDPqe4o8f3r5WhNLRQ364Umfxuzf/uNw6op3OSKBHNEDJIM9I8/vk
	R7MrQ3hKSCuHJsbNr++/NkHUg4Lo4M+5g+bCpveRUa6Qzf3G3c6tW667+QP8=
X-Received: by 2002:a17:907:2d1f:b0:c51:e6f3:27f1 with SMTP id
 a640c23a62f3a-c52625148cemr80118466b.24.1796372044135; Fri, 04 Dec 2026
 00:14:04 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203144653.27577-1-andrii2014hatsuk@gmail.com> <2026120433-ferris-scavenger-fc4d@gregkh>
In-Reply-To: <2026120433-ferris-scavenger-fc4d@gregkh>
From: =?UTF-8?B?0JDQvdC00YDRltC5INCT0LDRhtGD0Lo=?= <andrii2014hatsuk@gmail.com>
Date: Fri, 4 Dec 2026 10:13:52 +0200
X-Gm-Features: Aa3M54pkMjrMrA7Sm4zVVmgZLnYCCBh0alWRg6DLnKUVvODkpE-WWJxO5fSY34Q
Message-ID: <CAAYrM+qL1oH7h3y65Xu-bqhBNCW0MFaJ859rzNeMT1TdXsphXg@mail.gmail.com>
Subject: Re: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
To: Greg KH <gregkh@linuxfoundation.org>
Cc: johan@kernel.org, elder@kernel.org, dtwlin@gmail.com, 
	greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

Got it, thank you for the explanation. I saw this in scripts/checkpatch.pl,
which currently emits:
"WARNING: Deprecated use of 'DEFINE_IDR', prefer 'DEFINE_XARRAY' instead"

I will check the archives to understand the context better.

Best regards,
Andrii

=D0=BF=D1=82, 4 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 05:54, Greg=
 KH <gregkh@linuxfoundation.org>:
>
> On Thu, Dec 03, 2026 at 04:46:53PM +0200, Andrii Hatsuk wrote:
> > IDR is deprecated in favor of XArray.
>
> Not really.  Please look in the archives for why this type of patch
> keeps getting rejected.
>
> And where are you being told that this type of conversion is necessary
> or wanted?  That needs to be changed.
>
> thanks,
>
> greg k-h
