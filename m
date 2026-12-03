Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0E20606A680
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:39:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZMfw62f
Received: by kanga.kvack.org (Postfix)
	id EA52C6B05BE; Thu,  3 Dec 2026 06:39:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E54936B05BF; Thu,  3 Dec 2026 06:39:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1D246B05C0; Thu,  3 Dec 2026 06:39:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2A9846B05BE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:39:08 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A93024048A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:07 +0000 (UTC)
X-FDA: 85502475534.04.5900386
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id DBA48C0013
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:39:05 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DZMfw62f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796297946;
	b=n3GvA/B87y9mOEm4z7C3jjptAG8oVN+2LZ+889lQcNsRlBcNZC4UTg4L87JnIR1viAKJLP
	IFWjVQ0l97vfQeehQzDU29GMcsqG2iMgY47Bts/P/xduRZuI7NWQxSQkGO7OszRNp2HjPn
	brz1ByYroiqcgTj29tCDlvqvUu0Zl90=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297946;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=akpQwuAlG1rC0IswKUJ903aOYKCkGoeN/9B+v48euOs=;
	b=jPAXjhmmOgMjHqNrTMRGHlrJTA00Lx0fu09kvQGAqM6fy3NKf4R7pd6D0Oib/dBVCEnhFJ
	dYQ8BVXFrefOm/HjZAlNHW7ENXrDszwAUzOo4J/EHfGg/LR4CYXSD3SjTsaxalXMdvyoOQ
	A4gh6cYIfel8upXA6G0WqReAtK2ZAqs=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DZMfw62f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 31E93402E1;
	Thu,  3 Dec 2026 11:39:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE8C1F00893;
	Thu,  3 Dec 2026 11:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297945;
	bh=akpQwuAlG1rC0IswKUJ903aOYKCkGoeN/9B+v48euOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DZMfw62foUdMvq31hoKx8G99oTYPrPcehRgnDlsMVlet1vcNJEWxY0TkIK3Z1wfHx
	 V0DC1ubKbGaiEuKhwmpSe3ffBqqLPPbB9HxfEs/3vSv1TWhu6HYozcjaWUSnd/YBHy
	 aQcsrbtkRCW7OzLeFLVQTMoNpI5lFiCtirlvNax20Je2/qgtB/Y0d67cLVIxbN7ygr
	 F9+2PkCKdNsj9NDTJcRxY1yMUHiNOf//t1L1Uy3krzGL4RJAzbQA3sojrgeyCLjKMP
	 yjtN3Tbd3j1vrQ0Axs86WRgy8DoWxbzg6/UslgV7d2fGaz/EZikYMxwydvPqX6VrM5
	 YoWm4esjRUdCQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:28 +0100
Subject: [PATCH v2 05/35] mm/hugetlb: report reservations that we actually
 added from hugetlb_reserve_pages()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-5-9bbeabb555d2@kernel.org>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3089; i=david@kernel.org;
 h=from:subject:message-id; bh=/1JVq9wtIacWdIHyiF8Bpmv3iPUgfF7BkvF1pdEHJD0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ6piH9vODHfhifoyUejMyxtFxxd+cg5ueud/gOGcm
 4mJXfqXjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACYi+YKRYcs5u2kLe2+YM879
 xh/SeW/NrfqwXZO27K6ffm86/zxx/VuMDBOiE6z2nZJ6P3FB4YlbwjZO3Gv0vayENgauMnrodEu
 DgwcA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DBA48C0013
X-Rspam-User:
X-Stat-Signature: frsifwun5eo5ygeruuhuoqhkx8itk8p3
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796297945-799049
X-HE-Meta: U2FsdGVkX1/5kC2ZSRBuvKn6+/PpDhKwFDz1rEOQjqJuGPbHlJvZyIsAsJCW7iwe4iQfAYUJwCA80QkBscMAmlcFOqJzAIhZuDyHNmlDlZWNfSXyC3yLyGp0hLMThVA/XqP4LhHlN1EvuwMRG9lTUFX9fwpAOwyD0cIk0MQQHaFky36bmGwVoTJ+tdYvI4E/AmYuij4F0dtVg/tc9F7SW9CJ/CXoa+qn03l3DQ98b7ermrY/r4pUNf8aQoXN8lGZmV1kX5uH9IO7WlDQ2AR1pW/8b9uWOEXiIvehZAHKtq+IDGoIA+sUBCQ+QIjIncANHXNj3PRQsxWeZOM80Aj8eDSW7NaUaGEm/5SksC75IMr+ex6zWrbQ5o6vyWxDRcSrzK4TUibEyzLwINDUvgMoXD8sCFIjoe7OkkrFG+TLNra8Y7bNWUFdfufPUEtbvKFOHpSNvhXy4zM8vPazy8SXNPmFcBrveJVf34tht0lsqK3Jg6othU7DA9FsV0SWmVdTzngDWFWbPdm1D3oyHk8H4bgLgMIZxE1oximWaUi12Q5Q95RPe04KsopHM1wAXTbjUg8EE4bRYu0gvfzv2tFy2qbQ9lQAY9shWaMuA4veO9pmzl4q+H8lR7pymXoFWwHa3gAe2NeLVZIXchTsfCZvsB3bRYHIac/EouhcYnVqZA0CiMndiOGHhi9DhZXuX2AJbUmMiwrkxK8kCFUTSr0Wg+la1cDrSdKoBGSCcp5zR1Xpgi7Jx+4VI5PmhJ03+ttSTxuFfX8ASoqv1/DHA7jGqtmt1TskvY3jggI82m0Jl77r0oN6+Exs0akRl+sk7oCraZuY8yQJ6TQIlKDBUl20jpiuTl+O7f+6PU/Qcn4C7t0SX3UqLZi69h+69bpEg+EYyOTuvq0uCBrP6iGV2PIKiQz9CvIfByVzYA0DKdf4ZmmQaMmraPeV1X3cHmOY38j5GNZli1fkztjP1Vtpjr4
 QnMuEVkK
 8fTfSh3KbmqJuKsvfCvRsveRvRTt7r9up5BoUgOoWCXSD9Uhm3OaVuuCYpXDoudQuvDbjFdKWH5ksdDsEH6GWA4vVXAPnoPvPPUY37EPmm9h+8c1IGatrtLo239SXt544BgMkaYYd2n73AQ2e8CApic/ESOqNU/qSzNLWx1i3eIqsOLxSfsIW6aQEpRaPypm+6Z0ELe4jkggVkAp3ZQSVhu9eXNMjIiiKcTJEAHyxeNKOTn0H9KW62yvG9HTYJAo4ObR6NP1xzGeKw4bqB+J3xV8eWQfBBQvdScHUiGlpv/nP+NHECdKALHRM6mvck0gFZSXOpYB0Sq5FPzTZIIgZekxMemWvbJ0XyRiwcxwJSBDux0BA0NEJ1kuQiadQETnJqgtfwnA4hsGlHLaGftPYpA0M5J1ynUinD7kUgotSfXOy0+Iw6bp2uN+q5GrX670HIpdGsePE3DF/EUA2xQedwpvQmeWDfRm/4YsFmPjy3sXybEp8PGj72iyGE32jyaFJqktBl37tmoeNQOc24DkoumBfkui/XBHIevyupnENcWr+qKU46Wwv8s+keKibvxk62RgBJkqSLn7gBS3AtehNtGC0cA==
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


