Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170211;
	b=gMPXAAXsH9cV9cBDeuiRZQL0JmzCmIAupkd5S+rNmD0DPlkGu914aFlUivpqrx4Vu50s
	 sv5NcGGkUjELi3gN3qE7B5X9pRu54DqK/EtbbOKBUutaA3CvTx57iZTDj/18MIPu6iHhT
	 o2QnikkcroPFxSnNlY/g3BKt9KcfzSyCnCPZjI6QvmK/bBvhqgfqkfF2fz1Hnu9WuHmXr
	 2H5r+U+7HfPHKtzdyNpLjbnZ1pf3xLG6UNXM+tkYZVbWq+T0hWZTaeugaMS6xl4m7Idst
	 YNtk5jA263EKJ0JV+Abbd2Ld1wLpvCkftIaJZkDOb7ZSOEW0qTKGx2DETbJZGEEZvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wm9tMLkCH6ovy7W+TLfcJ9jQ+ku1aG/z98dfBsC5liw=;
	b=EGYJF///2TXqHF2a0Yj3kDGlPCmurWVmtU9aqoNd8niWrslVh1KadVQrOpt3wQZVnlPC
	 n7atzGACE8NUgYpdW6y7AfwAVc2hAz5nLCB4pUAfzdpPZg0ziuK0oH1YoyC+NO4XzOaPm
	 wAADlAiv1sgga4n3HMRrv2gNmRFzmBoFdHCFPVMvV5VI1v5QfwVnVuUs2o5/EOasGhB7c
	 GSVAPGDUX0tQXG23jjy7s4Hmw3FrMFb4mzsfLLIDZgm9r4bhvVeqxGEV2Bdzanm0E983l
	 i7fVZJ0aeIHbtxliKTtEpdrXruKsjQXAokYPcuehu7/VAkoithbyfbCbfDIGxDusaKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dceOTM8c;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AA1606A31D
	for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 13:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dceOTM8c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797170211; x=1828706211;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wm9tMLkCH6ovy7W+TLfcJ9jQ+ku1aG/z98dfBsC5liw=;
  b=dceOTM8cLZHJE8yljctyfMRhzdtntbaylBSwjnj1xmLj5unIN49Hso4E
   SF8gIO47mNrdMXSnd7G/mb30EIDa+B51YClgGmxUiyWEHCixlGWZun9lK
   fs/+HtBdtMn4krPWblGJ4/pLKY5COHfOZOC4usSZEm5S0rC7FRCtv75il
   qFeJfXRrisISgahpXjKMihJpMqkffHZifthtxRgdxKZnkOkBGScWgd5cu
   pDj3laFQqfCkedFtPG55qW1EQ2lVkE1QmHz00dhTvnqs4VrHumhJGorOr
   eLu3WvwfywVEiGafq3koWlY1DRfXjzix2DHmCgD99XNr3w7vzgRUKcbLl
   A==;
X-CSE-ConnectionGUID: omZ4NCEvTe+V/iA4eQPdrQ==
X-CSE-MsgGUID: 9CpGc13+Qo2h64+lF9a/2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6319423"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6319423"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:56:50 -0800
X-CSE-ConnectionGUID: kGqzHLqdRe+1q0bFcxMHMQ==
X-CSE-MsgGUID: aLv6Sk81TGeO1ffiE9b0+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="18354869"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:56:47 -0800
Date: Sun, 13 Dec 2026 15:56:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ax6kHUr8x8tZf4Be@ashevche-desk.local>
References: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 04:21:29PM +0800, Guanxin Li wrote:
> The single-output scaler descriptor owns five arrays. If an allocation
> fails, the constructor leaks the arrays it has already allocated. After
> successful construction, load_video_binaries() and load_primary_binaries()
> also leak the descriptor's arrays if a scaler allocation or binary lookup
> fails.

How did you found this?

> Destroy the partial descriptor on construction failure and the complete
> descriptor on the affected error paths in both callers. Clear
> num_yuv_scaler when the capture scaler binary array allocation fails so
> that unload_capture_binaries() does not index a NULL array.

...

> Fixes: ad85094b293e ("Revert "media: staging: atomisp: Remove driver"")

Have you read the title of it? Doesn't sound right?

...

>  ERR:

Can you fix the rest of the cases using a common goto label (say ERR for the
consistency) and add free-kind calls there?

-- 
With Best Regards,
Andy Shevchenko


