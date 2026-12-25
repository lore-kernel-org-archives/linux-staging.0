Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798200707;
	b=MU+AIx7YugE/09y/Bf305ICAusJIVzov3a54Z3s0ZjYlnlFTcbGHDUlvMmFQD9CSBaJU
	 mbe6lcNGJZzZp4UNuxsxhW31DhrOqTuq4/lrqZMDApO8gBsDQM4Igqo8l9sxr5pThnABT
	 +xfcKX1AkJtymWMsuUjFyaR1BdvfTxdVnr4WLLj+zmmYoAP7cJwJ8j4+7ul6C3kGUJpuI
	 n8305I3eAFltuiGEMU6AxLndUbnUG33PK/1+lx+SV3PjYuELL+t3E1QJQUJa1YifqnYPe
	 PLQoROAZsHlotHBk0bkZ1Ii3XyAUhtGSKdbkFF9kpxvAbEJwJ0/Ij36QXgrTkpo4ndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798200707;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=sG6W3gfI9ueA8LgRpxaKeMoq+Suc4EwM8d5Bbjh8h6Q=;
	b=oyp1GNzhGjb/qIrRPt1givtfY7o+mE06+S6WL7gAfr7RjLOBzTvHH1c7lAERLO1jJoEJ
	 TqqMzHVoSf2x9O2hHhNw/hLWbYgR8//o+YU0ZnPJz5eSYXsR4/FK0DvtFjwq5sempt2o7
	 u2hTXMpHPc9rYBNPKa7p+mHARdkGM2AoivHZ0RrUaqh3WPqzzDxBtG0OEA259WvyWmLnY
	 cj6BvtYTXgu3ZTEjV1i5Zsh7w95t3jhYp9I2PGTHhhJzYsQDYNAPg8kaTcNcae8vcfCsk
	 VMIfPiMoxRfJG+2GcTZKAUHceuGftfaAC2bjjnZZHN9JGW8FjJx5Q41KFfMYnWNrf3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=R1P0wxoe;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D87606A31A
	for <linux-staging@lists.linux.dev>; Fri, 25 Dec 2026 12:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=R1P0wxoe
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:82ab:1a1c:8231:1d83])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72415a472;
	Fri, 25 Dec 2026 20:11:38 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>,
	Dan Carpenter <error27@gmail.com>,
	Dawei Feng <dawei.feng@seu.edu.cn>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	andy@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH v3 2/2] media: atomisp: Name the remaining ERR labels in sh_css.c
Date: Fri, 25 Dec 2026 20:11:34 +0800
Message-ID: <20261225121135.2499008-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayp8Bl2GmiG3FLcS@ashevche-desk.local>
References: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn> <20261222014728.2002253-2-202635561@mail.sdu.edu.cn> <ayp8Bl2GmiG3FLcS@ashevche-desk.local>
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
X-HM-Tid: 0aa2ad1d272103a1kunm5bebfcd3212ebc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHUkaVhpLH0oeGU9KHxpKGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUNJGhlBShpKGEFDSUhKQUofQ0
	hZV1kWGg8SFR0UWUFZT0tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=R1P0wxoeP1c+iR0l1pqoKwTD7h8O3PEb+xqHq+b1J6QpR1sl4kChBvJ4Z5uQJlKN1fy8bdVHMVFw1ecJDbb4zzHXNC4/Ft7Y5OxsZGlyGzlkB+hprYqRYQlV1hA11OdIEQFYDUfGWkwfRAYboIvUjwZo2Cp6WKz5D4+lZ1xwG90=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=sG6W3gfI9ueA8LgRpxaKeMoq+Suc4EwM8d5Bbjh8h6Q=;
	h=date:mime-version:subject:message-id:from;

Hi Andy,

Sorry, we missed the cover letter in v3.

For v4, I plan to send a complete series based on the original
baseline, retaining the v3 leak fixes and adding the following changes:

* Move the single-output constructor's trace and return before the
  error-unwind labels. The success path will fall through to the trace,
  while each allocation failure will unwind through the appropriate
  label and then jump to the trace.

* Split load_yuvpp_binaries() into a scaler-descriptor cleanup label
  and a trace-only label. Failures during scaler setup will destroy a
  partial descriptor. Paths after the normal descriptor release will
  only trace and return.

* Split ia_css_stream_create() into an error cleanup path and a
  successful stream-registration path. Initialization failures will
  destroy curr_stream, while the existing non-working-mode teardown
  remains unchanged.

I will also include a cover letter describing the series and the
changes since v3.

Does this approach look correct? If so, I will prepare and send v4.

Thanks,
Guanxin
