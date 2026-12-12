Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797063952;
	b=sMFv42MW5wSVE9SMgdNwTb1hDHSgv1x+/XywKNlNCVdcTBVbxlj655v9x4Ue3NLFe6nm
	 1olMvfd7HZmpsf2pOSqUoOG5Z2DtNcju1u+ekLa0f5MDAccCXfCDvaik9ci0+ojN7mCnf
	 voRRWmW2htYJPPSgc2CSh6C15ij3IYCtDAKIJZHIklTMtGKGvWS5w1kxGGLjDVsDIs9lw
	 ARajrw4cWcFTDJH4xAmWdzQLvkfgVmXXWcEwM/q93HEeSIhPwjN/q0E4k6OqJZ8gLtHg0
	 9f0phkuKWYHyzh3JKYB2FQiuWrjkut7sxq9eErkIVphOvinwenfHkc9Siy74W+tJQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797063952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ehyovCCFKSFzmzHugzPDT0ixBgAqi/jk2EiYcvphNkM=;
	b=MNgZirmBcEt/Pr1U5fOlJ5xiKV4KW8B/JRZb/l8lCZOBVYeM5ANDKds94NKj+qqns9r/
	 4X+bOKeY6RVvCjN08Fd1jDnYp+5lcecFnvU8aH0nA2wQNzPl9fLQZ0ku2ZWJXtELXegvw
	 o+xQz6QTCIigvWnqG5Bzi48pqVvDKxvLRNvteXBQlc9APA3VpRhjnplg/2oBC/mwuwZgU
	 Nh5E/TCj1ByBPrTkPVXijKWJqfIcFtxsoGfdX8DAV/K16XPrYkEVM222xzka/nuVUoom2
	 r8O2on69yQNxOzX+kGe7kKhqGHb8zmZtKH6FMVQn72iURiwpoM6gwvvEGD8WkHKnUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PYUytbd1;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274E0606A31D
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 08:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 274E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PYUytbd1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797063952; x=1828599952;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ehyovCCFKSFzmzHugzPDT0ixBgAqi/jk2EiYcvphNkM=;
  b=PYUytbd1hSjJp0jsV/WXHJxu504RdUc5YTSi3Sdqnt+pKKl6wDbOaNJn
   /3qx1bhHMN+D5zPnCbKL7eklX7UeW7soFTEqqJDd3ww83HBRIdxwpIuGb
   QywXEl/Yf+Rp1kvjDjoP9BbteYmNe2WWe5yKhnMtrpGCwAtYaxx2/fGN2
   VxGdGVqSHjemTnjbv/D79NzlS8lWCNddDiwal56y1l7UvlWq+v8/tuwhp
   aXCxZeOHPMPvmFlRzPUOHjlwn4jmsUNXYmsOx2ydLlcEGZkGJuOKpkmj1
   495DeXu+bR1ZqLH/YP+4IBTnH5vYg5aWJH9sj5p36tsB+2SmgqJUnJQaz
   Q==;
X-CSE-ConnectionGUID: asxoeyYeSU6Oy+j6BIOxnQ==
X-CSE-MsgGUID: CT7Ocss4R2q49RQxLUQOmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6084536"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6084536"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:25:51 -0800
X-CSE-ConnectionGUID: 6sp42VP6THSq0I3OXCshiA==
X-CSE-MsgGUID: 0fjiwnHJRyqkFucySYJ9Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16042499"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 00:25:49 -0800
Date: Sat, 12 Dec 2026 10:25:46 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andy@kernel.org>, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] staging: fbtft: fix unaligned access in
 define_fbtft_write_reg
Message-ID: <ax0E8UhBC7YHx3ii@ashevche-desk.local>
References: <20261212025700.229039-1-13343032355@163.com>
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
In-Reply-To: <20261212025700.229039-1-13343032355@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 10:57:00AM +0800, Zongqi Liu wrote:
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
> an unaligned memory access when dereferencing the pointer.
> 
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
> 
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.

...

>  #include <linux/export.h>
>  #include <linux/errno.h>
> +#include <linux/unaligned.h>

Preserve reverse xmas tree order.

>  #include <linux/gpio/consumer.h>
>  #include <linux/spi/spi.h>
>  #include "fbtft.h"

...

Still there is no explanation how this was found and no confirmation there is
an issue IRL. Please, provide a backtrace or other type of the description of
failure and describe the HW you are using.

-- 
With Best Regards,
Andy Shevchenko


