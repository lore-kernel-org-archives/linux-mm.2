Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A575606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NsYae7fc
Received: by kanga.kvack.org (Postfix)
	id 64BEE6B05C0; Wed, 16 Dec 2026 23:43:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 624606B05C1; Wed, 16 Dec 2026 23:43:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5398A6B05C2; Wed, 16 Dec 2026 23:43:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 01CF06B05C0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:43:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 170AF801DB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:18 +0000 (UTC)
X-FDA: 85552230876.28.99E9F29
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf03.hostedemail.com (Postfix) with ESMTP id CEE6720015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:43:15 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NsYae7fc;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf03.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797482596;
	b=QfJ6vZsaZwKV3hVj6ct3KfYgVZ/zzABuqf66TMtJo1qhlPzzbBNePliYgppsUf2M9jSFhQ
	nRHvCGUsvSyTObO59tSzbJ8tWid/BP82h5+igT4u1ceIRz5oHp+c+ALsoTm+JKgv1OjUKD
	s/8U7Qqkd/0QlXC+/Pkj1rJMqP/A3sM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482596;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
	b=JDYrCLKqIkio/2Sw7ookrtHt4mAsnNVZY2jYICHNSyysT+SBTR4Ot0E0dVn54fvL0g/Sym
	J/7FxOH4nY11xSYsCLEw/iqRl8laI6GguL1kp9NxXm5xPvcClSqnbIBTuTXxZ2+TNjSgf8
	WIsE7ZPj1PNyfjcWVqwQ0YgoIstLyl0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NsYae7fc;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf03.hostedemail.com: domain of mpenttil@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpenttil@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
	b=NsYae7fc08Ti3H2JBhLcHAFO/AiPydzgCSSdTYREa72ydXw4D6ySK4r7CabmlM65QPiGc8
	m+IVuIrUCqjuK2OErFK90J6tAzgqFw5HnPL0O2b82mHdpB0GKTE82KicjXm9G3vACV+9Xm
	p3GgDkaTZl5451yIlPLYXxxbR7vqQwc=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-611-r8MZ3GqcOkqLoG6Kc2_aSg-1; Thu, 17 Dec 2026 04:43:13 +0000
X-MC-Unique: r8MZ3GqcOkqLoG6Kc2_aSg-1
X-Mimecast-MFC-AGG-ID: r8MZ3GqcOkqLoG6Kc2_aSg_1797482592
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c161d05adfso90300e87.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:43:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482592; x=1798087392;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/XDDoZXMiU+fmq91fLmkQtKvLvtjUMd2CEt/kz9y2g=;
        b=A6EnxAo3ZoZ9ML2PLyOj5wyWyJNTkdN/Um2x5TpVV/wyaq5a5hcDBaGZwR4sjeg+MR
         MaWK5PJ5HYHKvi+hpQTNdSPw6ioQ68o7615Wbq39UpN+JFr0YAwlmsDzqxly2dhAacXF
         QIBhwcWysQsO0bGIWsDlrFWdjnCL3eYiwuiJkGp7SdCOYMpeoOWxQ2jAVsmxnmAW+g9K
         pSgRaWqpmiD7fGI39FAKAVDyUsaG3V5r1J2QlhWqZJ7Mr8RTFDlEjIh3a8hc9UkCWQUc
         FNYW4WEq/ochn5mkxhjRUlX0MUHjzc/oNNxgddjeRAkjQgmmnZYw8LJStwaG73Vyq5Rf
         js7Q==
X-Gm-Message-State: AB4q+uFdUDPZXwIEZyhZ/oY5IzgHIhUuhUyZjPEjaYQga5OTha1N7Ru0
	1Z6EH+STpW86ZChLspgfEsayLDKRW0CLGhD1Na0qQNbCeNMbcmF1Q4qs0v1UfOuDe0sxkLfJq+Q
	or2IwAi9up4T+dFdNi2D/OjfMf3DAOnwzWluFHwGRplQDbJdHUH57XVBh2hQDjGOQ0gt0oKEv8B
	JkIWlYfV3mG/E2gnq0uVKkFaVc6zKkTjo8HhTZlg==
X-Gm-Gg: AZFdTZd0ARyMLecRMxaOtf8i1Qm6/uU1/RCYqJ9+lkT3f1w8PLbielHX24XvN31GV4j
	aQzsUEV4XVkGJC3fGT4ZMi3pXA9NihSsJIht2xezN2dOiduHKZuGzO485enaMtWiwQwtlveGlvs
	QRTfrvTew0itGfA/Exw6qlVz/5uotL61cbX+I50uLJBAigLgMyqzti5gpdjFHxB5EapubRRDMMe
	o7bWun4Zqg5S48c0f9BP9MSbgltqqluiTwxlvfah5Cap4hRLJhHVWzRVp7z+TxznIJEM+oQUeLh
	XYHN3wF//GCsXT56T7fbTBexznS+H+MHMdWbs1TTC5W3toGHKMas5wqG0LBI+BBltoCYeCDVzNW
	/2HUniBE2dkMLCsC4gKyFECInyiEQLeSsgV+tIpPuANc9TIPDg/qoU7r6hlefsDcUx8ot5aQQJ+
	YnGgsE
X-Received: by 2002:a05:6512:3d8e:b0:5c5:1c97:6502 with SMTP id 2adb3069b0e04-5c55ac765a2mr169442e87.2.1797482591961;
        Wed, 16 Dec 2026 20:43:11 -0800 (PST)
X-Received: by 2002:a05:6512:3d8e:b0:5c5:1c97:6502 with SMTP id 2adb3069b0e04-5c55ac765a2mr169415e87.2.1797482591375;
        Wed, 16 Dec 2026 20:43:11 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:43:08 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 11/19] lib/test_hmm: skip only a dmirror's own MIGRATE invalidations
Date: Thu, 17 Dec 2026 06:42:00 +0200
Message-ID: <20261217044208.3464597-12-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: YUWTS-i0jsfs22XAMykMDfbGhPmsLC9ja8s2mcbqhYk_1797482592
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CEE6720015
X-Stat-Signature: o6ixkgifxpigr7ytgpoz6awasmot59jk
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797482595-885516
X-HE-Meta: U2FsdGVkX1/SnySLLmUv/07m0RNj5dhuzi/iTejJdYXQLSjXdwUrkyI6igEGIeCufAWhwguZraNUTraHHN/Y5kvvSmwfbhUKGcVou8HW8czlvaZtrb4CktEvYk5dozw4OjLRD+tGxhb5WEWTZKD6y3Q99EwKTFOzoxK3F66q5NtwIW56WSdjAI9lEMdT30k5CdJ5cRbd8RT+KcepQgSrKIfzD0Sh3eWJijQdbBvH2qHED2iyOk5hPgvLHxwoBU/K1sZDw0sGTuxOhvO8QI3rmujbxg7lPjpwekTDw/ASCHUWK13YqiR7IVMrCA2wJDMDhd+WX75vUngWFyiMg88ukzk0FGq1mbEDhp6c/kYSmyBxAehaQ+25JaUm8d+h+kfNsslVMujFyWtMs6iqjTJlvUBQdi0EXSuU9BhBSz8fqFLnCimmgfiTr+nkN6VooYj0v+ZhNuTpqNvRfXAex9VRtMg2s7Z8pUAUJTxc2Wn03X1ZgPP/gLThImX0IJB6f5UiCy/KImvB8bcrzWtoA3ZWYpQbqTURCmgLLlaSIaAazkWxM+tI7XdwVD6vNSAHbgJEd0U2rguZdpJaM6ifIE2MqfQnpr7Y+IkNmVOqJFNdzWg0oQEX2d1BoZuH2Gqk6HWAtiESvlSX0AhIMGUFyEa8UvVtZ8O5QvPRAEr9tmVeBu4ybo0x7/Dwi7gSvhnjqLYna6FyH1sYXoyFA05csXxQVANqDTWa7nDxJFFxnfiUALyQgo4xsPo6cfvHWZwCmMMj4TrJWwstV1Yh7xei5oXYeKjAktQxoGqGqQZ7xIYemqOL0Z+16qRJZSQfF4xvnOLPXQCnNnEsLuW/NAT9Ns3hWkBoT0aYLjCbY0OhL9QGAYz6kPeGuOuW9kfyE4byM/f2a9OTTA0j5KvSgK6xrFYMk8MF3fsZs0fp7vulTRdUd4Ff0qw8b6dFJma/E9wIFfGQ93OZMgN3ITcJp+A6MeP
 Fo4XqJBP
 C4hOltfJBSfD5BG3k+JXxLX/6COMUKKWIxWucQ1tLgaMoHoeOODGEayH7Apm1dZJ7Gx/BqpMGypshonXZJtVHctoYhuNHE1VLwLkvnCmj63852e5++/fy8fpsy/puKhp5tWUuECjG/Psq03idg4rm4V4HeD2K5k8Na2kBGMHYvYviH7mVp5OIMavyAMcGm/wKZbuh9qpW+nj2kbZYgWDgG1uw14Xc3lJqcTMCf+8jyOAllAGfkAJS1nfrfwqz++w9MA4A9qF2OJ5FA2+Kt8LhdxHll16m7XNVm/Mdwn+XtqEKHE6u4rEokeGyMK/QWelQe8IgDD2uATZMHX8eSCylTt6Bb2KVXZsbDEav0jW3R1fTkMgbhSE2Dw78PaEWAl1XCtCVnCLXm++YDWyfdwtlsoZM2/CKBWaL62obwh3rh8iuTXfmaKz7GYaJWbMOUdxV3nBDprOd3W186md7iX7RtljUGJQoHO05TrSr2ELUtbqNf7xaIoWGD7bnE8CJ6ZhTBfqR1vvdNbjG4Ug9DPf6bANBVT1eDNEMp5OPZR5uFf7/c36WcFwSEqckA/13LeyRH2xWWz2nBd5VMSyCDH8R5IxAAU9mnAee47thqn0R2MyGiErKDyCaZuxia/w74RkN918mE5ntV+DUEbj0q5uMaWGb4g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

Every dmirror of a device skips MMU_NOTIFY_MIGRATE invalidations owned
by the device, since the migrating dmirror updates its page table
itself. But a second dmirror of the same device (a second open) never
updates its page table on a migration it doesn't run: after a CPU fault
migrates a device private page back, its entry still points at the
freed backing page, and a read through it is a use after free.

Record the task running a migration in the dmirror, and skip only the
invalidations of that migration; a dmirror's ioctls now run one at a
time, so no other thread on the same fd overwrites the record, or fills
the page table while the migration skips its invalidation. Other
dmirrors, and every dmirror for a CPU fault back, now invalidate.
Migrations back to system memory don't skip at all: the invalidation
clears the range from every dmirror, so the xa_erase() of
dmirror_devmem_fault_alloc_and_copy() is no longer needed. That clearing
shows in hmm-tests' benchmark_thp_migration: about 0.13 ms per 2 MB
migrated back to system memory.

A second dmirror reads the device's own device private pages through
hmm_range_fault(), and dmirror_do_fault() stored the device private page
itself, which has no memory behind it: dmirror_do_read() and
dmirror_do_write() would access a pfn without RAM. Map its backing page
instead, as dmirror_migrate_finalize_and_map() does.

Fixes: 7d17e83abec1 ("mm/hmm/test: use the new migration invalidation")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 43 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 35 insertions(+), 8 deletions(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 545e4d39e621..914dc212f53e 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -93,6 +93,10 @@ struct dmirror {
 	struct mmu_interval_notifier	notifier;
 	struct mutex			mutex;
 	__u64			flags;
+	/* Task running a migration for this dmirror, see invalidate */
+	struct task_struct		*migrating;
+	/* One ioctl at a time: none runs during a migration of this dmirror */
+	struct mutex			ioctl_mutex;
 };
 
 /*
@@ -172,6 +176,7 @@ static int dmirror_fops_open(struct inode *inode, struct file *filp)
 
 	dmirror->mdevice = container_of(cdev, struct dmirror_device, cdevice);
 	mutex_init(&dmirror->mutex);
+	mutex_init(&dmirror->ioctl_mutex);
 	xa_init(&dmirror->pt);
 
 	ret = mmu_interval_notifier_insert(&dmirror->notifier, current->mm,
@@ -290,6 +295,20 @@ static int dmirror_do_fault(struct dmirror *dmirror, struct hmm_range *range)
 		page = hmm_pfn_to_page(*pfns);
 		WARN_ON(!page);
 
+		/*
+		 * Device private pages are backed by system pages: map those.
+		 * The entry holds no reference: when the page migrates away,
+		 * every dmirror but the one running the migration invalidates
+		 * it, and that one updates its page table itself.
+		 */
+		if (is_device_private_page(page)) {
+			struct folio *folio = page_folio(page);
+			struct page *rpage = BACKING_PAGE(folio_page(folio, 0));
+
+			page = folio_page(page_folio(rpage),
+					  folio_page_idx(folio, page));
+		}
+
 		entry = page;
 		if (*pfns & HMM_PFN_WRITE)
 			entry = xa_tag_pointer(entry, DPT_XA_TAG_WRITE);
@@ -326,11 +345,15 @@ static bool dmirror_interval_invalidate(struct mmu_interval_notifier *mni,
 	struct dmirror *dmirror = container_of(mni, struct dmirror, notifier);
 
 	/*
-	 * Ignore invalidation callbacks for device private pages since
-	 * the invalidation is handled as part of the migration process.
+	 * Ignore the invalidation of a migration this dmirror is running
+	 * itself: its page table is updated as part of that migration. Every
+	 * other dmirror of the device, and every migration this dmirror isn't
+	 * running (another dmirror's, a CPU fault back), still invalidates,
+	 * so no dmirror keeps a page that is migrated away and freed.
 	 */
 	if (range->event == MMU_NOTIFY_MIGRATE &&
-	    range->owner == dmirror->mdevice)
+	    range->owner == dmirror->mdevice &&
+	    READ_ONCE(dmirror->migrating) == current)
 		return true;
 
 	if (mmu_notifier_range_blockable(range))
@@ -1194,7 +1217,6 @@ static vm_fault_t dmirror_devmem_fault_alloc_and_copy(struct migrate_vma *args,
 
 			src_page = pfn_to_page(page_to_pfn(spage) + i);
 
-			xa_erase(&dmirror->pt, addr >> PAGE_SHIFT);
 			addr += PAGE_SIZE;
 			copy_highpage(dst_page, src_page);
 		}
@@ -1320,6 +1342,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 
 	ret = 0;
 	mmap_read_lock(mm);
+	WRITE_ONCE(dmirror->migrating, current);
 	for (addr = start; addr < end; addr = next) {
 		vma = vma_lookup(mm, addr);
 		if (!vma || !(vma->vm_flags & VM_READ)) {
@@ -1348,6 +1371,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 		dmirror_migrate_finalize_and_map(&args, dmirror);
 		migrate_vma_finalize(&args);
 	}
+	WRITE_ONCE(dmirror->migrating, NULL);
 	mmap_read_unlock(mm);
 	mmput(mm);
 
@@ -1371,6 +1395,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
 	goto free_mem;
 
 out:
+	WRITE_ONCE(dmirror->migrating, NULL);
 	mmap_read_unlock(mm);
 	mmput(mm);
 free_mem:
@@ -1634,6 +1659,7 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 	cmd.cpages = 0;
 	cmd.faults = 0;
 
+	mutex_lock(&dmirror->ioctl_mutex);
 	switch (command) {
 	case HMM_DMIRROR_READ:
 		ret = dmirror_read(dmirror, &cmd);
@@ -1676,8 +1702,9 @@ static long dmirror_fops_unlocked_ioctl(struct file *filp,
 		ret = dmirror_read_unlocked(dmirror, &cmd, 0);
 		break;
 	default:
-		return -EINVAL;
+		ret = -EINVAL;
 	}
+	mutex_unlock(&dmirror->ioctl_mutex);
 	if (ret)
 		return ret;
 
@@ -1820,9 +1847,9 @@ static vm_fault_t dmirror_devmem_fault(struct vm_fault *vmf)
 	}
 	migrate_vma_pages(&args);
 	/*
-	 * No device finalize step is needed since
-	 * dmirror_devmem_fault_alloc_and_copy() will have already
-	 * invalidated the device page table.
+	 * No device finalize step is needed: the MMU_NOTIFY_MIGRATE
+	 * invalidation of migrate_vma_setup() already cleared the range from
+	 * the page table of every dmirror.
 	 */
 	migrate_vma_finalize(&args);
 err:
-- 
2.55.0


