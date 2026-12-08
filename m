Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8653606A333
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GU5o1Xuc
Received: by kanga.kvack.org (Postfix)
	id 026C36B05B2; Tue,  8 Dec 2026 09:55:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F39AC6B0600; Tue,  8 Dec 2026 09:55:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E501D6B0618; Tue,  8 Dec 2026 09:55:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B5D946B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:55:23 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5A88B1C4783
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:23 +0000 (UTC)
X-FDA: 85521114126.14.53C279F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8EF64100007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:55:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GU5o1Xuc;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741721;
	b=eCuOKxgHQAAG4CLVv1dReBojuq4RyffIJpP/ysxwdeqAHIGqMeSCl0kC4IqFE3bTJIeEU5
	GaYco5OajdZXps6fY4C5g4SuNfPULPvbcMs2mCmRHXEtvrZpCWESm9zI2AjAMhyiitaT8u
	gQYif4JlFAGIfhLh8szrUUL7k+gexII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741721;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6Ya6QlsleQj6aBnbFlbi4OA8DUaxMxJ1aPexpnWp22Y=;
	b=f6/WOxZuana3gvVgKEXmA+NY1Kp3/S2TyhLY1cajTXXslYITAQ8Ct6YNZ/7g87dqq+Zo4D
	Gu6u/WiNlkcFaVct/Q/r5bdhVWDD2wzuWFSC8J6njLGgT2yVySK826oySQOILfQ7IfFC6U
	MPfUUBSCFiPX1EYNb77nciQkDYI4doM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GU5o1Xuc;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F30562636;
	Tue,  8 Dec 2026 14:55:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271301F0092B;
	Tue,  8 Dec 2026 14:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741720;
	bh=6Ya6QlsleQj6aBnbFlbi4OA8DUaxMxJ1aPexpnWp22Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GU5o1XucwX0TvO4CyPP6TgWMxRlQljR3HkpbP/RJONPdVOsZ1eqEKvZkZSDJ3BTdp
	 8zRsGwyp4eOfFfohgnR7NQPFeBT70WA/5Gp05ixXCLkck7YObqF6msWVNJwPlpfkdc
	 10YY6ijSWqazcn443KZcsis72DguSWH5ccIyui6nfLhpm+BGWUfAv6Bek6cmtayFGE
	 aIs4lbDWMC2oe+rUFDEvjpWKAnny9pGZujA53Bz2uAmP6OA8CguDfsyOmsJMtzaQxr
	 zTdqPcXKNMAPAAwsa6IHj9aRP1c9vtXEb2M9Nv3N3FZA/i1pEyeoG1R9PsdaBHpema
	 biWA7LJVRtjuw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:12 +0100
Subject: [PATCH v3 20/33] mm/hugetlb: check EOF for UFFDIO_COPY and
 UFFDIO_POISON
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-20-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3914; i=david@kernel.org;
 h=from:subject:message-id; bh=xRoh69+LzI7m+DoSGeSlfBdregfA05VzV56tiakAn5s=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCWD9qwyqMy9EX7WhEkmRfFNxvaP915siSjdxXqf/
 0DWNmv3jlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACaiMJ3hr1ii6v7vh/b+eui4
 z8dBu0Pt79qXlgzLNz5MkL6sft9mbz3DP111kVqhzSeazdPVP95JP7Pommmt93+bjL/ORqdSlup
 NZAQA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8EF64100007
X-Rspam-User:
X-Stat-Signature: n9457bjnin9jro9iz9q93cuhg4cbg9n3
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741721-58481
X-HE-Meta: U2FsdGVkX19vfkA5M6KAhk/OWbrS56s9yr6BqXidrPoSLlmEBGWkawtnfyvQbfdjaemHqPsejLccV4L1QOFD6+/jakRQRRsZgiBuW9GYK5fqlQVfMvyRnz4rwvwyRCBiM+qdan13krXrM47Jm/+U9izNJxSKm42z7wZyAdqkW/IdAyZf0imE9WCbrPfwufqEyenza0HJ4zEAAABiac2B+4HbuxxVg/A19lAzOZnWdzvD0X9qn+0TjjP6xsX76lzyxB5uRF36Na3o0wlXWpayt6XtXDS2Rd+cMyQJblzpH7aaWPtsCiMmdzbAGpi+hd0wytC55b1oyvB9rAQdsRNHTZAFinD2kdznTC49h45ztUzbNefWmLHUkGpYuQ42+caKHStvEpyTiZiW2jXs5yyl0Rjv2AEDs0X8Brh+rEVs9va79HDk+LdYgPZ6q6SwBtxTgsGNO6yCd4KgkRxt4DYVXgJ3iiEjuJ/weyJ4XK6VcyF6KxL1x1jS/v8LhYj0++8E9JlR1pZ0X3rm19GK4kKxFC//LKDPQM4p2U9CNVS9+ap8W5KFmdsJ7yhN4jU8vul3xJCbEDh2sGdjJC6b5I5kTkkBQVPWK2dqjeUr5QaWRz2jMmfRGLBECPKYogWJO+94MP6COE/SaYMzYlOq/+sRFaoEpA6Kv9zPkbPDrP6EubPWTNoeXk9XLjBXHI+/oDlCzVwYBP011bhsTXn5J/gOrGxjQi2xlhtxEfb2B7K/4/w1U6VwZtjys5iXBSEX9ZAqexIALkJ5e/g6txX32ofo8IMF33YFNWl8JWF1hXwm77gYWo+LI3iw41Tx+X6R5Sq/evoFTeaoLH0YiRz8r4gQ2He9mscgtxo6eVggHGxmskxqm3scbFpS2/01LlMLnTCaZwT63qOcPDHtENI3V4Em7MMZOg5hoaYOCblwTs+XpYWryK37MGtcZP42n8zCrEoc2nUOrTtz1ls0VEzA4u6
 bRC9lGAT
 RfVzV0m4fyedyyb8TSj+yLwxceuEoHZvHW2/bk2D7WXQFzBX8FRD82kEMC81TgOEWzZb9MIgn2FfZWM4GQJaRnfpiExIOctYbdnbKirPFmlGlKsY7M1T0alCxVKWV5YKTTezWPQEjlEcQzyG0uXCXvvMwCHljKKKXknJfffcu63ysOlGOYtGVvYt9rFfHpo8HnjoF9nBzeU4nX54mXMJN1dF/zqlj//58l66Z8DgZoDF233XRAWdKqqygkgFRFp+kWvrNDmty7IP8YtZk5DOk437nnIyjZR2YZ7SyTbkvY0L9CXAAzWXh5dzJlHeA3QLWoRnvcBlZRh9f/eP10Wq/wqQtoMq+wQHNhi7fJz65Pbek5VmcB9QPB8wyrAW69U2gPDishysKXS2u5hw3Qhbvtcu+DNalXJ4YLdhuV7KPHFQpJlY8DI5jLLlUAXx/eIEguYQDAOR0X8O0KvCWRyGaDCLb7bvCiHC2aZLwufZsmeA2IHaobKEruQDtyMFlUzHu3N4lV3phZlEYhxlFfKvm6iY/dwT5bUZN11fNKpQ+a08iry41Q3uoZYg/1LqQ0LYBCeDBacIqg8lNCJN+D+u/Q097Tm9ZQJZXcz89Ausofco2IDw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When UFFDIO_COPY places a new folio into a MAP_SHARED hugetlb mapping,
hugetlb_mfill_atomic_pte() checks EOF under
filemap_invalidate_lock_shared() and holds it until the folio is mapped,
such that a concurrent truncation either unmaps the new folio, or we see
the new i_size. For other file-backed mappings, mfill_file_over_size()
checks EOF for all userfaultfd operations.

However, we don't check EOF for UFFDIO_COPY into MAP_PRIVATE mappings,
where the new folio does not go into the page cache, and we don't check
it for UFFDIO_POISON at all.

Consequently, both can install an anonymous folio or a poison marker
beyond EOF, even without racing with truncation. Accessing that range
then maps the stale folio or reports memory poison instead of raising
SIGBUS, and once the file is extended again, the stale folio or poison
marker remains instead of a fresh folio getting faulted in.

Reproduced by truncating a file and using UFFDIO_COPY in a private
mapping or UFFDIO_POISON on the truncated range: both succeed, and after
extending the file again, accessing the page returns the copied data or
raises SIGBUS. Further, artificially delaying hugetlb_mfill_atomic_pte()
before allocating the folio, while another thread truncates the file,
leaves the page beyond EOF mapped.

Let's fix it by checking EOF under the invalidate lock for all
UFFDIO_COPY and UFFDIO_POISON, and holding it until we installed the PTE.
UFFDIO_CONTINUE maps an existing page cache folio under the fault
mutex, which serializes against its removal on truncation.

This has low urgency, as it requires UFFDIO_COPY into a private mapping
or UFFDIO_POISON beyond EOF. No need to CC stable.

Fixes: fa27759af4a6 ("hugetlb: clean up code checking for fault/truncation races")
Fixes: 8a13897fb0da ("mm: userfaultfd: support UFFDIO_POISON for hugetlbfs")
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index a0fc9e82dcb51..827b480894ee3 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6556,13 +6556,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	bool folio_in_pagecache = false;
 	pte_t dst_ptep;
 
+	/*
+	 * Check EOF and keep truncation out until we mapped the new folio or
+	 * installed the poison marker: truncation unmaps or removes it
+	 * afterwards.
+	 */
+	if (!is_continue) {
+		filemap_invalidate_lock_shared(mapping);
+		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
+			if (*foliop) {
+				folio_put(*foliop);
+				*foliop = NULL;
+			}
+			ret = -EFAULT;
+			goto out;
+		}
+	}
+
 	if (uffd_flags_mode_is(flags, MFILL_ATOMIC_POISON)) {
 		ptl = huge_pte_lock(h, dst_mm, dst_pte);
 
 		/* Don't overwrite any existing PTEs (even markers) */
 		if (!huge_pte_none(huge_ptep_get(dst_mm, dst_addr, dst_pte))) {
 			spin_unlock(ptl);
-			return -EEXIST;
+			ret = -EEXIST;
+			goto out;
 		}
 
 		VM_WARN_ON_ONCE(size == PMD_SIZE && hugetlb_pmd_shared(dst_pte));
@@ -6573,19 +6591,8 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 		update_mmu_cache(dst_vma, dst_addr, dst_pte);
 
 		spin_unlock(ptl);
-		return 0;
-	}
-
-	if (alloc_pagecache_folio) {
-		filemap_invalidate_lock_shared(mapping);
-		if (!hugetlb_pgoff_valid(mapping, idx, /* partial= */ false)) {
-			if (*foliop) {
-				folio_put(*foliop);
-				*foliop = NULL;
-			}
-			ret = -EFAULT;
-			goto out;
-		}
+		ret = 0;
+		goto out;
 	}
 
 	if (is_continue) {
@@ -6754,7 +6761,7 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
 	spin_unlock(ptl);
 	ret = 0;
 out:
-	if (alloc_pagecache_folio)
+	if (!is_continue)
 		filemap_invalidate_unlock_shared(mapping);
 	return ret;
 out_release_unlock:

-- 
2.56.1


