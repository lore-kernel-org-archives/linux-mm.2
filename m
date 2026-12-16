Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D789D606A331
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArQLwxKE
Received: by kanga.kvack.org (Postfix)
	id 9E0926B05D3; Wed, 16 Dec 2026 00:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B1146B05D4; Wed, 16 Dec 2026 00:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8C6FA6B05D5; Wed, 16 Dec 2026 00:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 683A96B05D3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:43:10 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3DB901A08CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:43:09 +0000 (UTC)
X-FDA: 85548752898.06.EAFD735
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 942E51C000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:43:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ArQLwxKE;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399787;
	b=nq522N6udKJq45itIsiM4VxT+KL59xfjizETtQreo9UyW5wuRQ0Yk2wrDSYYG2LQHTpdgM
	xIR4xBu36wZs2FtbB6YpGGnFiOATeDXVCBdClISfyxEjdHNx1gBPmlA0kctzy8PvDhzrxt
	w3K9EhdO9yaSZwuVaaxwQKKVTvc0jJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399787;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	b=d/2CO6e29xMSlHD4EcpuCKBZhotKK7EAIh3Q+uNTvYWglhH2DS29UvMAEsNboGLGMNstRO
	2n9I0456xpcnCQtuoa4tcZwRJjqnmRQGBrDVkSnGz4wgbsmHGnsyytj8NNXZf7OU9Ka8MI
	+N8kyIK4BEM2HC9seuZbwxLomb6xUXg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ArQLwxKE;
	spf=pass (imf18.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 32118620FB;
	Wed, 16 Dec 2026 05:43:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BD971F01568;
	Wed, 16 Dec 2026 05:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399786;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArQLwxKEVy1NFTZrLorHKzLnG7D5Xzcr6uhu7DGs0eEh1rBBibtyhOcuduoJbJRh0
	 s5g13ILbXfvLfmrALIP7nqHlA0Cw6ZkE2d0mOYDItdaX0wX+MZv3GrW1thM+IH70cQ
	 p5gm/vBPBT7NNf0JS/jKmFetr+rWSfW7Bz+0AYSfvUqg3nIlfaRXdliIYSoaQ592hw
	 UtsYGJFz2h3HdpqvVy85tMUj3Q4fnLv9eoUMKW2Ct35+IUzR+X4f4lgtQTFGBlY1PL
	 Mqd6UaPwGd3Exmc/uvJ5Y5zsYcd+8p+2rVEINi6N8GIIsVOJxnPEmaHhwK4lTM1o7f
	 pdY4aWQJdL4Lw==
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
Subject: [PATCH v12 19/37] irqchip/gic-v3-its: Resolve the default NUMA node explicitly
Date: Wed, 16 Dec 2026 11:07:49 +0530
Message-ID: <20261216053807.127524-20-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9q17kzij6u937yazd5x9b9dgm37nrti5
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 942E51C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797399787-55822
X-HE-Meta: U2FsdGVkX1/apaiQhll6M22ebYClwxKYZnYEpQVrp1y0BWg0hunh35RaQkSCb7hg8ffPZ8QFQyWtYUn8fkHdFtPo7q7PeLmg4pTPXtdmwbtN0Mljb8fpSgWlT/7eOMKG7UWTmTtNTO9MdGXTXV8qkRrN0e9AF3n0qZA6Irow2tgRn/ybN2hwpjIQqv7QeXqYzaXEVvCbSk7Fs6Epfz/QfoCM2AJSipgAdxJ6ZZ1D2qKrRsXntbj4+jvedOZT9QwePY+S6UyR4d9ZQf1n9PPofMO8KDSRoRtRQqWaDxVi8C4Bhq1G9t1eN3Tp9oU16DaLRm0dN/gqanZVbkgJd9fXrbsnDHOHryyECjCC2EfpEmuqYVXof7qbkzr04NFeZJzA6NvmtDhEKzqWE4T6JU6eXtbo60zHBlwdstMVUbNxW02eOBAFxsjdiQA04NBD0vQUiS4XNJbI+HDv5PHSdplnP+3a5TGIVnpoVgJ6DBQFegpFMNJzhO00L2eZEA2klWbFq20RpFSuuk/SkpOCDLgPK/T+teob3BKVX2tAZ5bbvNdkkkUs6x3gJ2XrqIfMW8mXJ4X3+Qyws0wDX8+GGxvI+k5D8sEiJ1POqTN4UC6Nkh2H0GgTQQAJd0wbvgc2IGcHp7n3j5FtgluwJW6Z5xDUEYAOnS323PappA7GnRm4cOJdGE04xErYcAUnk+pSWwPbWtb89+PyTWbGZe2uFmEvv7I4oP6iqBHqdRqI/H58qB3g+wKMZngoNM6BHMb6oe4cAc5DltQZFKGOtbX47fA3C8YtKWk9MPzByMd/bNHVZ8jBErA/UJ044lOMRszE77tlUgF0PaJY/5DAN0J8u55Cv/M85xLdQ4kfLawLoi2l/PGzuuCUPcISX/BEfntOZ2CS2uay/0SImd7Ba+O/ty5EK8lVyKFRA7nzg8DLbih5rZ0u8IuSLC/zQNR2RrUWuUnd2Q8dLK1X7JQBp+Oxrga
 9ZDrCvRn
 tLoresPG7pizST+qMYRVVWFtUVREX6PalJNw2WF/NBuZScfLoBkQY+EaSD+3yFnBf0JeyX2LTFfm1YkiiGb9zjwdm6wTID+xNpQvd/sZeU6uiUsEbMvePLgeEdmx0o3gcGo90XQd9ERt/owfVItVQJo5k6XrOqV1pGIXFk8hd/EjemSvNUroD+xYEORlnqF1omA9yFqCBOcLRsboj8XqsZrGVi1zpN7jg72DI65DOKGEZ9ELqqurDwHs7Q2HizqN/SeSBonLsRYx8pRpGQZYz6gWDjxbPJc1KHuQhi4w/Gw1WUZZKIhH6C076xozVUfm9t1avnu49jAloGhEG/N35rqy5X2yx1/ePXBqgYNzJ7gur7iSqaYY/c1yFoWG7M27ywHBlmlIO2NA4wMNaZFgfDttNwtUwYM10LH7NEqVaHGS5UTuMllWXZrC1+bNzWWZTjDX5EF6TOUj3gZbnKOxbEA/nUF1kMi3Qv2+zdzkZyyTyMbmzx9Co6HffBx7nA04o8dAAl7o7luA/duJGn0ZvWdbOrBS4Q0GjNXWn3s0kTJh1yeRu7lRd17J7hTr3WbJVTmBquxjK7hbB7TafM7j5vW31ZlKAWcOuDYeTL7kZARb/vQf5x0ZNSflIRe4odSa+3oUI5cl8hFXGWgOfg+gmbNwM3bLpEDNoPe/s
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

alloc_pages_node() resolves NUMA_NO_NODE to numa_mem_id() internally. In
preparation for switching ITS allocations to the CoCo shared memory
allocator, resolve the default node explicitly in
its_alloc_pages_node().

The CoCo shared memory allocator interprets NUMA_NO_NODE as a request to
apply the current task's memory policy. Resolving it to numa_mem_id() in
the common ITS allocation helper preserves the existing
nearest-memory-node placement for all callers

This patch does not change the current allocation behavior.

Cc: Marc Zyngier <maz@kernel.org>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index c952c069f937..ada5c30af41e 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -32,6 +32,7 @@
 #include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/syscore_ops.h>
+#include <linux/topology.h>
 
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v3.h>
@@ -218,6 +219,9 @@ static struct page *its_alloc_pages_node(int node, gfp_t gfp,
 	struct page *page;
 	int ret = 0;
 
+	if (node == NUMA_NO_NODE)
+		node = numa_mem_id();
+
 	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
 
 	if (!page)
-- 
2.43.0


