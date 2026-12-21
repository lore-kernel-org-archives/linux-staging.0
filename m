Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856245;
	b=e8oH4F3+fBIJPGeuxwq8gd7LECyhgsw+WxVL8sdHU/MxECLjlZK/+da96lcL5LKU40PK
	 8ZqKzxn218947EzK/6LuOOEZk4JywVlWkOVOY1EAMfyRm8gKfjDWSdElrSI2t/sOHiIMp
	 yoNY+NdP8Yes0/QCZmlEMJyEVxhIKrAjwOUc2o13WiLOyh0Kc0jRu0F7SnLrMhI1D/1go
	 ymTKE1DEEGIqtOrvqimTtzkLgkUz3vtEonzrZyhJpH+X1h/zA6fCeC6Z4IfjFReYtZAye
	 RkV6GtAExCf3Cjb/l1hyw+c5k4IsUSjMFViyI0oZzvV8V1ODtHzGNigTm+01SvI6hVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856245;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=H+Ul3zBHy57c6mnr7MwC7PvcMQgqturerAKQtrRBHPo=;
	b=P22eKI1GF3EZP13A1ykiSyDcg9eUNqM7UjtD2+FYsvBRx2LIm2ozYcYAM891+3ngw78C
	 5eR7RBS1i37y1HYa35/VOYrxqEogK0F62EC7Ye4kvURuaIKjw9fD/7Hh2ewfrHbYY+dZd
	 nFLDMahI7o0UGYwPWojxJWmdDwvPDfCWe8GSXUqQZyfve9Hf4F11d2uY5WV7L2HvbEyy4
	 epZHqD6q/2sgsUOl3cMOyG5iJ3s1iwNQWtr+/VA8gBSxzNpdu+5TVoTFQOR3Ned82wtQq
	 olyfjp4ZYhbcd7abQz0r95FBL+RAl6OhtRb2Ply22yaFrO7PXkyIPShTjNO44mCxbbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lx5HYY8T;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E064A606A31A
	for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 12:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E064A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lx5HYY8T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797856245; x=1829392245;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=H+Ul3zBHy57c6mnr7MwC7PvcMQgqturerAKQtrRBHPo=;
  b=lx5HYY8Tcf/Gt9OB1ES+XFeyVRkt7K3qkyI7S8n2+roZeYTq0j4oh7X1
   KiLEt03rHwDb+U7Yky2EDNyLHD8guNA/wkDSuaoCHY7VpDCIo5FXEqa52
   2A0Y685+By0tM1/5B6MPzxncUdZas2UjAHxjLESDO32owb0PjFgIQMwjt
   cfpyFCbyccMG6HKk2GnWfdW1Mn6QMFCgLBpxM7CPLXMDs775q0jmELQZE
   HeNHTYVI6Phw+5HypKR4c7dFFYvuAtPbwBKzShV3QT9Onap7z1TBAeKs9
   2WYosRh9MuQeIiryHCUYtIDCK9S/SAXWRVfojoSg17dOvsKaU9XhtPeMH
   Q==;
X-CSE-ConnectionGUID: ePYQWQVmQM+p96AesmGbsw==
X-CSE-MsgGUID: arsZyqNYQIqUhaw+tDoN4w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6844543"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6844543"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:30:44 -0800
X-CSE-ConnectionGUID: 5NxuSNvtSgOkK2Prcn2aBQ==
X-CSE-MsgGUID: KwvgqcDiQyeaZQR3xz8uqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18600695"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:30:42 -0800
Date: Mon, 21 Dec 2026 14:30:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: thedirtypanda001@gmail.com
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: media: atomisp: remove unnecessary return
 statements
Message-ID: <aykb7183Iea3GYBf@ashevche-desk.local>
References: <20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 01:06:03PM +0100, Jessica Höck via B4 Relay wrote:
> 
> Remove redundant return statements at the end of void functions in
> frame.c, event_fifo_private.h and pci/hive_isp_css_common/host/.

No need to list the files. Does this patch cover the entire driver?
If not, why not?

-- 
With Best Regards,
Andy Shevchenko


