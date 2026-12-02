Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93B04606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKoRHif
Received: by kanga.kvack.org (Postfix)
	id B22556B05C8; Wed,  2 Dec 2026 04:56:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF6C26B0606; Wed,  2 Dec 2026 04:56:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 999D96B062F; Wed,  2 Dec 2026 04:56:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 765E56B05C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:56:02 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 04C7540246
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:01 +0000 (UTC)
X-FDA: 85498586964.28.C806F24
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 680838000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:00 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ICKoRHif;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205360;
	b=HG5qRa3xx/k1XSSVW4bfYdCVMgYeENEFqJe/rEaPZybGR4IeG6c3BkkXD8EckLj7J+KC0Y
	9036hibs4022h7fQFbqoNnqJ6Y+k8Tf0B3nbLSToiHe0R7umtlcJKiJJnHurPHmu7NM9Qb
	roNQu/TI2FydcAO1iECRzFsYWZTthuE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205360;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sMR2FfXMexdPWzx8aynJF8oDFb6C2XFLgAtGE/lBIts=;
	b=ZUukR1pNAT1noug5o+OJiyotFutmZ7jbG3rH67UQKBeGERDi1BGPuIe1P303P7h/UkVZr2
	YHXPonUDijx6zUSU7IHIhYhRTtJ63e04bQV2/utorVP2XvZety5wN3dxJn9d+YlUnqJzKq
	+7hZgd4ZBpeBOT8BnDXO1NorPCUg3PM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ICKoRHif;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B769414F8;
	Wed,  2 Dec 2026 09:55:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341F21F0092B;
	Wed,  2 Dec 2026 09:55:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205358;
	bh=sMR2FfXMexdPWzx8aynJF8oDFb6C2XFLgAtGE/lBIts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ICKoRHifLgwsuldSAkqpgoFHTRdcm+TJaSQgiTrs7ygmL5Yi59Ew10Z5qzi0t5nly
	 xg7/KrvujBd2AhVlVB6JGiFfd7D1su0f2obZtdrmO/KtFfKZQxx52Yj7euj8qI/mGA
	 AZJ6GPhVL+3GUSvp0Bw4OIdlnseGd7Ilh7YQlIxK2+CqiXp1TSIYiUaBAFEM7LmquC
	 1TY5XKGYWZ1HO38v36Bnbcs0W+6vNol03QmJSJkTOoKbwSCN9pKaYjzJQKX78C8QWW
	 e7OkgfQRzMzesWToRpA6YqjgwRAG8DdW36hLAs+qVx1HP1TEZRQ3TWVQtdb6jLWtXA
	 HVec8AJwAnK3g==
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
Subject: [PATCH v11 04/23] s390/mm: Clear memory before making it shared
Date: Wed,  2 Dec 2026 15:24:27 +0530
Message-ID: <20261202095446.2029567-5-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jeabjaan6bjff9ec8ot1roymebat9o3t
X-Rspamd-Queue-Id: 680838000E
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796205360-945787
X-HE-Meta: U2FsdGVkX18V/6x2fkfTJAfW/34hi8tLyJY1gX4NItBSgMhCOTr45sDJmXoFkwn4h9OhyFY1yTUEe0Y37Pwttwj16vwlMqm8+k3F5cH+RRdLKKR1tn7RcV0L27FZDuF3hiIJV6tuTMQBsE5G2oAXQEMo1M6I3PCWbyotxUJaDiX5Sls+LXt18qRa49QlGmnCk3EGY5RMNgrOVrGA0sBHBw+D18+iIXPZSJ1Ka7HTXGn/UCfdcEh2hkCdGMjIjV7EuyylRh1fIGR4F/P5zEqCW0x/NUPcySR0Jhsnf1NjrHlodezSmL95BXknn9G2Dy4qPSRLcILgWV22CY2eGLjP0kKjO1zgjcTvVjDU3miZPqrT9+rAMN9iCSpHKBz2c9qOX6i/cd5Yp+VSWPZcMlhe87z2W9Fxn4p+5OwJhtoQtoS/BG4fZcq7rYyyqra9dTvhJqZgSHwvVr7wWZ7kWPAKlU7cVqVfpPqg9gCMth0oOW9Gux0I1CMbJJ/0g84hCWW0whAlWDo7TW1zm/nbsKG+wO5Y1+9/cyNJYOgXbKVlBAp/57CI76UrUDzZWFa8FsNxHk/hQRlLqESeZv9i0JN/9OVQwGiI43oF70mtsk3sMCVwCHHE4W1DYzELjizeNUBwzU4IT6l0gyz6zhxjNx9DjIKk9Dx/AQzXzDaWkO7170AAVXLQMe/tAfXEqIm0GSvkBQ61vKl8pPyJHmvzIpiscKyC7iOQny8uDH/mq2FZiP55SwFFq0quYU8oALKa9K0f3duGlDgzLoyBVBoFfmPAC1TD0YApOS3nOnOB8ym+nX3a7lYXEDqoOFtKnslJnEEDa+BT5FM9hrJV1f6Yh97K4qbbOWQ6Wi2QtnSFYcTX1mvN7Jr+vRKGikbCkW+xrkSs+otcoq2RCvE6qb+Clebc4fc17Te3Pe7d6Q2Nrs7plKERbAhx1VOmlnFylDj4DwtHIboQF3pSQeOte57kaZo
 NQN5L2yc
 hVa7Jgj/9GEzUXn3yR2zv0hXkG1YhxzH3WfokICT1UM8yggZjLBOce/65/v4o2V18Jflp7nct3UhSU1cOLzzG6Y94e047Axz4gQugm1a6RQGTy4zU8nxT10ZnAyBYJdZ9fEnaqoRQ9WUeVBgLZCECBtf0LAtDXyVRZasJfGeYfWnJESklgT+Ia/zr0j2kPxVn2fJwLBTHdFKCrJvxMipW6jtVy52QZRpE5uUdGPegsWfzdn07sQCfDJMb+lUup/nSXujFX20nqARqYVTTmmKewiGJr+UTsLIihq3Sy2pGf54QWefjmpEaWNjiauqkoF8hFd/lzzJiicPktAe8eIDWTSuw76P+tPLVJslDRVzL2QQgDq578SFjsiyaQcFoeeNB08Y1VFkHAT924/rfdwN5QIUEQYC7KWOTe6jNPUnLC0h/MBCHGOZyBKx9iJ2knWGOibgth1Y/8vZlYoAWGdnGIJ0ekjfZBbW+ePejmEdgM0OUA6g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment in share() warns that sharing operates on whole pages and
can expose unintended data to the hypervisor. Memory whose previous
contents must remain private therefore needs to be cleared before
uv_set_shared() makes it accessible to the host.

The common CoCo allocator masks __GFP_ZERO because a private-to-shared
transition may modify memory contents, and currently clears the
allocation after sharing. On s390, that ordering could expose previous
contents before the clear.

Clear the range in set_memory_decrypted() before calling
uv_set_shared(). This also establishes the zeroing guarantee that
subsequent patches will use to remove redundant caller-side clears.

Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/s390/mm/init.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index be7e009e7b59..fdacd9380286 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -129,6 +129,13 @@ int set_memory_encrypted(unsigned long vaddr, int numpages)
 int set_memory_decrypted(unsigned long vaddr, int numpages)
 {
 	int i;
+
+	/*
+	 * uv_set_shared() exposes existing contents to the host; see the data
+	 * leakage warning in share() in asm/uv.h. Clear private data first.
+	 */
+	memset((void *)vaddr, 0, (size_t)numpages << PAGE_SHIFT);
+
 	/* make specified pages shared (swiotlb, dma_alloca) */
 	for (i = 0; i < numpages; ++i) {
 		uv_set_shared(virt_to_phys((void *)vaddr));
-- 
2.43.0


