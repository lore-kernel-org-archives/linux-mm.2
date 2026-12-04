Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36EE7606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWRX+vie
Received: by kanga.kvack.org (Postfix)
	id 0C9626B05C5; Fri,  4 Dec 2026 07:53:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A1596B05C6; Fri,  4 Dec 2026 07:53:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF8E96B05C7; Fri,  4 Dec 2026 07:53:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C82B96B05C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:53:18 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 57BE3C03BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:14 +0000 (UTC)
X-FDA: 85506291108.17.2000316
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 97BD6C000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:53:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KWRX+vie;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388792;
	b=4Nr+ZVtcrpuFFCZ7EovvDEv/6DIgFmFEiUkLpRhPHzYGwGCSdHmUy6pKFpSmIdakapQtRK
	CxbgFo5508kDVO5hm3ko9GGBHLFnxZC1+FIBFlxeX9n8HjOGIcs3rcAmAuX2pYPpHZWunp
	hamFtrfCd61NvSber9C2UKSj9sKM00A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IBI/pbng2VlB+tZYF3B2s7hk4qewIooiUOdtw1DSxqk=;
	b=tDEHlsGxncTRX7p5RwqhfiJv2vIATJbrpwfD70AR5cslu+C7e1JO93xEPBdyuhoPjsodfA
	ni9TAW2G/1JDp4QP69r5zJp9bXREwcw8P6OEp5SJz41jh9neMPMHon/yXXJnmga/xyKwZD
	5I575R4kmlGzGRHarp2oXneIHvrMyDQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KWRX+vie;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF9DB45FB1;
	Fri,  4 Dec 2026 12:53:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4F01F00936;
	Fri,  4 Dec 2026 12:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388791;
	bh=IBI/pbng2VlB+tZYF3B2s7hk4qewIooiUOdtw1DSxqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KWRX+viegQUr3lHPgaAIhzN1luufHl67ADfTqMQ6jx6WLz0Ot+eQ0HQLk05enAgbk
	 IP6315bIx1a/YxGWJZ+yFYTHU1ZAYXttWCQwa1VhLNgoJG2F8QKMrRJHvez+zgmcg7
	 ueQGFX8AVsEtB01p8qZn0Mi3HZiXi7bsdbVeYmD4caHYlM3JrIxtt+4+ImQXC1ScuL
	 7pZugqg3jFsUJEbss1wfvqQPi7w8vlIYMLhNckp5wadrhtVKLWOlfdkeIyV1aDffrN
	 qw83Sqz4vrUWizu19wCI7LGPPrTrKdIf1laF/KTaj8VD58prKsle5W/ofMiO7L2ZHs
	 aFoR7PPzixP8g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:00 +0100
Subject: [PATCH v2 09/31] mm/khugepaged: check for uffd outside the i_pages
 lock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-9-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5590; i=david@kernel.org;
 h=from:subject:message-id; bh=I8XQzIf7PnPpT1b/VW5yDnlbxaTJBnpQRwZrcXeWryo=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv1z2VbKErrkymuju2HL0kWTX1ozXLO7yPgk99+Li
 uqpRx4zdpSyMIhxMMiKKbIEBd83ePlyXW21Gx8zzBxWJpAhDFycAjARJ32G32wtTpoJhzVVDuw7
 vuz8o4Lj928F+p9dcLVx7SLmOUys/mEM/xMXizwNW6Vo2VC2N+nHHccz97UTHoRbaTLpVee/zDf
 ewA8A
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 97BD6C000E
X-Stat-Signature: oj7qn5bcdidfpenjgt74yxybfn1jatrf
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388792-408976
X-HE-Meta: U2FsdGVkX1+CJg3Ok5zeZd/wnM6VvYeey/rWGNU3NGMQKUA+mG2BFTA0iMqFcDQmYVxqhu81N+wRgDNMkz1lg+zSgtJa/b4MG892o/kVjsKMK0Vmrb5k40VFN9nsPXGpNUq8n2RRL37ZuDRG7c9tpc8/Rt3UqnN9DBFq5EgXpeUxUQS6SE8xrkK7PRqGatVEz21ZeOjweGFGt5fERlNxUnECgKshXZlAroqmaeOgasW5CqcGw5G0pAQRUU/M96MMr+4sRWCa1H+nmqYRQ1zEu6IQNO4ZSmsxyIgdR4x5GNIlL93GHb3f2L8MVvyjQT/A8hNa400bfbHy366Bpy+0DimtuwWKCqVaRcpKHWWLdHMlY3cUCEMiqohjKCGFUGz9i3JhMkEhBlelcSg8T0aYmP71Qn5EiS/Olv2uqNJxhub2yU1M4uXwOnUPhyLIg9o8ENOAFWv464jZMUwHOCU3RHvSnm1oMClM42TE1EV+GzkLj2yPpcB28XG5umlAVNvcsEmQQGuqZ7JAxRuVsTSa/R8BMimL4ltdBe7fEr5nGqiLK0TIbxpYAcANchNrrpunJPIWX8qthIeyY67p9wCeKd5r368L343zs4nJS3cHBtGmsKs308PO2WY/dVDom5dv5mKjDPEPRMcjrX+Hbu1sBn5eIXJ2iw05rze5Z9Cbn5FVsKApxR0+wuvfKkOsrBsKKjCGAGLL4Sk0kx+YFMlY8MINHBAy6mE0tTNSmrQa6I2+GvuqhJYOx1qCimyU2llyQOkyLbQzVG85nwCzI2bEsCXK2WeX2zMsfd7CY0T64EAnV/YLuBM0Y9R0isuR2vRDU/nJYjgLBExzuDsPor0s2Jwg8Gu6+iuoMyZAugGsX1DQWLFoNG//bkSgt6Mi0F8Rpu3SwBZVSQwvwWmCQOkRRXxJMTNjDp33eun9U9P5jm04jpp2jDhRKFtqnZprJnWDGz0HJpNEAXg+Xx+To+c
 8GnTy0Av
 lH1bOJMjG1SGZzErK5y2o6xJmCjivVCx85dCmLRjwmL3VMEW3Ss64cSCTAE3hZQoKHJC5o+zgRJQXT8AV3fmaOej7ODIbHlTxHdr2VbkUXWPnQwSns7Qk/ZFzZ5tZnZsu+WZLbDwiWpLWa5erb2ZBihErH5JWEI/jy0ajCSJfSySycGZzhswfytTus872WlqAlAFD/s61Y0DjbZ9XUP6l+ck9r7r0DCjG3SLNKfUhYU3+j7ksDIKvtq4uJy0aj0dRjfDorlHiDpKB3IGXUqw9iCe4ZQjS54JirAND1E3xnkCVrUiSP2/TaSlnt95BLsSUvnZw9GIujj57MCCdjEVKGAb8aAWjYe+c2bG1sGVnHVQNZfTJXlpiW+rzXu8q95DWDrlJdh76J1VHTbN+kIXJ/oyLCwz1+8Gi3zpf+YWz8ExRutGy/SsJ+YzIKh8c45vFDYcYz4WfPBKrGmtzwzhqjmT73xnBhp8Wp1kKVrF4Mx7Eh6cZCXwOsM38NIgrQEzyJDHrpMu0IdnYZ+yDbE0ht/FS/dGD+05nW0g5+zWdVu8IpPXZ5EYgxeIGYtSQyL0V4oNyfzskprdnJWqWlnRs1FaKwmQjv6//xcjgube2xof4njkI3U86QiJPbpLQMaptscwJBCxzyI9O/xi1OSW2nRvA6l5gbxSOU1i02cfhp/mfdOs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

collapse_file() walks the VMAs mapping a shmem range to check for UFFD
missing registrations before filling holes. It does this with the
i_pages lock held and interrupts disabled.

Consequently, a large number of mappings can cause excessive interrupt
latency.

Let's fix it by moving the walk before taking the i_pages lock. Hold
i_mmap_rwsem for read until the retry entries are stored, and take it for
write when registering UFFD missing mode on a file-backed VMA. This
prevents new missing-mode registrations between checking the VMAs and
installing the retry entries.

Move hole counting and retry-entry insertion into
collapse_file_mark_holes().

Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
inclusive last index. Otherwise, a UFFD missing-mode registration
immediately beyond the collapse range can incorrectly prevent collapse.

This has medium urgency, as unprivileged users can trigger it.

Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c  | 61 ++++++++++++++++++++++++++++++++------------------------
 mm/userfaultfd.c | 12 +++++++++++
 2 files changed, 47 insertions(+), 26 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 83471396bd996..1c439b88879d3 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2233,6 +2233,25 @@ static void retract_page_tables(struct address_space *mapping, pgoff_t pgoff)
 	i_mmap_unlock_read(mapping);
 }
 
+static int collapse_file_mark_holes(struct xa_state *xas,
+		pgoff_t start, pgoff_t end)
+{
+	pgoff_t index;
+	int nr_none = 0;
+
+	xas_set(xas, start);
+	for (index = start; index < end; index++) {
+		if (xas_next(xas))
+			continue;
+		xas_store(xas, XA_RETRY_ENTRY);
+		if (xas_error(xas))
+			return xas_error(xas);
+		nr_none++;
+	}
+
+	return nr_none;
+}
+
 /**
  * collapse_file - collapse filemap/tmpfs/shmem pages into huge one.
  *
@@ -2248,8 +2267,8 @@ static void retract_page_tables(struct address_space *mapping, pgoff_t pgoff)
  *    + swap/gup in pages if necessary;
  *  - copy data to new page
  *  - handle shmem holes
- *    + re-validate that holes weren't filled by someone else
  *    + check for userfaultfd
+ *    + re-validate that holes weren't filled by someone else
  *  - finalize updates to the page cache;
  *  - if replacing succeeds:
  *    + unlock huge page;
@@ -2556,27 +2575,9 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 
 	if (nr_none) {
 		struct vm_area_struct *vma;
-		int nr_none_check = 0;
+		int nr_none_check;
 
 		i_mmap_lock_read(mapping);
-		xas_lock_irq(&xas);
-
-		xas_set(&xas, start);
-		for (index = start; index < end; index++) {
-			if (!xas_next(&xas)) {
-				xas_store(&xas, XA_RETRY_ENTRY);
-				if (xas_error(&xas)) {
-					result = SCAN_STORE_FAILED;
-					goto immap_locked;
-				}
-				nr_none_check++;
-			}
-		}
-
-		if (nr_none != nr_none_check) {
-			result = SCAN_PAGE_FILLED;
-			goto immap_locked;
-		}
 
 		/*
 		 * If userspace observed a missing page in a VMA with
@@ -2587,19 +2588,27 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 		 * guarantees that the kernel doesn't fill a missing
 		 * page with a zero page, so they don't matter here.
 		 *
-		 * Any userfaultfds registered after this point will
-		 * not be able to observe any missing pages due to the
-		 * previously inserted retry entries.
+		 * i_mmap_rwsem syncs against concurrent userfaultfd MISSING
+		 * registration in userfaultfd_set_ctx(). We replace holes with
+		 * retry entries before dropping i_mmap_rwsem, so later
+		 * registrations cannot observe missing pages.
 		 */
-		mapping_rmap_tree_foreach(vma, mapping, start, end) {
+		mapping_rmap_tree_foreach(vma, mapping, start, end - 1) {
 			if (userfaultfd_missing(vma)) {
+				i_mmap_unlock_read(mapping);
 				result = SCAN_EXCEED_NONE_PTE;
-				goto immap_locked;
+				goto rollback;
 			}
+			cond_resched();
 		}
 
-immap_locked:
+		xas_lock_irq(&xas);
+		nr_none_check = collapse_file_mark_holes(&xas, start, end);
 		i_mmap_unlock_read(mapping);
+		if (nr_none_check < 0)
+			result = SCAN_STORE_FAILED;
+		else if (nr_none != nr_none_check)
+			result = SCAN_PAGE_FILLED;
 		if (result != SCAN_SUCCEED) {
 			xas_set(&xas, start);
 			for (index = start; index < end; index++) {
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index d7a9ca70fb954..af94600086213 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -2194,10 +2194,22 @@ static void userfaultfd_set_ctx(struct vm_area_struct *vma,
 				struct userfaultfd_ctx *ctx,
 				vm_flags_t vm_flags)
 {
+	struct address_space *mapping = NULL;
+
 	vma_start_write(vma);
+
+	/* Sync with collapse_file() scanning for VM_UFFD_MISSING VMAs. */
+	if (vma->vm_file && (vm_flags & VM_UFFD_MISSING)) {
+		mapping = vma->vm_file->f_mapping;
+		i_mmap_lock_write(mapping);
+	}
+
 	vma->vm_userfaultfd_ctx = (struct vm_userfaultfd_ctx){ctx};
 	userfaultfd_set_vm_flags(vma,
 				 (vma->vm_flags & ~__VM_UFFD_FLAGS) | vm_flags);
+
+	if (mapping)
+		i_mmap_unlock_write(mapping);
 }
 
 static void userfaultfd_reset_ctx(struct vm_area_struct *vma)

-- 
2.56.1


