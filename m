Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA0A1606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U44XrdFU
Received: by kanga.kvack.org (Postfix)
	id 153036B0602; Tue,  8 Dec 2026 09:52:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 129846B0603; Tue,  8 Dec 2026 09:52:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 017F96B0604; Tue,  8 Dec 2026 09:52:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D67CF6B0602
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:52:25 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 660C4120C55
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:52:25 +0000 (UTC)
X-FDA: 85521106650.27.1588ED1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8A399100005
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:52:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U44XrdFU;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741543;
	b=5sAezwCkbE+2jRZv3Z6Hq4cWG2nVYNzvTQoy9YE0bNM+mG/w6wmeZT1bXbZs889RV42XGa
	tEwkj3bhIcgNi6QNKQ1jsq/Hg9LwZr9/lkxH8GRKJAtyzuHWRfDRP85vDRY7CmABMGIOmo
	Ho4ChHWWakzE+zb57thYv2pM/ib1lCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F+0Uol4g82xaOmmBeQN1fNLIXZmY8UJrDszrQyR2tGk=;
	b=Tswa+F914jpGyVa1pyXtfWmHFROpQsgb1cKyZERuoAPgX6CsMvjDKMy8glxdlOMfNRjC0Y
	dQXTivAI0ISJ6c8r045e/5MAEXwnmxPq6HMrpBbabriQDH86VbqP7PNdeb6z0PN1YX70ko
	y0JEKNCBtoIg9Kdshk7dlhsOL0QkTjs=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U44XrdFU;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D69C140A01;
	Tue,  8 Dec 2026 14:52:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7F31F00936;
	Tue,  8 Dec 2026 14:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741542;
	bh=F+0Uol4g82xaOmmBeQN1fNLIXZmY8UJrDszrQyR2tGk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=U44XrdFUCsgFVUh3mph9n0e9/WHvuWMKd6kywK2+TQVZVo/6jKsqpIOXlriStkwcG
	 elEy2y+cFwDpjzw97rqIEngOq2MM7EeKCRU3eO3/2IUXIjuva6ka34TzEv/HsXINcS
	 xTUl0Q8eZ1zvCEBPmlNg5ahgBqeIsBNQ7FE7E2oHVdZBbq8Yeap0uYHpjgmOPxz0WD
	 +Cn8GuX7abUsorQATmzb/YmohixZFVEh8gGLBEjH8W1RRHVGcpv7uENiJ/87aKCejp
	 f2KSKfJfwdU+SXZiN4NHrjFF/G4pRKLHf+fdqj8B74pMuraxpbHxQn6uwPzEtNHiWP
	 FioftuXwE1o1Q==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:00 +0100
Subject: [PATCH v3 08/33] mm/memfd: mark new hugetlb folios migratable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-8-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1442; i=david@kernel.org;
 h=from:subject:message-id; bh=jqIhvuO388yrXOBvLdjt5GujOV40IsRINtBqMeIHvmE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJMVfLL0uxH4nxzSiNmDT8gi/GsZNylXeHIV/ppnvC
 Lge+3R3RykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABNxTWT4Z79obcLtD47qyzkP
 LkkzPmtl+V4gpNj8IntaemyZV9/hWEaGxSpaZ7N+LiiYWvjjrPAmGUnxN6+Tb9eIxLNl/Xk29bs
 hEwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8A399100005
X-Rspam-User:
X-Stat-Signature: szx6qu3u1k1cbspdjf37caxsd3w9f8gz
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741543-632346
X-HE-Meta: U2FsdGVkX1/eMwxCxlVzkdb35bCjw/1FnoaRDaD200Cjhoav5CpxmmLESOLuB7zrRjQgycYU1fhyM5W1R3I+v77zO4KnaVisFx8K8oEbsHVaHriTfVLVeXsMNTUES1zncAh+IfAC9Ovm3Iyv6apUqvmoOIa1I9kLjwkO+uhawyS8Sa71tl78Pj3n+2BiZp43ixHcaAIQVo3erlvzWlF+Q+Z8g+RWTL0xW34lqebzx101r0mD8dib1s370dayva4/jqlIk0OxO3kOWLbbrFYTE5VQ1I87ptV2Jec1aJtPn62SOOc/G2Pqiuu4vTtdSlZlya51RNjy905PNxzeYOfimkYHTQGC08lWxCSmFT4kiO3SB0uHIiIL4F8fgjJrhq97C68TiHTaLG1+LX9XXyorTR7+G0eR6dq8cjSB6SjyrZSAwInNHRrPvjWuuCGd9z8kvXZSr3A9/Uvib97DDcCGIODWkLc+IqshAgkPDlt3LZlhV1s4iACvm4IF/Wy5QqeLdwPnH9mihKZQeb1WK1g4dno9X3pq7uE3ASBBb/RxtWgixgz8eXbxl6nZsf+8/XtsvybOmbcsGn8f4xnbz15o8qznmuPh4iKE+mFmbZar1UW3ZTO/4QA5NwsfcqYAdJheHxa1VgGKunk3vNXAEOOfHc4v2QHIl9wOd6FvdOk7H4jL78pXTiT9a+XFUTcPPBRrl/Uig5swMAXqkEeEuKQrxYbiG7fb8DOu0NQzNdIyi5mIYRQgUeYIu+IhIF1a62EBpQhPRmLLiinqCBC/UjWf2XH839dgEnSmnD8R3T+1fmRPyOiqMvUTbEnJC24qndSdiy1eWqHesg9xcNmZEmpAgDeVpJp8QN/axVpfhlx2HkESLPN3xEJxY+rY0lm+rcPLZUm7smu5jvetJCIRiTXhltaXmmRxD/rufIQMZXt3WuR3QlxYzRZgJUTz4fjJBLdI7TnyJDehgy2JbSqcABx
 LJ9ZSzP+
 T23NKbWff2MohuoXwmsuLXpTXY2ZLRWJPYvRgvSMTcwHythqVCPE9lH99ej2bcSAliDRVrkxCOFYDbsvx6vb5yl2FdJfRRAxhagFyU2r2r3ohtnFtruNl1+TmRZNIyScHWLKIgZTjQp7Ng8+ESyUVRXDBZZaCQspiqhJ0SbOu+hPgy3SmRZQ93Q3ugxBtlvK2Uj8Om0zeC/zB6QHoLHS8Qv9MsySaOu+eQG22yp0L4MbMN0hrAJVMV5+N1bbnwfo3vGP5jBR878RGHkznCStSE+BNnL97INKbPCQYv89Cn97d54rP1g8UzBOYiIMEU0BVS0C7+RSc2468x0rIwiRTGMHrhdtLMot1wxZcLYTGsX+WO5IqIAk9Qz17AeI8ili9AbzqVp+UgUU74Uqhqguj9nrkSeI5Rd0kGgyeDt6GW+2zn0Q8+DhPnXbiZdAQx392k6KkIdfjTFkEPJIGHr4+VDvwCdqQ56VCi/zYSikrxurQCGGW6MkxmQw8mJbMmiLjvvD2SrGfza7CrEFjEwvuKMpEmUOlvLDj1hzG/nQvICs+TMAKztxiAWnpy+CNfrldAvOx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
never sets it migratable, unlike hugetlb_no_page() and
hugetlbfs_fallocate().

Later faults will find it as an existing folio and never set the
migratable flag.

Such a folio can never be isolated for migration, even once it is no
longer pinned, which breaks memory offlining, alloc_contig_range() and
memory failure handling.

Let's fix it by setting the new folio migratable after adding it to the
page cache, like hugetlbfs_fallocate() already does.

This has low urgency.

Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
Cc: stable@vger.kernel.org
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/memfd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/memfd.c b/mm/memfd.c
index 0e02ca69d27cb..6340e8a7c4355 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -152,6 +152,7 @@ struct folio *memfd_alloc_folio(struct file *memfd, pgoff_t idx)
 			}
 
 			hugetlb_set_folio_subpool(folio, subpool_inode(inode));
+			folio_set_hugetlb_migratable(folio);
 			folio_unlock(folio);
 			filemap_invalidate_unlock_shared(memfd->f_mapping);
 			mutex_unlock(&hugetlb_fault_mutex_table[hash]);

-- 
2.56.1


