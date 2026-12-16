Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34A05606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVvQgI4G
Received: by kanga.kvack.org (Postfix)
	id 1C1056B05CC; Wed, 16 Dec 2026 00:42:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 171DD6B05CD; Wed, 16 Dec 2026 00:42:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 061136B05CE; Wed, 16 Dec 2026 00:42:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6A6C46B05CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:42:11 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E8760A81D6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:10 +0000 (UTC)
X-FDA: 85548750420.23.920A295
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 312E7C0010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:42:09 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oVvQgI4G;
	spf=pass (imf10.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399729;
	b=Zw4cPrNyWsODFJTbA5lHRsgdn0TMKpDzLbFd5AdwPDSEUVUVq0nwjWAhAiUSdKaxxKf7Gl
	WBmRECBjH5I8ApKtOhXZoYS3gyXYc2QIZdzqHNXP5iCMHuZvJmw88Kua9HY9y2IMBDog0E
	edlE8yuXqqhj5+DP+cD0kQI/oxJIBxE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399729;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=akglNamF/kLtbDMd8Bnc6bgnKpTojQka91kh//er1NE=;
	b=Fsl9hbLaBXDlNH36N5C4cVonT0x2Inn1ASauoXsSVY2kIATGzojxoK0CTZi0t3AI53e9Fu
	zBBOpZu+n2TU6pl6iM2HOeq1NDExgcOLJde8f0pzN1N+ZDOFMIHviJFXoXkn1GRW1XuyKL
	tBSpCKCo5q6BIliD383/4fRDPdL7wMo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oVvQgI4G;
	spf=pass (imf10.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7BDBA403B1;
	Wed, 16 Dec 2026 05:42:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB5C1F0156B;
	Wed, 16 Dec 2026 05:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399728;
	bh=akglNamF/kLtbDMd8Bnc6bgnKpTojQka91kh//er1NE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oVvQgI4GbFOw4gW0rjv8cJFb3Emby10BDTWU2/zlY+1pP1GtDPUnDCrGcViCoSZIf
	 2L5AccvQevvgdT2Pv6qYNcLAivsB+FiThpIa9PvUVspu/s/R4mT6+gJriAIl/tVGxW
	 SYJVOEOTCZK5SB582iP80GlP+sKZGOWbuzv6pSGNtg/UuNMwzoMGQQCnxoDa5lsJRU
	 CaF/+LCpRWSP2oD924af0bkbNqHqrZF6brUdhK+LytFXoSgImisbUDbJ+xcOH8qhqp
	 IhgCDDcm0vapLzNBbQyK/q7PUbLMO6+n4Ahof9OVg2QzcDBUfOeUta91hNumGrJ0h0
	 8zbbnIZZWyLRg==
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
Subject: [PATCH v12 15/37] virt: tdx-guest: Allocate quote buffer with alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:45 +0530
Message-ID: <20261216053807.127524-16-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 312E7C0010
X-Rspam-User:
X-Stat-Signature: pc5yx6aoiy9oo5otobczt8us3cxrinia
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399729-78628
X-HE-Meta: U2FsdGVkX193I5VrrysnLaGMzk3hjDRT9ZvBCl1/p5U0wSpFzPjpqAjjO0zPX24eL4de89pgg515h5W79Qgtuo6TYe6JEl1W2N7xdewOHSJgdZIsbc96qyuvCFTRU3dcJ5v2Z+hBZNatGXvWPe2toGesx+4U0B6JKAaM/rR5inRm7YHOOJdgM/lgbfnV5Q9FoweTUw4iB6/qRcaFBR8cjMRDrMYlrD/Q8r323wj+g24ArBa8YpPhEt0Xd2rSTo8d0YSmzxfYR/XtAuJlYVoJQzxXSMwL5ueBvFag8yIAI8zmr0ib8H3t+lHzu7GbULgPcMfbYymWPQIQyVy0lYBomruJJxlV+nlf7tkkKwpeVt6wtuEFgP4AtD15sxCoxO3qHANtIsmQqLivlQ57yAXH5s3Mcebzb3v7SNFD9w8hYDiJq3SHWg/PrFxvdkqMNVY1YEQd+eSBeKcBttOKfEZZHhispRcT1/ohqiYRRYRh7eDM6wHvn+ZbgBfjjEyGiFIkouAViJOMZsdqWdNUTLMbgJeIn0469OU7va3b1Qy+2P3tSRFcZtKCouBYSFpyISxkqk37Gaq2Nv7rv4lFcHsoXDeQVTaI0SZY7DD+NrBMUMsuQe75p3sDDPW54tOpkw0Q+kysOMqQ8b5myuGX4QIRiqQcMfA2T2D3UfE90UexRlrBWXBkgV2gWiBLxOVGBhC5m36nTMScZXj7zFzWEhdwnyANRjm8jJJnjpoL3cTUaJXoXUHtF07FuQGKbeDERKULKg+sh4xDGedBOh7i9YlN73fcDxqaS88D9NAK9CZygJ94LdyRnvW2CpteLJnQYbqNReu+Tv3VZLrZYu9GfbvPnvTBh/iC1cRy/QFVe202IlHZSTfrnoJv3oRjk+Y8sIqerFrOcZaX9Oy4XIAd6ARjrGwFCa84NwilQVUPtWE86FmR+MGBxHhviYD7tS3E/0ippngZt+0L/I7W81Ykur/
 iaEOtVKH
 31D7jn7tNu+Dp9ZujepkxBrrv05NaEEXLPBkTt10aVdT81j0tynEJZEPwk0M9knxFev00ETautakU6JbKWE2c+irhob7z1KSvpyZVCBZ2p4XseLo07LLG3kWhJCRLK9WPIhWpvriY/HD3UvTObUtMtJeq/WPZD7tW/F3xummJf1VKVM/qGv1+MeAVJQ6ra/r7cqykFHKDe1Hukzwnk2f7hsOPL7FkXOVO6KZ8O7MxAc27egrZsQithXvhYcvIp9TehV0Z2t5Gz10EyUfABHNGENK6rMHTmgfwsS+QxlMhN4Wl2ZoklxfScvqCqxKF4kwcnk7HvmWXVAfxAsGDpozWkwFKJCmbztP25oNdo4M0O3jZB8DByMuuQEo82Ov1ibdnoAw/Ga6RKbWmrIEIBxpS2MCWRLmSKTUzLQqTjAz43CRU1eL/+fHmne2QAOjxF0TTH7A6nYOlGMDAG5WCaqTIRtCup2KrYPzhY7mEr+lbpKRqM4Zb7bdwKkyet2tPUmYlKPW+7+d6VT4FV6P4U6HwpvT4oUFGj6EhQ2EeKphWKM6f+TM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared() and free_cc_shared() to handle allocation, zeroing
and the shared/private transitions. The allocator rounds the requested
byte count and records the full allocation size, so the driver no longer
needs to calculate page counts for either transition or cleanup.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/virt/coco/tdx-guest/tdx-guest.c | 29 +++----------------------
 1 file changed, 3 insertions(+), 26 deletions(-)

diff --git a/drivers/virt/coco/tdx-guest/tdx-guest.c b/drivers/virt/coco/tdx-guest/tdx-guest.c
index 11d741da3b35..a7c1cf71f7a6 100644
--- a/drivers/virt/coco/tdx-guest/tdx-guest.c
+++ b/drivers/virt/coco/tdx-guest/tdx-guest.c
@@ -7,13 +7,13 @@
 
 #define pr_fmt(fmt)			KBUILD_MODNAME ": " fmt
 
+#include <linux/cc_shared.h>
 #include <linux/kernel.h>
 #include <linux/miscdevice.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/string.h>
 #include <linux/uaccess.h>
-#include <linux/set_memory.h>
 #include <linux/io.h>
 #include <linux/delay.h>
 #include <linux/sockptr.h>
@@ -227,35 +227,12 @@ static size_t get_quote_buf_size(void)
 
 static void free_quote_buf(struct tdx_quote_buf *buf)
 {
-	size_t alloc_size = PAGE_ALIGN(get_quote_buf_size());
-	unsigned int count;
-
-	count = alloc_size >> PAGE_SHIFT;
-
-	if (set_memory_encrypted((unsigned long)buf, count)) {
-		pr_err("Failed to restore encryption mask for Quote buffer, leak it\n");
-		return;
-	}
-
-	free_pages_exact(buf, alloc_size);
+	free_cc_shared(buf);
 }
 
 static struct tdx_quote_buf *alloc_quote_buf(void)
 {
-	size_t alloc_size = PAGE_ALIGN(get_quote_buf_size());
-	struct tdx_quote_buf *buf;
-	unsigned int count;
-
-	count = alloc_size >> PAGE_SHIFT;
-
-	buf = alloc_pages_exact(alloc_size, GFP_KERNEL | __GFP_ZERO);
-	if (!buf)
-		return NULL;
-
-	if (set_memory_decrypted((unsigned long)buf, count))
-		return NULL;
-
-	return buf;
+	return alloc_cc_shared(GFP_KERNEL, get_quote_buf_size());
 }
 
 /*
-- 
2.43.0


