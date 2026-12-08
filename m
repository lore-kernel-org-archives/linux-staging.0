Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750350;
	b=CT03Td4rtz7qgoB1oG6vIoVpc/ld+kMegv9hSgPt5P3/HvOqf8HrNZJoZ4upnkNBibtM
	 oK3WDNF3ImzuwI3/DUh3k7ZPOoL5Qb1sIUcAFo7mME5j3PShOcIIJr3bHwL+u35LO1QC6
	 DolUBCCMdn/0ost0Pvey4GgSoj3ozYanLdZx4yOwOSvBZhBzEZlu9+nlhwi/Aga+9Ks1J
	 m77jBCqnk0y76vPxrZmMC8ppKKbn1+wYzo4svJZRTSL28FindW/zkr0I/gvSXVoXoL0ju
	 FEzP6Rk7TNff0GmsdlOX5I7xA9tRFdPBv6Tyg/No4Q4nJiqlpgZVCs+5e0jLCWFdMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=qcNK9hcAKY/A/q0efYMDf4xl0peq7MyeHgCze2C04bc=;
	b=vuH7IJ1T/syVmZTDkXcpsA8Hfl55PmPg78rb4r/yAaJyrNk+K/9Ly/+jWFcZQyy/b3y0
	 jxRIc+zN/43Il665IjIltsDJohldO0PD6d8Zj4Wx3chh2c75DwqPutMSfsbKYwiOOyIsN
	 z8wGW6Ec6ejJEpwZp0Urh6LUdlgWSIhORi0GyzgzXrfDv1jle4QgYnTMSqqIaIoL6/voF
	 58gOMEjTNumTn1O1mqxi2/iEKMXEKghVqS6ha8kxxFbp006yPRx8epLB57bC0KyOcxXay
	 tCbNydtuL5MMT8vonATGFXYsnjQ80+H2HlmfPRQLJZxsGYAgWx3oAmF/Sd/Mlkq+Jgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daq7Bvn8;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5524606A330
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 17:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5524606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daq7Bvn8
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67bee1f693bso56053d50.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 09:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750349; x=1797355149; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qcNK9hcAKY/A/q0efYMDf4xl0peq7MyeHgCze2C04bc=;
        b=daq7Bvn8kLiF/vw0Vw+ZQa4d2i1AB+ulNzYGkZ2+zReRb7C+CZy9jAOWLJoGjxhsQm
         Q8NfmcmW9KUMLZ9yw9aztIE31SQSZIemx41ewpmvvOsGhVHjHevASqKDHSwVxcHjvKha
         PJI6NML1yKDES8kMW4vP6AsxRcasB7veFwkc4hafXsmoEidLfXw3jtdhhnW4ypEmAdN2
         hWSwIVcjW3Xt5Ycdb6PtZnYmr/mcuRkxdqPq2u4dDTfe3IAoxOL/ZrRUGtydyONfvz4x
         lX0Qy9q6ZSwz/U/4/7SVVDvU6WAYrXH6Urgeb7afqR3sBqT+ZMc8U5d7WinadeI4/CoD
         jV9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750349; x=1797355149;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcNK9hcAKY/A/q0efYMDf4xl0peq7MyeHgCze2C04bc=;
        b=jWYisk2uq+w9lE1Bl1xbziJOX91SieXCVBItmnCcJJMFUdEiuxm8X1AHiCFs49j6qb
         pZnd3LQlxQDKDgcR/GivB9xx23dcIWu8TgUSqOdGV+syMOJHUSWvlDItRcfrdgwXq4p0
         SxZ7r3LCJIS2WkTWV+GMHz1GP1TVq1KhjDfe//Z0RIBTe1Xy7IuANpr44FUuqV04AFSz
         Y/ExXIQ0/TIQCuNPuFMTvhl+Ofvy4Qm9s3eNlenlHFlR9RCjKqxcFsGGuXHOZUdev+fz
         JcuZf4SF8i2seY51AwAeGgApQyWW5auC4Wd6ir91GqQt70chQdoLWSzOYfePNmpxBRPI
         CQNg==
X-Forwarded-Encrypted: i=1; AL+hErFH6dvzLly2Wy1vS+A9gTu+nfcbK7wR1oZhtELOTqN7Nr3H8IqXz8J9Ev8nTv/Jjmpp/FiofVKy0j/TWJzV@lists.linux.dev
X-Gm-Message-State: AB4q+uEsBQN377Hy4mh3CSfYmjvJ0Lj1Df+NRKHD63sKjHiap8Cii6k7
	HJ7kQncZGpTosgClm7LkDQdho+dhJhVvHD+vTdcd+W5mTxSFQBB1/nuj
X-Gm-Gg: AZFdTZcKXtn+n664t1W9AFYukVEB/NYMJnhyMCUxy+2GJsrvIPn7jZiMn8jX8EwL4x/
	6+RCiWTniT2bfJj0kI7cnt4hiU5zmccVgUehq3PTtDsB5DEnTCRX6AJNVK7r0FsjyDOGVWsOnGp
	SN2NYa3Z7bQAgbFJTUf/DKtRFM5XlwdPB/H51GS/Xeab4oZVHPIBt+O4zXqK9GRXyvcWYlaa2/Q
	g4rXJ8ABSwEGj/lhMLuQcQO5ccYuKzhLV2qR5vSbhMXAmJfSaKsjST1uBbbNdB1Lf9/U4BpS6pR
	0nP+ElbSpGghOkQsDjb7FRecGwDiR0eCW2tJJDKuN/3ToqsMKPi5GxRx9GX6tqQMg9T6VY5JMMv
	gdCRajNfnlhK5XDwyJxXaJMdygS/8qk4xB/G2CerLkRbQRI/kwPYcxxphPXX00fTqunQlqaYTUj
	GvCp4LSLvB5fDrSPMaCVMexHC5qO7cI3ShaxRIC9CHL5BGuTbpvGL65lsD9IPNKtFSlgTyk8Uh/
	lFd+Q7I4En078W3/Ob40O3hX0UzVbPqzSWwkJLq6qsevfUEMV444pImYCq2ZCN8hF7IncLuzXIW
	MuBAkWi34LRF6wjv1YzQdamsE++rUhYGK4R5BnBZ5ivbssOHbqgHLmz+FIirxMFVBl+nSm4=
X-Received: by 2002:a05:690e:4788:20b0:677:dae6:51d4 with SMTP id 956f58d0204a3-67f7248be6dmr4888475d50.106.1796750348671;
        Tue, 08 Dec 2026 09:19:08 -0800 (PST)
Received: from localhost ([2601:7c0:c37c:5b10::b82a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b3asm67068d50.8.2026.12.08.09.19.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:19:08 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:18:39 -0600
Message-Id: <DNFITXUDZFNS.19CDKETJOJFFU@gmail.com>
From: "Ethan Tidmore" <ethantidmore06@gmail.com>
To: "Egor Rzhanitsyn" <valtrec2@gmail.com>, "Sakari Ailus"
 <sakari.ailus@linux.intel.com>, "Mauro Carvalho Chehab"
 <mchehab@kernel.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: <linux-media@vger.kernel.org>, <linux-staging@lists.linux.dev>
Subject: Re: [PATCH] staging: media: ipu3: remove unnecessary blank line
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207181301.308355-1-valtrec2@gmail.com>
In-Reply-To: <20261207181301.308355-1-valtrec2@gmail.com>

On Mon Dec 7, 2026 at 12:13 PM CST, Egor Rzhanitsyn wrote:
> Remove an unnecessary blank line before a closing brace in
> ipu3-v4l2.c to fix a checkpatch.pl check.
>
> Signed-off-by: Egor Rzhanitsyn <valtrec2@gmail.com>
> ---

LGTM.

Reviewed-by: Ethan Tidmore <ethantidmore06@gmail.com>

Thanks,
ET
