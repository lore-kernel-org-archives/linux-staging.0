Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399917;
	b=eRfECTWBiY10Esw0vK0RaGkch2wvkB9tRm+/aBIiOBZA3StZaW/hXBYSn2WNTsUHR8fn
	 yjKteMRVlbEWS2Nkc4kbCSHvxIApIyVzdyML7/t32Tg/FZy3FTeC+vQEFmPiENEl1VZaz
	 ntS+MTuwoGGv8+WCEIZIqHCa/H6FsdBXwWGrIi7SRD2Ljhehkho2iTuhthW2eMtUWVXgm
	 WOuBHit2vqUYlbtx9AdlGh2kOWfadzQixub4RSDKqRzgi4bgTT9Thm7Yq4tD6kZBmul2u
	 aYiocn0Mmk5RNkflFq4wewGfJgFj0XKOZ0tbYx3uA5+NY48626+EhU2E8TNA8jaYfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399917;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=QfVUAX23d2C5almoyT/dK5xAUkrTmRlwps9Bv8tqKUg=;
	b=a1R1rILn89FalIKemX/Lqgr+UFruKWiZLXRkThhnAGVA59deer8HpQQ93mUAgCjYG2wp
	 kgrPkiGZXMjZjs0tx0LZOCi85dAzbVFaz6PyFlswnfF+I7HELvCi7FQfsYldo2W3tT704
	 DmVOE0dqjrbUrNAHcWrb4pv4APnprk1Cx/wqW+yVJMi6nws34dC4kVBA+jy/Z81XU0PQB
	 ntmM4c2JZJNwynQcL228VcvfwvAwcgRHKXTTGkO8sL2V2zYWkUXUV+KGQ9OdkMKL1TmFv
	 VBf1YRl2ueewe1FikL+kv0hUmGEowbeoaD/bF2+4HBvdZZlVeJOrNIVXkA8PFs9liFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bTZSb9Wd;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4C2606A32C
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 05:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4C2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bTZSb9Wd
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:2404:16aa:5fc7:5f39])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711adccf5;
	Wed, 16 Dec 2026 13:45:09 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>,
	Dawei Feng <dawei.feng@seu.edu.cn>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix scaler descriptor leaks on setup failure
Date: Wed, 16 Dec 2026 13:43:15 +0800
Message-ID: <20261216054506.328504-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax6kHUr8x8tZf4Be@ashevche-desk.local>
References: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn> <ax6kHUr8x8tZf4Be@ashevche-desk.local>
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
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27d6213c103a1kunmc44d8b98218024
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTEsZVkJDQx1CS0pJT0NJHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUlPS09BSk0aGkFOHRhMQU4dSE
	JZV1kWGg8SFR0UWUFZT0tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=bTZSb9WdDyPiBiG2lfNn5BCzqxCMBfQzJ6YfN35ue7IRgi+NnUvKxPAKrQsDzxrQtSUNDDZZMjlKuC3MHKztWtOjfwOSHZZ47ALw50TiY7qtfkaK0o2y8SJfP/J1lfzP+7TpjVSD1WH2Fc9rPQzfW24SVX+xExoYrHdVP2ItQRQ=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=QfVUAX23d2C5almoyT/dK5xAUkrTmRlwps9Bv8tqKUg=;
	h=date:mime-version:subject:message-id:from;

Hi Andy,

> How did you found this?

This bug was found by an experimental static analyzer, followed by
manual code review. It checks whether callers and callees have
consistent cleanup responsibilities on error paths, ensuring allocated
resources are neither left unreleased by both sides nor freed twice.

> Have you read the title of it? Doesn't sound right?

I rechecked the history and found that the Fixes tag in v1 was
incorrect. The affected code was introduced by a49d25364dfb
("staging/atomisp: Add support for the Intel IPU v2"), rather than the
later driver-revert commit.

> Can you fix the rest of the cases using a common goto label (say ERR for the
> consistency) and add free-kind calls there?

Agreed. In v2 I routed the post-construction error paths in both
loaders to a common ERR label and placed the cleanup calls there.

I will send v2 shortly.

Thanks,
Guanxin
