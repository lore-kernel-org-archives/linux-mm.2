Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D853606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ss5R7G5Z
Received: by kanga.kvack.org (Postfix)
	id 3DCDA6B05CB; Sun, 29 Nov 2026 05:12:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38D0B6B05CC; Sun, 29 Nov 2026 05:12:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 255166B05CD; Sun, 29 Nov 2026 05:12:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC68B6B05CB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:12:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7E81B1A05C9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:12:03 +0000 (UTC)
X-FDA: 85487740926.20.C71A24E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id BB7ADC0005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:12:01 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ss5R7G5Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947121;
	b=RFa244NzPFv0659yRPRzm83R/TnL963KPzCmbwo4CRJy/Pdw90GJBS+ECvoK7r+JO7vXzq
	D16mj76TJeFFasrzdV8w4OaXnULXUt524qDltFQqxw46yHpFsvoY+eJ4z9UZiNLw/DdYG9
	xMZgi2aNsHeGK7fhRddg4TAifMSY/kM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fCR6fS/9Y7qQo9I0JsECFDTPN4KqQMkt1bgO0Jnpov8=;
	b=k9Xdi3rT8anEL016yFfmuAWR5FEpjmN6fdxrYSs8BGykeM08sIHnfLBy5k9sCwyoHT0EE4
	1f0QTPdQ6mwoMvKssnVUQBsa4QtcaVOVoCZ1flzrcmxVOam3sKjsDZDpWccgBCMfFT5/uY
	iFo15TOvLCEUsb3xpvhEUyUjVM6o+bM=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ss5R7G5Z;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E80D040DF5;
	Sun, 29 Nov 2026 10:12:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF411F000C1;
	Sun, 29 Nov 2026 10:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947120;
	bh=fCR6fS/9Y7qQo9I0JsECFDTPN4KqQMkt1bgO0Jnpov8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ss5R7G5ZROnXEVKVYTdlI36XLTia5qQb4MnpQHHeGjO5Ev5wLHwfSSG/FIU30+SpT
	 wU0TpAsBWzeIwrDZ2r2S4nYCn0fszXDx7nUp3SzneTygXBv/Orzne63HOnuwoXmWXX
	 QnA2JFYOiOvGW2rKIsH0aitlWOqkZ8XI4Dv/p6o9tNomuqUB4hZsDhphDZVRQL1YQs
	 XYZgbRaZ6OIy7eo+IK/px8V7gSqN96lm4ixJOCF5eu3pGMlsxj/vOd4PdUNRfZkc8Z
	 kiUcTqGn1q/mdFBOPTOc891PMmFNbR8NBGLJrSWWljxGv/rQIa+8y1/6OGa932aK+A
	 BzCDH95kIczOQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:47 +0100
Subject: [PATCH 16/32] mm/memory: don't clear a PUD leaf as bad in a zap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-16-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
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
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3153; i=david@kernel.org;
 h=from:subject:message-id; bh=tw6Hu2YOA/LjUWBgVDflzZMkDhW1sm1csIu0xTFNfb0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+ruS8hdUGu3be1sk91aT4xWMGgs1nUqebJ/w9O9O
 aIVXnGyHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzE/hAjw6v6+1uWad1SefLY
 bKny/B9vWiyLI19L/wvyOb5y/5/Fl6IZ/gd8+3D3xLqa645vCuR/dp4/Ia/6Y1fN/sfnJsR3/RT
 +q8IGAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: BB7ADC0005
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: w4bb6furzk1dhz3zad6p7cj7h67p7hr3
X-HE-Tag: 1795947121-497441
X-HE-Meta: U2FsdGVkX1/Co5sfiF6LXu41GD5T9+QPmOace45jc1HexIcMIbJxUhrB/OzbXyH7iDqIgaI5zsIy/IhOdzFr4aRuocSsHzWETIMQHHvmcdU2Ui0zj985G9L99PjSrfHzYDow0z0dX++d5Q5eQIs24xm6pLwnE8t806UbhvJvH+4oBCC+mFCuCXVosuGyldCMngHJhlO1HZunyq+Vw6i6gr0Nw3/aFp9iamIhcMy5ouANVus92uGobrPJmJc7vCuRPID4S+JHmslGmZBtZM3UFhtxxUPKzeMlOP65whx+dZSQ024seu/QBF+sq8TlENETvxHAv2NsVwQs2VY/S0HTlaPby71y3hHHSr5vIuLK/ekuIgW/xAcg9SjiL736Pg1n3f79qzJgxT9I8mO+hC2mtJLImINdskmPS53aDeCpdF1eUz6iw5HQbyTD6Wcd9r1Ml8z2TlcF5gtuZPcoLsrtkcx+EuFXejEAqfk/SmDu5PA4143+4lA/TTJnWqnRkwZzkej4iDNgM8NUeleFCFbtWREX78czcWd9Smg3IgOhkBJqh0nS+oqLHxzNzOGUgwJZ4oqN+MVhPrBzMelh4hqhYnaCamce+V0ldxhTENV6y2051qm4iQ76q+fHEWCdMS3aVDjFxToQZKbq/FYhYwdwagD6sNNPoHGDPd9g0ocTgn6Rg36F8ORMvR5X3EI3xTTifMLhG7mYhVIRtbi6g8nQC0OW4VzACKOME1mTGyduqePsJmnlB6oqbtZFbWVboHhD2vBoIg8IB+VX+16fDH+Q4xajrGpBhbPNZ1xkJCKwDJeGcD7zj4Uf/U2HslYGSMmc2mo0YDpwfeS5C/QcXWCCCVS97vZCOWLG3Ifa3O/jfKvSPmsH24kUGOz08b/09Okoahh6VUrBdJsbd56o+68wrYZHGFK5uoAWBdRXtyxlACHTjnCRKB0lLgh6NWySG0raFE9735uvzW7dXq86EC4
 6oFk/KaY
 xq9A35kZnY395pncF7InwJkvKmeLuJVXsPtmA+uBE5inDf69+xSGMdZiI66GLmuyFWc0uhSJqkuuldeZPC0fnSg8SQhaOtoR+N0l0ZZSf1P4gujWaqHnhVxVw3B+jEMSN5hAbaZtmUciO3vZ46TWO+7Wspzgg+v6nYJy09Ip90Sbb2WB7NHO3NeJ33yp1F7cVfzRyLXr+/jnfjlovcvCD8h0bih7sQ8FHNe1noHU+X3PhcJ8K2GWOU9nGANgEslEo04hAhjYy15gbqv1m+kX5Nz3lNELu1kpmsc89p2ggMB9NqKBu/YTL7jzGhS8HoIFqrV91ODaUw8uTp+KwJXd8EZbZwJU+F3JCPcBJ8P36rQgG6H324ukwg5fsXqnTpNObji+rHQvowIc8M93sn8m6CflEr5GTo5qrHoFs5OYMOKBHiTR38t0LlnitRp+yhmY4IzMtT1YFaUYI4fQnXw4m1jC1rACsKbYDQ16l8reu/2qQpzW9pH12qWteD79kk7bnKDOBGci6Naenr5tK+B9qmsMspMJUcjavnQ7bj+rNySUTMoU=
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memory.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index dfa307a9228c1..1bc450cc359ca 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2144,21 +2144,27 @@ static inline unsigned long zap_pud_range(struct mmu_gather *tlb,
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


