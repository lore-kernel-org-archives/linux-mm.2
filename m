Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98811606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+C33LPK
Received: by kanga.kvack.org (Postfix)
	id B7C036B05CD; Fri,  4 Dec 2026 07:55:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B2D256B05CE; Fri,  4 Dec 2026 07:55:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F4A36B05CF; Fri,  4 Dec 2026 07:55:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 79CCA6B05CD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:55:24 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 10CB1403D8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:24 +0000 (UTC)
X-FDA: 85506296568.16.D333594
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3C05020014
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:22 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E+C33LPK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388922;
	b=W0mwXHJlYUO7kWugzU+MEAPBBlBWZXbGQqS50oMRf00wZ40B0oKGxneEconyIPBaGvVgAo
	VWSmXBxadf52wtk0HO932ZAnzNsn4vVtlmlcwIeJLmYKqft1yhcoqDil/LrNwNYVXDdX6l
	gzUkM2JoDUZQQzK4n2D4qYxcguZiWz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tCrR9x7KXc/K1KYU1RAuQuk8ahCv7s7bVsM0EWHsW9Q=;
	b=un+AuDuUtXqew2Q+Wn0dmht4RHCI4tGb0ySQKTiu24R4Bs1dXL/XwOX9xCd6rt+K+4unQd
	MfhbB+EpNqccOJeUoFpssj66LXq4EcW1IeEyUpwSCFq3/HB8P8FmpfX60dL5wm5YgOpbEy
	ZzRf+Aw4uq5stuiEZ/SbtIhV7EhK3cU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E+C33LPK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B6FBB633A7;
	Fri,  4 Dec 2026 12:55:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474361F00A02;
	Fri,  4 Dec 2026 12:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388920;
	bh=tCrR9x7KXc/K1KYU1RAuQuk8ahCv7s7bVsM0EWHsW9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=E+C33LPKK5kfbnhiQB76tNdywOAkUjFhI0pOXuIlkewOfsD8BNqKCWkfyooNWTMd8
	 P2MkEneaDrzj2gmVCpyKR0tyG+CazcoA6THnDq+j+CKkWknS8a8mBtLUH1xC5LnIdI
	 QHZf/t1wbAuVc2MLu2D21QYyMIYI1tXhetDndNdWj2v45IoExiI7lxuTiRAt0pkXlg
	 emUhZs4Aw/rTx9Mz82P04hTjXpdZDVXdArsrYvVcMKpMWy3vWuP1qto7+Mx1CunAje
	 VqNGBtAdUbG4zlBurWmMbUQMCI3aXf9H0hWsBszNiA15IJVUzL4B+p3AwQb0B9O92Y
	 IRnjjqKbzUPCA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:07 +0100
Subject: [PATCH v2 16/31] mm/memory: don't clear a PUD leaf as bad in a zap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-16-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3213; i=david@kernel.org;
 h=from:subject:message-id; bh=Mh6VhoYyoFjZyn++TD7LqB38lALhiINphZDIhVIOIo0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1/wrSQ8cBK/lAFr1KL7xzat4Sf6gT8V9bg2tW0f
 /X5j9krO0pZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIdAuG/y6fHde5TODKijV6
 7vNmls0fux+zlUwercqoTbkeXmZelcDI8OfPH/04MWWRlKUKkf2mZXOuTAu/UJxeJLZi8fqM0E/
 JzAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: z9gsyiqd6o6yupqiuno1hj89t6acasxi
X-Rspamd-Queue-Id: 3C05020014
X-HE-Tag: 1796388922-341286
X-HE-Meta: U2FsdGVkX18IRm5xoY6N3EQy29QtZvoGF/5vdWygkG7emPKbhsj/uxjQJPAEZ37TDu2kl1by6RuBtrLhlbbDCcnEyE4m3vnsK8/jSu3crGAr4XzwUWEApr1d7Zhz0zsBtkVp7CUXN6BuK43vCfKzs6rI5HYfq0zJ0HPwxyAu4zl33CPBBlcgUoD8IfewLcLLD6BfNLgNuiol7goOTTf1aqwbtUOyEt8pXo/aBtCWsDLVNaHKNNwfK8RTLpu8AyXUkOclxiOpNRn/5UFcDpKyw53ix4crwZfotPRIT8jBXqH/ouR888YOuxKx235aNYVd2oVCHlgLgwH+wgkD2PvDfhoq5yrv3pIGqR0fxGfWDYtV881NqQCFLfbYJOXnbo8twmeMYfDMuCBKVbajEFXtPYbFpLl78uOGypn+KcDm2AcmrqlTrHlcD5fZ18pDhm/GmE1c/G3e4Fv6o2lUW4LP5ipT2PyeUMpqIyzXBUfoF2uIudsqwAG5ewN362mtnOO4AK82YJkqEWR3CkJt0HvqVoJU0wKonYQcFEbJTjGKDkI94Axnk32XaYZ1zhw7nszTJwpeUdF6SVC8cDrV1gYk8GM2nvt9zlEAvjPmdLImZMiL3ltYGilORIIXOT/qOTrqT2yCcqhBxhJNSMma73jGAx0ttcQgpc6+LI5Gv0yeIte++r69dPjEVv9uyB7/yZ5oGrvtvSIeImS7eK4ZqM07nuUcef09QlJIg3ON/8srZ7RyUn9D0gJwLoKZEPZag896ZFrQ9U4W8/n5P9dMQA+OZqj6OFKz4qqCuH7wjNG9+fX4bi3ebKN/1FxGPbNnAnH628WsEKu7qjpJFcloyqcqtHfnY7n9bZj03rl9uB2VVB0LAgS323E1TyAGm7yWXOsXAN4okfYCuyek0tJdXoXlDJllwLjcm6KAK5XbIlzDMeJ4gURkUGlhVCDdpsiJdKBMF+6jJoJIWLN0eamM0bR
 ooTn6bys
 5RFNR4gpy26V6CcWH84ls4Shc1rQQsGcbEsLXqhWXb4lZMwxpe+YFCA6+GFRRrMifLDU6u6EEAyPQY7XiKZtYpvkfbgS4EUk10gCy7nay9c/aVrGAu8Q2T897iJ+vd3fAW0xqrB8jOS2WQtFxFnQwVknHv/RX2CyJO12yAhQ9LbqOqQwJgsXNh29egSDZdSiSXGatYPDr6s5J/XhjN4Zco8LK/Uas9de6uSWi6tqV4e7VXYL1mSKuw/8xtejEDUwXVYpQvLUE+kEMBbsLybqaKRoreD7SznfmGfEirEYXy8Nyszj76QpIILBc8dfncH56Nr66OuAzYuXQZcEeDYBBzBdI5JC/RAambG+y9hIl4ZKPsWCAIqTaO4/u5n5xX0qKOr/F1axpjugpN8/fmvBVRJiD5qnLWujQcY47r66DxaN8iqmPQHrrG8nVUrTolTi3rWLaOoelUVYX1Z/so2EJlm6OzzX0QwvUPUp8/7w9x3zFcH3FIfAKPDUAiHFqVndM3OuHH8TUSL9hPwJ12hvPgfXMigmaYIFUSkuayjAthLDNuibtIRndPURYzQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A zap can race with a page fault that installs a PUD leaf, for example
with device-dax or VFIO huge pfnmaps: MADV_DONTNEED only holds the VMA
lock in read mode, and unmap_mapping_range() only the i_mmap_rwsem in
read mode.

zap_pud_range() reads the PUD entry multiple times without holding the
PUD lock. If it first observes an empty entry, but a concurrent fault
installs a leaf before pud_none_or_clear_bad(), pud_bad() will be true
for the leaf, and pud_clear_bad() will clear it:

    zap_pud_range()                   __handle_mm_fault()
    ===============                   ===================
    pud_trans_huge(*pud) is false
                                      create_huge_pud()
                                        insert_pud()
                                          set_pud_at()
    pud_none_or_clear_bad()
      pud_bad(*pud) is true
      pud_clear_bad()

Consequently, this leaves a stale TLB entry behind, leaks the folio
reference, etc. Worse, a concurrent zap_huge_pud() or __split_huge_pud()
can then read the cleared entry, and drop the mapcount and a reference
of an unrelated folio.

Let's fix it by reading the PUD entry once, and by reading it again only
after we split the leaf or failed to zap it. Skip a PUD leaf just like an
empty entry.

Note that, in contrast to zap_pmd_range(), there is no need to retry if
we find a PUD leaf after we split the leaf or failed to zap it: there is
no collapse that could move mapped PTEs into a PUD leaf, so such a leaf
was installed by a concurrent fault.

Keep falling through after splitting a PUD leaf, so we would zap any
page table that a split might install in the future.

This has medium urgency, as it can result in a use-after-free, but
requires PUD mappings, such as device-dax or VFIO huge pfnmaps.

Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index b794444db449f..60e07ab3306bc 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2147,21 +2147,27 @@ static inline unsigned long zap_pud_range(struct mmu_gather *tlb,
 				unsigned long addr, unsigned long end,
 				struct zap_details *details)
 {
-	pud_t *pud;
+	pud_t *pud, pudval;
 	unsigned long next;
 
 	pud = pud_offset(p4d, addr);
 	do {
 		next = pud_addr_end(addr, end);
-		if (pud_trans_huge(*pud)) {
+		pudval = pudp_get(pud);
+		if (pud_trans_huge(pudval)) {
 			if (next - addr != HPAGE_PUD_SIZE)
 				split_huge_pud(vma, pud, addr);
 			else if (zap_huge_pud(tlb, vma, pud, addr))
 				goto next;
+			pudval = pudp_get(pud);
 			/* fall through */
 		}
-		if (pud_none_or_clear_bad(pud))
+		if (pud_none(pudval) || pud_trans_huge(pudval))
 			continue;
+		if (unlikely(pud_bad(pudval))) {
+			pud_clear_bad(pud);
+			continue;
+		}
 		next = zap_pmd_range(tlb, vma, pud, addr, next, details);
 next:
 		cond_resched();

-- 
2.56.1


