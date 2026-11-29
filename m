Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96FD3606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRK91tAM
Received: by kanga.kvack.org (Postfix)
	id A74046B05DC; Sun, 29 Nov 2026 05:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A25046B05DD; Sun, 29 Nov 2026 05:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 913556B05DE; Sun, 29 Nov 2026 05:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 617CD6B05DC
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:15:47 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E87341C40B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:15:46 +0000 (UTC)
X-FDA: 85487750292.08.B55457B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2B6AC180005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:15:45 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JRK91tAM;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947345;
	b=a+eT8uuuY6sXoDX5PWn+FGZ4q93+9HuPpFsDOhEdmZKhynydtzIlVNu+8zEJMk+NTnVymf
	bYUiYnHtJ0IgDk9wxCPmeKyGfMuM9yF+UTpk5aUg+Q8sd46tD6tvSnpV9nV2lVDV64nQfr
	zAO4f3UuwMRl3Y5IbL4STjh5AL4P/lo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Algu8cur6K3C1RNoeVFgQyiwsQO60lszN/7QII21fnE=;
	b=Xr3C80zegyBY/gF1P1njSQAw5lyyMO4EVmJQgHuOiVCaL/c3+YFJr+oGAhx3neSbs/P+25
	o7cnIcJFSKMnm4gyk1SgsSCgyIpGAcVaWno+ozqwxV2KY/HN0XIaRspQH1PHDZe3mrknHr
	mVZFPeZ/Tw9/Sf9q+/sb1I+Gpcnxr4o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JRK91tAM;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC3986131B;
	Sun, 29 Nov 2026 10:15:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C46571F00898;
	Sun, 29 Nov 2026 10:15:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947344;
	bh=Algu8cur6K3C1RNoeVFgQyiwsQO60lszN/7QII21fnE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JRK91tAMcQsVCdklfT7DWtwoyd63MENJbC5jGlfoWnSvKfksw4uWcYVGdwtHabZXI
	 xi619TBsI4wjf/rX5p8AqGTJ6LT/3TUG/iAULI4SzZeVN/bedfxa1zZZ3LDk50+541
	 4i8kdGQGb/ilcPjiCpb26wamlnOBsk/u+dQn+zRaNFxCoueY6vWZkTw0A54SCxO3EO
	 Nu20Pdn1tpbpWnX/jnj4aXqjxwaM+LfVsHHXK3OUl3Ur9bvAW5WSI/OdP+o8ct0t3r
	 uzBODlr5ZvZt/ktv8nuTM2vgdAfjilDR262ITdehRIc/ygMN6skGrzo5uALDB1X9jL
	 bKvVyXycG5wOA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:59 +0100
Subject: [PATCH 28/32] mm/ksm: don't convert a shared anon folio into a KSM
 folio
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-28-f66094116801@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7356; i=david@kernel.org;
 h=from:subject:message-id; bh=cJ2B91thaeMFoQjMJ8GL3ZTy4vgZtdEylDMDaJgnL00=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+pViE54cLpR4W6Wz+akbTZ1+xSaOxc3LNZtl+7+J
 81dqLKoo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIn8s2Vk+PLLVf79+3sOr/fa
 nfF8c/fvqzcN917fuCZ3ZW9794q9a5oZ/hmtncg+7dnHs9cjdr5z/uddKCK4eoH+g7iD8/Y1pnu
 lVLAAAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Queue-Id: 2B6AC180005
X-Stat-Signature: jsyjfi1kwyq3gbuzz5euetwc498nwryn
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795947345-29169
X-HE-Meta: U2FsdGVkX1+Rcv1jXa95r67Qe1VNFWxj/S59TWLi+BJ4McgqeQGTIJtrEEeU68taWdmqq6qt5xzYqtkYP73ot/cOPrA+u/NLtD7cAb76Jlr7CrpaElFyQbhLXSAsUHE8xB08LkIpSVJtn4/oszzy2u4jmoDhYAyBVgQaKxutdwHz2kbewNBeCCPKcoPz2e8dV8n1lAQXJaq1AeIsCnC/LMCxF7QmCrYcgA11rD0vYZ63Z1BBWODsvwUbMxMTXvmMapgO4DC68JN0DJRuUb4jHSG254jsYA1hPwegzM6HjF0x+ELLBT5JQqJh/Xf1kb1HnFp0HFGZSt9/kqzuSWToJKbulUuXEtrxC3UWcvROWALfk/ofl5f8XB7PMjlZWIPLAXkGgn4oAa7Ni+j2XyTLC7+k89DNkAx4Nh72HjSsqU6ca96aYXRDCb688Zm5PSXJMZElgd0Cz/TZ9Np3/6eccnbJ0/shog4boNlt8g5lJFhATMjhEjpE6V6ywXoGk3cD22JeindwgJCdPdiqTBjlnX4YBJ2zgSYOVHxjBPehZQeqjHCfAGFdSsXsSsuTpd9zSrLvgayKVo40qBHaGaYzAJydjHLlmTK3qoOO2HpE6I38Z+oSj5Mp1JWAr2f12DKTV5+SYXV+/ln3U3zpBRpFMvkIcZRTGHNZqbatg4PErbAT95OpJOSF2EqZbLY7FIbVr3+iEAd5eRMwpnQMk9XmYM3HGxvnYXXiqS0PApEHOlMuz8GBE4rEfdk0bH/CyIY/KLhxiUxvIZ0Ewr2L0PLZ26fH5MHLzV/YORHdaB4WRREQr+edAjt6sbs+Uo/cTX6imOSg/CIg4cDzjDkKaJ8a0KOoLSQ726htvAvc/uSP0CHiU/dgliCQ8/TsCZngy+j5QJFKLFrjTRMIlOjE7wv+pw9t8XV1Gvca2JHFI6Oftkv2dPMepCheUY1mU/FlYEbt0PVneHMddFWx+MxYIQb
 pHUm0U+p
 D9SiAoi5mLaxtM4mwV4qbBrrTBYL0XNjqAgW40BTFrxIM/BP4z57RI/gd6wPNe+i+5wlVhVEniwbyqjUuQcWjC79oDLgwsNpcUGHip+HeqB9fy0N+7OHsc29hH99qJVIE8wM0CWfp9nHCZdE+Xyd7jdYiyqmNesUYUt7pLCN8LBtPQgXR88ozKuwKiVYIyHpu/X4POmg8UzY+TJDOdkfV1jAQeolt8k5nRYUjz8qx21ViRU5He8E2fKVHbqLJy5NFm13UgOqQNjTB9OavS2mlevAKArRlp+Z0FBfdZFAPaBz+N8q4WUZNzeycDZ79VJOlftcR5tHyBMrWCnA1Bnt8QtM79Qyua3uMJA1lqKeL7h38SQBQ1hmQN4s56gJQLGyfXWmvMZCwwBYOGU10csDuX0InnxRpothgobucUBl/ZTpLZjw72WE8WfvN98ck9owD3+zhJxRoswrugOICsesIl/tsyRCf6rdIdv5wlyUFqIlNfbSIwfJwbbg7wZXNrLD7HAGUDa086L49X8YzVG8hVVjEOep2C5B5mcXW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far we were under the assumption that only VM_MERGEABLE VMAs may
contain KSM folios, because we unmerge when clearing VM_MERGEABLE, and
KSM only merges within VM_MERGEABLE VMAs. Various infrastructure (e.g.,
rmap walks) relies on related properties: for example that a KSM folio
is always mapped at rmap_item->address, also in child processes.

We ignored one scenario: turning a COW-shared folio into a KSM folio in
one process will make all processes mapping it suddenly see a KSM
folio, even if VM_MERGEABLE is not set for them.

Consequently, rmap walks can miss such folio mappings, resulting in
the KSM folio no longer being reclaimable or migratable.

Worse, if such a process calls mremap() while the kernel is migrating a
KSM folio, mremap() moves the migration entry that try_to_migrate()
installed, and remove_migration_ptes() will not find it at its new
address. Once migration frees the source folio, the moved PTE still
holds a migration entry that refers to the freed, and possibly already
reused, folio: the next access through that PTE will hang, or worse.

Further, if ksmd scans the child, rmap walks will not even find the
parent's VMA: the child's rmap_item references the child's anon_vma,
which the parent's VMA is not linked into.

Let's fix it all by refusing to convert a folio into a KSM folio if it
might be shared with another mm. When merging two folios that are not
KSM folios yet, try both directions: as long as one folio is not shared,
we can merge.

Shared folios can still be merged into an existing KSM folio, the shared
zeropage or an identical folio that is not shared. Only identical folios
that are all shared will no longer be merged, which should be fine for
the known use cases.

Note that other processes might only hold a swap entry for the folio,
and map it after swapping it in. As the previous commit only copies KSM
folios at swap-in into VMAs without VM_MERGEABLE, also refuse to convert
a folio that is in the swap cache, unless we can free the swap entry.

This has medium urgency, as an unprivileged process can trigger a
use-after-free if KSM is enabled.

Fixes: 80e148226028 ("ksm: share anon page without allocating")
Fixes: 5beb49305251 ("mm: change anon_vma linking to fix multi-process server scalability issue")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 47 ++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/mm/ksm.c b/mm/ksm.c
index 509bd78156583..fe7b3b60540db 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -1494,7 +1494,9 @@ static int replace_page(struct vm_area_struct *vma, struct page *page,
  * @kpage: the KSM page that we want to map instead of page,
  *         or NULL the first time when we want to use page as kpage.
  *
- * This function returns 0 if the pages were merged, -EFAULT otherwise.
+ * This function returns 0 if the pages were merged, -EBUSY if page must not be
+ * turned into a KSM folio because another mm maps it or can still swap it in,
+ * -EFAULT otherwise.
  */
 static int try_to_merge_one_page(struct vm_area_struct *vma,
 		unsigned long addr, struct page *page, struct page *kpage)
@@ -1509,6 +1511,12 @@ static int try_to_merge_one_page(struct vm_area_struct *vma,
 	if (!folio_test_anon(folio) || folio_test_ksm(folio))
 		goto out;
 
+	/* Avoid lock+split if the folio is obviously shared. */
+	if (!kpage && folio_maybe_mapped_shared(folio)) {
+		err = -EBUSY;
+		goto out;
+	}
+
 	/*
 	 * We need the folio lock to read a stable swapcache flag in
 	 * write_protect_page().  We trylock because we don't want to wait
@@ -1524,6 +1532,18 @@ static int try_to_merge_one_page(struct vm_area_struct *vma,
 		folio = page_folio(page);
 	}
 
+	/*
+	 * Turning a folio that is shared with other processes, or that other
+	 * processes could still swap in, into a KSM folio can result in KSM
+	 * folios showing up in VMAs that never had KSM enabled, or in VMAs that
+	 * rmap walks cannot find. So just deny on any sign of sharing.
+	 */
+	if (!kpage && (folio_maybe_mapped_shared(folio) ||
+		       (folio_test_swapcache(folio) && !folio_free_swap(folio)))) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
 	/*
 	 * If this anonymous page is mapped only here, its pte may need
 	 * to be write-protected.  If it's mapped elsewhere, all of its
@@ -1598,7 +1618,9 @@ static int try_to_merge_with_zero_page(struct ksm_rmap_item *rmap_item,
  * try_to_merge_with_ksm_page - like try_to_merge_two_pages,
  * but no new kernel page is allocated: kpage must already be a ksm page.
  *
- * This function returns 0 if the pages were merged, -EFAULT otherwise.
+ * This function returns 0 if the pages were merged, -EBUSY if page must not be
+ * turned into a KSM folio because another mm maps it or can still swap it in,
+ * -EFAULT otherwise.
  */
 static int try_to_merge_with_ksm_page(struct ksm_rmap_item *rmap_item,
 				      struct page *page, struct page *kpage)
@@ -1642,7 +1664,8 @@ static int try_to_merge_with_ksm_page(struct ksm_rmap_item *rmap_item,
  * to be merged into one page.
  *
  * This function returns the kpage if we successfully merged two identical
- * pages into one ksm page, NULL otherwise.
+ * pages into one ksm page, ERR_PTR(-EBUSY) if page must not be turned into a
+ * ksm page, NULL otherwise.
  *
  * Note that this function upgrades page to ksm page: if one of the pages
  * is already a ksm page, try_to_merge_with_ksm_page should be used.
@@ -1655,6 +1678,8 @@ static struct folio *try_to_merge_two_pages(struct ksm_rmap_item *rmap_item,
 	int err;
 
 	err = try_to_merge_with_ksm_page(rmap_item, page, NULL);
+	if (err == -EBUSY)
+		return ERR_PTR(-EBUSY);
 	if (!err) {
 		err = try_to_merge_with_ksm_page(tree_rmap_item,
 							tree_page, page);
@@ -2359,8 +2384,19 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 		struct folio *tree_folio;
 		bool split;
 
+		/*
+		 * Try merging in both directions: if one folio is shared but
+		 * the other isn't, one direction will work. Merging will fail
+		 * if both folios are shared.
+		 */
 		kfolio = try_to_merge_two_pages(rmap_item, page,
 						tree_rmap_item, tree_page);
+		if (kfolio == ERR_PTR(-EBUSY))
+			kfolio = try_to_merge_two_pages(tree_rmap_item, tree_page,
+							rmap_item, page);
+		if (IS_ERR(kfolio))
+			kfolio = NULL;
+
 		/* We might have split the folio. */
 		folio = page_folio(page);
 		tree_folio = page_folio(tree_page);
@@ -2375,7 +2411,6 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 		 * split_huge_page should succeed.
 		 */
 		split = folio == tree_folio;
-		folio_put(tree_folio);
 		if (kfolio) {
 			/*
 			 * The pages were successfully merged: insert new
@@ -2401,7 +2436,9 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 				break_cow(tree_rmap_item);
 				break_cow(rmap_item);
 			}
-		} else if (split) {
+		}
+		folio_put(tree_folio);
+		if (!kfolio && split) {
 			/*
 			 * We are here if we tried to merge two pages and
 			 * failed because they both belonged to the same

-- 
2.56.1


