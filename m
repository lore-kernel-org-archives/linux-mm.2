Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 395FE606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2jvi9bT
Received: by kanga.kvack.org (Postfix)
	id 386FE6B05B1; Mon,  7 Dec 2026 16:18:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35E9E6B05B3; Mon,  7 Dec 2026 16:18:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 274D96B05B4; Mon,  7 Dec 2026 16:18:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A70816B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:18:38 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 43F0D80AFC
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:18:38 +0000 (UTC)
X-FDA: 85518451116.13.DA7AA41
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 325D620006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:18:36 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N2jvi9bT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796678316;
	b=izaLhxT1WsqEK0jPQtG005rtPIMQAnEk0y84o8RCp0N9Df3At3ntptnwA4GtCNwA862w5J
	6tQd8CYn+rgNdAW4wx2cJP7EeFvTTNa4aSdFVTqjEihZjZWiWzn7qZIjgLurqQt0oiBbOv
	f5pfjrC3Y5FxbtwvVTBdaouND0klPVI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796678316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aypaXZxhnQBKQqN/fiMiHcb1Cq29UwfD0tTLTr+oSAY=;
	b=UX4intuK6cG/sdijUkd47iQ/WFkKi8mejxm9gg/Hj/iZ/E8gSikrmQO5rKvB79cmK2XnMT
	4gnt/fmH5r+ypwrJbj8n9wTetraiHUPwKRXGuUNWqHycYhluYTTf6Xfp3+JHyZdv7sxgwD
	qQOOApgmfMOZcE4gBJLsIG6f7bI7r0I=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=N2jvi9bT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 57E9843E2F;
	Mon,  7 Dec 2026 21:18:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 004131F00A06;
	Mon,  7 Dec 2026 21:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678315;
	bh=aypaXZxhnQBKQqN/fiMiHcb1Cq29UwfD0tTLTr+oSAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2jvi9bTPMB1mzYE9/RQT8cf5f5dek0U+FfuHcSS8jbiviHGwsyqLtQSad8uj4suL
	 wZxiPCTr+IRbh8urAhq2tCKRWUyKsak2Ex0rZPV8F3NOPM768X0WVMydr/p5MK4yCw
	 jMQOWRwG40GaTLP5Dqlb3/2lXbbWlTu00RoWgq2ndWmFqxFgm2J2H5wyZkiT2iYPD/
	 BANGRn3d9siU3WDbJGtxMC9rInyfJ+yuFxsj3NkUOQ76Kb4GQa94N2jh8bcHBQfQue
	 Is9HXBcpgnUzvmZWVQZCgdj8gbthX5jNb0QqWrfpZSBazs6rYgR7CG7ZIPTqZfBdmG
	 GsKfqgievak8A==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3B17B198003A;
	Mon,  7 Dec 2026 16:18:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 16:18:28 -0500
X-ME-Sender: <xms:liIXax2Tqfti6CATtYMCHnMhYKWF4dYvu5db0nijzdGYjIGZObjiUw>
    <xme:liIXa-q53bbw5KJUJNBTCofl4d46_HPRdVNpjSTZc4gfuUPaGCNmopj76-YvQpjmn
    r9Dms4YRDcs7xhYdux7UCcn5CrslFmFBdl30uWCWjL6DOuwKfWq1tF0>
X-ME-Received: <xmr:liIXa2yN4fP8p2xK0LX6Y_4OEI6tKLnMtCG1xjsJnxssfQr_RsGu1r6PeB0>
X-ME-Proxy-Cause: dmFkZTF00xgAEeSQij2oKVj18sqII+SFoIaZxI9b/MiHiKnPkPUjdzCnzXUsW7rm3Wpk6j
    uYKHGqx5FLjSyCxrUmH25SGpraBXJcLbQUVY1LBpOHBo6eaPUsThiqt1AgJovZzKr8DFRJ
    m4gJpRv7uiEZkgluX5lhDx1FKJ8xyiK8h3HohNKuIgMNAXtq4JrDYyFf9bq4BF2gW3qYrO
    zl5+HSFel87PVrU7H06tJkXumuiX0F6IZ5y1pPBFI0DOlJXaJRz8fW7QzpxkNGm2LSAVai
    Hrm+WHVB2na/qjCAdtxXCgzJv8+P9kejlgup74HJVOeaqozHCfLx4PJgSjMPIKwOE5MPf8
    VcDFSv7Ob+lwEgNO50GxSqWkymnpYrvfnPKgW4msC6ywKuw8doa9Y3Q1ZyRn5U+mBMvrya
    KBdtmCAPjjYIGQmQzQlhhNkB+HH5pqDWljkuElV+j4WH0mdqZSNnn34CMgWOcvEHRa4eoy
    T4oaEQYxBpYmpLS5YcZA444c3tGjgy33/RarGLUi+YDsoGjPKsKpkfLZRFwq/0Jw3c12iK
    fdY3MDKudrgFVxHfKBiSZhBTJLEL/J1UOu1uf8bb47gCmTVIqHfIjjkvrZPaSStBf1IVYe
    Y+RVukOLv45eQ5NUisWphHDroJ13bsPpmG/2ixvpXuBkUa8ukNrD9msb8Bdw
X-ME-Proxy: <xmx:liIXa1JJqnCdOtK8DALKHHfUYa1oyosBBOqd1_kD7z7m4-3byxNSCQ>
    <xmx:liIXa2_GZ75HzeYWf_lHNJYttHcGaSlJz8DpR23tnirRw3Okhr50Pg>
    <xmx:liIXaxSliU7j8KEZS-ai2YDmxGc2r8DdlTFp3ZdY2zkhfQ_5SgaQQA>
    <xmx:liIXa8Ln_mnBqveozute-Uh6arOEkdgnwd1A0uwCY74jwHAEHZdDJw>
    <xmx:liIXa6WHXMuyTqiinDMIE4CrNsNQQOji8u-6MeEcOT42w43u3AxGDTa4>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 16:18:10 -0500 (EST)
Date: Mon, 7 Dec 2026 13:18:09 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 03/31] mm/shmem: reject userfaultfd fills during hole
 punch
Message-ID: <axcgU_-Fxl0pmi6y@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-3-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-3-9aad65727632@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 325D620006
X-Stat-Signature: rjpwfy3ocre4fpm1bp3w36e6dsjc3b3y
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796678316-454791
X-HE-Meta: U2FsdGVkX18TXJhj3dEJctJRKsUbeJ2taPFls5Q0W78s6ONgTadcT2jkEqUVqdCQGCU0yzdCZWOoPboDpsOnlhimazTs1HXItpF6kW7vaGxSTeUU/SnqVCbYEScgKN66L379pvf09FjWwfnj5cRYcuttjvu/81h9PqnwWjvnce3LK9pfpN4SW1OrEcQcmJV9YiKL4Erc44klHBkDixkIp46CjuLZYGq/SMf2K5CtFuw6r+n4+3Fc2j65XX4SwmLupsHxmOR7MCro/TldkYAFccW/XnQnQQI++I5y7zh/EwNBeHtzmI2AGZhm5lhpRPqQWAV0C9quL4XFbqGG7kz5ldieOzZmgPmIajIgsnkvxkRhqBvL+uP1qfoPG92bw7tl3OOhfJqEOFIGtGc6bFovIRMLEEkwcDseys2dG5N7G8tboIZeW769zEZ21IikJw0ibnK61bpAXgiH5khrrsxkx0XJK2CigloWfp0tVkirKRvqIW9RfNC9vKGC/cvM1aHpr3CufMUl+nFA7lEUVXY9X2LSQY3Q8iSbiIqTgWqBDRBtQvS9lKn5PZTf18N+ew/s9gIo1MV2AfRVMg/4s31gqMX1AfKI8LN9NQUvxcVKoaZACjXuiPfsLRFarHxzyYlOu07Xxp1jzCSqcJyRqwP2K/Eodht6drflLlzkXHLBiN+ZNxGejGWTvpJI2n1Ig15fXUgGomqsv+zFVCHYpqDop4B9Kb4OWZh8wkR517tFinmoLmuaxS/hP4nFTTuvaFsnj3P09mitgqEUAmvzMTrztH0le8/5U8AxJxB/7x/dhyxYgVURds5UChRwYD4Uod1IEtFLoUSbfFK6s+k1JU4w1jZieSEg4Y5huDCLKdGsCQ7IUo06TsU5LGcKyBH5fkb+oLWZXJYP0hCZcHI45M10BFr4Fo1ua8rNsuhGl3wiEwChd8s4p+Sr8eXdI/KNeBODGXPkiRGwxUn2CSR1F5X
 GNVNh7Sk
 8xpRllWthr2tfJT2knR4fS204cZ+IbDN2/31gu56e3eY0bASbJExmtIml8Ro2sCyyqX7Ddjf6S3GSzcGLz4ntl6iMHl5ooU4rn52OedIbifbyW9orbyG2IYu38QpYFcgzJL4sQY+L4TlEVfxMhLF7TqQ9tfBtns1gTxzo65WhVSbppqu7/f2ORmoOGHxnXu7tzNP5kTeqU+MIkXM/fws31R1VKKmz04ARFZaKQ3wjKT6P1qJtB4GrL9pVVhIAF54CBI+/tGWtfSU8TewVDhpT/2Elt6GzVKdyrrJAyLJIHrLN2c2mWg/uuszWju377OPgQ+8pGN/mW2KSQskq/4AofB2xmSBrjUFExt7iGNft6tn+2OpKkutTtOV52lWC4/Bw4QIfJL+cEZsom7xb7T+cJIh+Myg/CuFCEzCSvqrAA3KS2tJS6hYGdH5boeXr2QFO3JbNPo2sN/PWrX94Rss5TOjmxaF6IKJ90J2rEcamWOdFaJWRv/zFaONLMp320/lJ0Ny4JcTCwQWgsw2e5C+7OBnc2Fii9+ZpdBTvw1KfsRHArLRXqfRPxf1/e0jKGjWEdgA23uRUG8fH9oOdBiOJcnrrLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:49:54PM +0100, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.

The patch looks okay, but read faults have a very similar gap through
fault-around. ->map_pages() runs before ->fault(), so a read fault on a
page the hole punch has not reached yet maps it without going through
shmem_falloc_wait():

  do_read_fault()
    do_fault_around()
      filemap_map_pages()
        next_uptodate_folio()        /* uptodate and unlocked */
        filemap_map_folio_range()    /* VM_FAULT_NOPAGE for vmf->address */
    return                           /* ->fault() is never called */

  reader                             fallocate(PUNCH_HOLE)
  ======                             =====================
                                     i_private = &shmem_falloc
                                     unmap_mapping_range()
  load at index i
    filemap_map_pages()
      maps the window around i
                                     shmem_undo_range()
                                       truncate_cleanup_folio(i)
                                         unmap_mapping_folio()
                                           walks every VMA over i
  load ahead of the scan again
    ...                                ...

All it takes is read access and a MAP_PRIVATE mapping, same as with
UFFDIO_CONTINUE.

Do we want a custom ->map_pages() for shmem that serializes against
hole punch the same way? It could bail out when the fault-around window
overlaps the range being punched and let ->fault() wait in
shmem_falloc_wait().

Something like this (only build-tested):

diff --git a/mm/shmem.c b/mm/shmem.c
index 72f5dd2986a3..5717e0c2180a 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2983,13 +2983,28 @@ static int synchronous_wake_function(wait_queue_entry_t *wait,
 	return ret;
 }
 
-static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
+static bool __shmem_faults_blocked(struct inode *inode, pgoff_t start,
+				   pgoff_t end)
 {
 	struct shmem_falloc *falloc = inode->i_private;
 
 	lockdep_assert_held(&inode->i_lock);
 	return falloc && falloc->waitq &&
-	       pgoff >= falloc->start && pgoff < falloc->next;
+	       end >= falloc->start && start < falloc->next;
+}
+
+static bool shmem_faults_blocked(struct inode *inode, pgoff_t start,
+				 pgoff_t end)
+{
+	bool blocked;
+
+	if (likely(!READ_ONCE(inode->i_private)))
+		return false;
+
+	spin_lock(&inode->i_lock);
+	blocked = __shmem_faults_blocked(inode, start, end);
+	spin_unlock(&inode->i_lock);
+	return blocked;
 }
 
 /*
@@ -3017,7 +3032,7 @@ static vm_fault_t shmem_falloc_wait(struct vm_fault *vmf, struct inode *inode)
 
 	spin_lock(&inode->i_lock);
 	shmem_falloc = inode->i_private;
-	if (__shmem_faults_blocked(inode, vmf->pgoff)) {
+	if (__shmem_faults_blocked(inode, vmf->pgoff, vmf->pgoff)) {
 		wait_queue_head_t *shmem_falloc_waitq;
 		DEFINE_WAIT_FUNC(shmem_fault_wait, synchronous_wake_function);
 
@@ -3077,6 +3092,18 @@ static vm_fault_t shmem_fault(struct vm_fault *vmf)
 	return ret;
 }
 
+static vm_fault_t shmem_map_pages(struct vm_fault *vmf, pgoff_t start_pgoff,
+				  pgoff_t end_pgoff)
+{
+	struct inode *inode = file_inode(vmf->vma->vm_file);
+
+	/* Leave the hole being punched to shmem_fault(), which waits */
+	if (shmem_faults_blocked(inode, start_pgoff, end_pgoff))
+		return 0;
+
+	return filemap_map_pages(vmf, start_pgoff, end_pgoff);
+}
+
 unsigned long shmem_get_unmapped_area(struct file *file,
 				      unsigned long uaddr, unsigned long len,
 				      unsigned long pgoff, unsigned long flags)
@@ -3508,19 +3535,6 @@ static struct folio *shmem_mfill_folio_alloc(struct vm_area_struct *vma,
 	return folio;
 }
 
-static bool shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
-{
-	bool blocked;
-
-	if (likely(!READ_ONCE(inode->i_private)))
-		return false;
-
-	spin_lock(&inode->i_lock);
-	blocked = __shmem_faults_blocked(inode, pgoff);
-	spin_unlock(&inode->i_lock);
-	return blocked;
-}
-
 static int shmem_mfill_filemap_add(struct folio *folio,
 				   struct vm_area_struct *vma,
 				   unsigned long addr)
@@ -3531,7 +3545,7 @@ static int shmem_mfill_filemap_add(struct folio *folio,
 	gfp_t gfp = mapping_gfp_mask(mapping);
 	int err;
 
-	if (shmem_faults_blocked(inode, pgoff))
+	if (shmem_faults_blocked(inode, pgoff, pgoff))
 		return -EAGAIN;
 
 	__folio_set_locked(folio);
@@ -3573,7 +3587,7 @@ static struct folio *shmem_get_folio_noalloc(struct inode *inode, pgoff_t pgoff)
 	struct folio *folio;
 	int err;
 
-	if (shmem_faults_blocked(inode, pgoff))
+	if (shmem_faults_blocked(inode, pgoff, pgoff))
 		return ERR_PTR(-EAGAIN);
 
 	err = shmem_get_folio(inode, pgoff, 0, &folio, SGP_NOALLOC);
@@ -5656,7 +5670,7 @@ static const struct super_operations shmem_ops = {
 
 static const struct vm_operations_struct shmem_vm_ops = {
 	.fault		= shmem_fault,
-	.map_pages	= filemap_map_pages,
+	.map_pages	= shmem_map_pages,
 #ifdef CONFIG_NUMA
 	.set_policy     = shmem_set_policy,
 	.get_policy     = shmem_get_policy,
@@ -5668,7 +5682,7 @@ static const struct vm_operations_struct shmem_vm_ops = {
 
 static const struct vm_operations_struct shmem_anon_vm_ops = {
 	.fault		= shmem_fault,
-	.map_pages	= filemap_map_pages,
+	.map_pages	= shmem_map_pages,
 #ifdef CONFIG_NUMA
 	.set_policy     = shmem_set_policy,
 	.get_policy     = shmem_get_policy,
-- 
  Kiryl Shutsemau / Kirill A. Shutemov

