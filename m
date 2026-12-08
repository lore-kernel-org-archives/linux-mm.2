Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1606606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NeG5HU5G
Received: by kanga.kvack.org (Postfix)
	id DACDD6B05FD; Tue,  8 Dec 2026 09:51:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D83F06B05FE; Tue,  8 Dec 2026 09:51:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C71C16B05FF; Tue,  8 Dec 2026 09:51:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9D9726B05FD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:51:39 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F218640CCF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:38 +0000 (UTC)
X-FDA: 85521104676.21.5680FFB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 263D6100008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:51:37 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NeG5HU5G;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741497;
	b=nY5Sh0vTJG24/kZs805dzY7LPiUwtuej+FUdkkFKicECel7/7DJBVqqGGiSBU3JRWjIX+s
	wRxKCV7sOfvoV7ERMg+2slvdDVXYQjplQaV+HsYJqDMpbHtKDjZpRK4yIhIDDMIPMUFyUi
	gL3SZ73dxA0gcNmX5eo07ROgC4IcSgo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WdgK3FCyRKQV74OtE/dmFDz+WSE0eHQRN1dEKGcvTuU=;
	b=uHd4DhxOcQF5vEukzcKVgZA1g5HpNwMKdcwEGXZw4xx+WqhFB5Lub5H1J1KZ8rB5xfeTQt
	jrmrQQ45dwNmWx5argsRbKWGS7JPvq4JwRe/2W17hqE395nELhCKvqmwN4CFLWNiKwJPHv
	rgp6RUHGaDWXE3w4VyDGavJcmG85gM4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NeG5HU5G;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5E83F4482D;
	Tue,  8 Dec 2026 14:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168901F0092B;
	Tue,  8 Dec 2026 14:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741496;
	bh=WdgK3FCyRKQV74OtE/dmFDz+WSE0eHQRN1dEKGcvTuU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NeG5HU5GW24dLMHbH3Vkhuj8EyxlbYZF3GWNT4gXtBqCLm5g/AuxHnSLRgwXOb/f7
	 G96fVXLc0i+EaTlmILPHL08gPu5wUyblgEpWUwDZY7P3/t/MuIoS8rI8kRZiUfKQg+
	 g4j4zza4Yje18V1LwCHPCBHHNOnvwHO2hg6Fj6LKmZNxVSOyYuNmUt5E7NP5mYEiIJ
	 t+B5/r7TFMTDFC1713lNVotH1YweCGPDdXnVUkfeDB80a7hCywD3jJc1CEX7sjV2mj
	 ZRBDdIjMNF/7ClygLqPooWpz2Nws3yzhqcLYJYm7OaJut8IvqpacvetKNfRiTkq/jT
	 BhMYS+MJ6INIg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:49:57 +0100
Subject: [PATCH v3 05/33] mm/hugetlb: report reservations that we actually
 added from hugetlb_reserve_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-5-c58829b0625c@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3208; i=david@kernel.org;
 h=from:subject:message-id; bh=ssH1Na1cmGIN63/S1uoHQxOb8F4qKF8C7xLTvlXdNfc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMU72ffoPtsjZzVZR/7dioO6m4of5tYec1z1+VTpq
 /Xnj1RadpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjCRzGeMDFPqJzLYu3AcVM2a
 Jb+7YfvWpcue7HwqFHH2mcizKEeR4r8M/9Qzw+Nrj725qR61SnbWu4IbH+oK3t7aYOPcs7V08tN
 3PdwA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 263D6100008
X-Stat-Signature: fy9uzjfgxxmsknrrhusttgirwjkeboiu
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741497-709029
X-HE-Meta: U2FsdGVkX18KnikP5eJ6BhwbCG1KeIbJ4GB7cEBGn2OiM4sinl8SS4/VVqcfNKBBZentrYGvYp0otIkr3Bof4kvauPaaj1hK8mW5k2BLYRh7EurROjwluq4k+0erNtDMRSE9L4DjHqNSVmG6yMCGzaFqAeWeUruhRIkcrEr5xpIwRsH8UfekGM+YEhhcIF47Qxo/mMjLFAJeC96DZs4Y4iwI0s7rR6VBJk2QlhU6LOZmKaLNAF9px+3JYp4QSM9sgI9mrvVI3yLhtaum94wjJ8ZervYjIpofK0s1ecu6YI3N/RT79jnJvKwgk2Atnp0FJ+V2nwlEGHS3ue3B0zQRKjJWy3HowBKICP0wr1h20iyXFK9fzKrztZyckqaVog4mYqmcsDv0bPFu+5mLI54cg3D617l+Y0wUv7aM6d2461b6kb1xTlud6xrB1GmCeBwX8RWZdeH/42WShFr0X+22FqmX+1OmNYzTbLHkE2JBCpaKIZPmaCX1xqed65wkILp3CwL5las8vQxwlf5fH6hm3kk0+nykI87/rzKwINGIlUS8DnKh1i7NDQl4Pu53ZpMUesurVIvreT1ZKMEsnde3NADBRx7TERZ9A1NuqD1btBovHx3n+IorpZonOeq5NO/qT5xQylnljOS82zhtPPsjZGe8zcTbEPJlasUJeaxA3lvtmZuykxCpC3G6qNww0VIJ+Noq+mzCZ3RuFVG7HON9NCtVTK8C9XMsXM5EU6Kveu0uDrMB4nahfLW9puymm0o5lpBahXK8nR9odGX/7xutWFWXe0Vl0BRSVCQkmzwFKYTdNZTjP03muq/g4jzWWyJhGmPCFPFmNjbg3MtNeZJSZ3lDYWRpHAvbtw3v/KwvM2n0esL+gMfkpKWbjawF9Oakzfto620+k1HR2ukUf6XYqmAwQXP3NHGojhtddDvP26ol+ZjP4+QlZhiDtZo0XPT2NpiopvUCRD8K6UOXtlQ
 7duRFJt7
 vj7h5/VGnkMuAMo4qNY7eOJbtHW6GX59gq1lipPY24IOJMPPzavx50F1HElWRpKEJCNw0kYur98/hEESJH/Lz48pJJ0s0OV+E6nmLK1VUNr1x5Yf7C7msbikWcDCNnwk+ohNRVOe/NT9pBNr3P6QxFdcaQ3LqliIcY65SCAyqvEVZGBMOagjShikeCbM0azpQW8GFa7I6sHbw2wDH3m/Snu7URvzjQsWmN+gblcFaifIoFJ3CiwIxRUXf8SYX1VCLi+7KSloiD6MGRQqDr26LOkodhJpTiSx0ABTETQ9BjS3Rumham4X80/6O3x1wrzgB4/0XIut2GlkYe9T7BEs0EZOtzdu/mB1XoAr7cIoOfbYweexByfADwYzQk9pT/1iZX6JSUcZmVxUlMMd3xc6QwZ+r9WsNlic0k9UrrTzIiENH0ijMV9AEnj7tF9T0Fx8/a0/tj33MCGAXeRTR5rQvtFt+max83LUSXwNAvMmXZRDh13qCPP6y3FGUahZyAUzPuHKstScpH1D4g5pPulAI9MHR3YAXfwYFUXmc+srj61qYKE/Mni9O4JgzE42AZL9zLZBHutAFWPW/t1NguUSSeCQ96aJXuQ/ffyoU/rljVwd7NEo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_alloc_folio() uses hugetlb_reserve_pages() to reserve the index
of the folio it is about to allocate. If allocating the folio or adding
it to the page cache fails, it undoes that reservation, but only if
hugetlb_reserve_pages() reported that it actually performed the
reservation.

If the index was already reserved, for example through an mmap() of the
same file, memfd_alloc_folio() must not undo that reservation.

However, if hugetlb_reserve_pages() races with another reservation for
the same index, region_add_limited() can reserve fewer pages than
region_chg() counted. hugetlb_reserve_pages() will then hand back the
surplus charges, but still report the number of pages that region_chg()
counted.

Consequently, after racing with hugetlbfs_file_mmap() reserving the same
index, memfd_alloc_folio() will undo the reservation of the mmap() caller
on error, and a later fault at that index can fail with SIGBUS.

Reproduced by artificially delaying hugetlb_reserve_pages() after
region_chg() during IOMMU_IOAS_MAP_FILE of a hugetlb memfd, while another
process mmap()s the memfd, and failing the page cache insertion with
fault injection. Once all unreserved huge pages are in use, the mmap()
caller gets SIGBUS on fault.

Let's fix it by only reporting the reservations that we actually added.
Other callers are not affected, as they only care about error vs.
success, not the actual number of reserved pages.

This has low urgency, as it requires an allocation failure after racing
with an mmap() of the same file.

Fixes: 717cf9357325 ("mm/memfd: reserve hugetlb folios before allocation")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: stable@vger.kernel.org
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 025aae6d0b72e..68d90c7297921 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6907,9 +6907,9 @@ long hugetlb_change_protection(struct vm_area_struct *vma,
 /*
  * Update the reservation map for the range [from, to].
  *
- * Returns the number of entries that would be added to the reservation map
- * associated with the range [from, to].  This number is greater or equal to
- * zero. -EINVAL or -ENOMEM is returned in case of any errors.
+ * Returns the number of huge pages that we reserved in the range [from, to],
+ * or a negative error code.  On a later error, callers must only undo
+ * these reservations, not reservations that already existed in the range.
  */
 
 long hugetlb_reserve_pages(struct inode *inode,
@@ -7052,6 +7052,11 @@ long hugetlb_reserve_pages(struct inode *inode,
 			rsv_adjust = hugepage_subpool_put_pages(spool,
 								chg - add);
 			hugetlb_acct_memory(h, -rsv_adjust);
+			/*
+			 * Only report the reservations that we added, such that
+			 * callers will not undo the racing reservations.
+			 */
+			chg = add;
 		} else if (h_cg) {
 			/*
 			 * The file_regions will hold their own reference to

-- 
2.56.1


