Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7855606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9TCSzxz
Received: by kanga.kvack.org (Postfix)
	id BCB926B05D1; Fri,  4 Dec 2026 07:56:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA3796B05D2; Fri,  4 Dec 2026 07:56:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB8BA6B05D3; Fri,  4 Dec 2026 07:56:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 85C106B05D1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:56:00 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 03A6B403DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:59 +0000 (UTC)
X-FDA: 85506298080.08.ED199FB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 26CA4140010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:55:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9TCSzxz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388958;
	b=m3XlCi4qqZldi3+v+gF/k2lWpdZPWLMo+59b5s9Ywm1sBE8yHpTCpL4F+iJpGbg2HFHSNG
	L4PgWy8MPf2gnXeevrW9n19EFfsFKi/s4JdVWiMjzE2RyZzbfhKuUOp6r0act0bx6EI4wT
	YUQ4Ly50WsXOd1kam/l8BV5wsTCqcrA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388958;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3DcSX4n4g0/rKCFOgqMqTZme5qeuQW4mWohudU4oqvA=;
	b=KspXiwsVrq2lBpBxPDYP/s/ZD8A93sUGP96uyfv8WLxS87hn/fz9JS2XlJhtoUjf9UkLDo
	QRdbWHG7W0Zbxa3Yki58+sGlaNBLsx9m7un+0YaJKXkIrsPWRFqWwIC9jPmS2fvqHSLQd/
	nJvz2rseaHWTgAg2dkHrqEUPXyv8f4c=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X9TCSzxz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2944633A7;
	Fri,  4 Dec 2026 12:55:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6841F000CE;
	Fri,  4 Dec 2026 12:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388957;
	bh=3DcSX4n4g0/rKCFOgqMqTZme5qeuQW4mWohudU4oqvA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=X9TCSzxzrcffNg30bgsGzZJmDEOnWMUkBZtWQQGQRZtQO0XPKIYLRsBFTdTCze4DE
	 IGAsNKz3KRiP4lnsbdK9DLuXEPuOemnfvhSKcV7pjW/sAK6xEEjUfsnPGi9lZvBw6Q
	 B+czJhWgHdDonWufGZVUm/ik1q76lfZPKaL6Jyoi01Ne0yOaQ6e+5LEUp182XNkwvq
	 YQ/J66Lw2+/LyTNgLQHkD6fut78jD6tnBF0oVdHb6p+kvQgEBx4ToQGUEOpAm6yEjP
	 yzmQI+DZyK+tBJb7xQ4VZ2rzFI86sTckneeTR2inNKQKeghp0BZ5HrWGXMIT5LF1FC
	 0o4Y8+gvZDeQg==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:09 +0100
Subject: [PATCH v2 18/31] mm: consistently check MMF_UNSTABLE when
 populating in CoW mappings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-18-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11366; i=david@kernel.org;
 h=from:subject:message-id; bh=++IKUHdJDAh9YGGqloHhTCK5EawAPoHpjbBOIobBfjc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjNkGSY4nm3ZVirC0SgQopWk+zOLUVX36Pt42T922
 6Zm3DHuKGVhEONgkBVTZAkKvm/w8uW62mo3PmaYOaxMIEMYuDgFYCKuVQz/HebrHw7re3Y57YAj
 9+LH3Mbb5atKCr4ePxq4wm/P9k8ukowMp4vX7Ipp+7bQa8ZeJa4cgV2Vc6ReT3h2f7Hv/HIn5+R
 X3AA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Queue-Id: 26CA4140010
X-Stat-Signature: 9trzr14cgiti6ib4zrbiwruz166b87fk
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796388957-384312
X-HE-Meta: U2FsdGVkX19Qtb2YiwttX1UsArOHRgmo55rr3kYkoJsi4T3MI5DHAgUKnw4h/VlrAtIHNE7cITgSkOKj8bAM3NcVnMLf9DrK9FTihkeUp5YycBE7eSTWPG5KXngCjUXM/dVW5d0TdyNB3k1L2Oeu62BNo5HdZHjztF5aBYygIlXb/cSDGNROuP1d+13kVI8J3XK81nNFqixWlKiIe1wuiUmFnObukU4sc46EtFbjyzguojg2GofnARqz+prrFmhAdBfcUM7l+notR31NboeqHdQh4UfwtjzT9dQrSlFAV2kmqTQeV4H0CRSDsM3hIXdRgidhDpu2bgZOLI5QVkgHChaZ0qrsXWMKFHfikMsvf6crViXUOOOZ5EySovW/8zElqy1MnzbqmB34aaBmW3C/A6KJNEBjUjCF+WSgDHefF7AyH0MG5lrpQG9MCv/QRrsjNGLa10GERcgj3iu6ubp8+1kGrc7k1Uzo0r9osrxdgmi8CfjYMtQ7UhnhxpNV5P27/kzDb5agA+F5Giq6HOGtgymbhh9mBn6rCNSd8a8CX0cVqT1Msa4k5J9DM7ASToVT9tN9pJjJC7/W5+BwVnx4mXspbsgdWJZNWlqgUbHbt4mcuHFv4h42PBz6Kj9jqy2Qai7g2xTgxhT5dCjZjZQqVq65hhkd6L6oHe5oMkRH6ucoDyHjlO6xME5+sTgNDIaaKp1u99LJ8b9phtEEH3S7JvwMlsWh577WiveXCmbmE8NX2QzY4XXdzRRQ3oauQCWNiagOe4k3M9XmC77cC9jIXtQV6e7a5fXKv/VzjDhQhJKmCns8sPI9AXeCeMRdVO/C4paWeP5/+jMsAPw6EprkDIXznjNVvIKPb2h9vZHYEErfnRH5jSkM+/RVBDLOTOHEK/XOQ3T+HRTyngUwhA1RE/KBHzpsPiUH/XPYnaqVucsYvcb3WEJg3OeGpV4HdFiHL7YvWYWXUkty/FODctn
 Kl4bLwBl
 NTpu+D+kw5z56g4+BeFyHuT757XzbI5LpH9p0CW6yX1WeVkrpXQnMZ/IZmA0B23ARKr//kWuis8mdanHkcL5F0+nfhYZ2kTdrwTgQy1I+aF0jzJmTkEsVWO2B5Nlm5zhlZmQo5U5QEflKwI/YCMzIO3NYllJDhMBJ+cj0/qVxViiryzu8YTnWrJVPX6UwHXj2ebw2PTt/kEu8zO+t7RJ4F/2cLLBOe09uL6/HRcWy9ynqOTAcrDAaxhIVcZyatTgV4BKg/F/u1iPinxwEbPvLWIDQxFNxfTExfJvd1bvRjiYuqsYmDSiJV6oH/8wwE+GbGcYyAVS0oVqAeEdiy5WcN3EDe3He+YHxTneLn/7XsLOOCGB8n3BZt22WK2ubp+5ID2MawHh4W7AscDwYGfhhuaZOmWZKpCVTFQrndQ2Mj7iWhkH+J6Muu1sPmLEw2s3ytFGMO+pKIykNkQx4+G8Es22KhjQzfcJrXeGvqo4f26+0d4bN8U9WF/XC9wrji83r7pnvdTE+1R3Ms38RyRck41PBl/ehQFeceLAVrnHwjcc+8YzpYsgcpnaK+18S66+2YPW7AJHPdrBbxzryEkfwHdGROdVnD9sOcx71JUXymhk8x1Dn5ZabfNREFMC+ry33jfGuME1S8GhYqbyjpQa36o8/n/XXcHfCKL+aYpYPffewwMc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OOM reaper and process_mrelease() zap private mappings of a target
MM, including CoW'ed anonymous folios. Re-populating these page table
entries is bad: it will look like a memory corruption to anybody still
accessing the MM. For example, a read fault could map a pagecache folio
where the process previously mapped a CoW'ed anon folio.

We must consistently disallow populating page table entries in CoW
mappings if MMF_UNSTABLE is set, and we must check under the page table
lock.

We are still missing checks when populating empty page table entries
in CoW mappings in:
- filemap_map_pages() (fault-around)
- do_set_pmd() (fault-around, MADV_COLLAPSE)
- the vmf_insert_*() helpers (fs DAX, drivers)
- UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE

Let's fix it by adding these checks. To avoid duplicating code, add
vma_may_populate_pgtable() and document it properly. Also extend the
documentation of check_stable_address_space().

Also fix the check in finish_fault(), which must really happen under the
page table lock to handle races with the OOM reaping correctly.

After reaping, populating page table entries in CoW mappings now
consistently fails (e.g., with SIGBUS or -EFAULT).

At some point we should probably consistently just use
vma_may_populate_pgtable() when populating; also, we can think about
checking for the existence of an anon_vma instead of checking for CoW
mappings. We should also make __oom_reap_task_mm() check for
vma_is_cow_mapping() instead.

This has low urgency, as the target MM is about to go away anyway. No
need to CC stable.

Fixes: aac453635549 ("mm, oom: introduce oom reaper")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/oom.h | 48 ++++++++++++++++++++++++++++++++++++++----------
 mm/filemap.c        |  9 +++++++++
 mm/huge_memory.c    | 14 ++++++++++++++
 mm/memory.c         | 30 ++++++++++++++++++++----------
 mm/userfaultfd.c    | 22 ++++++++++++++++++++++
 5 files changed, 103 insertions(+), 20 deletions(-)

diff --git a/include/linux/oom.h b/include/linux/oom.h
index 00da05d227e66..a3c16565160a5 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -76,18 +76,28 @@ static inline bool tsk_is_oom_victim(struct task_struct * tsk)
 	return tsk->signal->oom_mm;
 }
 
-/*
- * Checks whether a page fault on the given mm is still reliable.
- * This is no longer true if the oom reaper started to reap the
- * address space which is reflected by MMF_UNSTABLE flag set in
- * the mm. At that moment any !shared mapping would lose the content
- * and could cause a memory corruption (zero pages instead of the
- * original content).
+/**
+ * check_stable_address_space - check whether the address space of an mm is
+ *				still stable
+ * @mm: the mm to check
+ *
+ * Checks whether a page fault on the given mm is still reliable. This is no
+ * longer true once the OOM reaper or process_mrelease() started reaping the
+ * address space, which is reflected by MMF_UNSTABLE being set in the mm. At
+ * that moment, any CoW mapping might have lost content, and populating an
+ * empty page table entry could cause memory corruption (for example, zero
+ * pages instead of the original content).
+ *
+ * Before populating an empty page table entry, use
+ * vma_may_populate_pgtable(), which performs this check only for CoW
+ * mappings. Call this function directly only where the mapping is guaranteed
+ * to be a CoW mapping, such as a private anonymous mapping, or where the
+ * check does not relate to a specific mapping.
  *
- * User should call this before establishing a page table entry for
- * a !shared mapping and under the proper page table lock.
+ * When populating a page table entry, call this under the page table lock,
+ * after checking that the entry is empty and before populating it.
  *
- * Return 0 when the PF is safe VM_FAULT_SIGBUS otherwise.
+ * Return: 0 if the address space is stable, VM_FAULT_SIGBUS otherwise.
  */
 static inline vm_fault_t check_stable_address_space(struct mm_struct *mm)
 {
@@ -96,6 +106,24 @@ static inline vm_fault_t check_stable_address_space(struct mm_struct *mm)
 	return 0;
 }
 
+/**
+ * vma_may_populate_pgtable - check whether empty page table entries may be
+ *			      populated
+ * @vma: the VMA to check
+ *
+ * Like check_stable_address_space(), but only performs the check for CoW
+ * mappings, as only these may have lost CoW'ed anonymous folios.
+ *
+ * Return: true if the empty page table entries may be populated, false
+ * otherwise.
+ */
+static inline bool vma_may_populate_pgtable(struct vm_area_struct *vma)
+{
+	if (!vma_is_cow_mapping(vma))
+		return true;
+	return !check_stable_address_space(vma->vm_mm);
+}
+
 long oom_badness(struct task_struct *p,
 		unsigned long totalpages);
 
diff --git a/mm/filemap.c b/mm/filemap.c
index 5807271a7f668..97a43f7750442 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -49,6 +49,7 @@
 #include <linux/sched/mm.h>
 #include <linux/sysctl.h>
 #include <linux/pgalloc.h>
+#include <linux/oom.h>
 
 #include <asm/tlbflush.h>
 #include "internal.h"
@@ -3971,6 +3972,14 @@ vm_fault_t filemap_map_pages(struct vm_fault *vmf,
 		goto out;
 	}
 
+	if (unlikely(!vma_may_populate_pgtable(vma))) {
+		ret = VM_FAULT_SIGBUS;
+		pte_unmap_unlock(vmf->pte, vmf->ptl);
+		folio_unlock(folio);
+		folio_put(folio);
+		goto out;
+	}
+
 	folio_type = mm_counter_file(folio);
 	do {
 		unsigned long end;
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 1b8e90624299d..5cc21030aa6c1 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1665,6 +1665,11 @@ static vm_fault_t insert_pmd(struct vm_area_struct *vma, unsigned long addr,
 		goto out_unlock;
 	}
 
+	if (!vma_may_populate_pgtable(vma)) {
+		ret = VM_FAULT_SIGBUS;
+		goto out_unlock;
+	}
+
 	if (fop.is_folio) {
 		entry = folio_mk_pmd(fop.folio, vma->vm_page_prot);
 
@@ -1805,6 +1810,11 @@ static vm_fault_t insert_pud(struct vm_area_struct *vma, unsigned long addr,
 		goto out_unlock;
 	}
 
+	if (!vma_may_populate_pgtable(vma)) {
+		ret = VM_FAULT_SIGBUS;
+		goto out_unlock;
+	}
+
 	if (fop.is_folio) {
 		entry = folio_mk_pud(fop.folio, vma->vm_page_prot);
 
@@ -3023,6 +3033,10 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		err = -EAGAIN;
 		goto unlock_ptls;
 	}
+	if (!vma_may_populate_pgtable(dst_vma)) {
+		err = -EFAULT;
+		goto unlock_ptls;
+	}
 	if (src_folio) {
 		if (folio_maybe_dma_pinned(src_folio) ||
 		    !PageAnonExclusive(&src_folio->page)) {
diff --git a/mm/memory.c b/mm/memory.c
index ec98704eb2202..1ee9ed248e0ed 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -2531,6 +2531,9 @@ static int insert_page_into_pte_locked(struct vm_area_struct *vma, pte_t *pte,
 		return 0;
 	}
 
+	if (!vma_may_populate_pgtable(vma))
+		return -EFAULT;
+
 	/* Ok, finally just insert the thing.. */
 	pteval = mk_pte(page, prot);
 	if (unlikely(is_zero_folio(folio))) {
@@ -2926,6 +2929,7 @@ static vm_fault_t insert_pfn(struct vm_area_struct *vma, unsigned long addr,
 			unsigned long pfn, pgprot_t prot)
 {
 	struct mm_struct *mm = vma->vm_mm;
+	vm_fault_t ret = VM_FAULT_NOPAGE;
 	pte_t *pte, entry;
 	spinlock_t *ptl;
 	int err;
@@ -2940,6 +2944,11 @@ static vm_fault_t insert_pfn(struct vm_area_struct *vma, unsigned long addr,
 	if (!pte_none(entry))
 		goto out_unlock;
 
+	if (!vma_may_populate_pgtable(vma)) {
+		ret = VM_FAULT_SIGBUS;
+		goto out_unlock;
+	}
+
 	/* Ok, finally just insert the thing.. */
 	entry = pte_mkspecial(pfn_pte(pfn, prot));
 
@@ -2948,7 +2957,7 @@ static vm_fault_t insert_pfn(struct vm_area_struct *vma, unsigned long addr,
 
 out_unlock:
 	pte_unmap_unlock(pte, ptl);
-	return VM_FAULT_NOPAGE;
+	return ret;
 }
 
 /**
@@ -5839,6 +5848,11 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (unlikely(!pmd_none(*vmf->pmd)))
 		goto out;
 
+	if (!vma_may_populate_pgtable(vma)) {
+		ret = VM_FAULT_SIGBUS;
+		goto out;
+	}
+
 	flush_icache_pages(vma, page, HPAGE_PMD_NR);
 
 	entry = folio_mk_pmd(folio, vma->vm_page_prot);
@@ -5975,15 +5989,6 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 		page = vmf->page;
 
 	folio = page_folio(page);
-	/*
-	 * check even for read faults because we might have lost our CoWed
-	 * page
-	 */
-	if (!(vma->vm_flags & VM_SHARED)) {
-		ret = check_stable_address_space(vma->vm_mm);
-		if (ret)
-			return ret;
-	}
 
 	/* A poisoned page must take its own fault */
 	if (folio_contain_hwpoisoned_page(folio))
@@ -6067,6 +6072,11 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 		goto fallback;
 	}
 
+	if (!vma_may_populate_pgtable(vma)) {
+		ret = VM_FAULT_SIGBUS;
+		goto unlock;
+	}
+
 	if (!is_cow && unlikely(folio_ref_count_over_limit(folio))) {
 		ret = VM_FAULT_SIGBUS;
 		goto unlock;
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index af94600086213..4bcf18a2188b5 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -32,6 +32,7 @@
 #include <linux/uio.h>
 #include <linux/file.h>
 #include <linux/cleanup.h>
+#include <linux/oom.h>
 #include <asm/tlbflush.h>
 #include <asm/tlb.h>
 #include "internal.h"
@@ -372,6 +373,11 @@ static int mfill_atomic_install_pte(pmd_t *dst_pmd,
 	if (!pte_none(dst_ptep) && !pte_is_uffd_marker(dst_ptep))
 		goto out_unlock;
 
+	if (!vma_may_populate_pgtable(dst_vma)) {
+		ret = -EFAULT;
+		goto out_unlock;
+	}
+
 	if (page_in_cache) {
 		if (unlikely(folio_ref_count_over_limit(folio))) {
 			ret = -ENOMEM;
@@ -653,6 +659,10 @@ static int mfill_atomic_pte_zeropage(struct mfill_state *state)
 	ret = -EEXIST;
 	if (!pte_none(ptep_get(dst_pte)))
 		goto out_unlock;
+	if (!vma_may_populate_pgtable(dst_vma)) {
+		ret = -EFAULT;
+		goto out_unlock;
+	}
 	set_pte_at(dst_vma->vm_mm, dst_addr, dst_pte, _dst_pte);
 	/* No need to invalidate - it was non-present before */
 	update_mmu_cache(dst_vma, dst_addr, dst_pte);
@@ -1288,6 +1298,10 @@ static long move_present_ptes(struct mm_struct *mm,
 		err = -EAGAIN;
 		goto out;
 	}
+	if (!vma_may_populate_pgtable(dst_vma)) {
+		err = -EFAULT;
+		goto out;
+	}
 	if (folio_test_large(src_folio) ||
 	    folio_maybe_dma_pinned(src_folio) ||
 	    !PageAnonExclusive(&src_folio->page)) {
@@ -1377,6 +1391,10 @@ static int move_swap_pte(struct mm_struct *mm, struct vm_area_struct *dst_vma,
 		double_pt_unlock(dst_ptl, src_ptl);
 		return -EAGAIN;
 	}
+	if (!vma_may_populate_pgtable(dst_vma)) {
+		double_pt_unlock(dst_ptl, src_ptl);
+		return -EFAULT;
+	}
 
 	/*
 	 * The src_folio resides in the swapcache, requiring an update to its
@@ -1433,6 +1451,10 @@ static int move_zeropage_pte(struct mm_struct *mm,
 		double_pt_unlock(dst_ptl, src_ptl);
 		return -EAGAIN;
 	}
+	if (!vma_may_populate_pgtable(dst_vma)) {
+		double_pt_unlock(dst_ptl, src_ptl);
+		return -EFAULT;
+	}
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));

-- 
2.56.1


