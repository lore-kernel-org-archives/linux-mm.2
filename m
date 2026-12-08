Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99596606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uhyxu9wc
Received: by kanga.kvack.org (Postfix)
	id B93BF6B061B; Tue,  8 Dec 2026 09:56:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6AD76B061C; Tue,  8 Dec 2026 09:56:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A59DA6B061D; Tue,  8 Dec 2026 09:56:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 409D46B061B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:56:06 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C4F5DC0C82
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:05 +0000 (UTC)
X-FDA: 85521115890.11.62DD517
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 16D384000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:03 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uhyxu9wc;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741764;
	b=ejCnzpHLVAfi4NrrTTdNJIgFyDrg3SmaFDY+29DoXWznJ9WVNmYG4QL5ni3VvIx+DA2TnZ
	gJmySbo66wx7VBiqrVHeRYJtKKs6UcRYVWdASR4hyhAdPW3wU1q20E1KtcJV1EXnnLLS1N
	7KLmSv4tlZJYXv7fcfwKNEMfFpNBYBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741764;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aQWdStBx7+5kw3bys6YGHH0KiNdLtjF14BQiYcLDgog=;
	b=Na1XUNRbvd6kpN9BK8OavHyQYu4Y5Wb/WmlzMz0HRgMLwxHJnJ7HBuDTCxEL0EZgTryL0Z
	kpBmeWYsnMfu+TaJI0RDKtLJ1oMqKhPX8LKLfj+UiXnecCcTrUdFby+/m9PuY/+WKYGmMx
	NYLGpHLxfvKncVIGBy/XeWsIrqOMRXk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Uhyxu9wc;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB9B062647;
	Tue,  8 Dec 2026 14:56:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B36F1F0092B;
	Tue,  8 Dec 2026 14:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741763;
	bh=aQWdStBx7+5kw3bys6YGHH0KiNdLtjF14BQiYcLDgog=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Uhyxu9wcfq+yLDTCJWXhfneIW6X2ryMgoH2HlT8DEqcAfTEcBc8CtgFtiCLTjVqOT
	 KS14ZZ6Nn1Thr2/D0hG+zbmeIlPGqcYGlPipdymF+LpHB0b6doaLLX1UCADybA9bbv
	 p9GyQNaB6TkxDCmW9RH9epGs7j1GQXR+ALZBEBy5p5fMsqIhoEQNOJx6ivVEoNGs16
	 G4XlDKYENBB3m+1pdSJAK1nO49yGADw+HN8cjrTGYL3gyuPEs6f50BKDc2PFZ1WkSV
	 iyVeZNwHZR5Hd2gYdBjQYthF+hlsEAObmaVX94TZVY0+f1UnsJ8ljrSr6MqJLWr6Xu
	 gMoKSBTbEnhqA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:15 +0100
Subject: [PATCH v3 23/33] mm/rmap: don't fail unmapping hugetlb folios from
 private VMAs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-23-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2432; i=david@kernel.org;
 h=from:subject:message-id; bh=9eSd0C80Yu3DjcM2WjwI4j8qizvppPmmlQfa1aN4gFk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUTj5zLjTec+uqlg+mj++vW8q1xL5uoHLax98vMQ
 7W2W7dO6yhlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAigZkMfwWWC97XWvdH0qqv
 7/7fUwyrL+aJS2bFqn7Oji//phoS9I/hv4/1Da7ps0+JKV+UvmjhcYmhylCos+3H5g8fssIlQnw
 b+QA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 16D384000D
X-Rspamd-Server: rspam03
X-Stat-Signature: fkzctwtpjgmftn15cw4knypum9hy8w5b
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741763-829792
X-HE-Meta: U2FsdGVkX1+DHDq9RmnVDkZxu8fw9NHq0G+CpelEl7cgfnCp1ug/qsZHoFTbx0ySBiCTZ3SLqZjgIdgEHvH8TI1Qz4jDsO4t9u8kK/oG7ce0DnzZPD7boqlaCWT3cumvw7TRR4B15v31/VLkLJ+WZai09WHctQUmK9QftSZxV5+jYmh7T1ctbkZGknbnKArSAya6Lpm5iIQDj9XgE9Q++NjivT21v2B2KlOhO0lapmVt9nfr9q4mpFs5e0LHeIGTBriI4OaQyFe3r5MAE/EcEmJ0L3TtOR2oTHxgnrpOBA/9hnbeSlcMA95q2G7SRcHPmRh+7AxSrJ9jj2e+FwYppogKvCtzw2GzzFX5Q+sWprnpWP7zIA2yE2AFwsPyZJ8/MOHkdPm9V1FpEu1PRmqHlDO469J8EgiEismMflMDIjXBzc7BFIM2Igku8IHjNCg4qOi/XKxdTx3MmSY/vugrnTTiiACEJ6aX3qXkm3Fz2CyHRWQKX6OIjHb4EtmTiRhSXfcOCGAyhiFC+7BWEz5cYKcwwzg5OwK26jLuKukuYyyd3EvcyMIRo0ob0T/kqEOlGRklFnRXt7jHXCfAMeP7eUGA83oKrQnllsFmCnuEcSvwRIlA8qq/BxMAEGUUUPMzZk+cafZwanX/IsXEgv5otCBrMRfcxVvWX0TD+RaC1wXrkmHMCT1VPqov+/abyoeYxCnt+YVHoXRpdEOzN71sI1xuOToTtLr3cdVZFFeSEHNZZfuFU2O/erYsH4DaH6wgQHpIqyKzIL3Z9IQKDg56vx4dFS749blX49ptAb/i5qJP3A2S7atXMwGxNcK1k7Hs22HkFNpQeZ3EGPs+lEAZagITh/Ppmu+IBDCula3ZnxdM13p0jKPMbwG8OYNrZE8AY2o9eEBu7aJvzdmbieLavbIoVPj5YmJGlgS1hL56eYmhsACDg6Gxy/NJtiA4kr3httACxT7IYPADYxxpUSD
 5v/8DBKF
 BRf2LFv/18fjIHbIYjJUmCXQXgFIqb4Ndlc3umswfNQDlBVtPoCfvqIDHujDH3FCoMb7kIGKjg9IjOiFsBW7GPgFxpTGzAAybrGaUlWWhoPDVfKTf4liwbhoiK1CUEL9QU4hNLfnzIp+35p7gzCGsXzrAFUVDRdADJqPnFEvgdnrcJqPIqdJiulRlWt4Y+xNyzx6SECCbIfu3FasXP0MkEK0rxj/PcwJtmCBwzH1mFbPwrL04GapcVn435+2PYrjmpfsDtUzf8MCB4HHVB4ecWmJ2rTyvIf1JrJpoUpU1Pg9n8VtCUdU6M5BWF7khg1A0+zLm1T8Q6gTJq9uZQX6jvjuQXb19jSMcFJb2ZWGrKBecwvBneHanvw6PB1duyMT5qw4Gmjn6ibvw/AakDFRms+39EVnfSxNMv857rV0TDeGgWH/unS7tIbRqn2vc2kAmBHaAWNeuaK/iOIeR+UY3cDNY5mnBWKVDUInWPdaPTGRT0jIycrA9h0sdPknpAJMBExAraogKOIfPEsBICill4VLNWIlHxQcP8JRZGR6iAilJpdkbtpWYNJwq/g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before unmapping a hugetlb page cache folio, try_to_migrate_one() and
try_to_unmap_poisoned_hugetlb_one() try to unshare the PMD table, which
requires the hugetlb VMA lock in write mode.

As we already hold the i_mmap_rwsem, we can only trylock it, and give up
if that fails.

Since private hugetlb VMAs have a VMA lock as well, the trylock can also
fail on private VMAs, for example while another thread is faulting in
that VMA. PMD table sharing does not apply in private VMAs, so there is
nothing to unshare and we fail for no reason: migration fails more
often, and memory failure might leave a poisoned folio mapped.

Let's fix it by only taking the VMA lock and trying to unshare if PMD
tables can be shared.

Fortunately, we can drop the anon folio checks now.

This has low urgency, as it requires racing with, for example, a page
fault in the private VMA, and migration is usually retried.

Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
Cc: stable@vger.kernel.org
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/rmap.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/rmap.c b/mm/rmap.c
index f35b671d26514..fc5f86960e53b 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -2049,7 +2049,7 @@ static bool try_to_unmap_poisoned_hugetlb_one(struct folio *folio,
 	 * acquiring vma_lock BEFORE i_mmap_rwsem. We can only try lock here and
 	 * fail if unsuccessful.
 	 */
-	if (!folio_test_anon(folio)) {
+	if (__vma_shareable_lock(vma)) {
 		struct mmu_gather tlb;
 
 		VM_WARN_ON_ONCE(!(flags & TTU_RMAP_LOCKED));
@@ -2580,8 +2580,6 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 				 PageAnonExclusive(subpage);
 
 		if (folio_test_hugetlb(folio)) {
-			bool anon = folio_test_anon(folio);
-
 			/*
 			 * huge_pmd_unshare may unmap an entire PMD page.
 			 * There is no way of knowing exactly which PMDs may
@@ -2601,7 +2599,7 @@ static bool try_to_migrate_one(struct folio *folio, struct vm_area_struct *vma,
 			 * i_mmap_rwsem.  We can only try lock here and
 			 * fail if unsuccessful.
 			 */
-			if (!anon) {
+			if (__vma_shareable_lock(vma)) {
 				struct mmu_gather tlb;
 
 				VM_BUG_ON(!(flags & TTU_RMAP_LOCKED));

-- 
2.56.1


