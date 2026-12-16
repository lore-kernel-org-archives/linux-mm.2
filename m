Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4B2360A262F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHEvGkP/
Received: by kanga.kvack.org (Postfix)
	id 289836B05DF; Wed, 16 Dec 2026 00:44:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 261416B05E0; Wed, 16 Dec 2026 00:44:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 177356B05E1; Wed, 16 Dec 2026 00:44:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E957A6B05DF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:44:50 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7A4DF80460
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:50 +0000 (UTC)
X-FDA: 85548757140.27.15EF76A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id D3AE5A0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LHEvGkP/";
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399889;
	b=Xe7F6mhymdq0j/LVG68X+XzKoJn1uxRoT7CuEQShBTOAUyE5nLBa0yfltlWHSrzse6oPxr
	9fuQ/50fSsCospdqzkgowI8gwkk2b8La/mwckk9b3AT+dqm21m63ojIZLR0gA61/AGboQ8
	ZNdduvKsnhRJWhhGNKLiffWvlvKHsCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399889;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KFp9/czl0uVMLWy1UWeQDU+4aDKReNBXez3TSiFnFNU=;
	b=vCfeDypm5cIW9EEcKdu6FTK6CGdiXHQkoCySwUI2KfOd5PmAXSYW+LEJsei+MFpqe5JHbi
	6qFpjTaDWP0cPXMKtJjSKz9+Dv8hYOSEMp3HbxRlO1+gEIiFANKSG9ElzyK9ZEhvOPaf3c
	7k8+R37eaBGdrXLS8oX4AfUQ2SUKJx4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LHEvGkP/";
	spf=pass (imf15.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3027941217;
	Wed, 16 Dec 2026 05:44:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E761F01568;
	Wed, 16 Dec 2026 05:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399888;
	bh=KFp9/czl0uVMLWy1UWeQDU+4aDKReNBXez3TSiFnFNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHEvGkP/sSYSOJW+nxwGwlz1XJL1oqKlBKbWulJnghu7fPP0cY5xDOJUbv3KV/Bwy
	 MSMX/X6asET/syRAtB124KdVEou7AKMUBydH1+UTU2dPTBMkWOV54B9S8Vcszy1zdI
	 NFnve9zvlQwhXO3/kcTCYEvoloheAky576jVnzVkKQ5gqRdBA3Dns4Y96Acq/GWx09
	 Ds3ODBcF8GjF8rHebXFjSkbX2clzJsetyJVeeuyaQHauk37XD8RwIXB6N0cSellew4
	 Rec9C+12Uv2pTToB2FOeuJ4A/lAKhtNObDlQlG4luW2kQdWSvCrE03nQJAd1Pd4nQG
	 26YBPReutzuHQ==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 26/37] dma-direct: Add __dma_direct_free_pages()
Date: Wed, 16 Dec 2026 11:07:56 +0530
Message-ID: <20261216053807.127524-27-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 5rxnb9ma77i8hq53ydozm1yuka8a8d4m
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D3AE5A0007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399888-489464
X-HE-Meta: U2FsdGVkX18PIHQC08Ab81tOPtEVbTgMj54XeiVE9N8pxv1vnfjTN/xaK6QpIdPHTd4XaFDjcoz4S4OG82MgZhD8R2Bydj6nGSVHKNjmdEwrO277hm4f+Qe67oIagkuUGEXBY5BaNtcEYy+dVaGX+bQ7k50OAVk4ziduBvrSyonwu/tkJuyinI2JaMMSqNp83jThdWP+A7ciHYEx6eKFdEpZA2g5P/nuDwUFJI93SWzBXwTTCdOngEKIzr3ZvFe45BTkc3baWLQAie6SbXaGVGM+m20QN2Rp3RJxt+UhzOfIAnkMahy4Gd/dZiF+nEJMuPFwIAfQ7jPdpQY9Vk1AD3Zlo7TcZK737sptTX0+WXjlGfoy/MJUIJKbt9tHhQVR5MW3Re4zs/N58jol5iVgh6rxM2veTnz6DkIn79HujgDMeEz938j24G66pWUiUtm/O5H5IpRPSEtKN9iLlf9jhmzFu7Xc1cPYm4G+2m3WWO7jZI3PIGabq+c/2w4B+iYwllhx8ZOAHtDSSndNqfZqUwxn24Ns/vWde/ryvVpVB8hizOhECvZ8TSmYBTxcW8dt8Sa4WX3wXjj5Xt4M/eMpy449mJqGAfXY5Gp6+w575HOtOFPMDb3Z9DX1RG359OOzVAM770Ivlhs24OyPJTzuXtKsTrr7jlF7Wp+kMBR/Uu0jt02LSoqXOMVGNsPW48LG1c6207r5AEcDB1vRkowU0JMHgfLKhC1eW1OCDPFVC8JQqt1ZXXe6G13CkogMWkwZHutlPOWDLiLOsGTsSxSFdRvNDL19LelhDoS2RCd5vVYXgW+D9OTMD1QbuW6M6RcCBbAKULWtJL63vf+nyWfOiF4amJ/6XRmweOnzU0zv84SKT8OkAa0LH4ddEpwljzL6/hUR/EmFZWJbtT7cdIAdrC40rv4fTkkgo2/Fk+iTEF6hi1zC4dOH32XXUCSVItFc9k2vZ8i6/9QLSyQ1qsz
 4/IHDaJE
 wqm7oCw8pivKvGzRHMtwBjwdjgL9xdTYMA3Hs/sPYT8VsjX9xA/jSpNXADZYOL3tI1KUDXtTRzR+MseVcXiY7uc8usVRZk3c1QB3nCN/6erekcm0WJg+DeA0s/q6hZumfj3iLg7nO9MD2hsxBMwbWB0kSXqaOtlrc2J60pv2MPiZYumqBckhxyGuX1lynbMyo50ujZzQysdwLEq+CQ98nDoJjBn6JDnWN8tmWtxTAFi3lTT/xfGiGyD2Ka/UAi0IucB8263pXxQKfvmlzbqLypiwnfTwXixz0F0cwLlYtEWI7O99BYeeXEMuP8GnoOHWhfkb/yYzhyJ4kYcJVNztO4bMmNnNZiRNQS3W4P3GqaBrDCp5yUGx3YI0xzg6y+dCoffpRmhRO9GOyoYQeNLyQL7QJP7vN/cKlDxozwGKV/++VHnGI+sftvM8yGdHzNjqK2RxhQo8f9gH+ufQy7yNPYrolKnkkyWfmcbTtny7NY2MUl9PgJ7MANfPL7XfwvK5INSz5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce __dma_direct_free_pages() to centralize freeing pages returned
by __dma_direct_alloc_pages().

This prepares for a follow-up patch that selects the release path based
on the allocation source and whether the memory is shared. No functional
change.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index b892592ee831..16c3144004ad 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -114,6 +114,13 @@ static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
 	return page;
 }
 
+/* Backing can come from CMA or the exact-size buddy fallback. */
+static void __dma_direct_free_pages(struct device *dev, struct page *page,
+		size_t size, unsigned long attrs)
+{
+	dma_free_contiguous(dev, page, size, attrs);
+}
+
 static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 		gfp_t gfp, bool allow_highmem)
 {
@@ -131,7 +138,7 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 		    (allow_highmem || !PageHighMem(page)))
 			return page;
 
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 	}
 
 	while ((va = alloc_pages_exact_nid(node, size, gfp)) &&
@@ -369,7 +376,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		goto out_leak_pages;
 
 	if (!swiotlb_free(dev, page, size))
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 	return NULL;
 out_leak_pages:
 	return NULL;
@@ -395,7 +402,7 @@ void dma_direct_free(struct device *dev, size_t size,
 
 	if (dma_direct_use_no_mapping(dev, attrs)) {
 		/* cpu_addr is a struct page cookie, not a kernel address */
-		dma_free_contiguous(dev, cpu_addr, size, 0);
+		__dma_direct_free_pages(dev, cpu_addr, size, 0);
 		return;
 	}
 
@@ -444,8 +451,8 @@ void dma_direct_free(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, dma_direct_to_page(dev, dma_addr),
-				    size, 0);
+		__dma_direct_free_pages(dev, dma_direct_to_page(dev, dma_addr),
+					size, 0);
 }
 
 struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
@@ -524,7 +531,7 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, 0);
 }
 
 #if defined(CONFIG_ARCH_HAS_SYNC_DMA_FOR_DEVICE) || \
-- 
2.43.0


