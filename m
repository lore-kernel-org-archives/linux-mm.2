Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6799606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXMkVfan
Received: by kanga.kvack.org (Postfix)
	id BC9BE6B05DD; Thu,  3 Dec 2026 06:44:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA0D96B05DE; Thu,  3 Dec 2026 06:44:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A918C6B05DF; Thu,  3 Dec 2026 06:44:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 83C216B05DD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:44:20 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 08A69140601
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:20 +0000 (UTC)
X-FDA: 85502488680.09.A325C52
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4207E40008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mXMkVfan;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298258;
	b=IKk0E4jqDWsGwPIBNbuVGck5u/IF53LA021jELN71dFSbcGgqc21t17fm4vNe1VDi+Qx5z
	GW7ufERSRxFWrLVBc0kZjlRJGxujP+SAqffbeEWMXd7+oU3bcOPWsRLajGA8bVm9x7Z0Hn
	L/ZpS81reDlBDafHsoYFtzPaN71wq8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298258;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KpYYMGqWhu5m+KzZjD0k5grcGksSIdfBaxK2fkkc+Jk=;
	b=sk7ufJOnMENNf/G8LfD06UZDFuw+XpIP26TQ0nFKnTcrRlmr6jKbe52RUumfpdmlifZfFS
	M2AXhmI2ThiVD6YhmVQtZSt7OIiXDryygwySBdEfZPgpbxbJfVge+iQzuwyeATjTMyFosE
	OTceYhItkTH34tLKJT0ecagbheqFTpc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mXMkVfan;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6BF8441572;
	Thu,  3 Dec 2026 11:44:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C86901F00899;
	Thu,  3 Dec 2026 11:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298257;
	bh=KpYYMGqWhu5m+KzZjD0k5grcGksSIdfBaxK2fkkc+Jk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mXMkVfanluetOM/ROHbTFnOvgN/Mu8b+UwIP1zKWo28lPFAk56mrC7Ac0wmbtB4fQ
	 vm5tk9YUVvEv3hpoc1sLDfvWfLNDN7DdLvdMixCDH74P+8QLHIfO+hd2sOspX+Tsej
	 2eHslkORft5CTbSEJ5ipBgVF6mIXjFk0Vnao5YMrqhzHj6fT8PG345o0KUkySackNc
	 6DjbOiR3bjm3bvS84qwW6BknPwn+Rzy2T5nFssZzExpgsQliyGxbdJsA1HkingLGdw
	 KdFdsxM3IRtcteTIfdrGQ2QXkX7d3P8dMHNONMrx40fp27kLgWdehBEoDh+asrowld
	 RXP7fYiLk9t8A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:49 +0100
Subject: [PATCH v2 26/35] mm/rmap: don't fail unmapping hugetlb folios from
 private VMAs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-26-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2313; i=david@kernel.org;
 h=from:subject:message-id; bh=YYMmr/IFx5H73tD97eq8uuIPhtb+qUjJqmr53PoMfOk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2r+daZUbueL+SQXsDJFVOfVNluGPI/9lbuEHxqEb
 OxZPOtJRykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABO5/57hn1pGts+nqdzuVg/f
 W4f51jwU5Wlo3NIUNEVEKrwpzG6bPiPDZLPwv+K8QiLrMpnmcvxXrbY4aTpnMu/kgoccxXxV+Sd
 4AQ==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 4207E40008
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: qtkdcenrprk8wczwdgp1mrdkrtad6yfw
X-HE-Tag: 1796298258-815371
X-HE-Meta: U2FsdGVkX1/IyImt6A5HJlFG9deS1vY09J/Pxpay9ziKRxdTW/GUtSXN8cR4CcVCsz186Ku6WgkhUBfhcOUhVi41vejwXq5Gl+0D4ImMUXHsxxolL2mR2vU6a/Z2+CtXzA6AwGSJvnTOvLfVu10kKhTqTvUi7rTLxMwAhRiNktqmjUB//4tPsxyAfBaS3J1kXPuIze6SJh1wBusMFCkvRqdjV8hbDN7EHB6Zts3rdlX6KX2cy38jJAFbodJnaHaO3ZazF+Wf1ezRJb5qtXkMyR82uuWEWFzA1/WDbgdzcc+uqUXhTGl0N+uGm7gL7YqhMFlOhCZxxOL2/ft4A4DMawDyVYJSRsxBt2XNr6NZ+FhEGZMPc8QqdDrFvNdxe+jh7yhR/bSwoL+c/z4gEvhFL61Ck1wRwXqZOm8zyb4kfR4ueKjU1AEtQWcsv/nMzDFSUctFR/OUJv0JxUFw9J59o78KYpwPrJ2/T9fmqBMYLFSboELDo1kskqWEVGawB4EtoF3Q7VZvSyCIUGRczxmfedatmFfrJCOFS3xM8+yP2CgIq5vGo0wOnExenZcdKSpXOBLZhrnkku65X0EaidBh7Xtmp0/4664BJRl5G233XBiXjB5qJL648jEzoEFn3B+oVVPwjiA4Ep/fPyFetVX7trf+t8zgbuahps1+hqekj/NJhAdKOyHlyhpgapPWi1gg5z/WYFK1gRhJ0oRiZ3b0cCJWIleA7oVcYXoTzpK6rT26YT7ui738az+sSvMY7sL/moi7edQAn1NrcwTkbuUp0sIxlVOeotNw2TMXpFOIXwiKJXuGfKba0c6Ug/aA7IcV/5eOsvQ6Qn+BaiJ0mvKnXQhiac4cE3pk1/RkdrOcUVigw99LO9Shokyu7xDPo4Wu6+ZkEB3tPlyPKeB57RnWRjWI38SPhsstiaZiRWXwUQu/WUe+m0fypH8EPnqUD82E9H8cYj8ewOTGD5fsiCQ
 pQWqpzaY
 OZ5ts1Zqwh6eaEoA0N+sMIBm7uBTzpR3LtLH5LBP7rW3fcvpU1FDj8KcDf20YbVNRoR3XfGj8Ccab3ki0eQ0MVQJFltlyieiZxb9+iCcApLxzJJ0qbtchSvBpIoiFexrmGVsNbbh7tEPgLzOIdiuETtxfGRF02IFjLfpsgVztO0MoUECHOn397TnucWPqRzA+oE/5c/tj2W7+MwjUAN7wXwiKLUjxuC+BE7DJb8UPpgoXgurrvgFMHDJAaxO4ZSVAIcXRXFlj5WIwJZiyZKWAn43JiJehqlf+K4jGcUf9Barr9XjbK9vp3WDf2ZT66MTukPRiDTzip4dh9U6K8y4ApDQK7etXdkSrSPKxwt0cCeFKlPHI1yda2XDBrc5iRzkC6uGzmS5ksuE20KE/g78hvXC1TlLdXf0eYS4YKD6aRj2pRJkDaaaQWPWS3YDlGMh2lJftOzFUhckadShJ0/W8UibGAazZJTrE/Fnj7pX+KTrCvmFVDXP/FXwGVxRzzdQHZwxr0EMxwQtLf8KsFZa5EyoAXEinKD0fyGASEInFnL5qLv0=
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/rmap.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/rmap.c b/mm/rmap.c
index 4193793158bc1..b85ab855a438a 100644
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


