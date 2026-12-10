Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911921;
	b=vS8siczDLoNAf2soOROI2d3XVpRJbfIZFMYEzfaiIb8yeHl/Eskrx7eAQ6BvUocaQEOa
	 EpaJe/tyF/VyLizyPDFxk1Werp05f/6TibIFjDMu8udD2e+XUbR8M3CoADTnxyy0nfVCH
	 MTCFU3HHgGszeKyIktSXXiqFhjayLtkkI7ecxvrW17zENmr6BYM4vSRaLUYKT2VYwv/c7
	 YuUwHJFMap4k236A1MtiIsd7cifewDnEfajk2QZX2/lafKJRIGLeMBx4V/Cs+At892lDL
	 8nondzbCtmdOpVVJb+LYPfg1nLxiuAiTcgrT++CrcwbXshHOdzUn2AuP4VdPVeN3SWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911921;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=lg+bNCkzdMMDDkjlZgAgaMOKDrnVKYEK2P6pL6UkeCs=;
	b=YF5lsJoxeY/odqNeoG7IHYPeRyE8IThnGc/Sth2WPwVEjBJ/Ju0jtDio1GbxkpveRmrS
	 Sld4x8pHjVE1iPsas0mENWF81QaYV2cxW/A0MLS6vwB05rgTDfXB2EKPPry22LrNURmbn
	 tA+o/fnZ2JJOByajz7sLCAtl4yU8NrmlIl3AzBvkNtMl9IQMzIV+1cEl/bJVrHj6hYAEg
	 mma9qT8V714JAZlNgBofYF8sGam+iH8DzkIvDQQDN3hxklTupEvxGr1YCzarEh1xH/2Sa
	 TSeSyPgK/7nt+LUNWNuOv5WaC8Iopbh2IbQtXJ2SZZ9PH5BLXmrLndp5PjkgRkmTAWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mInXXoPC;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E9606A686
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 14:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920E9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mInXXoPC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911921; x=1828447921;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lg+bNCkzdMMDDkjlZgAgaMOKDrnVKYEK2P6pL6UkeCs=;
  b=mInXXoPCO08UvXbyjg9Kt1Sxpwl1tjgFTXb3NiDtD/1RrMKKS6J5oypq
   uu7XA5Z/fh/5saX4cMLSm3fvTbon2kwKBodWTcBlvE2lxZ8Swdbmqd8n7
   6Ig29D72e1KzJieA4zaFwRoc0OCBqayN8rZuQQjD1bVqMMZ0irjAtpIdx
   XPJvpf+PGgdCEFAE3bjj5DWhuueXrzElUEyD4cax5ZJmdh43zn84NKHlj
   GLwk7Rqq1zxGr+Sq0q/fDd8qJThNCQ585ZQ/jTqqcM9KqNlYFeYDZnKH0
   MtOU0Skb7uze/NNTOi1aG+S1M2ZlSwl8OI9utX2LZUDfMz6QMsQmER4gm
   Q==;
X-CSE-ConnectionGUID: iIzDeEK6TiyTMFOOY5bk0A==
X-CSE-MsgGUID: mReeQzqVTDyZkC0S+ueHSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5809903"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5809903"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:12:00 -0800
X-CSE-ConnectionGUID: aLms6vM1SfOSRzpWGEaBbA==
X-CSE-MsgGUID: 5k8t0DkpSiKTXFarfsK2tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15406017"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:11:57 -0800
Date: Thu, 10 Dec 2026 16:11:55 +0200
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
Subject: Re: [PATCH v3 5/6] staging: iio: impedance-analyzer: ad5933: drop
 casts in clamp() calls
Message-ID: <axqzKyaFvMqupa-p@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-6-punnaysharma805@gmail.com>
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
In-Reply-To: <20261209122901.168754-6-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 05:59:00PM +0530, Punnay Sharma wrote:
> Both clamp() calls in ad5933_store() cast their limits to u16. clamp()
> works fine with a u16 value and int constant limits, so drop the casts.
> No functional change.

Ah, cool, already suggested!
But see below.

...

>  		st->ctrl_hb = ctrl_hb;
>  		break;
>  	case AD5933_OUT_SETTLING_CYCLES:
> -		val = clamp(val, (u16)0, (u16)0x7FC);
> +		val = clamp(val, 0, 0x7FC);

Why not 2044 here? Or actually 511 * 4. See my other comments regarding this
case.

>  		/* 2x, 4x handling, see datasheet */
>  		if (val > 1022) {

>  		st->settling_cycles = cycles;
>  		break;
>  	case AD5933_FREQ_POINTS:
> -		val = clamp(val, (u16)0, (u16)511);
> +		val = clamp(val, 0, 511);
>  
>  		dat = cpu_to_be16(val);
>  		ret = ad5933_i2c_write(st->client, AD5933_REG_INC_NUM, 2,
> -- 
> 2.56.1
> 

-- 
With Best Regards,
Andy Shevchenko


