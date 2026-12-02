Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198298;
	b=rqoq/xRsFbUJTHLvURCu64r7ScIGAtIeqvbnsWKZ2RY6v9ihwG5EVFmTMdNqGLEEo0Rc
	 JThuh0ftQ1i4twx66tfQKg5Mr9uQN1F80GtqYq52xBKXGRLSoWmPendT9Z8oJ5tLvny76
	 9T0gr6XSRYasETd836uMIdLqbrBAA2M0QhPVjxUZgUmWvzi9+/lgeWJbjh1sTqsRHfo/0
	 5FMawKgs5E7CU5WUE2Z1bPQpRXTeUO3E3cSlJ4i1wCQawS2B104+ylAeJM2MhbFOekb8v
	 wgH1bVaox4vDuFxhWCyjO9/36cbeeW3xBCnokZXs8rf1B725+WQMwsPcJS4hRMzczSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198298;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=TieQMmK22UldLLAnDqgfDXFghkf+m0kBVUEm9eAOXus=;
	b=YZXuNY2WFILBWhBszhrs2myeF4901YbCrPNo1d7HeZ4uDVOzqkKzGfAjISn1H69bs5NZ
	 h+vN1l+B2vxAA777i/BYes+tI2uMc0gdynj5+ZhFKSmtl5g4AOlEGFKd/Jmdm5wG4Qep8
	 lqbV4ahHyoEuIK25KzEv9t6fKmRVCpT5W03JBdgxz9exHtHZhsu2iG3LKBrTgG9/rDlTc
	 PP4hSqXQ16flfV5TFPBzf5YsKXwnLFMojMofXGnknS5lW7j7e4xzMuNT4BLba/sqSbiDg
	 N+Ha+sYqFT66mtJbEm04CO8PzRJycU4Y06rVNKNyFlZ28VV1/j564oRTRx3PiYy68aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZGXcCMde;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C43606A323
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 07:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C43606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZGXcCMde
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=TieQMmK22UldLLAnDqgfDXFghkf+m0kBVUEm9eAOXus=; b=Z
	GXcCMde0kMHArGCdI7s7V88j8X/aByBxY7siVYatBddfO4+582mGR3VqM8ZjGaif
	ed5u9HFs3bQowRIVWGwkVD7sNU5A49gCnLVCk2jgZXSImk/dlBCVPB7LABJl6v1E
	c/sjWGBSVzF1hKo+jArAYyUbsBl74W5T2j1xLLNF3E=
Date: Wed, 2 Dec 2026 15:58:07 +0800 (CST)
From: "Haoxiang Li" <haoxiang_li2024@163.com>
To: "Greg KH" <gregkh@linuxfoundation.org>
Cc: sudipm.mukherjee@gmail.com, teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: Unmap PCI resources on framebuffer
 probe failure
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <2026120206-chamomile-hardcover-db75@gregkh>
References: <20261202033712.3970503-1-haoxiang_li2024@163.com>
 <2026120206-chamomile-hardcover-db75@gregkh>
X-NTES-SC: AL_Qu2SBP2St0oj4SeQbekfmUwSj+s8WsO0vf4i245fO5B+jCHr9Q4kZXxjF1Tp/OWvGgWrlx2bbRVF7eFdXZR0ZrIBqbBpYMmIIGV3vyIHZRjfdw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-ID: <d1244ee.6a08.1a235c2c9b4.Coremail.haoxiang_li2024@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:lCgvCgD318KPzw9rjVJ6AA--.5505W
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Q+1JGsPz4-gVwAA3g
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMi0wMiAxNTozOToyOCwgIkdyZWcgS0giIDxncmVna2hAbGludXhmb3Vu
ZGF0aW9uLm9yZz4gd3JvdGU6Cgo+Cj5Ib3cgd2FzIHRoaXMgZm91bmQgYW5kIHRlc3RlZD8KPgoK
SSBmb3VuZCB0aGlzIHdpdGggYSBzdGF0aWMgY2hlY2tlciBJIHdyb3RlLiBJIHRoZW4gdXNlZCBh
IHVzZXJzcGFjZSBoYXJuZXNzCnRvIGNvbmZpcm0gdGhhdCB0aGUgcHJvYmUgbGVhdmVzIHRoZXNl
IHJlc291cmNlcyBhbGxvY2F0ZWQgd2hlbiBhbGxvY2F0aW9uCnJldHVybnMgYW4gZXJyb3IuIFRo
ZSBwYXRjaCBpcyBjb21waWxlZCBidXQgbm90IHRlc3RlZCBvbiByZWFsIGhhcmR3YXJlCmJlY2F1
c2UgSSBkb24ndCBoYXZlIGFuIFNNNzUwIGRldmljZS4KCj5BbmQgd2h5IGFyZSB5b3UgZG9pbmcg
bXVsdGlwbGUgdGhpbmdzIGluIHRoZSBzYW1lIHBhdGNoPwo+CgpJIGluY2x1ZGVkIGFyY2hfcGh5
c193Y19kZWwoKSBiZWNhdXNlIEkgbm90aWNlZCB0aGlzIGlzIGFsc28gYSBtaXNzaW5nCndoZW4g
SSBtYW51YWwgcmV2aWV3ZWQuIEkgd2lsbCBkcm9wIHRoaXMgaWYgaXQgaXNuJ3QgYXBwcm9wcmlh
dGUgaGVyZS4KCkJlc3QgUmVnYXJkcywKSGFveGlhbmcgTGk=
