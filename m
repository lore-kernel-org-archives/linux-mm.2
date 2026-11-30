Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32ED2606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:06:54 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 8672A6B05B2; Mon, 30 Nov 2026 08:06:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83C3E6B05B4; Mon, 30 Nov 2026 08:06:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 669A76B05B5; Mon, 30 Nov 2026 08:06:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 394DE6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:06:37 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A788840A40
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:36 +0000 (UTC)
X-FDA: 85491809592.18.1DD78B2
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf27.hostedemail.com (Postfix) with ESMTP id 948D740009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:06:34 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796043994;
	b=Tuts8ASBpM2l4mcKu4vqu02sOpyAzUqw3zGOeiRad1+TVpYYvp/fLxIhS3BmA+ygs+IJom
	hEr11S8nuCCW6BPD59AwJL4T7+Mf/qxSiGUM7mG2nr2T6edNGaWAvs+5yDYr4E+V0nsXLE
	22UX1T4O+gHyTx8lHNgoGvsVgkFxPD0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796043994;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VD8G2tHW+WA481RgzLpK0UYKkoeFxqn2CmKSmF25MoU=;
	b=3mJIszYTcPso3R33Y4fWL4Wv1/SRC4hLcA5C59jl/1t/QO8u5dRKYvfmb9IYtSAJrmqYgH
	Kp3WnbTLQLmhoIymLQn/YMLSrqoLNICHjIAsuJgfqzAdHHVdhs7pce+RgiCKYRo10zOiwB
	OSkMPZjxcOFAfBdaT/aa2PwDCB4S8PI=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf27.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 77E6C1F7C2;
	Mon, 30 Nov 2026 13:06:32 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D29F213485;
	Mon, 30 Nov 2026 13:06:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lXDhCNZ0DWvROgAAD6G6ig:T4
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:06:31 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Lance Yang <lance.yang@linux.dev>
Subject: [PATCH 6.18.y 3/5] mm/mmu_gather: flush pending references early before the folio limit
Date: Mon, 30 Nov 2026 13:06:26 +0000
Message-ID: <20261130130628.389952-4-pfalcato@suse.de>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130130628.389952-1-pfalcato@suse.de>
References: <20261130130628.389952-1-pfalcato@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -4.00
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 948D740009
X-Stat-Signature: 87h3sb3ie3dkwzcad5qqb3sgxga7niep
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796043994-445120
X-HE-Meta: U2FsdGVkX1+Wns/LEpItyIkUS2eg2em20rYDkJsN6KEu4bMGXcBBngnDWZr6HYZcZ+F3Ta2qD/W4kV548/zQ3Ipg+cRQc37P4QTRj4LBPePnC/96J3wtCBLKUg0ww3lsNLnPq5prSOLutRMRsZXYT94jQDEvx6F0XIt56DMhhufx8iy1JZyDDvcfFU12MqmIsUc2QHp3ekBeLAaRNWu/dnsuZu3DWtKIa5d/rFCjWGV1ClvA6vWBk7kqfbaJtqG7ASlk3wuaJK8eRzrk1IzXySWN7lP7tVIvCAsjJCzfCijSmGkVxLQlY7jEv7IVJDqWpnNA93sOzlmaJuSRH77kbbaZXEBjLohaApDkQ604pjIfRPLXXZwZwfGU2hoMDc9q4l+RDKJp0d+7oAe2ygeIFPtq8QOI6QdoQH+UhW2Q+DER8hATMMwmmL33ZTG+ckMQYN16ZWZAOYfQX8HmhItndZKDncVrQXA2KYU4C0Th6Txqn6X4U6nSVjn23olRjSqSm6liLH0HLWHQggD18jwOa0TkRCTVBe/GE8FAZPY7n6wR2xTSktCxfVOKTb7h4o9w25V+0mYMAna7/OKozKEiFsm8cHjpHrHXbfkJJ17VlTJjgC7gKbStvmWSKMrQpCOStib/gMkWOdy3blPoC2La9QZWRBtgUH8/n0ttn43TFTQPrC/INP3mfPM8VKTUCdrJpomxm1ScLBJ04g401/9RBrUhp3+yR9t9PJ8wIj7xc6mhrBf991EJi7TfZ69cWLC6ForbN8rEmTcTSXzQgUFLdhNCA6OXx0XEsGiYh81mxM7e7pWDJ+6sTh2iDv1JSl7AHvUN2VrhCvntJaU3wUr7Igay2RPCsDPsLDxf7K1SJuLyEvHGQgk7RFd/5X3DkL1w6JwkQgb7Vs9ZKS/9pjaDE/iFFXtbqjFMZI+b3PngXr0Y10UqGXavb8XVJ3v/1CKydfHKx2Zu1z1pGr4DvxP
 43rk1UBR
 OeDQNTawWBSCNlcuZV94J0R4539TmqMQb12AkxY94S7Tl5fnL1M3IcKphBx7WbWgZWAzzMlzAf6eEQDmyZMLB3h7lYSSh3w7mAdB+HEj3s/TDbvfT6Gh6Gn2CuHSgwBk2rZiDU5bAuxO2SNBIDR+uwOZiK+QxsZmGE8Rj4dfHIkXSOHC/1Q4TACwPqHBIG6+sKt+c6zj2DhYJJF9VqK3PVcqrHDcK0z4TT8qsvGqsB82BVpouZ9jvPs7wcckRtR6dxDWb2OtyJgo2WrYj59rE1ALjIZZ+Y8XMsA6y5xoEB5oFBxqIEZve04U0CIXsI+JZqQ5Ecj9h1pwtBhs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

When a task zaps mappings (e.g., MADV_DONTNEED), it can drop the PT lock
and defer dropping the folio references. In the meantime, page faults
can refault pagecache folios, creating more references for the same
folios. These deferred references can build up over multiple VMAs.

Let's just request a flush after enqueueing folios whose refcount reached
a certain threshold. Start flushing well before new references are refused,
regardless of the caller's privileges.

When returning "true" from __tlb_remove_folio_pages_size(), PTE zapping
will flush the TLB before dropping the PT lock, but drop the references
afterwards. Refaults can still race with that, but flushing early reduces
the risk of letting others hit the limit.

This is a temporary measure until we have something better.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-3-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
(cherry picked from commit 317bd7d28b248fd4d4e14614d7c30b17a36ef4d7)
Signed-off-by: Pedro Falcato <pfalcato@suse.de>
---
 include/asm-generic/tlb.h |  4 ++--
 include/linux/mm.h        |  1 +
 mm/memory.c               |  4 ++--
 mm/mmu_gather.c           | 10 ++++++----
 4 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index 16dd46d37655..d8553ef897e0 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -78,8 +78,8 @@
  *  - __tlb_remove_folio_pages_size()
  *
  *    __tlb_remove_folio_pages_size() is the basic primitive that queues pages
- *    for freeing. It will return a boolean indicating if the queue is (now)
- *    full and a call to tlb_flush_mmu() is required.
+ *    for freeing. It returns true when a call to tlb_flush_mmu() is required,
+ *    either because the queue is full or a folio is near its refcount limit.
  *
  *    tlb_remove_page() and tlb_remove_page_size() imply the call to
  *    tlb_flush_mmu() when required and has no return value.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 7b373294359b..e089fd3875f8 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1476,6 +1476,7 @@ vm_fault_t finish_fault(struct vm_fault *vmf);
 /* Leave separate reserves for administrators and concurrent reference gains. */
 #define FOLIO_REF_COUNT_LIMIT		(INT_MAX - (1U << 26))
 #define FOLIO_REF_COUNT_ADMIN_LIMIT	(INT_MAX - (1U << 25))
+#define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
 
 bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
 		unsigned int ref_count);
diff --git a/mm/memory.c b/mm/memory.c
index 047386270303..9bc3162edccf 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1915,8 +1915,8 @@ static unsigned long zap_pte_range(struct mmu_gather *tlb,
 	pte_unmap_unlock(start_pte, ptl);
 
 	/*
-	 * If we forced a TLB flush (either due to running out of
-	 * batch buffers or because we needed to flush dirty TLB
+	 * If we forced a TLB flush (either to release batched
+	 * references or because we needed to flush dirty TLB
 	 * entries before releasing the ptl), free the batched
 	 * memory too. Come back again if we didn't do everything.
 	 */
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index 5619ee967f3c..b01ba6456dae 100644
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -178,10 +178,7 @@ static bool __tlb_remove_folio_pages_size(struct mmu_gather *tlb,
 #endif
 
 	batch = tlb->active;
-	/*
-	 * Add the page and check if we are full. If so
-	 * force a flush.
-	 */
+	/* Add the pages before deciding whether we need to flush. */
 	if (likely(nr_pages == 1)) {
 		batch->encoded_pages[batch->nr++] = encode_page(page, flags);
 	} else {
@@ -189,6 +186,11 @@ static bool __tlb_remove_folio_pages_size(struct mmu_gather *tlb,
 		batch->encoded_pages[batch->nr++] = encode_page(page, flags);
 		batch->encoded_pages[batch->nr++] = encode_nr_pages(nr_pages);
 	}
+	/* Flush pending references well before new references are refused. */
+	if (unlikely((unsigned int)folio_ref_count(page_folio(page)) >=
+		     FOLIO_REF_COUNT_FLUSH_LIMIT))
+		return true;
+
 	/*
 	 * Make sure that we can always add another "page" + "nr_pages",
 	 * requiring two entries instead of only a single one.
-- 
2.56.0


