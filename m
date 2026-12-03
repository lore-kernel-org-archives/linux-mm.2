Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2A96606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSDp7KPb
Received: by kanga.kvack.org (Postfix)
	id BEBA76B05CF; Thu,  3 Dec 2026 06:41:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9BD46B05D0; Thu,  3 Dec 2026 06:41:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8ABB6B05D1; Thu,  3 Dec 2026 06:41:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 87F626B05CF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:41:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2AC3FA0665
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:51 +0000 (UTC)
X-FDA: 85502482422.22.37F5D0B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5994A40004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:41:49 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aSDp7KPb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298109;
	b=a4Kx+MNnVUuRgQK9qcqTVzxtvI3In/KfZscFFbbLFGkiRSy6d+4I/JxFexyho2soGFXKVQ
	rtFUGlSzOdNDyAcBmVuVKcO/MyVXWYlm997DxgNpZJNRw5OwI61s6rWZMC+dkG/ZamX7A+
	mDiBcdU++yxYv+KQQvnh7w9FGOm6hfg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d6EPRkR4rMGlVupW/jlEbrBVNeMfKmPD1DfyLYwAMaI=;
	b=t1m7fx49R+KxqtLhW0pfKDG2xzoVa0yUsUgKVEci89uX9YWvZoR89cMbCuBGfPCpkj5SLF
	lRCHLO6pWnq7jBRcXIW8uwkFpjije849GnW6Nr7nYZPB1f4fWMLHNTUSGLPkpattwqyRJM
	Rjo1Q0h9USs7aLMYJKiCd4Ny5Ddk86c=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aSDp7KPb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3CD1627BF;
	Thu,  3 Dec 2026 11:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3611F00893;
	Thu,  3 Dec 2026 11:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298108;
	bh=d6EPRkR4rMGlVupW/jlEbrBVNeMfKmPD1DfyLYwAMaI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aSDp7KPbcD/mcRyl38i5imKxIVItwOPE34atiji6io48Iep+mEqaRWoXftIkk9vXU
	 NNU8OzDK7c4PBowQKwLAvecd3TwjYeWGvJuTJZmBx0y03RqS20ni3wPhf6RgQDdWP+
	 vROzhfyr4f0tYVpL4lVRXFTSYxRug0mU/ISLicncmjB1AQtqjh2QGDlV2bY8qOzaf7
	 zY0SW0xnS/8Rma7WzuLhwfAqOhFpuhyFbfXCB7CM3VhkPzfsQarrBlhYASx58D+25u
	 oFYqac2SO+QKUYDmTZixqVqaJ9x5Rc2g6QqiIitUrkLEo/Wh2u/rSoxmGL+2Rj3EKa
	 N+0GSLecizAfA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:39 +0100
Subject: [PATCH v2 16/35] hugetlbfs: fix deadlock between hole punching and
 memory failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-16-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5106; i=david@kernel.org;
 h=from:subject:message-id; bh=pqt8gklumECIsP3Zwuv/H2jN9lYLa/gUH84NSE2TUws=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6rVbJauFygLd/sevsBx5qK2JUtvN+fO22W8ctqf6
 V2M26ZzdJSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARjjMMf2VOt91LjvL5YbyW
 dauL68Simjr2TT9lUrm2ubkePxnUtYORoZ9H1Khzx5IqufproonzQphvKK85ayXDbqyTm9XW9zO
 JAwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 5994A40004
X-Stat-Signature: wnhyk11i6cursi5di4tk3y73tkwkdfia
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796298109-467141
X-HE-Meta: U2FsdGVkX1+54TUDcNfhB1EisC85TLygLdHJq7WIxdunvbkiFL3pQf++H4MvSmiiPnqzBQm+ppYfJ0JcGMmCciO2QP79GKFqntdZqbNZR2zN+iUCs0W6w2FyHzwz0lFhh8lEcoksRUWCJwaiClXayUCWy232Lc9W20RTXXGbbxaHxRMu6epT8CaACIFWQAgmzmzIzY5TtYbwpVhZtXJjKyvHl8iYYIsxrU+nUsF+MbsT73kkeHCfYEguY6DkVP5RaETiXFlfG8M4+h90uEPn26zsQJRWQrCrYekicdSnhZKu2JJDnurdm3njFps+alDHa/hiTj81UO3huKbs7wWUJjrJrhOsajVxwWHtA1skgwRGd2igc1lIkwOK4X5utOmL7Gnxcok7kRw+e6SsOGgJTWMOxn6JuWqO7EB6bYUwmg6oHyo7vjcJzmwwHp+UukN/RljO58HH6N0YmKOhxyYVKglWoWLeh/EHZNqTbMlCPjg1+byYO1Vhi/cp7bTE6e4RvTukB+3oP37/JujdAI7OoL1RovqPN5ouyPhiQjrtjx/dNxIFPkS5kPWOM8ErsW/cOW8nUu8rUGFmJvbpNjfLyKBYcYZA8JygD4kULjk/iqdZQfA8DJvxuZjg0Nadf/EhEhzDka9OdIQYTpzQtMVVq89HO37SY80F6pA8H+utiVwL6+JHhwkJEl697vo+gITQ8/R8Wk9+/3mGZ2XDZeW1a5T+SJYZc1ScCYhxnbpx+KiLEc29RSEHLFf9wPiUzXSn05ZLOc2Mw8K/1YBzXFOaBZaB64jjAL9QktS/1d11cbsEKh9YXwm89FjyMoL6DK+e0ZFDyb1FZzAy0aaL8xQA8b5zOhOk8UvuWvPuIV/mSWpvpuHt70rwg7VrwKcoFNfURIEV6uqDU7TUugthoHMP0QxvXwywRy4MdwnoUOXG+d5jhWwT/KdhiqZ1ThmhRuSa19yKXzt9EbyhJIccNrQ
 QwLgvJo7
 ftN/krOipBTkl26paS9Mta2bbSOAD3DAy1IZKEtpLZIys0bZLuQijLhuiEVIL3ml9rzTj01a59WWffSm6kt8Lid/42tCsUezRc2KokXhifadnP6rgQAGc8lyWyE5Z7x6s4rlC4W/WTYapOGXmeKVGj/Bb0xzKy9wJZzNk4IPHZgF4/vhdxuzxANDhea/1Iw+wqMufwFan6eh1TUfakD1EOVXnX2FbVEzVBxfOPtTxjh2O9+/fq/TSWPvFFljhN70WFpPfJ9cX9M9kR0E/DU6iVwaRUweLrq9G9TUkuwk/eXGDKz1lG67l1gKBqXbkSUQqXoGrjbxD0YVYBqQhVryX2qulNCKfzi403M4twFjGwhia9o9d61wyu+3H6N97NTpNUOyKQjGDhEKlpy1uVJ5ziM12/p6l1+OkYWBLZ58CIWjIkGfoIPvWo/3Lapua5N6Jj5OeYS9ehfA/pQMGE5GrLcBirXOnnXVTU7CloMDE373RCVdbwgFIZtgMvuhbe3wE1PBJGGdZ80XaAhet0JcpARWNrNTo+5JBEPpZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

Punching a hole that isn't aligned to the huge page size can deadlock
against memory_failure() on a mapped folio at the edge of the hole.

hugetlbfs_punch_hole() locks and zeroes the partial folios with
i_mmap_rwsem held for write, following the hugetlbfs locking order
documented in mm/rmap.c: i_mmap_rwsem before the folio lock.

However, try_memory_failure_hugetlb() locks the folio first, and then
collects the processes to kill under i_mmap_rwsem:

    hugetlbfs_punch_hole()              try_memory_failure_hugetlb()
    ======================              ============================
    i_mmap_lock_write()
                                        folio_lock()
    hugetlbfs_zero_partial_page()       hwpoison_user_mappings()
      filemap_lock_hugetlb_folio()        collect_procs_file()
        waits for the folio lock            i_mmap_lock_read()
                                              waits for the writer

In fact, the documentation is outdated: hugetlbfs_punch_hole() is the
*only* one that still takes i_mmap_rwsem before the folio lock. All
other scenarios always take the folio lock before the i_mmap_rwsem.

Only memory failure can deadlock with the hole punch:

* truncation and hole punching of full folios are serialized against it
  through the inode lock
* unmap_ref_private() holds the lock of an anon folio, not of a page
  cache folio that the hole punch zeroes
* migration only tries to take the i_mmap_rwsem.

There is no need to zero the partial folios under i_mmap_rwsem. The lock
only protects the VMA tree and PMD table sharing, nothing about zeroing;
the inode lock and the folio lock are sufficient.

Let's fix it by only holding i_mmap_rwsem while unmapping the full
folios of the hole.

Update the documented locking order in mm/rmap.c and the function
comment above hugetlb_folio_mapping_lock_write().
hugetlb_folio_mapping_lock_write() could now take the lock
unconditionally, but we leave that for a separate change.

The order of the folio lock and i_mmap_rwsem now matches the one for
other folios, which is nice.

This has low urgency, as the race shouldn't really happen all that often
in practice (never seen).

Fixes: 68d32527d340 ("hugetlbfs: zero partial pages during fallocate hole punch")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comment and description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/hugetlbfs/inode.c | 6 ++----
 mm/hugetlb.c         | 3 +--
 mm/rmap.c            | 4 ++--
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index dd0cc0384a181..4290e88f23c5b 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -689,8 +689,6 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		return -EPERM;
 	}
 
-	i_mmap_lock_write(mapping);
-
 	/* If range starts before first full page, zero partial page. */
 	if (offset < hole_start)
 		hugetlbfs_zero_partial_page(h, mapping,
@@ -698,10 +696,12 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 
 	/* Unmap users of full pages in the hole. */
 	if (hole_end > hole_start) {
+		i_mmap_lock_write(mapping);
 		if (mapping_mapped(mapping))
 			hugetlb_vmdelete_list(mapping,
 					      hole_start >> PAGE_SHIFT,
 					      hole_end >> PAGE_SHIFT, 0);
+		i_mmap_unlock_write(mapping);
 	}
 
 	/* If range extends beyond last full page, zero partial page. */
@@ -709,8 +709,6 @@ static long hugetlbfs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 		hugetlbfs_zero_partial_page(h, mapping,
 				hole_end, offset + len);
 
-	i_mmap_unlock_write(mapping);
-
 	/* Remove full pages from the file. */
 	if (hole_end > hole_start)
 		remove_inode_hugepages(inode, hole_start, hole_end);
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 0d242ebfb07d2..72d912f488fdc 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -1878,8 +1878,7 @@ void init_new_hugetlb_folio(struct folio *folio)
  * Find and lock address space (mapping) in write mode.
  *
  * Upon entry, the folio is locked which means that folio_mapping() is
- * stable.  Due to locking order, we can only trylock_write.  If we can
- * not get the lock, simply return NULL to caller.
+ * stable. If we cannot get the lock immediately, we simply return NULL.
  */
 struct address_space *hugetlb_folio_mapping_lock_write(struct folio *folio)
 {
diff --git a/mm/rmap.c b/mm/rmap.c
index fe354fa6cc43a..f35b671d26514 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -49,8 +49,8 @@
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
  *       mapping->invalidate_lock (when allocating page cache folios)
- *         mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
- *           folio_lock
+ *         folio_lock
+ *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */
 
 #include <linux/mm.h>

-- 
2.56.1


