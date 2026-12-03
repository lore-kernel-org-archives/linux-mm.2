Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94735606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPzVOiDL
Received: by kanga.kvack.org (Postfix)
	id 8BD006B05DF; Thu,  3 Dec 2026 06:44:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8947F6B05E0; Thu,  3 Dec 2026 06:44:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 788896B05E1; Thu,  3 Dec 2026 06:44:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4AB6B6B05DF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:44:35 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C63DF1C3DB2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:34 +0000 (UTC)
X-FDA: 85502489268.10.1B7F9FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 15CCD16000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:44:32 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nPzVOiDL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298273;
	b=C54/T1SWNXCNe3PghEVBDFz6MG3LmlTOZVvc9od3AhjLToK244I/nkVF1YW3sW0gU5xh3Q
	FS5lsLLxKd76dCCkTFMRDFInZ6vx1GFbwepfCZwQXaa+aFLeLIfs0M5uVoaDkXbQVMzzvO
	UGFsX2T4juvHBj9tHgFfci3WnjEtn8w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pcXQ9v3b+ibbEUbcn8SH3igVsa2e5S2tmsFGTlT81Gw=;
	b=eegV8pl+QTnSUqlMDIjG1sGl2tErkqHcipFv5fiy3XxdkySgs+IBS8cN/83E2I6hntV+6n
	WOnQIVxacKFuLKHy7vWmegO8o/4KbieJHiTbuG8EtPK0fc7NXrJ9fi5/hnw1PNQv1rcv3l
	avmghdFq/4RfGrpjQWkhheBtYFE6bO4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nPzVOiDL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 89BD161B45;
	Thu,  3 Dec 2026 11:44:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7F881F000C1;
	Thu,  3 Dec 2026 11:44:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298272;
	bh=pcXQ9v3b+ibbEUbcn8SH3igVsa2e5S2tmsFGTlT81Gw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nPzVOiDLS1U4hs9ahf4ytxFa8WcUxmy9Wd52tEx0c5clzbX6Q3gaDNfAZaJegz3hF
	 NVHt1Ok+mZeze7z1vZzvrtF5EbsGh8Q05xOcZmT9JNuUjIVlmIWuNFEvYCiAS4Mc1u
	 3/nteP3D+IzFe93x/WBv4yA2nsb8QFggEXVUO4VzNbExFdtfvvGRZh9dIRLVczUdga
	 1Jvfc4YesbBTjzP5sEC/ONYdwttJ8XMfvlaGjnpl6mQcnT7UKrZJMxw26qoDTutc96
	 KT7vKDfHOVP15IDOk7I5SIIgg26btiTC5NV69cg8IAEP3d2lY8cLRKwzv+Xq2S4f58
	 jex+JoqJBAUeg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:50 +0100
Subject: [PATCH v2 27/35] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3578; i=david@kernel.org;
 h=from:subject:message-id; bh=iZaOnrgCotbiCVDSQKDedlzSeaXSI4+kxRLYPf1iPwk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2rU9pxYe5yL8fPFcy0SPx5csfRfrs2T9p3Br/hQV
 VVWvWx4RykLgxgHg6yYIktQ8H2Dly/X1Va78THDzGFlAhnCwMUpABNRXcvIMOGbTsL7uOzrqidl
 nwduYY39FBbp+GGJQPnBQpeyk3L6PAz/s+LEfr+u3JhVVe18l6PK4rfodveL/HJxXjFBfN8vfvb
 mBwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Stat-Signature: xg98bumgqdf1uy9geqodqiw1u7unpxtz
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 15CCD16000D
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796298272-441035
X-HE-Meta: U2FsdGVkX1/nbKFaMieSGj5XPDD+amTOJnRUiTgteAouN94dY7GsTheGaOv00n8Bs0KBgwtIfRx8xlnSpmHXQ3xas5E1GuDS7r/ORkiP1g85X9AoPmqKjCS2jli1AEGMIfuQUBN4gZ+KFKTal3ubD633hIWZxl6vMWjlTJ+iRAnPbObG6xIPBStpHbwMILvwtNZJ6IYLlyX6uorPkQe1uc6CdZpiOFeSykeHMxzLCmeL65WH8N0jJKnNlN/r/yi2f049g+cYtvw1FrzKjcTZYXc3cb4O0pim+bnzlFt7ecQeXBT7Fb1yyugyehYEHrmxJ262F7iVUzvrB/+kSx9NU0tgGD4kjz6uziv+ZnHlUHIRqfnMRjhB5mxwaXokk5mut7kz0xHztL58iMg9lwXpOvXmoHsakGlaDLLd1yKukKOJN0pVVT48sRv/uIzD4tIr27tPJLahYOyl95MGmQIko8QjVGOQgAtFmU3f5SB+qXRwRbFraBzTb7HQk8rOWRKHZ0OJFPXapDRSsE9opMafRtkrWect94rYtC3qjn43rCB1WHztUoFpfYTbnLGFQAjPLTPIMsruS1aDJs3HhUKAKGoBqT6ORUGCghJX1HV+rsBhMNRUChJtQv8EMEMxtC02P452TG35GDmbPSS83CQxwwNOZky5QL9fXiWmlWwbNeG88/YCTViccvxynHVUVVju448ipo7GyL+SYE2IUdojN/b/D90EMgZky3fCSeKlL1jtuxD93G/RnXf0iYOZDlF9ydZQ5+9B2Kmx3n4GV6ywGLXksNTPfodH/kTN/U0cKjXYqg49JaXPsSkBLIdbvqJ60tpHodKIdtUrMdX57lpzfHjVUC1CHRkgeev27g6yshRQIXFfduVjkRG2q1d4VJkcZMEo+qPmB37LGyOmwTZ7LiwTSH51Qj49tWZ9KXEwLBVtF+l61rL8kay7YS/jApP4OLp/YxrXdknGfAlwlmU
 OJ3mVpVp
 B6MXwHK9p1gl42Ay3Zy5/7bqSePDZGK+yCteJxhX1H+33KIGOjMwqAEUNK/d+iqiOS+2emxxZKQGN+HJ5kc6UN7WDNR2x4s3rAMRvFmnffzPIn26WwhU8PDuEU8t1FJzkklEDZTHTCNZTrBumI7gyrebJxlMdKZR5XCmfEiHg2AZS2ATzMCXcF/ZFhIOE5W6yw3r7hkD7OBWKjoYKvOyYzn6OaPLEOK84QEWwWqPfW9I9+1KZ0y6wOgk9LFvXUFuGOoY9YABNWkz/pu74b5fwj7evCItNV52Z6AqhK9+Di6bplW9OA6sy8h0GKlhIjlcGrdXU1leSZhhKXw0WZ/HNIbNsUzqIKaC8vu/ZGJJZsGgJGRIuVWk/BizX4zq4PadH5ZIBiDS/k3gZdasdlG/NVVvyRNqzhKMPn6UxTB0bJylsgNEG8zncZvXEIn+LxUK9k3edBGTHaCN96ZyxQMAnq7J8x5/gGxMprkokrGlPrkBo6YF/oQbE6mZMLiiABzTXdnAbIa1VR9+V3seLkwaKluK2j7hSwtp+2hSL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hugetlb_pmd_shared() reads "pt_share_count" from the ptdesc of the page
table that maps a hugetlb folio, independent of the folio size, to tell
whether that page table is shared. Only PMD tables have a valid
"pt_share_count"; for other folio sizes, such as 1 GiB folios on x86
that are mapped by a PUD table, we read whatever another user of the
union left behind.

As a result, such folios might be reported as shared in smaps and as not
exclusively mapped in pagemap, and mbind(MPOL_MF_MOVE) and
migrate_pages() might skip them.

Let's fix it by adding hugetlb_folio_maybe_mapped_shared(), which
combines folio_maybe_mapped_shared(), documented to not care about page
table sharing, with a check for PMD table sharing only for PMD-sized
folios, and using it in the affected callers.

This has low urgency.

Fixes: ca1a47cd3f5f ("mm/hugetlb: fix hugetlb_pmd_shared()")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/proc/task_mmu.c      |  6 ++----
 include/linux/hugetlb.h | 16 ++++++++++++++++
 mm/mempolicy.c          |  2 +-
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index de8eded04e32a..d9ecb94f4daa5 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -1211,8 +1211,7 @@ static int smaps_hugetlb_range(pte_t *pte, unsigned long hmask,
 
 	if (folio) {
 		/* We treat non-present entries as "maybe shared". */
-		if (!present || folio_maybe_mapped_shared(folio) ||
-		    hugetlb_pmd_shared(pte))
+		if (!present || hugetlb_folio_maybe_mapped_shared(folio, pte))
 			mss->shared_hugetlb += huge_page_size(hstate_vma(vma));
 		else
 			mss->private_hugetlb += huge_page_size(hstate_vma(vma));
@@ -2134,8 +2133,7 @@ static int pagemap_hugetlb_range(pte_t *ptep, unsigned long hmask,
 		if (!folio_test_anon(folio))
 			flags |= PM_FILE;
 
-		if (!folio_maybe_mapped_shared(folio) &&
-		    !hugetlb_pmd_shared(ptep))
+		if (!hugetlb_folio_maybe_mapped_shared(folio, ptep))
 			flags |= PM_MMAP_EXCLUSIVE;
 
 		if (huge_pte_uffd(pte))
diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
index 0d5414392d870..49dad5ae57512 100644
--- a/include/linux/hugetlb.h
+++ b/include/linux/hugetlb.h
@@ -1386,6 +1386,22 @@ static inline bool hugetlb_pmd_shared(pte_t *pte)
 }
 #endif
 
+#ifdef CONFIG_HUGETLB_PAGE
+static inline bool hugetlb_folio_maybe_mapped_shared(struct folio *folio,
+		pte_t *ptep)
+{
+	if (folio_maybe_mapped_shared(folio))
+		return true;
+	return folio_size(folio) == PMD_SIZE && hugetlb_pmd_shared(ptep);
+}
+#else /* !CONFIG_HUGETLB_PAGE */
+static inline bool hugetlb_folio_maybe_mapped_shared(struct folio *folio,
+		pte_t *ptep)
+{
+	return true;
+}
+#endif /* CONFIG_HUGETLB_PAGE */
+
 bool want_pmd_share(struct vm_area_struct *vma, unsigned long addr);
 
 #ifndef __HAVE_ARCH_FLUSH_HUGETLB_TLB_RANGE
diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 6f800fb961aec..229efcdb2c7db 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -833,7 +833,7 @@ static int queue_folios_hugetlb(pte_t *pte, unsigned long hmask,
 	 * cannot easily detect if a folio is shared.
 	 */
 	if ((flags & MPOL_MF_MOVE_ALL) ||
-	    (!folio_maybe_mapped_shared(folio) && !hugetlb_pmd_shared(pte)))
+	    !hugetlb_folio_maybe_mapped_shared(folio, pte))
 		if (!folio_isolate_hugetlb(folio, qp->pagelist))
 			qp->nr_failed++;
 unlock:

-- 
2.56.1


