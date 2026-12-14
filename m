Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273465;
	b=C1emyhqgo96MVcz4GmJjQPuEsQc7zQVBFbZ3TMc2Zw9Oxe3eY2S9ggPq8FnEgFea81FY
	 WaK4qGzdKpf88UaNG1FyZpQFWTO26k1JKka1YpgdL3JrPM4m/6LJ3DaGAUy2xGJ3tZH/t
	 EIlQQYTe7driDwcY+r+wfWYeCvVDKsPilcH1QKuYgY4jtwUQIV3UGRd4aSR+RSTvFned8
	 /jZdpJ+GvVDR/bDISSlbe49OjmzHIBawABF9rZF/cNSOiWwEMJPDYEFwe12+5sy7eSktT
	 cU8UBOmuJMpKDkpk2wt8C4qlZToRNb1lwABRAw6TqBIq+EoIkABTlb8T0ADYNfWNPrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=5wO7DsKENJyc3+LSroQu5ARA0Dx98Oq/ymNvrowdbBo=;
	b=KA1h+/BJe7cPQfi3gfInXYnbHKNe6icInPC+76+TXXNyxeBTYMls94YubgWs2yeUofWK
	 iTshXUXqcKIIpj3/mr0O+umAMe4xKB5GQ4Xorgl4LmqgcWYk/wohDyGGuxaxh5lkkPX+9
	 RhUsIpg1pbIo/IwV9DlWinAiQrKyE8w3cVyymK0dABI4rYk4C//9bhfTC1R/IYhbvRmQ/
	 qaY9vXiANsSohOltJEJI0aeUb3H0+0Y9fD6kUN0okC+YH7WIWEFNvSj55B7Qfxk75i5mk
	 4cvRQTSsm5IJZ8jz4DMpHfs9LWFX2yN+SAbeLwnmCeeXmPBgo7XfcAIV3c8FHADefkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lF1Y3WaB;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5777F606A31F
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 18:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5777F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lF1Y3WaB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273464; x=1828809464;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5wO7DsKENJyc3+LSroQu5ARA0Dx98Oq/ymNvrowdbBo=;
  b=lF1Y3WaBhYjY8Jd+KmzLHg6ESogMtGNUQli/al6PIkNPbUzznTi4TiYr
   mQtKjd2YF2rXw1P1EDsxTs64teGRxo0fLw3YE9c/zojHnsUxFyIGhx3qc
   PG54r8YQkYyS8GF+6DSJcrbsX02ZiQFh8MlG8f+T1UcNMsFroIzTyjNFQ
   wIibxGLerrpQm9LY10b+o93AoFWjF6dbEupU4VqALcG9SYoVA0i1X7PHc
   lU5V4d3BvepMlghhekeJ+K8yPQ40h2Uzcilu9U9Db1jzdQPd59pb5tMoa
   we9rCyWk950bfHqdC+rpuIwTLERNemPJVM7+6FAm5oM0wPBWK+rHJRN9B
   g==;
X-CSE-ConnectionGUID: d3gOQdy6SginTH1eOBT1xg==
X-CSE-MsgGUID: vhm6HerYTU2t7PRULkPIbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6329351"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6329351"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:37:43 -0800
X-CSE-ConnectionGUID: IKBkrguMQoGYsO7DbwO17w==
X-CSE-MsgGUID: M9NMWTMTQNOEg6tptAK6kA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="17179136"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:37:19 -0800
Date: Mon, 14 Dec 2026 20:37:16 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux@analog.com, Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v4 5/8] staging: iio: impedance-analyzer: ad5933: drop
 casts in clamp() calls
Message-ID: <ayA3XOU4KexMSvyX@ashevche-desk.local>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-6-punnaysharma805@gmail.com>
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
In-Reply-To: <20261214145256.196744-6-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 08:22:53PM +0530, Punnay Sharma wrote:
> Both clamp() calls in ad5933_store() cast their limits to u16. clamp()
> works fine with a u16 value and int constant limits, so drop the casts.
> No functional change.

...

>  	case AD5933_OUT_SETTLING_CYCLES:
> -		val = clamp(val, (u16)0, (u16)0x7FC);

Have you read yourself my replies to the previous round or you asked AI to
summarize and miss?

I pointed out to the inconsistency that this one should also be decimal.

> +		val = clamp(val, 0, 0x7FC);

-- 
With Best Regards,
Andy Shevchenko


