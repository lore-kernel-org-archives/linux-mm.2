Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46B98606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUsJAZLV
Received: by kanga.kvack.org (Postfix)
	id 6B6F96B0630; Tue,  8 Dec 2026 09:58:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 694146B0631; Tue,  8 Dec 2026 09:58:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57DCC6B0632; Tue,  8 Dec 2026 09:58:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 39D116B0630
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:58:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D9FE7A8B71
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:58:29 +0000 (UTC)
X-FDA: 85521121938.10.A9F1E2A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 27820A000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:58:27 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LUsJAZLV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741908;
	b=aal7HPtAaWkAshdQlz2as94JymvgqP3bOXgADCXb31f7EB5wfhgr2Gzi8k0jLmzqMOYLb7
	Wv79wS9tDrJciTQcbDW+GpPeR154HnoSNm3qGU8quzM26KXWtpidc/uTgUVclMxOv7gkwf
	pLapVsNKeRiyziCG3lUQFfkWkIgKsqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741908;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JTiYHggSgEL+YH3VkqekVDLGJtqBYBekjTCjr/SNxsM=;
	b=eRekPdG7Y/uqu/VD7Mek39eDpLxzES0ns/u/QjmsnF3mCT935Lj4urSNKeBxvjlunfpH5r
	iEmZFdGkwi/Dg7qw+NFNLakk9q0BCQbwH0dSej7U4/eFs7uS//uWrqx1Y+AzANWp6CmAse
	O/0sCBT2SPsHNnm06S0DssUBOtZnHJM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LUsJAZLV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B660F62624;
	Tue,  8 Dec 2026 14:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029C21F0092B;
	Tue,  8 Dec 2026 14:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741907;
	bh=JTiYHggSgEL+YH3VkqekVDLGJtqBYBekjTCjr/SNxsM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LUsJAZLV7CbWydJOpEiYtrVSfc+xVlmk2NVCpdd1EooIDTqlpAM6WfNs7ANuQW4Fx
	 9060ID7C5qoDZEEckM9eezPFdd7wr3vjvHIkk69v8+Z+XxjJ9lR6FSIvRiV/u+DDku
	 ASJpW14YTUnE73+k0fPpyLRYNyQKikjrUO8S79MrisxC9DRmr6Y7j2uDcWpyqjBmTe
	 Cz2BRAjNj892xVML1mWsrTMprCbmNlvuYkOYuZBqwu1UcXGRXiaBiGAWjBskRofoHp
	 655q/CPZWYQhoxWkCjZwgg5deqCBS7Licea8FWXmCIQ4JrMDWCkCHljCvWw8cJ8Y5E
	 8UNb/oaPc4eyQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:25 +0100
Subject: [PATCH v3 33/33] mm/hugetlb: resolve protnone faults without a
 uffd bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-33-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147; i=david@kernel.org;
 h=from:subject:message-id; bh=VG/N2rhVR81z4BKnqw1UuJxH062vrKfAihLGEsIkoco=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKW+3Rc6cq0i4cR5m/edL1qvCj1Wa8lvWXNzqYJD+
 0fWYq17HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAExEn4GRYfMblwkxLL/vH5gz
 81aTwTMrN6uaHq8A7uRVzm1++2cIWTD8Zpt4ec087Sf39u8LnJIe37XjUUx4UMg2ptSogw2qE8T
 mcgEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: e1ea7i6mgzj1e153bk7yannaaxj56u9o
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 27820A000B
X-HE-Tag: 1796741907-476868
X-HE-Meta: U2FsdGVkX18x8NISh4m9qFh7pgG+RksHiB6N205qDoF4jK7v709PtKV05IflapzgNj4ZRBlEoGOapRBetUiEdyQKns0xboD8TnqZSRDQ0uYCkxYnrjVHPp1Emg///T0eZbUjlpQc6C2Z8C6E301b7i8gjgh+BmlrpuiNEFVdvNmzxIhjBd2oqNoCbMtpo1Ny6FQM/aoNDcEevlgVGLo4IHL5G/DifQ/XaM0LdPQNpXBB4jPg4kNFuJW2luJ2TxmfM94PPWx10W9WgpVUC3zksduEd2oGuTexjfVt/c0Dh8QfvgQZ2XO95qakODgtOLX1BtxWG1VRjfnGhR55H7ywV3sj86m0i5EYRnBBNzfIyekHHDIJXBguOL4mpj9znNO/XzSizSbL3Up+im36CPRJ69QDV+bw11idU0KzebFqQKI8f8Ni1Zii4KD8X1A2NlpkX0qMcLuN3orz4KYGOY1Uy3qm8zCEUqIdzE6Rlb7j3jkaCWwD+VHvfUZf9BFRu8QEV4BiSgRY/QbLrplpoYJYqmSZWAFryQAQZpBxEFXfQPDTOiDhjgLK0br8QSDOPzlQwXCvivsBUhA1qlM3QrvZMLzDm3RAmCWw1Otk/NiznZug59V3tPkNPG4HF6x+tNUozc2pRL9CqwzPyq1lA/aOqvKibsNjUYyMpqiIVSrUl3dtIMD/wzJAgN1P1D/po/mTItRR6V+vHNXoqXpR82DuGyIf9Je+4oE0Wl1XodJEFpgD3WMkgtjxKhzXP5TuiGkp9Yvw5WcosbX7XKdyP5pqqhXm76OwYmSDc5wNrqCTqH5GR8w0ILSgyqAQAiqdFVwltzN0brCGR72cxJI9Q4f+QkMf3ZO+i7QAerWQu6Vph16o30rJsDrnk/W91Sb6lTaAHXnZc6eGBEOp8jPP9J8uV8PRr6nOUNzzb9CFNS9BRMNHPEpJWK+ybPvSp/9BgRF0eCS9pAnzVZt7NTK/uuH
 fHP/kgGP
 pBFCcoLdStr5/ImjO2ssKPsfFdE1A2pmaVo9f0VYlBoQH5aQEwE29iiVO8hFUU+zdtTEdtvFv9Ap4YFUES9qq8Mokv07s5R7BV16q4vXklPAfNlC5FTTkAy466DTX0QqwCZBd3s6sft+c+XtFpiwjqdvYCu/0LqPd6ulQ1e+mRpMeMslAXjKqTNHyThwHtSfIQexb8RoptsK0GSAFyBRZSG3s2SCZ2x1FGQz7Nmhz7XzwZdisy5Qc+h3Kn0GD/FAN2UP4H7daip+C6FN0afPYBU6ZzDsskHhUkdirYit4PtATeX5ETRi9rzgVGTnioLn613a52Zwy2c83uFaaWP0+d39npkKrPqKA9RJG77vtOpOd7ZzBPw0ISneqH7x75Gpa8iYDkzfjSq+g/9fDtiWb+Fi/NegjvF1SVUQm9NqZ587gZ7kxSCN9QlskXLor6JWOo3vpV8Zi7P71+OzvokybasA125FP8eUvNckQNep/8+g4jTi4Vy/E3iVkcnNlXdz0lQzI5ayZFngXd+PjpZmCVTrTZUZp7DqU4J37FliBxUIQUwxq2qggTBBbNA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

hugetlb_fault() only restores the protection of protnone entries that
have the uffd bit set, assuming that accessible VMAs cannot have other
protnone entries. If such an entry existed nevertheless, any access to
it would result in an endless fault loop.

We are not aware of a way to trigger this: paths that drop the uffd bit
(fork(), mremap(), unregistering) restore the protection, and
remove_migration_pte() only drops the uffd bit for writable migration
entries, which cannot be created from protnone entries.

Let's be defensive and make any protnone entry in an accessible VMA
accessible again, unless it is an RWP fault that has to be reported to
user space, like do_numa_page() does for small folios.

Signed-off-by: Chris Mason <mason@kernel.org>
[ david: adjust comments and description ]
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 55f72f852fbf1..89474df227a40 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -6380,32 +6380,33 @@ vm_fault_t hugetlb_fault(struct mm_struct *mm, struct vm_area_struct *vma,
 	}
 
 	/*
-	 * Protnone hugetlb PTEs with the uffd bit are used by
-	 * userfaultfd RWP for access tracking. Plain PROT_NONE (without the
-	 * marker) is not an RWP fault and is not expected on hugetlb (no
-	 * NUMA hinting), so let normal hugetlb fault handling proceed.
+	 * Protnone hugetlb PTEs with the uffd bit are used by userfaultfd RWP
+	 * for access tracking. Without the bit there is nothing to report, so
+	 * just make the PTE accessible.
 	 */
-	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma) &&
-	    huge_pte_uffd(vmf.orig_pte)) {
+	if (pte_protnone(vmf.orig_pte) && vma_is_accessible(vma)) {
 		spinlock_t *ptl;
 		pte_t pte;
 
 		/* Sync: drop hugetlb locks before blocking in handle_userfault() */
-		if (userfaultfd_rwp(vma) && !userfaultfd_rwp_async(vma))
+		if (huge_pte_uffd(vmf.orig_pte) && userfaultfd_rwp(vma) &&
+		    !userfaultfd_rwp_async(vma))
 			return hugetlb_handle_userfault(&vmf, mapping, VM_UFFD_RWP);
 
 		ptl = huge_pte_lock(h, mm, vmf.pte);
 		pte = huge_ptep_get(mm, vmf.address, vmf.pte);
-		/*
-		 * TODO: fix all cases where uffd PTE bits remain in VMAs that
-		 * are no longer registered with uffd.
-		 */
-		if (pte_protnone(pte) && huge_pte_uffd(pte)) {
+		if (pte_same(pte, vmf.orig_pte)) {
 			unsigned int shift = huge_page_shift(h);
 
 			pte = huge_pte_modify(pte, vma->vm_page_prot);
 			pte = arch_make_huge_pte(pte, shift, vma->vm_flags);
-			/* huge_pte_modify() preserves _PAGE_UFFD; drop it on resolution */
+			/*
+			 * huge_pte_modify() preserves _PAGE_UFFD; drop it on
+			 * resolution.
+			 *
+			 * TODO: fix all cases where uffd PTE bits remain in VMAs
+			 * that are no longer registered with uffd.
+			 */
 			pte = huge_pte_clear_uffd(pte);
 			pte = pte_mkyoung(pte);
 			/*

-- 
2.56.1


