Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037142;
	b=Z6ukTBLg/gAcyqYNnDeuS0IseARkxEh8wgl7erLKdZ03ezbCj30K0tUSFob3ozcHpju1
	 zhu6epPMfGEFI1o5ONWVvl2GRp32vrgFBN6m6MP77KEFFQJJSMRspSFw6PlJBITZh3uDm
	 WCbCqCbJ+Frd9j+8tLcT7ekTZ2JDtA4hsWphFy34GD3bqUDWTK74dwmJkVySf1/UeqFF7
	 E5r+mC7Hhr7uVAXsCLQ8SKFQsVLkuciiVzfpqOAEwq/Wais6S1N+AE9tFntvWXjgLGbjU
	 gS3/EzOLc+Bh4GDl//SVeHXTYtTPEqlmUmsNMC3nR4ODThIUphdqq3zMw4vIgKGuZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037142;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=u4AQnd6PX80VzO+A1KZ9VhEm3cENBgXpQtBwSXNKyk8=;
	b=skAEZqVjrU7qJNUjSmbas8KMN4c4YzJLDZnY3cTy+ctVpUluGWJXgMZ/qzj/eUONqH7q
	 OIj370RBBulcNyYIeIKi2Lyr0tODxMNQEKMHQjZ1ZA0qT6BzYKCUXG+tGFTshHk7r6zGc
	 lzM0ypl4tWuzogQwjQryPywbsrNk7FjedG71xBBgO0LplOXlfFbeLZL3Bsoo3apJAh/WN
	 f3T/XGNjpHGvlsrDT3H4jOO4bLjfWAt9UR5Dpb/stbMRyQHlm61Ca48/areb0c0cwP85K
	 BfJizV7e4CJGrKMxSA0RsDfC60+iUPLFX6CVHMHpe49Ysk3vPSD0G4hn36LHtA0fbLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DLQbkLC4;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67375606A31D;
	Sat, 12 Dec 2026 00:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67375606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DLQbkLC4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=u4AQnd6PX80VzO+A1KZ9VhEm3cENBgXpQtBwSXNKyk8=;
	b=DLQbkLC4IflkYvvYaQU85jB9BqlMS7KY9h9te9z73VJiG/Osg6Y66sWCEAzhZk
	O3tS8FJoZjBaobECQZXxa8YgJLRSLDYJHlRzOJRjrZPWs2al1Rgp5HZ2V/iEtjWP
	ynaC0qfpxwuj/QJPU3BvbmNTxccR+LEcCq8rq/O8inqgg=
Received: from Ubuntu26.04LTS (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHK4xCnBxrAUdiLQ--.62434S2;
	Sat, 12 Dec 2026 08:58:43 +0800 (CST)
From: Jiaqi Shi <shijiaqi_develop@163.com>
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Jiaqi Shi <shijiaqi_develop@163.com>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev,
	slongerbeam@gmail.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	Frank.Li@nxp.com,
	kernel@pengutronix.de,
	festevam@gmail.com
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
Date: Sat, 12 Dec 2026 08:58:41 +0800
Message-ID: <20261212005841.979610-1-shijiaqi_develop@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204103009.481083-1-peng.fan@oss.nxp.com>
References: <20261202171827.867089-1-shijiaqi_develop@163.com> <20261204103009.481083-1-peng.fan@oss.nxp.com>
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
X-CM-TRANSID:PygvCgDHK4xCnBxrAUdiLQ--.62434S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUblkVUUUUU
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbCzgMZbGscnEMMvQAA3h

Hi Peng,

Agreed, this is not a small change and a build test alone is not enough.

Vladimir offered to test the series on his i.MX6 SabreLite + OV5640
hardware and I'm waiting on his results. I don't have a board with
IPUv3/CSI (the i.MX6ULL I have lacks it), so I'll rely on his run and fix
whatever it turns up before asking for anything further.

Thanks for the honest feedback.

Jiaqi

