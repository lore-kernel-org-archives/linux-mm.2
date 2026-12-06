Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C865606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltVzOf1C
Received: by kanga.kvack.org (Postfix)
	id D12596B05B8; Sun,  6 Dec 2026 16:45:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEA736B05B9; Sun,  6 Dec 2026 16:45:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C27A06B05BA; Sun,  6 Dec 2026 16:45:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 959916B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:45:40 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1B484160820
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:45:40 +0000 (UTC)
X-FDA: 85514890440.23.DB90CB4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7C01B160012
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:45:38 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ltVzOf1C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796593538;
	b=72LaQRZAWnAvzb6NRt8Gkm/MkezSRsUXMBv7n8mOfK/O1U5ulSAVMTONhyO9TwKAJ2tEVO
	A8fSrlSRabffPg5ZkataqhQpeSbuooAZgX56P3/KpORYpFK76gGPCQTwOddEZHq8Squ6x9
	qe7a9VqaQ1VZM37m19sB3WxPS7wzUeU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796593538;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=4uHVFYwEl557RvNrQW/AfYNlMWzeqtd8ffH60dkz9gM=;
	b=18zW+REw4XTxj97k78ImwBPj4uPr1BIJH9ppTHuflxK/L9S2KwqSITJ7RxJNMKlAM9bBov
	lnLougZTbGRKTCrt5dAIGDcINHzr4zW00QlqoB6HuZpUfipVlKmh1ZpnCS2EHGJPa567Po
	p2wbdm+YPyYmBzCXGPDZfyZ3Q/hsMGw=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ltVzOf1C;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 40A8F44959;
	Sun,  6 Dec 2026 21:45:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8DDC1F0093B;
	Sun,  6 Dec 2026 21:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796593537;
	bh=4uHVFYwEl557RvNrQW/AfYNlMWzeqtd8ffH60dkz9gM=;
	h=From:To:Cc:Subject:Date;
	b=ltVzOf1CEOqJyD6+hjHxspTqUmbsTdiCKbXt2zvEMnwGC9xyD3FRI8JlRyX9k3/fp
	 nMjzcyOr4yQ6YSGDGtES9+xLh7J1zXtq4Y+KTzwMdBwNDZzGxngDcgtvR8vO6VIXSu
	 ByDD5a8pjF5W0wXede9QkIf/cKppvq5MXcxl9N9dm9MvUauoHCivIAN1qtb+j/7Umi
	 02FZZ83oO4t7lZ6MFVfxy9CHqPsMG75AFKOHDCJ9agUQwQkrKq0NnkiBsiaUfiIG/z
	 dsD+uctBCZuE/7kRjgxL40Voql8HuSpW7pepQWHOci5hrTj3CGwJRX78GLbNPj0GjE
	 fo3mjPJSiODOA==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [RFC PATCH mm-hotfixes-unstable] mm/damon/paddr: return only valid address from damon_pa_phys_addr()
Date: Sun,  6 Dec 2026 13:45:18 -0800
Message-ID: <20261206214519.85869-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: szjyopc8id6k6699istm87ejp9p5tm9m
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7C01B160012
X-HE-Tag: 1796593538-16402
X-HE-Meta: U2FsdGVkX1+bQaOVnkKm/TWfS3U1gE/XkQacJ8Xz+bLftdfxl8gmJWtPnf3jUE5sOj3YKNB2MxVTUeXRvb0f6rd3Hdb7fdZYZWuNwgmNBgh2n3QdXn89FkLhqJaoNJQncGHSQQC+D3cEp6xFlXcl5z2+MnfAG+d86kDQL4Z0B1lymqCtTg+lZoSCq/2i/dx/SXklNAW19QqO+hUF2jsq54us4hHcJTd3TYtO6c+QA5SBDm2iq/JnWQPADuGN6RmX3GS5h+7wBF5d5U7mTZrVR+ccuchRi7PIEXiMf/w0LUTK3ERuqdAjGVt6HAFKe+aS4zqJ6JNUMVcWmPq0RTCAIw6XvWGuMFtF7kU1L9hR07wPz+dvbAPX8wvcrPyTNp0kAWiYHZ0e49IFqd1uG9CHO56iqVeuAs5v42mQpTr8g2PfSYKWWmYV7CyzpCrGowT7nU9Q9erht3w7gyOaOU+j+Z2dhtPR5nalbCqlC23V8MEN0qX/QH/38KzTfRUmxnDHnWc/ZfI0CZIPYLLiM7KYLYrg4FShNZy5fNw6r7FGjshwCmTzgxVHq7uCKQjVxUvpda5Ww28BOXn0h4bsRglnEwqdLnYep3ZgzNzO1R5fzmaNbhH7NNTGiWZKSJZHyevoDgPxA/THTq/OwDS7wV6DPp8X8VGkRXyLX3avYrA053eGAmRSg5ZQB3lU1Wr/ZebLVAIGGvhN8BuAFBuPOR59Z+kAcAtoNotjfmhMP7B9IdhpZlCKWR4e5yex1JBrhSMoORQAZ3RTeJT3MCK23avKnBUOf0mrPLoJaoZq8z7cJ9mm9ElCiTPvIDX89TMLXsGvricYtujRG34ZJuTeVj2iZDGU3yhaCkEooMc9fKtgSHGLHYRMnxjWiGQCoaVibm5AKIPr1FT8Pnv5BMuawUyex/0wLgqk7ZFlp7dMa3QRBTDHwXT9O7def75jgCDNf7NMFkVA/PeZGlYtrptrjZc
 l7EVLkdG
 HZC69BcjiX8fVRmq7lVZhQcKQIYSAW95GVCunTFX7nRpWeFVhc3g/vz5ky8wJvl+Km/+p1dY5dtWwtiBi+VazXDBb2eprhynC7l94bhQNLMKQ5/+OBt6I9rP0cgvuk2JhORiFjTU1Qa7rAaymeNR+dUUgw7glJ4eChSL3picpVMaGnxRZBTJxeqFfDok4O8m+XLkepYOG+lHmaVb3/tfmugPStMjIUSbwUSUKONiPPCLHGlXGNwUiT9lpgVf/JQ9IZSuEECKTR5IGOYBZMtXmDW1hEKHVXYbLBjSS2wfmu4EgzH5XdWQodb4XNuZrAhRi7w31RS2jDi7kb5JhuLt1cxIYXcEQ7osbOfu/2BMv/F0V26mHtt1N21Dhu8enG3b0+8ow77gR/5EQ5LiPs2L55wgUdPICOyIhAfeK/ovN7C5RfV8Vm8SbNVz7PPKUHuiESIVQjPrjxHwXFsWmXiN3j96lLtxyjIN3HK++bpD8nWa+Ujj7Sc6Y/5BCncLaykgs3DzdgCPu+NZ42rMfDaX9REN6u8/EgkrhY+vIst9lV6Kc8JVhQaVtSY8ZVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS action handling functions for the physical address space, such as
damon_pa_pageout(), walks folios of the given region.  The walk uses pfn
of a given physical address to find the folio.  PHYS_PFN() is used for
the address to pfn conversion.

In some systems, pfns and physical addresses could use different types.
On 32-bit systems having Physical Address Extensions, a pfn is 32 bits
(unsigned long) while a physical address is 64 bits (phys_addr_t).

If users set a region of addresses that are extremely high, the address
to pfn conversion could wrap around the ULONG_MAX.  The wrapped pfn
could again be used for next address calculation.  Because the loop end
address is calculated in phys_addr_t without such wrap, the folio walk
loop could infinitely continue.

The issue will not happen in real use cases.  Real sane users ain't have
such a setup.  But the consequence is bad: infinite loops.

Fix the issue by limiting the physical address to the highest address
that is available for the given system.  Calculate the upper limit using
the max_pfn.  Apply the limit to damon_pa_phys_addr(), which is the
single function for all core address to physical address conversion.

With the fix, a slight behavioral difference under certain rare setup is
introduced.  Let's suppose the user sets monitoring target address
ranges beyond max_pfn.  Then, DAMON will effectively map every
beyond-max_pfn memory to the last (max_pfn - 1) page.  The last page
could be monitor-sampled multiple times in a single sampling interval.
DAMOS actions could also be applied multiple times to the page in a
single DAMOS apply interval.

The impact is that DAMON could be suboptimum on the specific and rare
setup.  But it is much better than the infinite loop.  Sane users ain't
make such a setup after all.  One possible workaround is using an
invalid but safe address as the limit, e.g., PHYS_PFN(max_pfn).  But it
makes damon_pa_phys_addr() return an invalid address sometimes.  It
could require callers to take care of it.  For code simplicity, allowing
the suboptimum behavior under certain unrealistic setup is a reasonable
tradeoff.

Signed-off-by: SJ Park <sj@kernel.org>
---
damon_pa_phys_addr() was introduced by commit d8096848e73e
("mm/damon/paddr: support addr_unit for access monitoring").  But the
infinite loop issue has started from the adoption of it, starting from
that for DAMOS_PAGEOUT.  Hence setting the DAMOS_PAGEOUT adoption as the
Fixes:.

Closes: https://sashiko.dev/#/bug/linux-05c97aa2-c84c-453e-936d-ddab87da4f5b
Fixes: 85246435b249 ("mm/damon/paddr: support addr_unit for DAMOS_PAGEOUT")
Cc: <stable@vger.kernel.org> # 6.18.x
Signed-off-by: SJ Park <sj@kernel.org>

mm/damon/paddr: infinite folio walk fixup

 mm/damon/paddr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
index 2cfdc356b415..41bbd47fb415 100644
--- a/mm/damon/paddr.c
+++ b/mm/damon/paddr.c
@@ -5,6 +5,7 @@
 
 #define pr_fmt(fmt) "damon-pa: " fmt
 
+#include <linux/memblock.h>
 #include <linux/mmu_notifier.h>
 #include <linux/page_idle.h>
 #include <linux/pagemap.h>
@@ -19,7 +20,7 @@
 static phys_addr_t damon_pa_phys_addr(
 		unsigned long addr, unsigned long addr_unit)
 {
-	return (phys_addr_t)addr * addr_unit;
+	return min((phys_addr_t)addr * addr_unit, PFN_PHYS(max_pfn) - 1);
 }
 
 static unsigned long damon_pa_core_addr(

base-commit: 1bf8555f485409fa2e71c110155a355c07664f94
-- 
2.47.3

