Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141003;
	b=f6M+JeVXx9T6VkPk6BB2KPwZcNHOvXXGpNIBEBMfIAGzx9BFgldcLXsGY8fBxszSwmYv
	 7FyXA29YoroFvAwqroF89HLxNtxiLt7J9islxls5tDrRmUvw88s6D/NTcyv5ina3QCebc
	 i9GEPDH332Y66+g3+7GK+9mZD1/QhZuQzIeOJZMBB166arYz63hoGNhl+L/bVhfqvpMYe
	 fpATh02InR29aBkOVF1speWkRCTX27NxQxDQ8jY7d81kZNu5x5TvL6c1IGdcOatTsA0/L
	 QMVHCM6AFWIY3w2Hoh8mpCwrqY1VJnb6sEs8JeoWbnQnVGtbesgLTeEfILkKf0Ycslg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SYPhFZmoX0/HSGnuBZ0/fWSR3gKvdj3sq6Az+gl2ugI=;
	b=Q8jPyPxwDMDOTYvlKgVL8OxGuD+Crz8awwBy57nghE+pL3AP1uvDL4lm55ONs7a1Saxc
	 6rarwCCVOuojvH/U+pM1guj6xXSr8cK/TlKaPqcCA5hdNg35N3cexy8ocnlz7fPHYaabq
	 wBG2B7Z+trkBo9OES/U0n5/8Bd0E3bMV0yboZCWdmDDta4lQlbWpAAD4n81ovwD3jW+0I
	 EbUFLeLQwhWucC3bI5c8pgmKivwTO0DqcHt1p544sESl6hzKh9jAzsYrjRIjdylI+Nc3Z
	 auy4QxABP3KxbqwtH7ZIyMsxq6o3RNfbPW13kYXNwMn1bJys9VM4/5pgmHl6ZrLr8og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlbkLUys;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18A7606A32A
	for <linux-staging@lists.linux.dev>; Tue,  1 Dec 2026 16:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18A7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlbkLUys
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1533773a91.0
        for <linux-staging@lists.linux.dev>; Tue, 01 Dec 2026 08:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141002; x=1796745802; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYPhFZmoX0/HSGnuBZ0/fWSR3gKvdj3sq6Az+gl2ugI=;
        b=OlbkLUys2Vi9sYI2t291yCrWe2o0r6RnY9gKW/T2vIDsMussns4CFO/bXsfJT3g7Ie
         eKjmsi4nxjQJ/l69N6/QDr1KuraWXw0uCt4+ePjGs4K7+CZHSfEUUWEJz+JpygohA7ri
         htVMD+pTAWbG0BQWWP7wxsQ759R2iE5DhLhor2ZchL63O804wzCkheILA5Z0jHpYewgz
         v4FARg2fLToiFC2/mswlB5hxiLuPVQKB/KGyGcyLz4F0arw9nklEyPjr8eqmiK1wsbbY
         Cj+PuggWp76s22IIbqvQE9F0tG3Zxsiw4oSoQk955UOPJi7bWt7zAHeM9Po1RM3umA1n
         uCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141002; x=1796745802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYPhFZmoX0/HSGnuBZ0/fWSR3gKvdj3sq6Az+gl2ugI=;
        b=QOtJzQbu5z38urKrwt7HOW0SftY3+7RtExen0t87Pdt2zSQSk31zOEBwJrLzrimqKl
         OtxRgZU8dGKPj+j5MntyUuPNKovhGar21PLyT0jItDtrWtePUC9iYfKW4dwvq4pPEmMb
         u7lxtlNcxHR2RcdQgHQb+zDrjLPBsRGEU9XSTN7tak6FXhu9xT4DeBCK3aiykArHlsMD
         +nh9c3PDqBZDa99ekTlbFGrw7/YvB891oupArvXawvajy9qpluTZdxzdCt8RuCtFryHm
         deAtn1axzpRCqAeyaexeGLpdZ6hmnRyHZqO2eZI9twNeyChwUb3GOEs47u/N2xXKRz0/
         LRbw==
X-Forwarded-Encrypted: i=1; AL+hErExQO6RCPRNTRd88tTNFu0/oLYZ1U5XpMqWA/Mx9kc5G56prDwhb1ftyPlPDt8xrvEqtfAdCg9YOXEB0LaG@lists.linux.dev
X-Gm-Message-State: APuU4Z9cFvec/3jbY55MUO8gwAPg8hOpmDq/hjp0QImc88y4oxgmFy/s
	dYFVYYWlx1lWdfD4XdojFISuGLH+/Cu6JZcwrx5as2A8XbJmP0eVC23I
X-Gm-Gg: AZFdTZdPfXULGukrgYmj9h8teCKL+6Lwowo16+PwpU3CPB7O199BSpVNaLqjbfxwN7s
	iTsFNGDRvfgb6gWGIIbMF85SxeyINhv3jh5hYwmL10EiUMAeBaTfptC94rgQgDKTACW2UT0eUcP
	xvGXka1qcNwHIKpM/bZRESBRpiKdIBOKimEizlgwiTTXGLUEZ6XBr/OGAtT4Y6lzYdDcnUN4sYu
	zFPJZTxl7qIYtuv74WluLjIKJxS+HiSqtaXHItj5oH+S0FDwz+DOFkkBixXE7Z2JRbp/D/n6mT2
	4ORnkf2MDfxT/KN3uw8zO4hYBj5PcGPvf9tg1lelaQP6G3V/iXwFz3hHRMGoie/630VDtYWFmUK
	qRgdAx9xda3+dpcfW3UDnzaT7Wg33tB731OPNezMZkKnGP32mmJo5nQtfq+f1GwgbvfUaY5rRcZ
	GTQodVFF/cGpjvNRNaydNrEV2dfhfcEOgL518tH4K11fIRe4cCw1+50hRQoXSe1IccESolBG45K
	hwA/2LIM6vzv0g3LKi9YDWtJEZDhdQwIvUiXYed0FPP2QhcGMj2lB6PuIxK6dpOI7uR+Vo7WDxC
	Gyi4ij63dfzS64n+5eeUc0Dm9a9IZiXFL/KFg8faAblTD0qDbJrwVwZY8fCezktTJiU=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr37100836a91.2.1796141001676;
        Tue, 01 Dec 2026 08:03:21 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:7b6e:99:978:d068:edcb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b792474sm28549929a91.3.2026.12.01.08.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:21 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com
Subject: Re: [PATCH 3/4] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Tue,  1 Dec 2026 21:32:47 +0530
Message-ID: <20261201160247.193713-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <awmhXCDdp73f3Szt@ashevche-desk.local>
References: <awmhXCDdp73f3Szt@ashevche-desk.local>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Nov 27, 2026 at 05:27:24PM +0200, Andy Shevchenko wrote:

> Are 511 and 1022 mentioned in datasheet explicitly in plain numbers?

511 yes, 1022 no. Page 25 of Rev. F says "The maximum number of output
cycles that can be programmed is 511 x 4 = 2044 cycles". 1022 is just
511 * 2, the max you get with the x2 multiplier.

> This is a mess with shift by 9 bits and plain numbers like 512 (511)
> and 1024 (1022). I'm wondering what datasheet says about all this.

It's Table 13, "Number of Settling Times Cycles Register":

  D15 to D11: don't care
  D10 to D9:  2-bit decode
              00 default
              01 no. of cycles x 2
              10 reserved
              11 no. of cycles x 4
  D8 to D0:   number of settling time cycles

So the shift by 9 is the D10-D9 field. In v2 I added a patch after the
fixes that gives each field a mask, builds the register with
FIELD_PREP() and takes the limits from FIELD_MAX().

Punnay
