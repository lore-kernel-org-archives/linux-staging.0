Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897374;
	b=Sl39GK8TmrsyufSBDyy+wh4qJxp+vPMJg13KLTCMHV1cT/BzuV3I+O7pBLyIeBrGW9sa
	 P9yB/+OmCtqiNFIM+dBi1x6xGMH/krhwy2M6EpNTA+LEPKVHvTn9RlultrAbyegsESMD/
	 AWDgxNqPEKZxzBED0N/ekEhcpoy24a4vSQJISeMUHhhllMeyS7BylcsqEHRHSKaPxHHVp
	 RAiEMwY8+pCSZizuf7MyS44qbJ9fseyM+ee3Z18Ps88vDiVg0PB/oLj/RBXEGV0cRlaqB
	 ghc5URP/UOe803S+YRKdIdu7M0xEc80J7uchgwgYqMXqciAPYgXt8Su/g5rkra9KGPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
	b=19THk+aAy/WwZawcGjiq6FcUk9fKVFelMjpNTnpFiZNS1AksOLDgmba+Ct6Ib1nPjUbg
	 3V8g5DnIygFtp3+oq/hewuDPMsXRxuaX4po1wA59fdxorYIy77i74x4AV476rWz6Pqpw/
	 ex44/QbziR4NgvA+fu75V2mmEDtcOd2TK+PhLdUHzR2Zm4rn8WmkXYuECYroDxVaE6N6x
	 MuesKf7wGFNPY90MAx754RB7Og21osVWrcuhszmEJiYZ3mlcVnu0kUENalPJGL5VrXypB
	 1LuGysG+bMBMhZ4TBrejAnZNjENXpt5jugqkFBlcDsH6hFhYi1Dx+o8CBCgz+BlUWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=btcTh4gN;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA240606A334
	for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 23:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA240606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=btcTh4gN
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so519841eec.0
        for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 15:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797897373; x=1798502173; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
        b=btcTh4gNLdsPyA8hJylv4H99YY8c+x5op2H1p///bYlrTTxcqHnfUc7HZPkB1tp6AH
         z83nttw/Ff0WIQoOX3J0CXpft6A8t4O/D+f9ijeP+hLVIgJ15kl2YVtRzH5F0U+lh60H
         ZCfoN1eY7IY2mxDGuedWyk3HqEDjGrcCp2gjyvHVYSRHuq+PoGMigpTfSm7nFNTA0D5b
         NmzIdsOXbe/TVsE6TtwCF4+666+B4QzAQ8j/HWE2C3QDlItoxA6Ih9vrmI+kTnp72sCV
         W4P85aPxW7ustMV53gdUo1OvIYBkdIDH7HKPJcYSsxLxnzgEnzEuPvWD/GzYZ9ud2xre
         dJzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897373; x=1798502173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L9FrXWsCW02HA92XoR8FVt4CDoxlKLHKQxRUrrcfdbk=;
        b=Uwv7vePbPKO6MFNuqO59HBUEuYcW7Rez6YSqoVz5ZKaEM31qNnQBnzRE51q54G/ICZ
         sMd1cnbofhPORPyv2XBEx+8HESDwJPLGyZ44CfejuGV6xPXT1W2co31j7mWfmByYFqXD
         m/UzNBobVenQ4U92XnZ7rEcj8KFVpWXv2zxPiFxjRASINAmSaV5ijqQJzgKq2rujAfOH
         G63qKNtbdlZScoknXzcOkrLQS/uCX0BmQFDUXubVS/BDo4XI2Uio61jmc/hLVGVSCO8r
         J3qqM9l6HQoiK0uyikOgQf8ntb179qauZ4iQsW3gC594IEgkNIIhSRTY3SdLGYvHjZF9
         p+Uw==
X-Gm-Message-State: AB4q+uGUpczaqFpKKVcoDGWkNfbaO3YHZXVyCLNvMU9ZnNLwG4M36gUM
	8ZB7DjGj8HCr/Ho8vg7WUk0R5y7yIKck3VRs+1ozX00jhN/WtyMT3du4GEDVHzEwdw==
X-Gm-Gg: AZFdTZduY7djbiFhmotP+wj093p+0F7MTbczFEp4Fjo5J8Mqx8zh2sv/U9YLB1GpD4m
	pM4cgnoBvj8+YE7cTksE0/mF7yW5nyhUnYFraHv4T41C+gSQOiV2QeN5WK7L81EED01LyjwdN1T
	DjATUmeJEKhRTxoTpNS2nLXiqUy042U+eb8pAvA5iy1rqeGdgst5udwlJpus5UfDGoPKzW8sUDf
	fQXWSPQX7ri22HsY02qidHPpQrwpZiowAI3dG5PQ0htEyN5KUFtKR16CH7f7GKNan0ppj6tyg2X
	f/RabJ/4sQGAe3xvAF8bq1srTcy/rLPPTIliS4oigBNOwIJeKdDAt3+yyROteKc9565UcqSNrIb
	XjMsw9ZM235nd26Rx2qjamw36GaAnGJYIyTKLpUfLKPbvqNI5XNohiYdiav4fePspXLrr4+R7Hz
	5yfH4+UNwLDSUfLfQPY57qXVEUnoDVq4MHEXpJ5MtzMZSDsSY/maBH7EW27bNTn6WvnjioTRJ2O
	StrpfLhbTM4XVS6gnSLthAQqcvmL1rq6KvIarFCX+pERDFGaDppulY2KwgtRVmUgRt0YAeF1QJq
	FWoVba8movsbbPUFRXOPKneXOn4MGh4XmtyKoeEK1iDokdmadTi3uu7431B/o08PpZV/+bjrV5Q
	tpb/wKhAgn1A=
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id 5a478bee46e88-38b278d06ddmr204875eec.10.1797897372439;
        Mon, 21 Dec 2026 15:56:12 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm27757927eec.16.2026.12.21.15.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:12 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+d22c55f897d9ba35@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH] staging: most: net: drop MEP frames shorter than an Ethernet header
Date: Mon, 21 Dec 2026 16:56:07 -0700
Message-ID: <20261221235607.2065251-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

The MEP arm of comp_rx_data() (aim_rx_data() when the driver was added)
assumes the received frame already carries an Ethernet header, but its only
guard, PMS_IS_MEP(), merely requires len > MEP_HDR_LEN. A peripheral
delivering a 9..21 byte frame makes the driver put 1..13 bytes into the skb
and then call eth_type_trans(), which reads a whole struct ethhdr
regardless of skb->len.

The reads stay inside the skbuff_small_head allocation, so KASAN does not
flag them, but they reach userspace: eth_header_parse() copies
eth->h_source into sockaddr_ll.sll_addr. Observed with an AF_PACKET
SOCK_DGRAM reader on an emulated MOST USB bridge - with a spray of fdtable
struct file * arrays, those bytes are a live kernel pointer in 232 of 640
triggers, against 1 of 240 with no spray:

  [poc] *** KERNEL POINTER BYTES  ff ff cc 31 f1 8b   sll_protocol=0xffff
  [poc]     obj+72..75  : low 32 bits of the kernel VA = 0x8bf131cc
  [poc]     =>  0xffffffff8bf131cc  [kernel image (.text/.data)]

With the check in place the same reproducer observes none, in all 940
triggers of a boot.

Require ETH_HLEN of payload, the minimum the MAMAC arm already guarantees
by construction and the transmit side enforces in skb_to_mamac().

Cc: stable@vger.kernel.org
Fixes: d4a8ce7f57fc ("Staging: most: add MOST driver's aim-network module")
Reported-by: co+d22c55f897d9ba35@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/staging/most/net/net.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/staging/most/net/net.c b/drivers/staging/most/net/net.c
index e6e4498d33ab..057eac97bde0 100644
--- a/drivers/staging/most/net/net.c
+++ b/drivers/staging/most/net/net.c
@@ -449,6 +449,12 @@ static int comp_rx_data(struct mbo *mbo)
 			goto put_nd;
 		}
 
+		if (len - MEP_HDR_LEN < ETH_HLEN) {
+			dev->stats.rx_length_errors++;
+			ret = -EIO;
+			goto put_nd;
+		}
+
 		skb = dev_alloc_skb(len - MEP_HDR_LEN);
 	}
 
-- 
2.43.0

