Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1B1B606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtBU94D6
Received: by kanga.kvack.org (Postfix)
	id A62686B05B9; Sun, 29 Nov 2026 05:07:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A12D56B05BA; Sun, 29 Nov 2026 05:07:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88C456B05BB; Sun, 29 Nov 2026 05:07:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5739A6B05B9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:07:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C6992A05C4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:57 +0000 (UTC)
X-FDA: 85487730594.30.859912D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id EF888180003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:07:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gtBU94D6;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946876;
	b=G8EF9Qq3jjGkg/6I4zNgaYKCERg3w3j+J4gwuqKu941N+npHCBuWOFjxf7ZWAxdK+N9xib
	kfTjpGlDJIwfOFB63tXNjq0ZsRQPq7MjeC8q/iH97wcJNNZV073Lufj19nFTKEYm4H0BpE
	3DW+DNimu9CfWflLDI8L5o78jymHk2o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OXhOiBnowivr3XeVpnspLxYF8fdQ8gjGG2CiHXeq8qg=;
	b=iRVS8hh4RsIH505AHdsbpItUDQZvP1EVDEwHI5EABzkr9WYs0tS3aydQLcGeablC3KxsHv
	NzkMQKWLeZtpSlQhlgIW4NQxlD/pYvkeZjUF8Q0Cx9mC3dROsr/p7ipu4tmOPnBcEeE7Dn
	SZoljegvyZ3aetBF0D1yzIovVT4a3nk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gtBU94D6;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 49DEC440D5;
	Sun, 29 Nov 2026 10:07:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E6B1F000C1;
	Sun, 29 Nov 2026 10:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946875;
	bh=OXhOiBnowivr3XeVpnspLxYF8fdQ8gjGG2CiHXeq8qg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gtBU94D6H8qcwLtrah77DZx2Xtjxy4vk009UWMxGwnRDMkS283J2DWWtcBDebsWPI
	 RDfiFdhT8X4g5CjNUGiEuaVNxpNyjHoq72witBHvERqJmjgfHAxTBPebGkK8ORcJwL
	 myscAvX+BKIfo9BW4InneA4KODD966jBhwZ/bjCDpNbCA6qbZUfd3T9QbWYTCDREtF
	 ljDzR4Hj82kjfWySpyX8xxq9UUMCRsmaDo8H/UF3nHPtLHex+h8Jrcf3XxRJUIIcDg
	 2NokArTj4uxOTFFT7NlruQnO78q+k7i6BAwNf1tF91ElI8ZuUIQau3QJQOAgX3y/lK
	 8ogP+cTTP01nw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:34 +0100
Subject: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole punch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4798; i=david@kernel.org;
 h=from:subject:message-id; bh=kW6nRfaXqmGoknq1NzAMrN6k8zYTJH+Jwkh4q9hv5Lw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2o3bI8/emF6eqb+hiqvn1ZOGrts3+ue3Te/+sNuw
 4jt8n45HaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzEbx7D/0S+/YJ/vuY4Pn/i
 z8uWrbXy/2qBlLZLytv0k7YeZ/k8052RYVLt3SeZsSsO/FF2vn3qwefni3P7j0b9WcPxq+zUyZu
 f9NkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: EF888180003
X-Rspam-User:
X-Stat-Signature: ji4sxa1froa3o38w8huxrz8zmn7qwmo8
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946875-565650
X-HE-Meta: U2FsdGVkX1/0ihCDOwrsUjvVe3wwroy4jiIhz72aXGoLgm6HDn6QHJyQ9ONUZHbdsXKPiQ50fw+kQzpf79imtI+gA7mZMZ853tKwMwgT44aK0uOwNU6lrGTSuCBzvkFcUzcXquwZHoEdns0ak0sLu0qZf8oTF2kGqCnOsHYhNieBGJHLZlDg8kzizLrTCeay8kGdNTxJjLjPB4Soz80n21vCmeXC1aVLmDk+FId2/IKjmFsZ1szg864dEZeqL4BSsk4xXmFm3PRiPyYmdDeCf29SNWKf7LTbilCZP7ms8S9R5D9zLEpUekqIyuu7w23QIC6IYKMW5rO7UY8pF1uicEvCvwlZBwVpQ/RoHOOGabbCkQfrqorzjr6rg3Uo6zKNc1KbzrGW5HxQa0mdQXKtEOdIU2JaE+g4Q0db5MTVuQjK/uKpERH0rsV2pUyEL7kjZ4w9+KWB36NgpsD1wdNz0y1y+c4P9WkxX7FHsXKG7DzsaQmOjuky4FisA6iaZvCW4X5MawVlmsKYQUt6ZIFakYJR9OsBwdESrI6FMmUanY6cIcjK9Uejfc1U9i3IFmRkJo8OtDNIb9s01vHZHgOjq/nh0hzUy3NeTF1P6urPAfu9f5ZK9ecFpA9uP7WnnNkwghbFDxEEiF5DxuK75CJBNHiaKb4Wz3c5Bznnei8HfEiiu3x9dAoGLDk7CMjoj9N5AJ0jrvwlGW6xTcL1FqYTowzhVT71oCtB+cUxpZ5hC/wGy6IkfBMGgtQfVTlu2jOwaitTdHMHnUX25xK04+ZGQM9nyXyX52dOyC4PeK4Vrl2SDY/imF3VSfpzafB3YFzg8DMfzpOWG87AYnJb5+VYMBSAIOKeGl4iomMuTZpLqxVy2F5UZDwiXZLVwi8MtPHHm3AgN9aDGqOKlxtU/bSL1DXnSSbwPgU3jBCLS3n+PFWv10sil9retWpJ2iXdfrmCAx8qeZnE8svofJNvNP0
 CODHemmq
 yICDRMOugI8YgsUZyM/n5FGjrcCARJhos8zQ722kZfKyo9UIyvNP+N0AsBRekR3UROygzy9Ggqw+soSxYhtMKzJpPojzeX8gXuFdpImBbdqFBYCzQWEB6BBWJOUqYy+3+9TIl+OfC9UOGeuYfG37++sO/arqgXgt3XDdlSsP3ZOGhjFiMlSJVFkePTLE6AgbobK0rzrCRjK8rS0ugqO3llupVHAxrG84xIZeQGR4wnn+pwRxidfToVhYmGNo4+OlCsLB4i453saUyNam+SGk2ZnLWwhQ76ZfBqzN6oZ8GVI5ZPtEL9xqI0mfLZKIasY628QAu7Up0zMASuZZKF74yDMrtcRWxdgxhu9zTBVdxj8LsEK9SdGPD2CvrvleiDzUOa1Zu5NGxtBPAhu9sFw7IgalvcI26bkoUUvNx2bcUe+e5hR9sIDOtyy5PRGclhpl9/IitVJvoSqnBy9JrJG/kt9COcARfi60fIDf80ZglKaeAzoytz5037hjOrJh4G8+8TkniS/X3Tm/c2tDJq4cxOEG9heU1m4EeLX41I1gfpgslnD/3sFn28LT6lGsFU7VvKfnq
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
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/shmem.c       | 34 ++++++++++++++++++++++++++++++----
 mm/userfaultfd.c |  3 +++
 2 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index afe6c80b6f48c..ce8f8b5f00ed7 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2971,6 +2971,16 @@ static int synchronous_wake_function(wait_queue_entry_t *wait,
 	return ret;
 }
 
+/* Disallow placing folios while hole-punch or a pin scan is in progress. */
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
@@ -2996,10 +3006,7 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 
 	spin_lock(&inode->i_lock);
 	shmem_falloc = inode->i_private;
-	if (shmem_falloc &&
-	    shmem_falloc->waitq &&
-	    vmf->pgoff >= shmem_falloc->start &&
-	    vmf->pgoff < shmem_falloc->next) {
+	if (__shmem_faults_blocked(inode, vmf->pgoff)) {
 		wait_queue_head_t *shmem_falloc_waitq;
 		DEFINE_WAIT_FUNC(shmem_fault_wait, synchronous_wake_function);
 
@@ -3490,6 +3497,19 @@ static struct folio *shmem_mfill_folio_alloc(struct vm_area_struct *vma,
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
@@ -3500,6 +3520,9 @@ static int shmem_mfill_filemap_add(struct folio *folio,
 	gfp_t gfp = mapping_gfp_mask(mapping);
 	int err;
 
+	if (shmem_faults_blocked(inode, pgoff))
+		return -EAGAIN;
+
 	__folio_set_locked(folio);
 	__folio_set_swapbacked(folio);
 
@@ -3539,6 +3562,9 @@ static struct folio *shmem_get_folio_noalloc(struct inode *inode, pgoff_t pgoff)
 	struct folio *folio;
 	int err;
 
+	if (shmem_faults_blocked(inode, pgoff))
+		return ERR_PTR(-EAGAIN);
+
 	err = shmem_get_folio(inode, pgoff, 0, &folio, SGP_NOALLOC);
 	if (err)
 		return ERR_PTR(err);
diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 15ad69ec2fc01..8ee1c7eb10d59 100644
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


