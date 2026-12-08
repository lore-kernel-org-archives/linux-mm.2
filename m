Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 380D6606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjX2pRkW
Received: by kanga.kvack.org (Postfix)
	id 15E7E6B0614; Tue,  8 Dec 2026 09:54:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12F376B0615; Tue,  8 Dec 2026 09:54:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 01DB76B0616; Tue,  8 Dec 2026 09:54:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D59C76B0614
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:54:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 67F331A0BBA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:54 +0000 (UTC)
X-FDA: 85521112908.19.71DFF20
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 9B87D10000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:54:52 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SjX2pRkW;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741692;
	b=R5691KKs9K1aMGJTurg192TiSP2pcPgS9oZtEj31ECd02WuqpoW0iDYiD1KvTOkumQvqkQ
	8ioGDTTtHp0scbEgIC754vxCg0RFKb7AAoA7m7WqkUpv03jWxFUaFhZj6z4PPV7nPaZoi/
	4ABCdrTXFVuiBBxcYqH3fcR8EpkuEwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741692;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xIi8MSenfrxVaLyOMrNzlqNShw5jZB0LXfZMJkdW7Fc=;
	b=4XT8Uju6FmyU+lOudQQrNMLMsp4+oNzqope2Q12zofgx5FVPCZDWcRenR6DXPty1ivYEvc
	tkrpYlayoLYFqZTDKlsMCb3RN54Vfjo9DD5ivMOEOGyPKgU+BS54wUlOBBFBRLh3tDaj1y
	Sn7eKdEJiefxTx0ZPPMus2eoU+Ncuys=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SjX2pRkW;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3F8D262629;
	Tue,  8 Dec 2026 14:54:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99D671F0092B;
	Tue,  8 Dec 2026 14:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741691;
	bh=xIi8MSenfrxVaLyOMrNzlqNShw5jZB0LXfZMJkdW7Fc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SjX2pRkWNIi9kHlvsArlqjnEr6ESVm1xobhIU5wm3x6S7B7wtandCWsrHhbPGoIZb
	 CxL3rdNuNSyAsa9wJdJEWeqyzXayGGQv2Xco4L7GYYoBGNC5OT+BkxFVGjHVBNUdaT
	 g0wPLt5eNMw3iyWleAk8CmIAsjrsDA/6u+WAtbeABO+eNPUmWT1CoGSif2y25D8yKG
	 V5hNA3ho/p3OgckgPnFo44ZuvXa2AhALXTbsKgwht3N/IcTGZDGxCiJ4NDaHWklDvN
	 0eAKzEodchY1ZwKyb4GnfdKNHS9Be/0/kU0t/G1bIL3X2RmS3sKcaqbUUrsU0yXF7b
	 6SA+ZARxq/C+A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:10 +0100
Subject: [PATCH v3 18/33] hugetlbfs: recheck the vma range after the lock
 wait
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-18-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3565; i=david@kernel.org;
 h=from:subject:message-id; bh=zEum1P8MkUenfMjGHBh04smXT7fa2TD12tc7eXJnMHw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCWXvsliWeD+Mdp8qUPkR/O70k9nsh9Yucj+k159o
 sDZsxvfdZSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRj+aMDGefMF1wCXw+VUEy
 pbo09NJc1ekfTrX6381gOB1qIu18cSMjw9/K3Z5My5dl7+2v2rNx2ZGjEu6nWeV+a2cs1oiffuL
 2A1YA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9B87D10000C
X-Stat-Signature: 99iippdts1zquwabmf7zu1tf479jjgok
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741692-745480
X-HE-Meta: U2FsdGVkX1+ewqgZtSV9KDO1cBaNW6uMZXai0MP7bInRl7IZZLtf+RKJQoinR634Vo0X78o6aFSpjd9iTj6gfdYBXg1p9EUvV9cY94sD7aTujjqDr/VzfpSpkwp0BJhCsqceGJ1NQZM3jPTEPdqOk2ABs3kalgJrPg8DkY4D8CNzgT4uXJelZBDOcnIKK0Hgv+nuKXlglxVc6CKmlSS/OqE8rXxyGZ7hC5ryzduF1c/tQ71pH8MJ6HVilP76jaITtDj+2OiFt1yoFBKEmeqNtfwPSkl4UBgVKPcwazEhq24h3RIGY65VNOWMabQmrIFLYIzYjqOutBVdIEoTevEoS9H/cbztwk0u4WORUZV6jdWqju13YCPxbfsELqUZ6HQ2BXOpiq/1HYNFI4eCf0HGiHO9721QPeFAAmrUoMJW87N8Kxl5dxYWJFRRIveBeircjaDO424ivfcRzexoVGtTb+h+eo4qYf4FKedEvkbb69b3evRO6sK3CF/BvW+bEW5s6BbvKe831G8hosc/seGnyufVoUalX1VebfLLT7uSZYsqmxqXci0eyiif3H6NT7VUXjqi8pFdIaxpM2ARDd4jfytzd95JSSBtXBMhOEE5bCyyQXAD69CBILfwKQ++8eGaYkgixFSB3C5Fd9RMrhguGcodeuh6KCHk6vLu+vzdh8zeDnYNQYi/fw77OAKm5VpCRGiWu83UPNKq/D6oh188inLAgtbz5NiKe6pLY3VQcplH9itFLLwWr55NySexdMHDbJdU2BtNgJ0dDLWtkTMJZQF1qeDisYGae2hG+520xTQBnjUaC75utpHuT+11Gq2y5oxv20NKsQTSIopYWyEKrPT55Zme7/nibN4irbZgCSjta2z7BgyUxb/3u75NnEZfwgnvX/l1tM9BZdYM1bCkZGOhQtdXzpZ9PaWdi8WOvv8ubk8aVpZo2/CiGmNETAfc42vqEgTkZlz5hdzqGE4
 LLaVTe9y
 AsSImX4Y23L8HeGmLEKjUNGgWv12CXi6q54DCqSYU+Q7aY6biPFVc+4fow2RG+jtr6sw/CJCd4MJCocUs+NwxGztmBa9hPbFYvx5nqb8WI/AMosXgbwBtd/ob/MkppKe1e0r2P+CDU+Lmk7FENuZn4mySRu4CpdIHTjCrygy+uY3mop+sEYwj1GNY3P0NyDRNJhBgjcBMoUCjb1mg/Up/GJeFR3xLRnv0IBU2pt4KtqAh6837svXzyOU/unhJOfodc9VZVdeyu3f0eDncnFL0NeT13n8OVSKnb/5uFf1KUoNayk5McW2MJe59XRft7G3ANYGehJxFpvzFqwqciSokrbbhKNlZB2mDVouGHUBWX8J171AgNOxFJApLx2CRTfpwZSBBNjRVOgaTx/iNrbI1sw6MZMzTUerLkiwe/jWM48DGFxHTr7FCUEAR7tYKRy7VFb4I/VEg/Np5RtuASowZiOVWDh/seeKk2icgeZt2EihKpvIV8xqzAteSgBevgNc5teSXI7dgAy1+qSxmsO5yx7bMO+Q4VgMHPng127p4H8DsQzl7DM9YuvgMOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

A hole punch or a truncation of a hugetlb file that races with a split
of a shared vma can lead to a use-after-free read of a page table, and
to an MMU notifier range with end <= start, which trips a WARN_ON_ONCE()
in KVM.

hugetlb_unmap_file_folio() computes the address of the folio in a vma
and walks the page tables to unmap the folio. As free_pgtables() unlinks
a vma from the rmap tree before it frees its page tables, i_mmap_rwsem
does not protect page tables outside of the vma, so walking them can
result in a use-after-free read.

The rmap tree walk guarantees that a found vma spans our folio. However,
when we have to fall back to locking the vma lock first and drop the
i_mmap_rwsem, we don't check whether that is still the case after we
acquired the vma lock and the i_mmap_rwsem. The following is then
possible:

    hugetlb_unmap_file_folio()          __split_vma(), new_below == 0
    ==========================          =============================
    hugetlb_vma_trylock_write() fails
    i_mmap_unlock_write()
    down_write(&vma_lock->rw_sema)
                                        vma_prepare()
                                          i_mmap_lock_write()
                                        vma->vm_end = addr
                                        vma_complete()
                                          i_mmap_unlock_write()
    i_mmap_lock_write()
    vma_lock->vma is not NULL
    vma_offset_start() >= vma->vm_end
    vma_offset_end() == vma->vm_end
    hugetlb_vma_maps_pfn(vma, v_start)
    unmap_hugepage_range(vma, v_start, v_end)

Similarly, a split with new_below == 1, where the vma keeps the upper
part and vm_start and vm_pgoff move up, or shrinking the vma with
mremap() can leave the vma not covering our folio.

Let's fix it by checking whether the possibly split vma still spans our
folio. Add a VM_WARN_ON_ONCE() to highlight the problem that was
previously missed.

This has medium urgency, as this is triggerable by unprivileged users.

Fixes: 40549ba8f8e0 ("hugetlb: use new vma_lock for pmd sharing synchronization")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f818e157e47b2..dc91c1b2a73bc 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -439,10 +439,11 @@ static void hugetlb_unmap_file_folio(struct hstate *h,
 		i_mmap_lock_write(mapping);
 
 		vma = vma_lock->vma;
-		if (!vma) {
+		if (!vma || vma_start_pgoff(vma) >= end || vma_end_pgoff(vma) <= start) {
 			/*
-			 * If lock is no longer attached to vma, then just
-			 * unlock, drop our reference and retry looking for
+			 * If the lock is no longer attached to this vma, or if
+			 * the vma changed and no longer covers the folio, then
+			 * just unlock, drop our reference and retry looking for
 			 * other vmas.
 			 */
 			up_write(&vma_lock->rw_sema);
@@ -456,6 +457,7 @@ static void hugetlb_unmap_file_folio(struct hstate *h,
 		 */
 		v_start = vma_offset_start(vma, start);
 		v_end = vma_offset_end(vma, end);
+		VM_WARN_ON_ONCE(v_start >= v_end);
 		if (hugetlb_vma_maps_pfn(vma, v_start, pfn))
 			unmap_hugepage_range(vma, v_start, v_end, NULL,
 					     ZAP_FLAG_DROP_MARKER);

-- 
2.56.1


