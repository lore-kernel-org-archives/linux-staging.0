Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021054;
	b=ObFawKNlRcgsGtRT99RMQvaqrdh9ThxTVktyKx6UbCMidDC8uonE7CKiAWhuaJxfz0ZY
	 i2QnYKPU7mOPF6dOSkXAKIaSc3fR9FHAr4f/jHmTEloqkWlU8PrDuVuIDU2cUGMHGq3Zf
	 QLPY2sWqBJxQaNVsrk4V9BVg0JFd40DcGzVFFt0yxgbnYXKjc81D0z5TOFakdzc8ekvpx
	 9Ohj7+iBBAep4MF1AgHrHCX84NShtvjiVar2K9GcVJZoqHAlw16FjS3yk6Opu8WRLjp+7
	 VGRZXOi2MCY7aS6OHKoQnJC/5F9NdYV4K8kHdQwGvHuD718Ol3OacEedaddBtaQzMbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49Hn6LlorGTzHdlAB2G5zinwNDSC99sOqriIY9aGgWI=;
	b=TsYvcD8YJTAfE9Yo3NrBZg9Ee96YSGWEJwEo6jpR0AtGlnOY8Gu07FpRO8ynq+lcxnxq
	 hWM7c7qPcyrVghlXwtL4UrmnZxPEgTtfMidkVvH0fA8UxyZxjFOug84aGhyy9qbr3CyuA
	 iwa6tIN0I8XWg0qXsMZ1EljPFYGSIrtKVZ0jQoRR/OJEhugkNJYYgYw4FejKAsMeBA891
	 oCLNkXXnts44W4aNPYoywoOgHBUlNt3ViXvxJT5aOoalp9TgB+BfM7tDwGbLlqJs0lTOm
	 od1qALVDhOXRRojq/SvxAb1Dr9dL1rjBOx9ZhW2i20FglOFMIv2nM6EfU5MVPnT2uYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CbUPTqAw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIklYCyA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E115606A333
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 10:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E115606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CbUPTqAw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIklYCyA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN92tHL1792644
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 10:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=49Hn6LlorGTzHdlAB2G5zi
	nwNDSC99sOqriIY9aGgWI=; b=CbUPTqAwyMhR10LerAnBnN+Nd7rXkporAuy3ok
	+ZZkvNHpYfPjkC0SJCMA2sGH9heBKlyY2Feeg9L/LfsCgCOU7vH0IQtXyroeZhHq
	Gdr7dM/46NonScHs4ZyCLffczSmt/z0o26mZTRhrjTw0Yngr1mpkAHuJMiIArxal
	sjH8qbVhQqBz3/WfZxIGjO23FwzZXbdsAkgCxbzwzhqRnft08Bja3aZImMj6G9OR
	nKtZA9A01yVMD78kS02h8mh0+XxGtyNzVlIzD7SagOA90YCFrH3FwXmsSy3muILB
	y6OjsMXXuIOAqt0K8duyUrgmAARruf8Cs7qF1vl45jGananw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbax88jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 10:17:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f716ab12f6so23772165ad.0
        for <linux-staging@lists.linux.dev>; Wed, 23 Dec 2026 02:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798021052; x=1798625852; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=49Hn6LlorGTzHdlAB2G5zinwNDSC99sOqriIY9aGgWI=;
        b=FIklYCyAu0aVuDgYJEVQQLNciStcGfrIlK7iQEjVbD7ebt9HNzh74kWHfygnihUBPM
         aNdW1aqgeDSXhRntNo/mWW+vPw8jQTFbBmuEKNIMAzZTm5lWoIisN5J4hEz+2FUp9buY
         Cpxvmff0OFxUAfEnX6rvIGA0rrYpzKR1OLoWpWvXvkyb+nl5vizcRcDerm3ySsLyHSBh
         UzT1o7lQUt9eZP3gf9Abg29rtoEpOT2vw8q2J0Rm0pzbwz8OWnOxXhFUe//WYNhBc061
         qEV+P/g3EAWAio/fAUjvdcgr9TPq9qOnQWYMe0/U7V/uhSYGlt/JX6AGJhkbBNejIOgS
         HgOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021052; x=1798625852;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=49Hn6LlorGTzHdlAB2G5zinwNDSC99sOqriIY9aGgWI=;
        b=DknoqR3AjUvrzfDcydpEgmDBzduuLfKvASXPKoWPddq0zi611Y/Vmc8E5n56BglRdk
         8JLYk3i3rV9QIssEjyBvYUH4FWtRoqc+PPea5dalYM0lcS0HtG1Uw3dxpaudI2j3nSnU
         PtOO2hwl7X82O2FnhA21tykEPly0HH9CutgdppP9QNCj1lMOppc2sJJ9VT8XIMmSpFG+
         iEUlxdzRU+nmGii9nMbvUrV3kUnq/wTq6bTOkQ5ixS0zXJR8O0yjccTLr1DN9fr4nLx4
         XNawxGeEtpCGV2b4FyDRmoqnbCTJh/R+7RFgArW45H2ZoOQN8Rv5peHJKi+Sv3kUVrcY
         Gt/g==
X-Forwarded-Encrypted: i=1; AL+hErGkzEUHLHqMDeQMTFLKRPXfbMfDu9huCK8IbRHQsJXO6ZB17UJz8YZtyPnEdiEJdWDpgNUiXkYUjNkKWNci@lists.linux.dev
X-Gm-Message-State: AB4q+uGOHSKLDFNdmslzTSoxXYLk30gWf++xJ4k8nECkfv8kAA5TbcHG
	jrAn/MOeMz+Lg5b+ZADIaHQKQA0ESDygxBvn/Y/nGapkFUjAs366uuanB3g6WpWXUh03diI2Y4J
	jAtK19jdbJr0efS3C3sb7NY78RQh2ORtlZQXnBnm4w0UkJu61sxIXKLkD4CywrBbGoL53
X-Gm-Gg: AZFdTZf+s3BNf3Mw2/CMtKxV8/lCp9AcHefDmlptkOOaWGgqJjokQVwWkQcmKS5EYZk
	MLlkZ8gqWAezMifb2jel7UAesFIt3/+3nAxf+C7+wRd9YCYqRF25BApPqBQkQIZSpRlF77wOjye
	HBZlDImXgIJ9m2sbPgEzrFaXDav4hKrdpl9UnLdXcDVv+dbksNdi8qyd3tOwOLyyEwr7axgo2ay
	YvPXcDdMesabcLTmz/O2qLtQYBMu213vICvEARiYNrsjs3XxB84LGFqsm5l+MiNQD2zI11dIxI/
	TZ6NsmY6XxnZ1fT98+sRrdoOJ/B1F8ImnxuQXzR8smsL0heEnzgLOU4LR7Td1Cbfvc0GDaKiXy6
	HWMFg48lxms0aq+tXnsB8FD/KfeW5MBWFHFokWshPdE72IoX5T6gaBOgQlaqsrGYKsGht9KlzMS
	AOQuaAKFwBaabU4qTNpw==
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id d9443c01a7336-2f772127770mr50401955ad.27.1798021051982;
        Wed, 23 Dec 2026 02:17:31 -0800 (PST)
X-Received: by 2002:a17:903:3d10:b0:2f3:fe85:1a0 with SMTP id d9443c01a7336-2f772127770mr50401735ad.27.1798021051471;
        Wed, 23 Dec 2026 02:17:31 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm57609945ad.8.2026.12.23.02.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:17:30 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 15:46:38 +0530
Subject: [PATCH] iommu/iova: Remove the iova_pfn() helper
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAIafK2sC/y2OWwqDMBBFtyL5bsREq0ZK6T6KhETHNsVnRkNB3
 Huj9mfgwL33zEoQrAEkRbASC86gGXoP7BKQ6q36F1BTeyY84injnFML3eBAmsEpOTa9fEM7gqX
 XTCcsEZluhCC+PFpozPcYfpYn46I/UM372j9hYVq8cT5jpANEdRiL4HYIGY+oqmtv67pF2v0fp
 C6njNYiSvJUZLHO4seAGE6LaisfC/25k3Lbfry+WgfbAAAA
X-Change-ID: 20261222-remove_iova_pfn_helper-57b41497bf99
To: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
        Oded Gabbay <ogabbay@kernel.org>,
        Thierry Reding <thierry.reding@kernel.org>,
        Mikko Perttunen <mperttunen@nvidia.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Antti Laakso <antti.laakso@linux.intel.com>,
        "Sapre, Sarang" <sarang.sapre@intel.com>,
        Divyamani Tripathi <divyamani.tripathi@intel.com>,
        Manik Bajpai <manik.bajpai@intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org,
        iommu@lists.linux.dev, linux-media@vger.kernel.org,
        linux-staging@lists.linux.dev,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021043; l=7984;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=P9JIwcVYi4mnT4FQsfSqS3QCfWC47a2V+wZfsn/rqBk=;
 b=RSaiaX3jTwb/n/s8BnX//p6tZbOKiW/HK2V37K8XHpENirStltx+QGWJRcp3KIwbzBdw22cKe
 fRyPLteo2cABPdw3/DKk2RTB4ow5ttGQJRuQbk/SrYc4yBAN0speM8K
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: EN9ZwVuhuNSayBUJQQ3bQUfU-DXMFJqS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzOCBTYWx0ZWRfX2tWz3UhB5LzL
 yAZfy0C9DC/B3i3Y84EO4pYgGA2tco3/S1JxsMmLFfPflhETtal93jXIIY+5htUxIw4XXQ3tImV
 Ptfti3Tmt6cGtnUbyc9QshuoylRoBd4=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2b9fbd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GIdl7w8FEr79e0GhiDgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: EN9ZwVuhuNSayBUJQQ3bQUfU-DXMFJqS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzOCBTYWx0ZWRfXz84aUr/Zc4yY
 wbABZ1auRnu893heIJY9W3+wJUsQLqprQPYrH2E9c7yDTJ+QCrLIoZiLCicQx3PieJDIlefPuyU
 OgnxZkyQF2hhsMhbKj9zbcj6gTfBsVYFjW1pdsCrnw/lScW0iJ6clkGGyoH2auOxS9/QkG4/dGH
 MgfQhQADwfKlVJpp2MhquVYtrRenRzWZPuodkw9nihafWM9dEDCTACTqRJJDRPGPY5TthXVg/nM
 hI9ZIsuNYCehiuZ5CMy2HW+GcBAK5v/rQ+MnCdIgfWVbVwRSGeWjSH9MsVKtV447CcnzaTsDa78
 XZ38E5tbQS6bok1gIni7C41vpiGL8njimu0EdIipwoz0MzM6rbjDKr0kku2TZW5UQ3kW48fLnku
 BG48zFKqWM2r1GRM5IkU9PDHMpGrIplkrfBYJWevQ3OFnNvBp5mH/D9XrtCp0/ek8eTlNNkCReu
 7SPzK7RX2ExD9oVzV8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230038

iova_pfn() shifts an I/O virtual address to get a pfn. On the CPU side,
a pfn is the shifted physical address, so using the same term for a
shifted virtual address is misleading.

Remove iova_pfn() and shift the IOVA directly in the callers.
No functional change.

Suggested-by: Will Deacon <will@kernel.org>
Link: https://lore.kernel.org/all/axLKody1BAlHudmx@willie-the-truck/
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
This patch depends on the patch below:
https://lore.kernel.org/all/20261120-add_iommu_ranges-v8-1-d90486973b73@oss.qualcomm.com

That dependency patch had minor conflict with latest linux-next ToT. It might
need a manual rebase before applying this patch.
---
 drivers/accel/amdxdna/amdxdna_iommu.c    |  4 ++--
 drivers/gpu/drm/tegra/drm.c              |  2 +-
 drivers/gpu/host1x/cdma.c                |  2 +-
 drivers/gpu/host1x/job.c                 |  2 +-
 drivers/iommu/dma-iommu.c                | 10 +++++-----
 drivers/media/pci/intel/ipu6/ipu6-dma.c  |  4 ++--
 drivers/staging/media/ipu3/ipu3-dmamap.c |  2 +-
 drivers/staging/media/ipu7/ipu7-dma.c    |  4 ++--
 include/linux/iova.h                     |  5 -----
 9 files changed, 15 insertions(+), 20 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_iommu.c b/drivers/accel/amdxdna/amdxdna_iommu.c
index 4f245b969eef1..659f5424afb82 100644
--- a/drivers/accel/amdxdna/amdxdna_iommu.c
+++ b/drivers/accel/amdxdna/amdxdna_iommu.c
@@ -108,7 +108,7 @@ void amdxdna_dma_unmap_bo(struct amdxdna_dev *xdna, struct amdxdna_gem_obj *abo)
 	if (amdxdna_iova_on(xdna)) {
 		size = iova_align(&xdna->iovad, abo->mem.size);
 		iommu_unmap(xdna->domain, abo->mem.dma_addr, size);
-		free_iova(&xdna->iovad, iova_pfn(&xdna->iovad, abo->mem.dma_addr));
+		free_iova(&xdna->iovad, abo->mem.dma_addr >> iova_shift(&xdna->iovad));
 	}
 	abo->mem.dma_addr = AMDXDNA_INVALID_ADDR;
 }
@@ -150,7 +150,7 @@ void amdxdna_iommu_free(struct amdxdna_dev *xdna, size_t size,
 			void *cpu_addr, dma_addr_t dma_addr)
 {
 	iommu_unmap(xdna->domain, dma_addr, iova_align(&xdna->iovad, size));
-	free_iova(&xdna->iovad, iova_pfn(&xdna->iovad, dma_addr));
+	free_iova(&xdna->iovad, dma_addr >> iova_shift(&xdna->iovad));
 	free_pages((unsigned long)cpu_addr, get_order(size));
 }
 
diff --git a/drivers/gpu/drm/tegra/drm.c b/drivers/gpu/drm/tegra/drm.c
index 9fdb9e70eb0ae..c3ab1d57bb782 100644
--- a/drivers/gpu/drm/tegra/drm.c
+++ b/drivers/gpu/drm/tegra/drm.c
@@ -1080,7 +1080,7 @@ void tegra_drm_free(struct tegra_drm *tegra, size_t size, void *virt,
 	if (tegra->domain) {
 		iommu_unmap(tegra->domain, dma, size);
 		free_iova(&tegra->carveout.domain,
-			  iova_pfn(&tegra->carveout.domain, dma));
+			  dma >> iova_shift(&tegra->carveout.domain));
 	}
 
 	free_pages((unsigned long)virt, get_order(size));
diff --git a/drivers/gpu/host1x/cdma.c b/drivers/gpu/host1x/cdma.c
index f6d3db2c8c395..b98bff1a41ed3 100644
--- a/drivers/gpu/host1x/cdma.c
+++ b/drivers/gpu/host1x/cdma.c
@@ -56,7 +56,7 @@ static void host1x_pushbuffer_destroy(struct push_buffer *pb)
 
 	if (host1x->domain) {
 		iommu_unmap(host1x->domain, pb->dma, pb->alloc_size);
-		free_iova(&host1x->iova, iova_pfn(&host1x->iova, pb->dma));
+		free_iova(&host1x->iova, pb->dma >> iova_shift(&host1x->iova));
 	}
 
 	dma_free_wc(host1x->dev, pb->alloc_size, pb->mapped, pb->phys);
diff --git a/drivers/gpu/host1x/job.c b/drivers/gpu/host1x/job.c
index 71411bc344bbc..832894f1ac00d 100644
--- a/drivers/gpu/host1x/job.c
+++ b/drivers/gpu/host1x/job.c
@@ -663,7 +663,7 @@ void host1x_job_unpin(struct host1x_job *job)
 
 		if (!job->enable_firewall && map->size && host->domain) {
 			iommu_unmap(host->domain, job->addr_phys[i], map->size);
-			free_iova(&host->iova, iova_pfn(&host->iova, job->addr_phys[i]));
+			free_iova(&host->iova, job->addr_phys[i] >> iova_shift(&host->iova));
 		}
 
 		host1x_bo_unpin(map);
diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af5371202362..e41be820ab823 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -819,12 +819,12 @@ static void iommu_dma_free_iova(struct iommu_domain *domain, dma_addr_t iova,
 	if (domain->cookie_type == IOMMU_COOKIE_DMA_MSI)
 		domain->msi_cookie->msi_iova -= size;
 	else if (gather && gather->queued)
-		queue_iova(domain->iova_cookie, iova_pfn(iovad, iova),
-				size >> iova_shift(iovad),
-				&gather->freelist);
+		queue_iova(domain->iova_cookie, iova >> iova_shift(iovad),
+			   size >> iova_shift(iovad),
+			   &gather->freelist);
 	else
-		free_iova_fast(iovad, iova_pfn(iovad, iova),
-				size >> iova_shift(iovad));
+		free_iova_fast(iovad, iova >> iova_shift(iovad),
+			       size >> iova_shift(iovad));
 }
 
 static void __iommu_dma_unmap(struct device *dev, dma_addr_t dma_addr,
diff --git a/drivers/media/pci/intel/ipu6/ipu6-dma.c b/drivers/media/pci/intel/ipu6/ipu6-dma.c
index e45fd5e10f186..16077a1b05f85 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-dma.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-dma.c
@@ -384,8 +384,8 @@ static struct iova *ipu7_get_fw_code_region(struct ipu6_bus_device *sys)
 	struct ipu6_mmu *mmu = sys->mmu;
 	unsigned long lo, hi;
 
-	lo = iova_pfn(&mmu->dmap->iovad, IPU7_FW_CODE_REGION_START);
-	hi = iova_pfn(&mmu->dmap->iovad, IPU7_FW_CODE_REGION_END) - 1U;
+	lo = IPU7_FW_CODE_REGION_START >> iova_shift(&mmu->dmap->iovad);
+	hi = (IPU7_FW_CODE_REGION_END >> iova_shift(&mmu->dmap->iovad)) - 1U;
 
 	return reserve_iova(&mmu->dmap->iovad, lo, hi);
 }
diff --git a/drivers/staging/media/ipu3/ipu3-dmamap.c b/drivers/staging/media/ipu3/ipu3-dmamap.c
index ef208a059ef6b..2b649a6436606 100644
--- a/drivers/staging/media/ipu3/ipu3-dmamap.c
+++ b/drivers/staging/media/ipu3/ipu3-dmamap.c
@@ -153,7 +153,7 @@ void imgu_dmamap_unmap(struct imgu_device *imgu, struct imgu_css_map *map)
 	struct iova *iova;
 
 	iova = find_iova(&imgu->iova_domain,
-			 iova_pfn(&imgu->iova_domain, map->daddr));
+			 map->daddr >> iova_shift(&imgu->iova_domain));
 	if (WARN_ON(!iova))
 		return;
 
diff --git a/drivers/staging/media/ipu7/ipu7-dma.c b/drivers/staging/media/ipu7/ipu7-dma.c
index 9a356ae3b95a5..1824a1667a87d 100644
--- a/drivers/staging/media/ipu7/ipu7-dma.c
+++ b/drivers/staging/media/ipu7/ipu7-dma.c
@@ -404,8 +404,8 @@ int ipu7_dma_map_sg(struct ipu7_bus_device *sys, struct scatterlist *sglist,
 		 */
 		unsigned long lo, hi;
 
-		lo = iova_pfn(&mmu->dmap->iovad, IPU_FW_CODE_REGION_START);
-		hi = iova_pfn(&mmu->dmap->iovad, IPU_FW_CODE_REGION_END) - 1U;
+		lo = IPU_FW_CODE_REGION_START >> iova_shift(&mmu->dmap->iovad);
+		hi = (IPU_FW_CODE_REGION_END >> iova_shift(&mmu->dmap->iovad)) - 1U;
 		iova = reserve_iova(&mmu->dmap->iovad, lo, hi);
 		if (!iova) {
 			dev_err(dev, "Reserve iova[%lx:%lx] failed.\n", lo, hi);
diff --git a/include/linux/iova.h b/include/linux/iova.h
index d2c4fd923efab..c06531b7213f2 100644
--- a/include/linux/iova.h
+++ b/include/linux/iova.h
@@ -75,11 +75,6 @@ static inline dma_addr_t iova_dma_addr(struct iova_domain *iovad, struct iova *i
 	return (dma_addr_t)iova->pfn_lo << iova_shift(iovad);
 }
 
-static inline unsigned long iova_pfn(struct iova_domain *iovad, dma_addr_t iova)
-{
-	return iova >> iova_shift(iovad);
-}
-
 #if IS_REACHABLE(CONFIG_IOMMU_IOVA)
 int iova_cache_get(void);
 void iova_cache_put(void);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-remove_iova_pfn_helper-57b41497bf99
prerequisite-message-id: <20261120-add_iommu_ranges-v8-1-d90486973b73@oss.qualcomm.com>
prerequisite-patch-id: 99bdcac6ebf8b12961e5288bad65e7cd62888f91
prerequisite-patch-id: 5ea5af6f15d0c88dab1b192d74ef4cd938e69227
prerequisite-patch-id: 792dd9c2022019b38a169cb1e6ab84d87316b833
prerequisite-patch-id: cda71b749bf72bc68adae87d8a34bbbb9aecc5f7

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

