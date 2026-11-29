Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6653C606A32E
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wlm3JFwm
Received: by kanga.kvack.org (Postfix)
	id 81F3D6B05C6; Sun, 29 Nov 2026 05:10:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CF286B05C7; Sun, 29 Nov 2026 05:10:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 670726B05C8; Sun, 29 Nov 2026 05:10:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 45C686B05C6
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:10:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8C51DC0537
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:10:49 +0000 (UTC)
X-FDA: 85487737818.11.A433E3B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id B259C1C0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:10:47 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wlm3JFwm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947047;
	b=QXfRWZ9GodZVG7Bray6DnnLN29oRDOSxHgJdfA4hyCWdehNE6KI/5ltrAl874AnlRzybCD
	b0oTUSkkepF/0jhFHg9lzm6cyTMXn+QHLbYfz62fTAiJYqFZyexyQv9UUWXTTjXPc/QE2N
	idKu0CVdfqan1PUGCKFUY7RwXPTPeBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=29VUeZuPzoXnU3Txbi/Efip5l6DmprOiuXwJtG/S2dg=;
	b=etC2QHfMqHp2y9zgkuohKgRZ/1HGEH7wtigMgl8GNR1UDNKqKyVR+6mN0X+b28v+pk2Q13
	Tk2YXTyI1exBWrCeh47RkYTDPtUMQUz7N0YF7/s6jQy8FNys9YuXEUZxTyIKPMi+lom9+t
	G8ONTqAmgX8b+t56UxpOkGqGSXgikTU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wlm3JFwm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0DC974068E;
	Sun, 29 Nov 2026 10:10:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290391F000C1;
	Sun, 29 Nov 2026 10:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947046;
	bh=29VUeZuPzoXnU3Txbi/Efip5l6DmprOiuXwJtG/S2dg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Wlm3JFwm7ymjF361Y05cQWSssAJXrNQ+Ni794uP2d/J5/4nWEY5PS8jEaT8zXjsRN
	 luXNXPqVSv5ijW31UfvAy7qcx319Ai1sMncjVyYptUm06GcB7ueSx3SGUrRXRQLSLx
	 Kbjv6N0V1pqK7UjE47gEAptamV9zt3bpNlMyH2wNN6wWGs2HJPM9Dgs0x3eXAV/Sp3
	 /3Ub7WRm0hw3/cWiMsVhroqYtUiSTjhbbfshsgScttr3R8Fa78c3hQ5Mt2jGqcUbVN
	 iZ8odvm843ICX09Uhv8oQE5eu0TM6F26WVSefCpoYpqdsoOJV2SZeLkv9JhmFoUcax
	 IVxqimyLv/MeA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:43 +0100
Subject: [PATCH 12/32] mm/khugepaged: check PMD support with the folios
 locked
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-12-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3540; i=david@kernel.org;
 h=from:subject:message-id; bh=/+3g0ryI+u4SfjulfwG5rOkoVgmf91+xGLCyFx+/EgQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rstjvwWjD3OU/l8YdbPCvTp/xctD7fIN+WV8Ri+
 +eLy2//7yhlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiwR6MDFdOMPXKipTIHF88
 a/OVeRM0jl/cIr10V3T2zY3zMj2iGfYy/M97ar2Qn09k+5c5HYse8p9cEn1a6gdHmG9pwc21Jjs
 eR3MBAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B259C1C0008
X-Rspam-User:
X-Stat-Signature: uencm8gb3bdzz71qgd83n75s9yzty3q3
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947047-711220
X-HE-Meta: U2FsdGVkX18I3IMmf9R8Y77OejRVVHzLLgMF+8l+nTHualP3Vw5ksOAy0tL2v1Kbxm6kYNuOF5fdv8YqulBlckdUzQksxPE7/vXlS8aVIVUIOp+n90N25hFIBWq6lJfdpTKYN7BET99Ip4nxOJM4wakMGpsFb5hIz30waYXbxDdfAfUb4nezWXloKWhF2oDo3JkWxUcusblFfbHM7DJgLDUiXCZnVm6wsTLvl132KFjXJIpbrFLIyTyANwzO8SrGYjf/Le+xiC5eFIybfdlFsKXWWW3LSGVfMK3oKwwLk5oa3NS5iQ0Vtbk8a2E6mDlwjhlKNujS0Nrjx5dfeck08dFeauLRLQv+zS83YFaVuWIxKp8lhnu5BdxL07/ahT8K08xUjwWiRABRRsBK+ZfPxLUmdYbSU30p4+CEDETOuDHO6ByD4vmBiepWM19NWT9DWAsIKPdnqLumZESF9fbY3DmsvwYh31mDmBSbcE/4JejbvQjsJDTFpDEcHnEImBFn1AGnlkUREmMK94XvqnlLp+du6bFZzK0WUgkoqAQkJNMviZqo+h7Cmi8zDpYEWBj/i+3P8zv998oTaeay7TlLn7ejIRM2CxiyHshCRrLihHJ+eaCebHZK8NelhpTtHQElMvYRaJHf+fZu4Y1dGagUY6G9/q4e9tEo7kOiHXzN/QMkrrc1yQ327JNHlo+KJAu6OL6bOzn1wCYcaccusY8RSMNIBsCzNtT1pguM58clZb5qFR/HU2BQ9XfRoyFEblAjZnFadOiWWrbVIXv+UDhEmvT9KQ0tVi18wJ5atRoX9mlJNvGukmdZkPuuthd4DiPeo2bu4x/B/nYMiEn7+6hpkVvgqujeEKTi0NxIqHLNP03qalID8orb6/iUvw/3sS0DWg6oisGfP6a8W1KQW3wEh1iHCkxF4lnunNbpIPlaLn7B/Ur3iWe8QyTjr7lt0puDzYyPw0JrVgNq+AWk1n1
 8RXR2Ki6
 f4LFoJaCbB+ZS3WIRhXcNYf/8wrcM3rfXSHqY0hfqDX9HR1XXydZzT54BvZl/u3ZjZqLqtV5YfsYURUI577ecLHgZqtS9r4G3gLswVHxARv4kPpGEB70UYR/zCJ6bL6At1uJGAjayEJ4HWEJJZ01KX/qaFpYUtQC6A8VOlXK6cg1mvllx2AymgBdCG/wGhPc+ymMnx3Ixmkj+ySgb7+XCisBwnx3GEarU2+W/E7nggmz276bDCW0/oH/vR8xbIGct/M/bItcYIDZAqMMDASJMuA9vtBzayliSf/meewvy/rOse9QTAG36deNUla47ODRK3wAjA9B0Ni5VLzeal/6GHS4+g6lZp8+QNzY+A0yUsbeATwAl2GL5Z9c7mbLAD+fMF64ODPPyvG6Pt/YqJ0nDeX6YURzDbUvg0KLOvnSwBDuVwRiMWeUT80Cx1jGcJgGTEDYUJfxpvkWg6hL+wA90eqF77YiOySeju4GHjOTvkKGx124LysMueZNe0XfIWm7Y6+6THAEzT3RBFYhMiUW1KFiQmf8uv+wMre+E3efCpazOTX4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

A collapse that races with chattr +j on an ext4 file can store a PMD
folio in a mapping whose maximum folio order no longer allows it, as
the maximum folio order can change once the page cache is empty.

ext4_change_inode_journal_flag() empties the page cache and then lowers
the maximum folio order under the invalidate_lock. But collapsing only
checks early, in file_thp_enabled() under the mmap_lock, and
collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
triggers:

    madvise_collapse()                ext4_change_inode_journal_flag()
    ==================                ================================
    mmap_read_lock()
    file_thp_enabled()
    mmap_read_unlock()
                                      filemap_invalidate_lock()
                                      truncate_pagecache()
                                      ext4_set_inode_mapping_order()
                                      filemap_invalidate_unlock()
    collapse_file()
      page_cache_sync_readahead()
      xas_store(new_folio)

Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
out of journal credits, resulting in SIGBUS and an ext4 file system error.

Let's fix it by checking again once we have the page cache folios locked,
stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
the race now fails with -EINVAL, like one that starts after the chattr.

This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.

Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: rework code; adjust comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index c25f732f2bf84..091e4136ba037 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2300,13 +2300,6 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	bool readahead_done = false;
 	bool any_non_shmem_dirty = false;
 
-	/*
-	 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem
-	 *
-	 * TODO: once shmem always calls mapping_set_large_folios() on its
-	 * mapping, the shmem check can be removed.
-	 */
-	VM_WARN_ON_ONCE(!is_shmem && !mapping_pmd_folio_support(mapping));
 	VM_WARN_ON_ONCE(start & (HPAGE_PMD_NR - 1));
 
 	result = alloc_charge_folio(&new_folio, mm, cc, HPAGE_PMD_ORDER);
@@ -2542,9 +2535,22 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	 */
 	try_to_unmap_flush();
 
-	if (result == SCAN_SUCCEED && nr_none &&
-	    !shmem_charge(mapping->host, nr_none))
-		result = SCAN_FAIL;
+	if (result == SCAN_SUCCEED) {
+		/*
+		 * A filesystem can lower the maximum folio order only once the
+		 * page cache is empty. Recheck now that all old folios are
+		 * locked and still in the page cache.
+		 *
+		 * MADV_COLLAPSE ignores shmem huge config, so do not check shmem.
+		 *
+		 * TODO: once shmem always calls mapping_set_large_folios() on its
+		 * mapping, the shmem check can be removed.
+		 */
+		if (!is_shmem && !mapping_pmd_folio_support(mapping))
+			result = SCAN_FAIL;
+		else if (nr_none && !shmem_charge(mapping->host, nr_none))
+			result = SCAN_FAIL;
+	}
 	if (result != SCAN_SUCCEED) {
 		nr_none = 0;
 		goto rollback;

-- 
2.56.1


