Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933419;
	b=Mm2WQLqGLOC8C5JOR2PM25z4p51nnvmKgrtbrM/i/9XaUi3U3HHRsnDggUKpC02w5uH1
	 rUNUmbiVF9/cHHhqBs0uFi7gv3XQhsUYV5XsQ9KYFC86VwHNW9NvVEMefh4gB1xy+nqCF
	 7OOeBeDVHoBE5cE6A+1GY1O3tuDYtbQoXIy3DWr+243KtBwoVWnJsVzMCs7/URR2cP63T
	 fFuhHhuga5WklkKDcbIxJCUK7mvJXQldiQvGukbdBGqAmTjdZoOob5twQMcBJ/8/ea/9T
	 ZWmL8sBaqZY0A9QofFqqnC+tvyheGvmkRtG8slA4v3aAqfLuFqk7z1NTAOcvQI8tkSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933419;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ur0wK4jIjrm+SZ3Cc9d8DyUr9jbYqjZr6yKwFJk5GN8=;
	b=CcGVqKEt5vo5/a7TNuQ8W6sAn4i9858VkzACunnbsDguI3V8ettYxjcsWhnL46S/jP0C
	 llb4jsm1YoFOOiodGhN030uhzNioy5DTQ7NWj6a1/U+NSn/OenhiAJuHW1kdDQZQfcu71
	 4kYm5hPaXBU6jzsH4kV2Dvv9rmvmj3IdiqCQq7RpXRk35VOupvY80wJTMGbAp6YjLx7mg
	 RYhlqgJ88G2vnXkY45UqVjmDp8B33SengLnE8T2U1sSm8YhBbP/Lt7n56pogCQRI+uXH1
	 otws+6rSj+mBCGguNDTch9jiCVUsK6UEuVm+UIHrfy3qOIqTf9A1uxEliOCiK6ChsQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PaUueVaQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E25606A33E
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 20:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2E25606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PaUueVaQ
DKIM-Signature: a=rsa-sha256; b=PaUueVaQ9uBoi6edKoiljGC6GiJxqpD/pNs2ZQpo6q6h9YyEM5hZlDubh4MFT9lZZW2G5C+8Lcs10+oP0GZJyEc4wiNc4fHW3uqgv6aqkwepGCyGdhuCc2OgWfkgWAuO8w6Ef9rNP2f468ab05KNtI0SL1UrpVawXNNM8AGApwqlrt6ZEQ2nFoaZxqUO4Q/aJseLTc49LMSui3nEWdBWnihmfOVYytlU/hMuCCab2PL/adC4XAkBf3sMnlbR3wVG55lRHbIcZ8s0SRS+eumS6oADQfhFFbJ2MM3wdncPS3+qIGujpIaD5bQcn6ABag5cFGTODTuEJ0fM9XGzmYGwAA==; s=purelymail2; d=purelymail.com; v=1; bh=ZhDI3K9h0TIKZRW5m8ZasqDxAyBGSXVWNBsMplkwgkE=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-staging@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -718217786;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 20:09:53 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xbkSd-000000001nK-2Ehm;
	Thu, 10 Dec 2026 21:09:51 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Lee Jones <lee@kernel.org>,  Jiri Kosina <jikos@kernel.org>,  Benjamin
 Tissoires <bentiss@kernel.org>,  Filipe =?utf-8?Q?La=C3=ADns?=
 <lains@riseup.net>,  Bastien
 Nocera <hadess@hadess.net>,  Ping Cheng <ping.cheng@wacom.com>,  Jason
 Gerecke <jason.gerecke@wacom.com>,  Viresh Kumar <vireshk@kernel.org>,
  Johan Hovold <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>,  "Mario Limonciello (AMD)"
 <superm1@kernel.org>,  Kwok Kin Ming <kenkinming2002@gmail.com>,
  linux-input@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-usb@vger.kernel.org,  greybus-dev@lists.linaro.org,
  linux-staging@lists.linux.dev,  bpf@vger.kernel.org,
  stable@vger.kernel.org,  Jiri Kosina <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
In-Reply-To: <2026-12-10-1-daily-reply-0008@kernel.org> (Sasha Levin's message
	of "Thu, 10 Dec 2026 13:40:32 -0500")
References: <87tsklwiek.fsf@dell.be.48ers.dk>
	<2026-12-10-1-daily-reply-0008@kernel.org>
Date: Thu, 10 Dec 2026 21:09:51 +0100
Message-ID: <875wx05240.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Sasha" == Sasha Levin <sashal@kernel.org> writes:

Hi,

 >> Any ideas?

 > On 6.12, 6.6 and 6.1 the two HID fixes landed in the reverse order.
 > The June backport of
 > 2c85c61d1332 ("HID: pass the buffer size to hid_report_raw_event")
 > went in first and kept the memset() of short reports. Then the October
 > backport of
 > 0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing bogus memset()")
 > (6.12.114, 6.6.160, 6.1.191) replaced that block with the hard -EINVAL
 > reject again. So hid_report_raw_event() on those trees drops short
 > reports that mainline, 7.3 and 6.18 still zero-pad, which is what you
 > are seeing.

Ahh yes, that makes sense - Thanks!

-- 
Bye, Peter Korsgaard
