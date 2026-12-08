Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F30E606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czbncCu4
Received: by kanga.kvack.org (Postfix)
	id 552D06B061D; Tue,  8 Dec 2026 09:56:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52ACB6B061E; Tue,  8 Dec 2026 09:56:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4403F6B061F; Tue,  8 Dec 2026 09:56:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1DE796B061D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:56:21 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B014C80C74
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:20 +0000 (UTC)
X-FDA: 85521116520.18.375DD4B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id E01AEC000D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czbncCu4;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741779;
	b=4QeV9WlAgvU4C1mEprZzaNKAGO63XvG0eDevHg84fF6cH7o4a1vEJTWiEAUa3NC1COduHm
	G3QVGqxunVBGJOysPB6jgwaYnNsnJi4evSyknsB+yM7NWRYUBsjJb6efT1UguYADyOGvJa
	tjYA4oUCqgYxsiJEf1QlS21Jh6buP5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4988xtGQXE6QhQOeUWO4IQQBazVCK1yxlM3KHPkZQz8=;
	b=tQJ0byOowzm3jptm9M7Eq7J3kEi+NC6Qvpu5qGy+u0BB4VNlKJv7WyNs7HuZxSH4M1mHz1
	MF3P+9JmDcv50AbZMrSxArHHvzTJZ9LHgSPDEwBo/cFlmSethX5fGPnpvdLxzxyDlgIwe2
	uDyJZ3vdhfel6jffr1EjKI6tpU3zuiI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czbncCu4;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 297B540A0C;
	Tue,  8 Dec 2026 14:56:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEBFC1F0092B;
	Tue,  8 Dec 2026 14:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741778;
	bh=4988xtGQXE6QhQOeUWO4IQQBazVCK1yxlM3KHPkZQz8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=czbncCu4hIBqeAw9ZiF3FQ+hxPZmYsViGjhFpHoXVzPj4PGBX30pTPQxnc/kQjZgV
	 JRPR66K3rfpkG2heB+Q8xJ77BV4AnSsj08EmzgrsHGIRrrpTBqgtOh0ctlgSfm5qBV
	 jeh4Y2v5hta4xfxfu4QG//mC29jdoIoVvqy/0WKFUocJEMsNAmPfEwn/ovJHO8U8lf
	 hbVZlfB9M1vON9Wb4ZGmZE/4+1n8pQ//Sq+68tfHOfrEDd1sWclRsDtZJjRtEZVoAh
	 lECdc9mtoxXILrd0Sg6/seYzdE3xCauQta4N5v4nnoZoMrZdi2VPdYVnZopPtUEfuZ
	 PDkNsSm9eLWbQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:16 +0100
Subject: [PATCH v3 24/33] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-24-c58829b0625c@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4428; i=david@kernel.org;
 h=from:subject:message-id; bh=q5Ma2ULUWiaP9opQfrceHGxO0Gar50dBZPZOqn83cag=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCUfVPy5cW1bi71V+x+G6leS1rxfWE/Pe9R/YxPr5
 X8nf9zs7ChlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiCuYM/2PKQop/RxgYNm0R
 +x/TpPr0m9H0dLUEF+4vhzYm/dr3opnhF9M63ZsbtqT6T9+XM+HVk91pTyKvmWeoJTIEyC415i4
 yYQQA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E01AEC000D
X-Rspam-User:
X-Stat-Signature: 85eb5wo6szusdazqjntuup1x3roccfyw
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741778-449876
X-HE-Meta: U2FsdGVkX18TIR3oTq6LyQUOTXtRo3zlttW5RRAYG6b4ekC3jwkwZ2NYCqdSrhVkIH9Nt4/fb+TP6a6iyzUysj/yqcGeL+wJHRJd+DRUGUon0PTpgHHK4L/zAB25O6lnJTujqYGi+PNUOMysb3KwmybJkKo19OFAsrYqZwU0zDWgWSQcrUBFB7cf2DRyJENtrtxJqXUmlgEjosF4OSwwj2rXIqXS7ABlFANpyQz+4IpCwovqqxHYzE6SrtdBKDAL4PBKCDwny8IUV3mgHpSeW7U+jBKNZsL1aT24x+O7dcvvsNJKgXQnb+0fFItKoS+JMfjC2TrZFUJmYNkijPliw7cGgWGtkn3UPCsO/5E5ZFa+R1XPMBNofUmvkEyboYu4JPKELbaHpimfXADrHJA1g9uy0ixQYHm4FV+sYNemNnsrRpPkL9LCIz7DY6Ts0nt8zT650J1Pl5kdNQqIxVUHP1urZ/JUAPglhg5sLFmZ7bIvCFGELW0G/P8tqgi6c1UnrxYVoJe6TZXHctLeq2CHRGQEsSHmzbP1++rA2ELEgy5FeCmgqs0+ohCuyN2HNt9oZKcWXI172urSRXZWobZClVEVGq0wYHQSygDKu5gCCVGPcIrGqjKCKZ6KDOtKCOsKnN3uM12ds6qhuxd+pcDtJ0b7VmrOi2jg4ZmYua2u5hj1f9wP3EIGsM+lx9A9Rzsar3lvYUSUkIi+vNv6DJ2WCDLY4JUsVauo+bPdmly0U2BkoUKoQQXgwZqGC+bLIQKHGZG53RpwYvO/8qQ+rwRDjnXeH1sC2QkSpB723Uh8M95RAYMSUDxSgTAu5j5khk9/YvRZIMTq9fkyyuu8kqLPfOiULDz8WY1WetoaHEC2FkID+wEYS2GVWvJW/cFryVYokGxIokEoWPIm7rBNu7cR07RU5lJvh6qeUcRRlHtO+zzs/xXAqNn6XbyzPLVNlDZmiX8TJIQiC/brJ+DDKP6
 nw4ONtpN
 cOOsX5w1T4JnecqfjbcBUQunLBLh/p5QUfSPxljpTcwCIStgwwnywelpu7sMIkV7TISIDN1IQKf7iAnM849bAT9A9uned/Ge4ZMXMuOUdW7RMnV7oeh6Y6TtcKWI14HHMCt36BpjgqdQdDylsB+i1/HT6EcbZCNio90XnPrhg1uHdlIn7b5QF8ZXnR9BGEvGT63fC0kKxLF4X0RNTa3umL7EOVP3y02oBuZ4UAsHlqKfH71tmfcweuNj2RVVx6sBv8NCFKSzJUeYWNdK/deNUz1eu0zye7H23X8QVDswkRjx+smv2izCUaHWVup656PLTPMkUfU5wFG72XwPJZhtRhN0hce5wmhpp+GsKaX5b/H6rXGPhsryyH2RdbnW+32LLTVs7aCHYLig28C2XhNvO4kFEdY7ovAwV7juot+0RkGyYfbgDk7fTY2ChXdGoPnvt6FUTXX36NdaN8UQgNfJ65c4n1sZSSWWIWdoZQHT7hMWRWzOqnSQTVkeLnGtpw7s498FxqxSzHzXG+4i1q/zasx/Y+LFgbjjILwePsvQJ6pTiiqLc27bNNAZiSaiTTnCWBwVT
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 fs/proc/task_mmu.c      |  6 ++----
 include/linux/hugetlb.h | 16 ++++++++++++++++
 include/linux/mm.h      |  4 ++--
 mm/mempolicy.c          |  2 +-
 4 files changed, 21 insertions(+), 7 deletions(-)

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
index 050d5cdd0dc5e..e3c1926577c0b 100644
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
diff --git a/include/linux/mm.h b/include/linux/mm.h
index d8bafcd927916..864a743c31687 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3205,8 +3205,8 @@ static inline size_t folio_size(const struct folio *folio)
  *    #. If the folio might get mapped in the (near) future (e.g., swapcache,
  *       pagecache, temporary unmapping for migration).
  *    #. If the folio is mapped differently (VM_PFNMAP).
- *    #. If hugetlb page table sharing applies. Callers might want to check
- *       hugetlb_pmd_shared().
+ *    #. If hugetlb page table sharing applies. Callers might want to use
+ *       hugetlb_folio_maybe_mapped_shared().
  *
  * Return: Whether the folio is estimated to be mapped into more than one MM.
  */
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


