Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13637606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq0vEH4t
Received: by kanga.kvack.org (Postfix)
	id CFF166B0663; Wed,  2 Dec 2026 04:59:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD5FE6B0665; Wed,  2 Dec 2026 04:59:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C12CF6B0664; Wed,  2 Dec 2026 04:59:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9950B6B0662
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 039484023E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:42 +0000 (UTC)
X-FDA: 85498596246.29.676DF04
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5766CC0009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:41 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hq0vEH4t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205581;
	b=KX6ESYYZWoBmdpcVgYNCTQYiVqJ80oTIIKBtnGXQARe5v+UuQ+0sJkZnXL46mR38wH7bZK
	9o1YnyTCG3WKFT+/rYEPFE8tyBx2ZZCCGK7SfL+c23dLOoKLJOl7OaRr16e8koLWpEa57O
	EzIqQkqQS3wru317RJ14pil1lcvl8zk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205581;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bIXNs4g9mKt7GAdPCVjqpsMjRl76sSbQHi5FoAiGLEA=;
	b=OVzcFXVpEvXIpSZMrTMpYEv7E8NorJ2u17HObsfGldG7kRqmo9pUGM8BT2Z/EZhyLDbwRY
	7OSiWxNZk6fJGJMw0cLxNN7llfcfvnpEw2/jI4bZXmPraNIP7WSb0x14bC6AynBsERpT/5
	QMNlRpriHqnU1jk3kUPM9HMos31Ek+U=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hq0vEH4t;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8DBAF430A5;
	Wed,  2 Dec 2026 09:59:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87E91F00926;
	Wed,  2 Dec 2026 09:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205580;
	bh=bIXNs4g9mKt7GAdPCVjqpsMjRl76sSbQHi5FoAiGLEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hq0vEH4tPGWBzY/EsYAhv0xlQfOFuBvut8U6xE1U1FQr80lZ8vL58BjlCUMDRmaoy
	 SEOOpVlqtfMG8+jK1CN8kZDGiknfwR4iifWlZj+uMSkJ6t6aE9jq/UOWAp2AEyjnIa
	 Jk7JJFdENVIMqTY6rpnI2SvGw4/g0NBTuzWblfgEee8Yc0X37hicQM9kLAb6Zxa+Xj
	 noBC5Xt/WkcX+mkT5RfbReFbWNDR0FYA2C1ZsSyF8fMfO549xAiSiDuy5+TdCerwi7
	 +/zdVRDLqx8fqajC246lhc4vC9uKC6PPJnEcNf+k8MouKyY+zZLKfjBTgLKA2yur0l
	 4Wvv86G2VlBUQ==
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
Subject: [PATCH v11 20/23] swiotlb: Reject misaligned restricted DMA pools for CoCo guests
Date: Wed,  2 Dec 2026 15:24:43 +0530
Message-ID: <20261202095446.2029567-21-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 5766CC0009
X-Stat-Signature: sexd3z1xrdsjdm93iwbctp1r77ay1sjw
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796205581-320817
X-HE-Meta: U2FsdGVkX19t1cdBLKX3DSHbmepN864DOzaQx3ahkbIIRfSJ0gFD/yuZTX9iSwGI//3WR9eAWC2Yje8/38Wf8HdyNb21SkvPX5NXZO6O0gab0bAjklqZPjuntc98pV12rOZ+Tpwij8p8o1FCBKfD/Nkd+maqNO4mDTSvlN7ywwb56w1ex+ItipO/g0sFy+eU14hF6xrfV7Ly7/sB90P0Tkmh04AhmmvNDaZc9vBw9M0Qffaj7WskA9jvvIt/xqZffR7yQ4a758BCb8qBkDxYXh1tfIpyWqoTBKaaegBdNyqpQbl/Ot3VM3yHPh7ZBCJ+CDuKjq+1JSV3U4AYmTB/vJ+Wilg3+73xm2bFDCJMRO+PH0wkHno5W0re0NKpQ5I6PjtI2meJsu1r/vohl5oU3VHlxqBAbkT3RzAmyFdnVuwAM9Sj+Ms2z11z03KWoQFNvN86IvK5HW3Yi7G/6L/EBtLDS9O84+k6jdotlmqOqhzYGTweoKyQ/aw4GMtC+bJI9xxpw/gPCjk4rR/sqRPVMzythfJDhcLrGHxpJoh4t803DXO1Q4kkvq2DDEK1bApGFfp819VW911376YF6crW37+worSxCY1zWPCE8FQnqgcQ0uqkU2cnq/bkGF5arjNvAqCGRScjoMUc+O+t9KngCDG/lttQYbOyjgcFoGrEoLJGE/ifQu7QuI+Ecsc+Bbb+szSXNorAZzW0WN0DO5FpTzQ5Zl82omi8SbO237K/tSGtk0H3X5WnXMdbmnXrvDCUvxy5yKdLtbLhjVts3F8NzE81S3emcaZdihufWSPj+9vE/qQlm6tY8McL5KKGdFu3xWCd6C5SLZE9QywHEg/VRgd05xUotA0J7zNtVDgWvo5VQrtzkjmB5E5SwRD5CQfSSyKs56HcliTZlEJ7U78R+oOWPPHN418DPlkBWjbRmppYELyv2XbterhLIDp7fW9V6cKwsliRAzB7CucT00d
 t60uozhX
 h7PSQrlBwJNNi9pWhukB/tdfLqG9GkD1yvq2oujMPR38B0Xiy395OWX0Vxe2EfNlyc+wwVZYS88faZ75xlQW3EI6TF4dx6z1Jgib8Lpc2e54iheAIiyRHQ0AOJNOqT76P/LIW5QwaAPWRHk/QEAFgL0eZbObHG41zaqboPkJZiu1evI/OXxswP79XvGh6jhn0E6lH0bG1e+H6tQCRjeZGnM60MxNJ3vLcW94IargAYhhUVueuz+v7PZi0x5bP/7mqOdFPaOETm4yA5Pd8+xlkfQuLi6lt7RaZagaqha3r3wC+5uZAr1Dc4MYUZun9nBqODO9bChBK+uirhXsS0mHBx8M92htit6udiqKQwLa6DUFVcfAexZS0nu05EBVla1HzKcQdCtZ2TVE83lHaXvZSwE+4nRtb2Z8tM28djUefIfFo8udL+GdGVK5kmgPexuJmp/2qx8JQxjpJ0BMWHWiFtZmF7euwPjAFakhJpPV5sRB8G1en6w6+t6XbyAIQSFWAoPAIKoLYSLyKJuw6N+C8PCZarVyGWvSsfHP/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A restricted DMA pool is a firmware-described ownership boundary. Unlike
a pool allocated by SWIOTLB itself, its base cannot be moved and its
size cannot be rounded without claiming memory outside the reserved
region.

Confidential-computing guests may require private/shared state changes
to cover units larger than PAGE_SIZE. Passing a misaligned restricted
region to set_memory_decrypted() can therefore fail.

Validate both the physical base and the complete reserved size with the
common CoCo shared-range helper before allocating SWIOTLB metadata or
performing a state transition. Perform the transition through
cc_make_shared().

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 83bd825a9a67..dbeb600cbf24 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -40,7 +40,6 @@
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
-#include <linux/set_memory.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/swiotlb.h>
@@ -2025,6 +2024,14 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		return -EINVAL;
 	}
 
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT) &&
+	    !cc_shared_range_valid(rmem->base, rmem->size)) {
+		dev_err(dev,
+			"Restricted DMA pool must be aligned to %#zx bytes for memory encryption\n",
+			cc_shared_granule_size());
+		return -EINVAL;
+	}
+
 	/*
 	 * Since multiple devices can share the same pool, the private data,
 	 * io_tlb_mem struct, will be initialized by the first device attached
@@ -2073,8 +2080,8 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 			int ret;
 
 			mem->cc_shared = true;
-			ret = set_memory_decrypted((unsigned long)phys_to_virt(rmem->base),
-						   (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
+			ret = cc_make_shared(phys_to_virt(rmem->base),
+					     nslabs << IO_TLB_SHIFT);
 			if (ret) {
 				dev_err(dev, "Failed to decrypt restricted DMA pool\n");
 				kfree(pool->areas);
-- 
2.43.0


