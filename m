Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF2FC606A682
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBPsd+Vv
Received: by kanga.kvack.org (Postfix)
	id EACF96B05D4; Thu,  3 Dec 2026 06:42:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5D056B05D5; Thu,  3 Dec 2026 06:42:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4B8E6B05D6; Thu,  3 Dec 2026 06:42:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 643E46B05D4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:42:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0371AA0668
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:36 +0000 (UTC)
X-FDA: 85502484354.27.B91740A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 384F240009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:42:35 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TBPsd+Vv;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298155;
	b=Om5ORhJx5eZrF5euXXVk3sANa7K3Vuf2pwU3d8aEoGFNS4FtcsO/iSz05H8llmr2a9ok3X
	GesIevsk9FVCCtjQKn0t19PY3hr+v3RYxiW6GYDSvQC2kABqgp7gX71MyImsBhs3YNw1mS
	L4VtGUw/1h4dSfws3+ze9E7B05KN0SM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vHwjfvsYxO6LrG+p1d+nc0iDGYiqFBQEcu685eufZ4E=;
	b=YjowYqM1P7yfaXp9el0f9zOqXqUvpGENTkc/CuaM7Eefete53FWb4fBMy7P28gd6QoHPIx
	Eweb68xBijpQdxA+JVmnc9sQWbvxms2sZXcWg/Cc6j1wScIHOAVJiiAXTbqMv5IiymSMTt
	lGmPUxHMCUb4NR59eKLy67lk2Af0piQ=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TBPsd+Vv;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C61CF627E9;
	Thu,  3 Dec 2026 11:42:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE6E1F00896;
	Thu,  3 Dec 2026 11:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298154;
	bh=vHwjfvsYxO6LrG+p1d+nc0iDGYiqFBQEcu685eufZ4E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TBPsd+Vva24jZg31rMcos/gjAFidNbQy4hgfAbzqG1Is4j9N7FBw17bC8rtgmyL/G
	 Jm5EXumU8w6ZJBK1ankA3Nx/vkpbFxBF3zClvBjgIn2IUqkRFSi6Qz8BSiNtsst63n
	 +MkWKz5V0NeJFORKAuBTZrzkCGvWR33RzCcljSLAhaUr1VpO5eLf6acRQlTe4VOfLT
	 955iy7g8qK+Me1DPOsMpm0ZLT0xuKe6WEmTZdIi/BfhmmxTvYsJL4HCfs2p72SnUpb
	 iVb8ZxJv4sXsx3KR4sqSZpdjobikI16jDwVhqFEl/Ai2769GTywR5BOSg2u4aAsu2+
	 c6TK3ph8rozOw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:42 +0100
Subject: [PATCH v2 19/35] hugetlbfs: recheck the vma range after the lock
 wait
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-19-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
 stable@vger.kernel.org, "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3507; i=david@kernel.org;
 h=from:subject:message-id; bh=fsby/Jlwf4Bn8yO3DsIbp7+ZSMAF0X2gp8pZgwcjTEY=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6plYz9osC35mPHrfINufzpzaVeq0CQlKztuntuNO
 ZGcnakdpSwMYhwMsmKKLEHB9w1evlxXW+3Gxwwzh5UJZAgDF6cATERwCcMvZhahM3VNV71FDyh+
 93qXIqS1csnLE9L7ROV5JkZ+YK7bwMhw6tPifeG2fqUi7xe5vfDbwzgl7Lv37AdBe/LN4ye12rs
 zAQA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: k6cw4ed6hnqmne6gw7hfsw9fxq7bkrqr
X-Rspamd-Queue-Id: 384F240009
X-HE-Tag: 1796298155-871518
X-HE-Meta: U2FsdGVkX1/bE1nq8c5xmHSJXsVDuAdWAN9rrA5Rmcgt4XFLkraNUsGShyIDL9/rEmZs3c7q03G4asdAlzFfu6ph9Ta3jmvdnYCBnqBuarNIC9UVBZegp+mPdM2Imae4O/VIMJHEtJIM8gkASnXOVPpZGQ6bH2IkYiXGwTLlpLiYjCBBnHJj1GcrrMCddx/NjJjhQcOQlZWnJSHQ0mMbzF0w80vpb4+CJjfvnExqfL827fJhjaF8jsQ4GPd4JRROon76XEgl6Z8uKXU9NhspWQo9rAn2xVBLIpt6u6XtS4jIxEbP1w14wxYrEF+MU064chuIxN80sLPniOGPVbCThbzWGQ8hXAhMAukNKCf0brrkOCSAPGNjVFhXIVaVHlgFaAH2gPNJCIxGZW5dZCGJd/75hFiow8Vt2v+JRUN6MPI4XnG0CoPYBzloNYMT3U5Dyrw+CO2aeF75xaQlnNlj50ph/m9X2WL7aFoK+CuPP0OT6nB8BMr8DwmP7diLrscPPe6qdiyMENy+ZJjmutPNqK30QP/5q68RZb3C4A8MZdRlF0HfVekn67LHBSNmncENMYWnHWW3ss0J17wyGT4pztao2JXSn65ujQLvlttOQKQjm053r1/hd2hiG1QWQWe+tZ1lhQyCbGd7bAY20d9tqrVjHR0owrtQTGl8WRSOcFGfubcMbfIRnZijgMQ03yCOSYiB+lMSSU1e85vab0x7eb+Z3Ldo313Icuj9uCdlczzWbia2s/SdUPr49PBluLpxD/kuY3TEyTr0Df6XqAzB5RVzPIKqmO5NRy1KUdSFFz0I6pabt3+wq3IbbfQUGSDUJHZ8poVHF28+KnwfEFShWWyWeawNf4rEZUC6rPnicMP814nR1VEaEmAdSlxqrWsLnOnsFohuMAHQ++2cVALCV5fv6sJjnz2SzvlttTKp7dxkCiKdRf6PV0bPREMfEifjTSdQeFWPkiPi/XBgO+T
 3znUIf4Z
 Scr7wGq7bs7MqhuiVB9NkKInkXF6FguIN66nnsTiQVI7dgV3UA7HxvVte8aqId1hhRluEFBRMzpDhk8H6mHl+K3/HPERGJISVzcrJpKNewj2f9+ZayCtXa2Qc72ZGwpxirar2JNkfO6+ncGgJ5AS5mH0EuHQGmBmyOJaWMX9JDfUugSgH1Atk6YRlWWHTlkcN3O3b+Y7/gJFTnYZ2ixPfwRVhy9AhoMtXpEHGk/A09HpudzyfQ9Uvd698FzHsjRuD1UqZOpE79rrN+pvgDo8rsGwLgDsnx6NexPTJhTQxy8lpK+GtgVotdM2yAbXU5N1Fa/ww5I7+Xc/d/2I1fvNkTAKK9h5HEC/uvphaFMbz7etWj1xV9Ekx/VeNLA06dRHgKcR6ILBXE3h3Ptg3r8P9DSqDJxNRz/wsjyHOCPGytUVhhmbK3M5JCOMW/fPlZxsIBBmboYlnbDhe6SyrTcqNDTZOXrY+fPl73w26Iq26PL0jM0LKHpllCilCzsWzuEJByB578A5iF3Hdt9tCB/dkPFX9T8AeZt1ZND+u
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
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index 9b2c61339f830..db2af960ee7dc 100644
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


