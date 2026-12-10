Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911299;
	b=Zu2o3Lae2Tnzaun+1uxR/IxSRlM0Mxj0EBYJuR4huNQI9ly+E1zOu39BjQxUdnkb83VU
	 7NbyEYxMrk/sQc3CH9OsKhRsEZsYu0gXBMsQEMGmleJhXtrg0di/Gm3Llqjladieoejd9
	 /FMvoGae9r+AdWrBxysUSQIXtatYODm1qwb7wXJA9kTIsjQWZfTxXDjkNJj+MRVm210dQ
	 Nr6otj2JmWhxRTve3ArJvGEDq7vak/YVMMLPPRRyWcHWboJh9fSqOJ0tl3p7ZItyXwiut
	 28KDNIr50uYJSiBy+rYGcGKWJJ+MTHGlWUCkP7phIZ3z2hwR7QaRk1gbV4W0J0jar0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911299;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LYGJnqw3b+b8Ghz3ry+/0zhogRSSoNRKbW0c0We3ZLk=;
	b=SMyw3di4Q5BbbYqshb3xs/TfpgnYvJnxfIp0eHxbSLCFU4HBe10ENvJX+C5ytAW/3UEC
	 Jk//WjW8X410aDTWSjtYjTINrhCF/apOtQ5PWOXhaCpsUvm5PNLw3RUPnZbIrPkQfB0wP
	 C12FlDyHBYXcvj8ksYNWLIrPu2CHGCF47dre9tWHUbd4/5o+lDm+qIUTD9ln/erZq8slP
	 BCe+crdDnbQiPgaWJUXW2olAuZ/QUBm4z0mYu+Rz0f5nF5YBFMFhPogGPN6o7DbHHMfP3
	 elefxfVrgTa9+uxnJ/zMKzwypUtLUDcsuTzLo3oTMLRRRi/+bd/UoXN3v8XGinsbldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMuTwtjK;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F79A606A330
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 14:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F79A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RMuTwtjK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911299; x=1828447299;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LYGJnqw3b+b8Ghz3ry+/0zhogRSSoNRKbW0c0We3ZLk=;
  b=RMuTwtjKfAJzGvgSNlD0LJzLOCHDfZ62mTYCp7TyPclIpiO002AGYU3V
   cFurT7GNK6C6e2yDE7KUeIxnFgi2MEScNumu2zvEJC2tFgdgYN+3Yy0Rl
   f3wvoD+u8MNk5Ngvr6jvTkUwDcyn4skj+k4iX0aKopX08NhTTEA+5deo3
   8/xaAxXsFSl61dOFXlRXtaxkmzZjMBdBhlREDdrI9UdOpEDLWnDWw6PhL
   CaMFAG5VUbSkA7j6/F6Gg724cPqkmeOJVTlskSuh9EujgPIZVBjDxAgaU
   ZyH737Ew9wcwTkZkZDvaulsm+RcUZ4Ojro3kcWWRN93emnCs0wPpzEQ8p
   w==;
X-CSE-ConnectionGUID: zreDWeICRVW55WHmEI2dxQ==
X-CSE-MsgGUID: PCIMuRmYRtasK5Bog86v0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5783037"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5783037"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:01:37 -0800
X-CSE-ConnectionGUID: GVfpU3SDRYO2hlpVlyLZ3Q==
X-CSE-MsgGUID: bAaSx3MwRPKtkGjCz2DtXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15614044"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:01:35 -0800
Date: Thu, 10 Dec 2026 16:01:32 +0200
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
Subject: Re: [PATCH v3 3/6] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <axqwvCglZQjcW3qT@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-4-punnaysharma805@gmail.com>
 <axqv_LJt1mjvQnqw@ashevche-desk.local>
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
In-Reply-To: <axqv_LJt1mjvQnqw@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:58:25PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 05:58:58PM +0530, Punnay Sharma wrote:

...

> >  	case AD5933_OUT_SETTLING_CYCLES:
> >  		val = clamp(val, (u16)0, (u16)0x7FC);
> > -		st->settling_cycles = val;
> >  
> >  		/* 2x, 4x handling, see datasheet */
> > -		if (val > 1022)
> > +		if (val > 1022) {
> > +			st->settling_cycles = round_down(val, 4);
> >  			val = (val >> 2) | (3 << 9);
> > -		else if (val > 511)
> > +		} else if (val > 511) {
> > +			st->settling_cycles = round_down(val, 2);
> >  			val = (val >> 1) | BIT(9);
> 
> Not for this patch, but I would rewrite the calculations using plain decimals,
> or using definitions and multipliers like 2 and 4.
> 
> 			val = (val / 4) | ((4 - 1) << 9);
> 
> 			val = (val / 2) | ((2 - 1) << 9);
> 
> See the pattern now?

So, the all three can be combined into a single calculations.
For 1 it also stands

			st->settling_cycles = round_down(val, 1);
			val = (val / 1) | ((1 - 1) << 9);

-- 
With Best Regards,
Andy Shevchenko


