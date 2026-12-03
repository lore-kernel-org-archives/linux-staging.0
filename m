Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294031;
	b=p1Qmub919Eg7rPwFDZ59ooPG5asit/ZwqKHEoRz2EK1K8hT96IPdjcuRRoO5z1l3U6Jx
	 TRTQRszcOxm/fcAn8FaTE3+DjKbI7J6UdIRG1nfG4/G+/AqDuAy/AxrV9NJSRbj/x/8s2
	 +yQrq4G/NN429CRn6iS7kD723Ob+4AaFIN1Z9kZqduOZHW2/3rJqtKisXYDUBaBT7GYbI
	 vFStWb/E4ymgn1Z99JoaWh2SSm0QEzrFPxNVnw8szVoa41GcHUt9H20j1gzU+ijnj1nYD
	 ljN6dExjahOWX+L6nC5byVeSHsDJNt1ee4B1w/uc5gDsM/Ju/bx45e6aAZ2yv6QDJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294031;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=dPj+e+e5TSiBd/rav6plgzewf4TXZfnZy2ITBwNpT0Q=;
	b=XVfLk1tUqTRv7f6fS6TXVQWeY6xHRnZlHnC7DAl2H/jtfdDeH1nxcwOnfsnPZ5BWwEx6
	 +lb/sckSIhADOZdEq8WCarR7RmXcIJLjlZSlOV+NsyPDsZWZMcZg7/BBYhiQ56YTpIybz
	 Raij8O0OnaW+JUQnvSKkIT033JVvh9+kg09R20e6U1XTMmB7AHGB8AH4lufKQaDiaepH2
	 FvAMHTu97LLBHfwD6PrsiftESIWvT1I+tGlwoL6B5j8hgsfrWw3eBQolqNHDJJV4Ae8Db
	 Y+G5gJMsLWErbudea0V9ZJdfSdpfoC46QylcLZXgkmUtEKKEAdv/VSiVCfmSmUhuOeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKYUrftt;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D482F606A32C
	for <linux-staging@lists.linux.dev>; Thu,  3 Dec 2026 10:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D482F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKYUrftt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796294031; x=1827830031;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dPj+e+e5TSiBd/rav6plgzewf4TXZfnZy2ITBwNpT0Q=;
  b=bKYUrfttyu5bH5VVvCRSHWakkJVc+dZZ+BhmqL8OwhYV1un7z76DOESM
   bbiQEQ5Xn2026Aku0HAhMQoc2ZcIWn5bTfeb54fyq9Ahe/fMR5NT8LVav
   ayVL344yQ5eNW/w6ancm0F/v0PS+iEayoiP+gtt7cis6Fs7Qpmv+/DHuq
   iD8UPN5W5mH0mBdX3WMygWPwX64MUxhWdK0GnHZZ1bweiUzNibTXZoh8p
   PJgWxwPFmqZehvnRK+WVkGTqewNGVMeN9aub/l+7WUfnY51bpb2mDUiMz
   ybNrqGdSxZvk2LnwMjfOE8U7ojGxl+NMrdFkZCpJ5ldqBcAxWD7kabtl4
   Q==;
X-CSE-ConnectionGUID: gstszJQjQXGNGYDgyfwhpg==
X-CSE-MsgGUID: ZZHrwoOGQquEXAK0vqAxSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5265460"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5265460"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:33:50 -0800
X-CSE-ConnectionGUID: oko9cuN1REyzdu/preYV8g==
X-CSE-MsgGUID: oyjkB8x/R5eYCatV5Om8nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15443033"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:33:47 -0800
Date: Thu, 3 Dec 2026 12:33:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux@analog.com
Subject: Re: [PATCH 3/4] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <axFFieNLGpmK_x0E@ashevche-desk.local>
References: <awmhXCDdp73f3Szt@ashevche-desk.local>
 <20261201160247.193713-1-punnaysharma805@gmail.com>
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
In-Reply-To: <20261201160247.193713-1-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 09:32:47PM +0530, Punnay Sharma wrote:
> On Fri, Nov 27, 2026 at 05:27:24PM +0200, Andy Shevchenko wrote:
> 
> > Are 511 and 1022 mentioned in datasheet explicitly in plain numbers?
> 
> 511 yes, 1022 no. Page 25 of Rev. F says "The maximum number of output
> cycles that can be programmed is 511 x 4 = 2044 cycles". 1022 is just
> 511 * 2, the max you get with the x2 multiplier.
> 
> > This is a mess with shift by 9 bits and plain numbers like 512 (511)
> > and 1024 (1022). I'm wondering what datasheet says about all this.
> 
> It's Table 13, "Number of Settling Times Cycles Register":
> 
>   D15 to D11: don't care
>   D10 to D9:  2-bit decode
>               00 default
>               01 no. of cycles x 2
>               10 reserved
>               11 no. of cycles x 4
>   D8 to D0:   number of settling time cycles
> 
> So the shift by 9 is the D10-D9 field. In v2 I added a patch after the
> fixes that gives each field a mask, builds the register with
> FIELD_PREP() and takes the limits from FIELD_MAX().

Okay, can you somehow incorporate the above information into the code comments
and/or commit message of the respective change(s)?

-- 
With Best Regards,
Andy Shevchenko


