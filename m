Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16EFD606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P87Vy4M1
Received: by kanga.kvack.org (Postfix)
	id 29A7E6B05BC; Fri,  4 Dec 2026 07:51:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24BC06B05BD; Fri,  4 Dec 2026 07:51:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1399C6B05BE; Fri,  4 Dec 2026 07:51:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E08EC6B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:51:25 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 77E331C3B08
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:25 +0000 (UTC)
X-FDA: 85506286530.06.C55F6FD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id A60F54000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:51:23 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P87Vy4M1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388683;
	b=FSznyOXhw8tCn/4V+/uh7micqHFuLI85p9IO7tdEHKb0GE370zlvZitcTvIyT66QCofAMC
	S75QBqT9KXiMKLSASBAZafvdAhfIcQ0+TSvnWvmFBgLJJOH2pfGIhQc6ZN0twVlpBozSqM
	YVUYfhkjRhVxKqjA8kjnHUfD/nTfl7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vw6tgoqLl9dcfvhegXK+X16GmPg6kDM2KzsAMnu4enE=;
	b=XmJ33+1wLn4+xVLv/lc3aVLDZEptgpM9lkfpH7/L/30swe5CuvefRBZX8cpp7WKEnuII8p
	rN37Hg01Up90xdLZuWh/iih/MpgfhXgZEinLN68QnUCmOzVzRv77UqneWHOmp9rzvmw4S3
	6n8Zg9jGOzRjq5DH/j1vjOzv84EWGUs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P87Vy4M1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0B432629A7;
	Fri,  4 Dec 2026 12:51:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF7911F0093A;
	Fri,  4 Dec 2026 12:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388682;
	bh=Vw6tgoqLl9dcfvhegXK+X16GmPg6kDM2KzsAMnu4enE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P87Vy4M1OJzmqAyRIscFwhf0YzADoHgMMIbTkAiH8ros521FdTjb1ZwH5Pl1nTLm+
	 lab4aHYIdFtZFZlPFEy9m20N2lXOLcNJ4vc+iDCbQwuy+JfVAHurgKqJUmXG4vF/Yq
	 NslFKdVuiLVWlwRluAxMnVRj+Aar62+92O+2y3Be9JaE0tDNvS0GemC6RG7dldJroD
	 zs6W/U0WixUR7QdLGrMjXFQ9yLUmcwHCLdtDHurX7Acc2IQJBDrCxYfnvo/7dTk8be
	 s8Owvl8hRfaWLcRMjSnrfzYmjmpvQffKyBvaS/P8j/PKuURYnM0MYjXXln8NtOO0GQ
	 x7PCa6+kyNd9g==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:54 +0100
Subject: [PATCH v2 03/31] mm/shmem: reject userfaultfd fills during hole
 punch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-3-9aad65727632@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4944; i=david@kernel.org;
 h=from:subject:message-id; bh=s9t+vzFBr4LD9VuRgUwmKMKgPx2wsQsQ6cqkyZcqjOQ=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv2b4MSlUMlx+87BuqZYUf2bs053zdj4o1qDK9r2z
 13f7l1qHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEwk7DQjw0OTyiN3fZSOMifW
 snO/cPxrMCdBNWt6STDXecvQwIoLYQz/SzUOJ8Tl+m5TZVq78KBMnEf0ogfvJkf6PZvB3fJztUU
 NMwA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: kfubtz8cism7q7zc9f6mjgm8htabbmnj
X-Rspamd-Queue-Id: A60F54000B
X-HE-Tag: 1796388683-241387
X-HE-Meta: U2FsdGVkX193RWddRv2P0fSz442IoaSNf0hAlIHiGFtKCm76dIPi96icFRYSGHwYUgt9fDR/uJlqbkrJLf5D4UI+oUFb25Y/MaCryTpMEcVx1GKeW1kQWn8ktMqhHtVDrCclcmWCR/kruHaIoUSEaWvTLJQ+KVUzbj1JrP6vg27lh2W9NWGjVuj/9GCmGExzSlsuC6P92LP6cEsh5mG5QJt5+PqtCSX4NSg6pADvBGF2XVzODmtBilyc1XIsj85T/gCBLXSI7mr66FD3oUag4/VhdUDA8r8kWYlRL4h/uBnxZprbibs1ObNjqFsLrQfaFjWSMBnA0pQcwKfcg/FSwkLjcW1n6x7zcxhlEZuUzWnL5qigMn+p91g7PT2xZr1mENzbYj4fmJ3AZfkcHttfEQ5uTj2p2Wx+x8tlbIJ4F5JxfLNRxFWyEagJeZ04Nv/uNb88oQRFsY6AiPlElPw7/hJQUjf/hILrs+hl5OS5hv0cebp49GTb4Wwbw8D53mMsL2WC/IOcgZ/2e2BAtP2Dov/a/7SScryTY2HMSHZShVVHgRfbQvcr9yKJlM8ZD5d/IkdPb0qaJbY6JYVEftg7+O2cIh5rw4KyvcTMF7S+75j99jiOatbPazk386UcTDdKkHqOchg6pBVAAPb7Rx4b/D9/g13FSkqosNdCC/h4MOdoUBfsIYNjb/B4gnPJulcWm0+BBz2rOJs7gEQgu3IEEyr2Gk0FPiCNDsQN/t7Q4E44RcWJd8uHGL3RN9bSuU2vxHkdO8EJq9va4H+3cAt/ZtA33QI8yu56JZmZzY0/oSDBK6bAY56yBfjpVkqNk5JgbVeulBxTVtD4PMg4JFVphunL/D7foU9qXBvc/3Iw62/muSsFDxRvJ3mLJMxzMMMXYgKgoFFqliKSKIFZc6eyUNnb3PhHE4VPdpx2YHsovhy3MYX60cWllzLneFONfp/IeukrocaSkG7HR7vAc75
 j1HzWR3X
 6S5zMx2LnHaod+OR/6iquMqXJepk93SYIKWSL7D34l1RUqXhLtP1yqUjB/lNnpv29smKzOoFyL3ysk6b9cuz774EQFTg6ItLvnQvjk1AQM0earlv7ikk1FSHTwdD+aZevkkv1idKeW22+i2dAsQSX/oJVcGXBSOVa60EjtHJKaNA5xKyH9oOYPe9BL0otAfbZ8U5eH0Xw4t9JFv0Tyhy3X6MvfhhMs/KSdC7JLdqmVgC7JhWvyy5ZtZfonnsF902+CC/tP2exwk/1Jn+MeoDpvn2exwstztZwHw4X+Pwjh04cXInIHMjmgueO634jrYBJnpfUN0M+A9MQf8XNSgHvPewXOqgLwzvf8H2sb/W8nBGqmnBsi0E52lMSYm795tlodsDlAE3iLEXXHmtWlBoqCK6MBQya4X/dG2tUGhwxAXryZPSM2tYtBiTMhV0qUDEhqGlUpDn7jqQwn4taZZYZvhpPKKV9m0kMJUd8ywv7dOsYgjcbdiApPZe3+wxhQ3tGZx+Tu//9GZVtabE82Tw4m2i/fVh8UoNuqrAMWKVcbP6HOOeHG4kjkhVsatjD4CVcIs3RIvaT/ZT15QeMylG3wkM8zioAgmzAR0FeJNik5EO9EWpGGU+pYLebBMIOnUmLXg/mDUXCew3D+Q1UT6jC2Zvm57cI+z8prsCIBdIStVNEAJE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While punching a shmem/tmpfs hole, regular page faults in the range wait
for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
repeatedly walk the file's VMAs to unmap these pages, while holding
i_rwsem.

Consequently, punching a hole can become very slow if userfaultfd keeps
filling the range, blocking other writers. Any user that can read the
file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.

Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
return -EAGAIN when faults in the range are blocked, so user space can
retry, instead of waiting in the uffd code.

Returning -EAGAIN simplifies the implementation. These ioctls already
return -EAGAIN, including before making any progress: for example,
UFFDIO_CONTINUE can encounter this when khugepaged removes a shmem page
table concurrently.

QEMU, for example, prevents concurrent RAM discards and page placement
during incoming postcopy entirely. Applications that allow concurrent
hole punching and do not handle -EAGAIN could be affected, although
existing races would already require proper -EAGAIN handling.

The existing uffd code already handles partial progress and wakes
resolved faults properly.

Share the range check with shmem_falloc_wait() and preserve -EAGAIN from
the filesystem in the UFFDIO_CONTINUE path.

This has medium urgency, as unprivileged users can make a hole punch,
and writers of the file, stall for minutes.

Fixes: 4c27fe4c4c84 ("userfaultfd: shmem: add shmem_mcopy_atomic_pte for userfaultfd support")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c       | 33 +++++++++++++++++++++++++++++----
 mm/userfaultfd.c |  3 +++
 2 files changed, 32 insertions(+), 4 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index a302ec07b36fd..7dfef65cfdbc4 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2973,6 +2973,15 @@ static int synchronous_wake_function(wait_queue_entry_t *wait,
 	return ret;
 }
 
+static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+{
+	struct shmem_falloc *falloc = inode->i_private;
+
+	lockdep_assert_held(&inode->i_lock);
+	return falloc && falloc->waitq &&
+	       pgoff >= falloc->start && pgoff < falloc->next;
+}
+
 /*
  * Trinity finds that probing a hole which tmpfs is punching can
  * prevent the hole-punch from ever completing: which in turn
@@ -2998,10 +3007,7 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 
 	spin_lock(&inode->i_lock);
 	shmem_falloc = inode->i_private;
-	if (shmem_falloc &&
-	    shmem_falloc->waitq &&
-	    vmf->pgoff >= shmem_falloc->start &&
-	    vmf->pgoff < shmem_falloc->next) {
+	if (__shmem_faults_blocked(inode, vmf->pgoff)) {
 		wait_queue_head_t *shmem_falloc_waitq;
 		DEFINE_WAIT_FUNC(shmem_fault_wait, synchronous_wake_function);
 
@@ -3492,6 +3498,19 @@ static struct folio *shmem_mfill_folio_alloc(struct vm_area_struct *vma,
 	return folio;
 }
 
+static bool shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+{
+	bool blocked;
+
+	if (likely(!READ_ONCE(inode->i_private)))
+		return false;
+
+	spin_lock(&inode->i_lock);
+	blocked = __shmem_faults_blocked(inode, pgoff);
+	spin_unlock(&inode->i_lock);
+	return blocked;
+}
+
 static int shmem_mfill_filemap_add(struct folio *folio,
 				   struct vm_area_struct *vma,
 				   unsigned long addr)
@@ -3502,6 +3521,9 @@ static int shmem_mfill_filemap_add(struct folio *folio,
 	gfp_t gfp = mapping_gfp_mask(mapping);
 	int err;
 
+	if (shmem_faults_blocked(inode, pgoff))
+		return -EAGAIN;
+
 	__folio_set_locked(folio);
 	__folio_set_swapbacked(folio);
 
@@ -3541,6 +3563,9 @@ static struct folio *shmem_get_folio_noalloc(struct inode *inode, pgoff_t pgoff)
 	struct folio *folio;
 	int err;
 
+	if (shmem_faults_blocked(inode, pgoff))
+		return ERR_PTR(-EAGAIN);
+
 	err = shmem_get_folio(inode, pgoff, 0, &folio, SGP_NOALLOC);
 	if (err)
 		return ERR_PTR(err);
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 65f7399e79b65..d7a9ca70fb954 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -683,6 +683,9 @@ static int mfill_atomic_pte_continue(struct mfill_state *state)
 	}
 
 	folio = ops->get_folio_noalloc(inode, pgoff);
+	/* Preserve retry requests from the filesystem. */
+	if (IS_ERR(folio) && PTR_ERR(folio) == -EAGAIN)
+		return -EAGAIN;
 	/* Our caller expects us to return -EFAULT if we failed to find folio */
 	if (IS_ERR_OR_NULL(folio))
 		return -EFAULT;

-- 
2.56.1


