Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037138;
	b=lPRcPKc+9dKvjo5eWVeECiMeB8t8pWg+Ttljkg7WaJzhke5284FY5gPtoMK6SP62mqGK
	 9eptD5hA9f6HdZEs/4z81/J02DNMrkSSYWAjR8872UjGjzVgMNTjfAZB2JwDHu6jwerV5
	 i/NlRHBpNsNbCZVRdghlzClc/ohJMMMtPGuPYpuOaal5TF7mG873X7yPmSGd9EU0LC09f
	 AG/simQihuBqjSUt5EDJj4JMBSTH78UPaoS58YA86J3JAM4UVaB3cDwENtFqTFLNPSx1q
	 Q8wx6JXhB7ie3rEKgPER2DRqzzBKlQA7ga7LKshdyQhL2UvssrnK9TS5y2gOvzpnHvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=A41owjw7agkJvlloIhNox3f35zJKGfLlJ+D4CgfY+os=;
	b=z5Fn4V96ANGWtkYC6ppNqWc4ArIIanLyqnoR9Qw9AeJk5HxD5roL6pdruvV92y6rR35S
	 HYfmNd54J0iiyMSBc3gnXshdTi5dKg8UDPTCgcP/gbKlgkcTuzhOXmepLxN9YZ4ARH7zJ
	 NH5RgwBLcqT7pNjuiudDhEVvffEBwpcNwdCgYxMItRyGXwHfKSHJwlnvwTiwZVXC4u8lD
	 ib3qhyPx9svgcjpsaJHdczg9UCauJng2NcPOpWvAk/Y9TM4cBxcR77mDXjxSvvPAeqdnL
	 UJRGNniZl9y8WIgjMJ4T0FXLU7YKZKthzn9rnjS9P3jYLs8GUg4iDqERM8e2VC46JKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aev7Jkfv;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194E6606A327;
	Sat, 12 Dec 2026 00:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194E6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aev7Jkfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=A41owjw7agkJvlloIhNox3f35zJKGfLlJ+D4CgfY+os=;
	b=aev7JkfvEzHevexbb54S9OSCG9RHsrEMYvSesNiy14P8p4pw2pKtk/cCpRCIGD
	S31wG3V2SASVIpx1a7jnN684gZRJEYANDAH0Q516CzWeb9GOP2RhaI+SNEhmcIUd
	8VzX5uPMmt6R7SaF+RQgyTYzibgd834xwcqUZd3/g5ckw=
Received: from Ubuntu26.04LTS (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3nyhDnBxrcmOkOA--.49153S2;
	Sat, 12 Dec 2026 08:58:44 +0800 (CST)
From: Jiaqi Shi <shijiaqi_develop@163.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Jiaqi Shi <shijiaqi_develop@163.com>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev,
	Frank Li <Frank.li@oss.nxp.com>
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
Date: Sat, 12 Dec 2026 08:58:43 +0800
Message-ID: <20261212005843.979632-1-shijiaqi_develop@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
References: <20261202171827.867089-1-shijiaqi_develop@163.com> <axB4IN9AfrGH2ivr@SMW015318> <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3nyhDnBxrcmOkOA--.49153S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUnD7VDUUUU
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbC7wQabWscnESpOwAA3h

Hi Vladimir,

Just a gentle follow-up on the hardware test -- no rush at all. Whenever
you get a chance, could you let me know whether you managed to run the
series on the SabreLite, and whether anything looked off? I'm happy to
help narrow down if it hangs, fails to stream, or produces wrong
field/frame output.

Thanks,
Jiaqi

