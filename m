Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612496;
	b=nXbcridnPyKCsNoKneMoPbo4T2Dyow46BAGSFu0OHa14EqaurPVhUMegYaGffxFfHJ7G
	 Bv7xvaHkL42ySTbxq/YqIX1UPBw66Y1giEDTYmDw2exwwT+/24jAydOwBv6MRDp7a6kyT
	 9DqeZ0Sd2HXgzeMQUXDz8Z3NAkCGnQQzyyok8w69NwJgaE8Q1iuEwJbfzaItaDo5tVwtw
	 do/w07T6s1M8wAhgkYmLvbchMsAtms+0XCXagyNKXAiKJ1Am9m0wA5eIaJbcGlsEN3dTB
	 bbZTatZHpzqpyHPTCO0ThnIICRtp38AMOJb3tvIgeHUVvPTFNHU67C+uxq69bIBJBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LL33qqmZuz5RvDMNRDKEY3sEHExx59VHC1TFp/zPVPc=;
	b=y7WKSKLMaUmUevTAlt6suACoYZy1kHHPB27IeVkUhXHTv7TEeLI2IA3zyFTtHdcmThfW
	 wB7k1JAPQC4Ou7CY8zGaevbkCc5Mwb4/pqEF/9ounXDyfFzZ51DvzTMxl1OGWzKB4bExb
	 ZmDw56bEFJY+7JGiiTnXInS9SFTtmtjOG9YQx0p0gNwV0BM+cMQWl3mLV7tr9vheObijk
	 XlPLGfFTC/sMWhC6qqbvHeMXNXz3cCFfZYzxAx86vXcqQfQB7NNtpDg8k52zkQaJfZ9w5
	 7aKRFHC6swzFYD7KhsvCEL+/lSJTabnRKJrypynDBL8VlGFQPe4lk2r3xjuIJ/k6AUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY3SsfiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE192606A68A;
	Fri, 18 Dec 2026 16:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY3SsfiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D401F000DB;
	Fri, 18 Dec 2026 16:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612496;
	bh=LL33qqmZuz5RvDMNRDKEY3sEHExx59VHC1TFp/zPVPc=;
	h=From:To:Cc:Subject:Date;
	b=fY3SsfiEJ9Z4IMo+f/N/DBCMVIrT9+CsxxvOqopZqYYg07f6xEV0l1l9bouV79hKy
	 czRF0xwbFfm9i4Krmy2kReydmwnZ0AYAA4QU9vSfTF08XXvITHGIDD4b5qOMczUqHP
	 4S8lKTQQrvjcnsZg9Ueak7YseVLFHtJ4PUWM3SOlYI1GpvCHA6uxFKsArriVZ6VS7w
	 3Jg2x3CsLFxS4RLciLo8T4AI/RL/3dz0Qu0GjUkvhJczDmzj7k1VJLe5Gk3SLoHOD0
	 ZO3dcuFOyI44b/4gs/5OwsU14N6FWNZJOTdFt/XovdJexZztY0OubncjADtIGRKAOc
	 QPSh0SV9zB3Cw==
From: Sasha Levin <sashal@kernel.org>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH] media: atomisp: Fix deadlock in mmu_map() error paths
Date: Fri, 18 Dec 2026 11:48:14 -0500
Message-ID: <20261218164814.3544462-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

mmu_map() holds pt_mutex while mmu_l1_map() and mmu_l2_map() fill in
the page tables. Their error paths call free_mmu_map(), which calls
mmu_unmap(), and mmu_unmap() takes pt_mutex again. So when
alloc_page_table() fails for a new L2 table, the task blocks on its own
mutex and lockdep reports recursive locking.

Make free_mmu_map() call mmu_l1_unmap() directly, since pt_mutex is
already held. As that rollback now runs, make it undo only what was
mapped: return early on an empty range, which mmu_l1_unmap() would still
act on, and have mmu_l1_map() unmap only up to the start of the failed
L2 range, as mmu_l2_map() already undid its own part.

Found with slockdep.

Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/staging/media/atomisp/pci/mmu/isp_mmu.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/mmu/isp_mmu.c b/drivers/staging/media/atomisp/pci/mmu/isp_mmu.c
index 5193a7eb7d9fc..aa7e604e8ea95 100644
--- a/drivers/staging/media/atomisp/pci/mmu/isp_mmu.c
+++ b/drivers/staging/media/atomisp/pci/mmu/isp_mmu.c
@@ -235,7 +235,7 @@ static int mmu_l1_map(struct isp_mmu *mmu, phys_addr_t l1_pt,
 		      phys_addr_t phys)
 {
 	phys_addr_t l2_pt;
-	unsigned int ptr, l1_aligned;
+	unsigned int ptr, l1_aligned, l2_start;
 	unsigned int idx;
 	unsigned int l2_pte;
 	int ret;
@@ -273,6 +273,7 @@ static int mmu_l1_map(struct isp_mmu *mmu, phys_addr_t l1_pt,
 		l2_pt = isp_pte_to_pgaddr(mmu, l2_pte);
 
 		l1_aligned = (ptr & ISP_PAGE_MASK) + (1U << ISP_L1PT_OFFSET);
+		l2_start = ptr;
 
 		if (l1_aligned < end) {
 			ret = mmu_l2_map(mmu, l1_pt, idx,
@@ -290,7 +291,7 @@ static int mmu_l1_map(struct isp_mmu *mmu, phys_addr_t l1_pt,
 			dev_err(atomisp_dev, "setup mapping in L2PT fail.\n");
 
 			/* free all mapped pages */
-			free_mmu_map(mmu, start, ptr);
+			free_mmu_map(mmu, start, l2_start);
 
 			return -EINVAL;
 		}
@@ -463,13 +464,13 @@ static void mmu_unmap(struct isp_mmu *mmu, unsigned int isp_virt,
 static void free_mmu_map(struct isp_mmu *mmu, unsigned int start_isp_virt,
 			 unsigned int end_isp_virt)
 {
-	unsigned int pgnr;
 	unsigned int start, end;
 
 	start = (start_isp_virt) & ISP_PAGE_MASK;
 	end = (end_isp_virt) & ISP_PAGE_MASK;
-	pgnr = (end - start) >> ISP_PAGE_OFFSET;
-	mmu_unmap(mmu, start, pgnr);
+	if (start == end)
+		return;
+	mmu_l1_unmap(mmu, isp_pte_to_pgaddr(mmu, mmu->l1_pte), start, end);
 }
 
 int isp_mmu_map(struct isp_mmu *mmu, unsigned int isp_virt,
-- 
2.53.0

