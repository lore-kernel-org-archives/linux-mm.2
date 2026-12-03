Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFB8E606A333
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPMC/U2m
Received: by kanga.kvack.org (Postfix)
	id 056346B05D7; Thu,  3 Dec 2026 06:43:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02D3A6B05D8; Thu,  3 Dec 2026 06:43:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5EE36B05D9; Thu,  3 Dec 2026 06:43:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B4A7A6B05D7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:43:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 549BE140658
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:21 +0000 (UTC)
X-FDA: 85502486202.12.E5604C1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7B7704000A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UPMC/U2m";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298199;
	b=ZZtKHbuX062jF89asvnYfo97PFp3y2juflhP1yMghtiWDA1nbcF50GyjkDaPqjKUSVMyEg
	7TzyU13DAWO4N7vWDjtEd97GctclVlax0L+vCqqMSer1SDVlKWUcPvIxsCLvn6XASmQZvZ
	8s+eaD/JHDs1tpranp/Pg9+kG5n6SAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298199;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Zpa1XXybLF4DFuVadeV/lBd0Ufvlf7BnR5lR2gRGip0=;
	b=hBKs8+zD2H2nEW0sV3Y5Uek4VWXWCeHlqTMs33zpkgnm5IG3P2wJfh8S2QJ232z95Ej/6Q
	NY2gVAgOfJgWPokFZsWGs3rz+heO+lN3sEh8Vgkhg9ecQV1H06U27I1Jaa5+x7ii5pskJz
	bEpJEPWqS2OKW8iesTedT3nhuqbRF3A=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="UPMC/U2m";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC28343930;
	Thu,  3 Dec 2026 11:43:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1074D1F000C1;
	Thu,  3 Dec 2026 11:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298198;
	bh=Zpa1XXybLF4DFuVadeV/lBd0Ufvlf7BnR5lR2gRGip0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UPMC/U2mFT0QEw1jSnaMvdMT30ql8dXWJVUGSo06pQCQv7GLHAV5kckinOtVm00Ty
	 qT6yfdTV5/sg4i+EhLsZYLx4i0zu3owrbF5tSLGBoTYrlUh8gMB826lBX4Pro2BiPQ
	 MHhvyjDEzSnFBtAu6ydrDXy9Tf/ZTFDVdkXXEtpznG4jMcJmYmeXvLMsXmCJLJaNyx
	 F8Thm2KY/vYpqecpee5JkqiY7zYOngZdcHqizyTWyNF4GZqPkfrmVzIgTXOTJoFhfG
	 xPoMws/ZWBOakS2997285mDXUaehgCBhhs96z9Z5iNzg7WK0mAmpCmn1g5YlWbLNBE
	 yWleUe+iX5QnQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:45 +0100
Subject: [PATCH v2 22/35] mm/hugetlb: serialize private faults with
 truncation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4680; i=david@kernel.org;
 h=from:subject:message-id; bh=+TSH9+OeuCVryc3qC14DJsiEHgRogF0nnN+sFdQjjo4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2oELrjeO6E1g9/tiZcZq87kC6yPLyy6zZsiGt+xm
 efyvJSZHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEyk5BTDX7moXqkiRqMtbod6
 ug46bVTo6tm5Yhu/yaLZ26XX+p5icmRk2JX9U+dx7sO0xEvCmuqXt4hMdJvw6s/9Kg6V/8+iNqS
 p8gMA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 7B7704000A
X-Rspamd-Server: rspam12
X-Stat-Signature: zk5h7gonow58jkp96cm87cm4sorzpe6h
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298199-67282
X-HE-Meta: U2FsdGVkX18S+qUCA0tuW/acKmg20gnCkYdFR77Dmi7zEkIP20GVc+pcML2oRfuX4PKadIH4lC//GSHWk4PpzvnTz31DILbMj+PGLVOIV0IcVtkzsSnWDH4udxgA0oufJTli2IKM4PHEMDV85g2iBbLAYnFvy1XtJ2uaP1vKDcme3zI2VhqNv5d7wmxTTq43AOKyySE7qDewx6bpuQgPZpINn1BTBTBbvGzfNElFcs/YuvTmh43ah5qVzWVlqQTAKdmVjQ5Fmw9D50Cbo1eYZL7gydlxjU95Zg7TowIHQep0duKCPT/oRlB4ZtTCLEzH6nn5wnegOWLJlXyB9mGj4PQBGT6c4pCpkF2xkw6wUyj9MwgRW2GQAuNF6Le5oRIhEw4xWsuucHYBmkUKNWYhACWyv2tbVSxlmqTpnFmSs7DFA++lCR+71hcF3nY8C/zdvbbq791u+z1XlqHNXbt5Ypi+AgJvvWxHXS0UBEVjA8MJyJJ5NnuNRMTbEGLeucyzD7Oo4Cc2X2ChI8FWEQS0WU2HsyXCVe2nag0bH4KI4ZlfSMkgErMPC+dAvP7fTkE8jdFCrqYX5iULGICyU1oVBxDum8yYEIxEP5bFSpKS3EXQFDrpfp9jbBf8cn1A3FnyACMLdmA4jdzLlzES0jCycJvNPuDjGLLkDP+1j1VkYwOyemumdOD2Te5GwCasqK1uNdFJy9RGdrXlV0HXlfYfkyZPsEDyNbUPxmGL8U2N+IlWA7nbj9UDnkN8loyOWtXeB1lp0eIPwRMnrU2HE6tTEs3x+w6TNy+odFTz1GM8QMGCqwPj7N7kCQARFlsyNPM1+7jfqm0iA0gxOrhAU19bNZL32tAv6oQbdH3+SVLDUBTjyjWxD8I4al9X8F83edB0o+V0OBTIWqYXjWTS47UNz4A+Ta36tRO3W69lCbw6U/Mp5xW7unXtUCOF+I/5tOLLMnHCC38kd6HAjslzdK+
 T4DwDwsi
 IZC85UIkt9ZYAqhbG6dWOlaG6Q/INGJP60Bbp/U/qyxDTsTLSgYvAvQiG8CcJrCS86M4Lue28eaX5TFODh/EGsnPp7dczwcWMhEbgTzo574k52XfSorCUVLTHHd1YVgCbl87n6k/h7TuZwF7Bkls3N0zV4Iionz4swPWt1AHrPmvK1Z+5Ncy/tZ5x2rFYtPMfkU4WH7Kudm2fr+MYj9z4iO3EZjW3+NiybcdZ7VhyBX5v4HZme3v9PVh7KlzC+rioz/0bTYAerux81r9LkVilDSHr/b8YnoFlDIC31jcp2IQnhWeh88VvfQw9e8p7TJ8tpbpqEFNfMZWN2qy90FEeWMYxamWp4K36cxnkoZ02cmgc+rj4DPp6kCCrLo/QjoS+x3p5SF+yhO6s73B8vooiEZJ+VSzup3knwFbUEdURYT0e5RsNJkfor87ux8+3InOx9DC6p1v0eIyr4yT8JHGCKrEzwaffmbzDVSgW/dROpufaKv9D4UmWZW0cnM/QtIq5ZB/jT9nhnC85oaw2a2BQ6lj9gcgvQH5g/Pt1lBEbxsUbF2c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When we fault in a folio in a MAP_PRIVATE hugetlb mapping at an index
without a page cache folio, hugetlb_no_page() checks that the index is
not beyond EOF, allocates a new anonymous folio and maps it. Truncation
first updates i_size under the invalidate lock, and then unmaps the
truncated range from all VMAs.

For page cache folios, we recently started rechecking EOF under
filemap_invalidate_lock_shared() to handle exactly that.

However, nothing serializes the allocation of anonymous folios with
truncation: if truncation unmaps the range after we checked EOF, but
before we mapped the new folio, the folio stays mapped beyond EOF.

Consequently, accessing the truncated range does not raise SIGBUS, and
the process keeps the folio mapped until it unmaps it.

Reproduced by artificially delaying hugetlb_no_page() before allocating
the folio, while another thread truncates the file: the page beyond EOF
stays mapped.

Let's fix it by also rechecking EOF under the invalidate lock for
anonymous folios, and holding it until we mapped the folio, such that
truncation will unmap it.

Like faults in shared mappings, faults in private mappings now briefly take
the invalidate lock in read mode, and might have to wait for a concurrent
truncation. Which seems to be the right thing to do.

This has low urgency, as it requires racing a page fault in a private
mapping with truncation. No need to CC stable.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 25 +++++++++++++++----------
 mm/rmap.c    |  2 +-
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 1555a326efe4c..105cc2840f988 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6002,6 +6002,7 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	const bool pagecache_folio = vmf->vma->vm_flags & VM_MAYSHARE;
 	u32 hash = hugetlb_fault_mutex_hash(mapping, vmf->pgoff);
 	bool folio_locked = true, new_anon_folio = false;
+	bool invalidate_locked = false;
 	struct vm_area_struct *vma = vmf->vma;
 	struct mm_struct *mm = vma->vm_mm;
 	struct hstate *h = hstate_vma(vma);
@@ -6061,15 +6062,19 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 			ret = __vmf_anon_prepare(vmf);
 			if (unlikely(ret))
 				goto out;
-		} else {
-			/* Recheck EOF before consuming an inode reservation. */
-			filemap_invalidate_lock_shared(mapping);
-			if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ false)) {
-				filemap_invalidate_unlock_shared(mapping);
-				goto out;
-			}
+			ret = VM_FAULT_SIGBUS;
 		}
 
+		/*
+		 * Recheck EOF and keep truncation out until the folio is in the
+		 * page cache, or until we mapped the new anonymous folio:
+		 * truncation unmaps or removes it afterwards.
+		 */
+		filemap_invalidate_lock_shared(mapping);
+		invalidate_locked = true;
+		if (!hugetlb_pgoff_valid(mapping, vmf->pgoff, /* partial= */ false))
+			goto out;
+
 		folio = alloc_hugetlb_folio(vma, vmf->address, false);
 		if (IS_ERR(folio)) {
 			/*
@@ -6088,8 +6093,6 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 				ret = vmf_error(PTR_ERR(folio));
 			else
 				ret = 0;
-			if (pagecache_folio)
-				filemap_invalidate_unlock_shared(mapping);
 			goto out;
 		}
 		folio_zero_user(folio, vmf->real_address);
@@ -6110,10 +6113,10 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 							folio);
 				folio_put(folio);
 				ret = VM_FAULT_SIGBUS;
-				filemap_invalidate_unlock_shared(mapping);
 				goto out;
 			}
 			filemap_invalidate_unlock_shared(mapping);
+			invalidate_locked = false;
 			folio_set_hugetlb_migratable(folio);
 		} else {
 			new_anon_folio = true;
@@ -6212,6 +6215,8 @@ static vm_fault_t hugetlb_no_page(struct address_space *mapping,
 	 */
 	spin_unlock(vmf->ptl);
 out:
+	if (invalidate_locked)
+		filemap_invalidate_unlock_shared(mapping);
 	hugetlb_vma_unlock_read(vma);
 
 	/*
diff --git a/mm/rmap.c b/mm/rmap.c
index f35b671d26514..4193793158bc1 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -48,7 +48,7 @@
  * hugetlbfs PageHuge() take locks in this order:
  *   hugetlb_fault_mutex (hugetlbfs specific page fault mutex)
  *     vma_lock (hugetlb specific lock for pmd_sharing)
- *       mapping->invalidate_lock (when allocating page cache folios)
+ *       mapping->invalidate_lock (when allocating folios)
  *         folio_lock
  *           mapping->i_mmap_rwsem (also used for hugetlb pmd sharing)
  */

-- 
2.56.1


