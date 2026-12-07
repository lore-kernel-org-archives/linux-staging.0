Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663537;
	b=azsMmyuxnAfdb4u6LdnkiOXtyxt9xugCEBRX8lPmGyiYLFaPlkWOALIR0gXczjDqSqoS
	 9jLPisxcj0PJK94VakJk4f0VSncRD/dSJHSHI608rzbPpuNsBaFlelIUO3/jo9/ANxdnj
	 F6683mS+cxjKMJ/97Rl6sxTA9jbrhQ+nRF32/ciG1X+S+NfmUF2g8hb1wKH7QNR4YZShi
	 w5qcXkFKKWWQ04QZ1d4VxqGcbYX0IjH9BHh9xQ/sUHoeAiTQ4JyYoNO6HjsU9GN9Ttjsr
	 h7SlEn0xlMVn/rKBfcQQhpMdfn3c6paRdo9O6wr30jETV0CupaU0cyjEF1HyhG5xJKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QpJg+jhaBtx+A6NIdAzwZXFLVuzfxBzmnJRF/446Mio=;
	b=W0cddxmgFv1AUx416KvYkIVX0WXpl7YxoJ9Bbd3ahoKvUU8MHattNx34d/YUygA0DHuF
	 bkHftlsag5TA3WpTuwQ/BkryV7deApcZXROvfqNBP6+J5QB2njN7h5UlhSKHwsHtol1o1
	 bKuJUwhfB+ztRMomQXvcow1jcZyXjaVygVCZ2t8JcRxWaNOg2m6C17iqbvLGNPbtkn6kl
	 gCA9j1sqKKqltGU6yFDggmdd+HGM9xo4VEVt+wcJB+mvAIAOF5oe+br5BF8SRqG92eeo+
	 B8urTpH6/TofcmPbCA013Sdbc1ZJcEQDS+0CJPlaR9IsaVNjAgkqkSB9JH41VoPdj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N+uSX65j;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A6C606A338
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 17:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A6C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N+uSX65j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796663537; x=1828199537;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QpJg+jhaBtx+A6NIdAzwZXFLVuzfxBzmnJRF/446Mio=;
  b=N+uSX65jpKd/lh3ETJ/hNE8Bev+ONw0pbHwfZOX3BoJ8OmkBc02VX+mw
   efhLNwg+JXkmVZRD1XyaraAaj2otqHS8D0ZfkhETEPMhun7YbaZalU9Jw
   U/Wuk75jWcKRrEwF3laGi9WuKqzbPeHScx11PWn2fNXlpLECk9+LpCU+X
   R3y4i58m9mUvcSPfV3CsxomZMR9sX9ifxTHntKTHuDtnvQYmVUZcMtPBx
   Sh0IMEOI/506iOI9G/4pGvqmA6ev1t/AjqdwVe+g7yotWDOxDcIuA9VUz
   13smq+ov33dPv4+ASX/QTXkbabeL2oTIaot6/kRQETmueadUQWmug0VzN
   Q==;
X-CSE-ConnectionGUID: k7IrIobPQn+/HNjHTdq6pA==
X-CSE-MsgGUID: wJ5IKddtTf62S4B4qsfz8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5491323"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5491323"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:10:29 -0800
X-CSE-ConnectionGUID: 4Qbh2HxRRgWMLZMf7jlQkA==
X-CSE-MsgGUID: LgSJP7RdTcafa78KzzQ2Dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14961234"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 09:10:26 -0800
Date: Mon, 7 Dec 2026 19:10:24 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <axbogG0ak8Mwgtga@ashevche-desk.local>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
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
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> 
> Remove trailing semicolons from macros and address checkpatch warning.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


