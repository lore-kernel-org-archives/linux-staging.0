Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906713;
	b=Tu+CDigQam/acFf34tMuE08ljC4Rka9jW+xbxXVaJEaFuUoC3A5bsW9QlWT6BdWr8c0A
	 Nh+9vRgnie9y8Nt6oiZHxnR8W6T6vATDUU44NGRopPAkjKlHKVNbmz02OcLvBDwYrxRxC
	 RVzeLsHKMrGGcgvq4/s9HWfdsCNwbq93+EoT6ReU4L+l+xfHwhCKEtfRGo4Lj88K3zi1p
	 +ipcXeS0edfRN67LZgPZpOzqIwKVvOzJUNxM77Zp/pr34hmKk1pcSh4pL5K7fZbxklzC8
	 +s9O3fGjCSTdNXUxtiYsd0BTbtajD5CjWFuu3xeHbxWboJl5J91M1riYnCXrnUi4BMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906713;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=kGYyhosBkqIA6Z1HQwRZzgBqXPfHvXhgtVxGB1CYAdc=;
	b=4zgtrqadd1ATPKx7goaSNsQBxJ1EzNBM+X0jNCy3L/CEHI7+m6dVeCMfqaLXRCvvK30/
	 WoldZCzdV+F1OYzbDTVA/970B3RC216fYJInSjBsjDIRtgW9MWSFzXq7tyUkAai1KftaC
	 RVtoSFiNvglyt6w4p3F1YvoPNSq9C4UVPyf0aqXFuBt7nQZjUEsdlQERAKbLcQ6T5fZ24
	 HWo0+rIS+jMQem0gvHrs/b5ukZ2JitbEcYoArW2DhGtJmGjxLprwXfdLaSn38pCDmdgoC
	 FhsKWwrSAlr/r0VElAUt3Dbg0wzRH2ubOC8DjSkdwfsWvm6SXPvJpezr5+yoxKj24xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="RNTx+/Cw";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FAD606A334
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 12:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FAD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RNTx+/Cw
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076a0fce;
	Thu, 10 Dec 2026 20:45:08 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: andy@kernel.org,
	hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix potential firmware leak after partial loading
Date: Thu, 10 Dec 2026 20:45:07 +0800
Message-ID: <20261210124508.151073-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <awP20Wbc1Fh2dWpN@ashevche-desk.local>
References: <20261120173523.3923967-1-liguangshuo@mail.sdu.edu.cn> <awP20Wbc1Fh2dWpN@ashevche-desk.local>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffc6f7a03a1kunmb18f508693377
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSR9LVkwdSxlCTUJKSBlPTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=RNTx+/CwLJmoEJmPRVRNjcHvk3nsqF9RhIQFAtfd8LJwMNYa37aNv1d7jhi2BQYKIT4tXGidswf8Naxe+iQKwnMhhgmdPKV3mAnyoHwtdCAk/ZkgM9SiWotTRDEjCoJl5i8fDZ2FJQQleyUSxeaPh5COvyaae76+d4BTFyi2pPo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=kGYyhosBkqIA6Z1HQwRZzgBqXPfHvXhgtVxGB1CYAdc=;
	h=date:mime-version:subject:message-id:from;

Hi Andy,

> Please, test on a real HW.

Sorry, I don't have access to a machine with AtomISP, so I haven't
been able to test this on hardware.

Thanks,
Guangshuo
