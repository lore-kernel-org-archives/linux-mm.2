Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02F3D606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XZEhknWv
Received: by kanga.kvack.org (Postfix)
	id 21C5C6B06AD; Wed,  9 Dec 2026 22:25:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A54C6B06AF; Wed,  9 Dec 2026 22:25:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 091146B06B0; Wed,  9 Dec 2026 22:25:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D198E6B06AD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:48 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4EAEF16060C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:48 +0000 (UTC)
X-FDA: 85526633976.21.D839DAF
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5DD7A160009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:44 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=XZEhknWv;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf08.hostedemail.com: domain of shijing.wuqi@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=shijing.wuqi@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873146;
	b=FmxPg1HxFZNsQ2WaQCoPyKzB47JbQYyy0MUmZ0u+tcPLyDAqIHE1WiZETx+brE903yhAgv
	abdNjuv81LlGQBwZduXgbpyzrjkDUniuGdpDgJ1WA97zsaFVizBhS+GAQTV8uk57hiItMQ
	mVezwE8LtWBNV80y2K1jLw2zS+hVZFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=IUgnaWeQetmu4i/8xB/mm+ymSpc//qD4VKYm/bppRw0=;
	b=icGBDxaLxp4dF7AXMEbx8D/uG4Pdg4TpxxXRJMaaU3kGPf6TU6AqBDhI+4ShFASQ/2fnTR
	I3qGWZoXPg1QMaupTJMEADJ6A4kVAIZj079tafp1UoppHJiO5TPe3ZnfrkfJrHc+MEB4xy
	lzKruSGuGfAezmy92lyekGDvfsYaZp0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=XZEhknWv;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf08.hostedemail.com: domain of shijing.wuqi@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=shijing.wuqi@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796873142; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=IUgnaWeQetmu4i/8xB/mm+ymSpc//qD4VKYm/bppRw0=;
	b=XZEhknWv+7Q2F6X1dx2w0n+56jg+C+9uuD/5iLHFOWLI7mTF6y6bS+TGO4N/lQ6pVicMWUcNRoR2VxMSERuZX6gdWvJnr3dlBUEv6M2wKmLwIRlZSBvaT9UHO0kN2it203hImyY2JD/MYR04hI15aH9jH6VvwhB5zx0mHGXi5nM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=shijing.wuqi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGvFT65_1796873125;
Received: from localhost.localdomain(mailfrom:shijing.wuqi@linux.alibaba.com fp:SMTPD_---0XGvFT65_1796873125 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 11:25:41 +0800
From: Qi Wu <shijing.wuqi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org
Cc: Lorenzo Stoakes <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] mm/secretmem: avoid spurious SIGBUS on concurrent faults
Date: Thu, 10 Dec 2026 11:25:22 +0800
Message-ID: <20261210032522.27628-1-shijing.wuqi@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5DD7A160009
X-Stat-Signature: z8ngxmkc4ns6q8eibnmy56jii9ntqom4
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796873144-328171
X-HE-Meta: U2FsdGVkX19fDJH9WuDGnQSg1WZCn2QLjxML8KiL3pghfaPByfGFNKZdBVrz7eipnuRCXVM9gFMU7hGZl0qucDULq4zn//HMpPrmHMEtnOVwwpuIJcpk+BzLH3fbf0X2ZwNBZQSy/NS2P7SPp/TPAUF/S8xGXmMY/4tf5TDdOIlZOdbTXZnCy20nFJHnE4PHP/ecOIu/MRDZyRQ0bi3VsjLE0tGVhP4qIl+hanJi/6whdbmF0S0Fg10An/x/dAmJwjNpS7Wndw8gdbw4a8Dg6L6tBWhyl+OdfU8KJbJbmzk2S4S/toGYxnka4QDZd37WuF/86wNBtwwVqWZ7JJaRmaZV9V7ZLurR/N6rJV73Ck7fojH99TmNJOq/10nDFSaUI8anaX5uRcx/wN2RLw04k6Rkz5iQfjxm7lGllLNuFamiXqZ5y1deJQxoApPZ7mCNshA/dF0WIkVg2pd9ub86OmMrOFs2Ob65beEDc7JoYrsP5aPXLjF5Cp4sRMavgFJgBRhNNwWfBmLGK/ZYDVnnNgKyx26dhY3hPMtcLt0DB3O3iHgAu8i55to25PpGcz4m6i05fRw3aO5Odtr7nGfrRFZsbIH+kVRdsTqZ0W/cdHjVHEuL8DGje7JoYkM5AE3lTCUtfh0OFdW22j/fJCJNnbVZmI4dK1NrD1/nuC4Ljoq+C5FZb3F8mYETU2AfbuvmrraAuJR+OvRwJXGg4I6dvJ/nMdmrpi/bS6XB/m1X9K+ZAhqP9ATijUIJGqBO+LyHTj9mNQQGeD+CnA3GY6eqATb8Cy1xV0eK5Zwje8pZRwDPmuBNFnDPWDrtGyUBoP6N8ag1L+kQ8opaNo64V/6wOFzlu4AW/lRP+c8phFxOueL1TyZvkuT5k1Dt1InXwKlz7h6McvqzVbgnqg/SGnQZN4ua4zfy+7abjZ+QEcYCUhPauZ72Ox/T72SAKKfbgoNN2ViBkxQQMPvrmNGlGdM
 dITyU/CR
 V7CCFkvEI9Xt6ROsq30CDgKg97ks4VBcf5g5M1VO44hwB374G6ppDQGj8t62cO1dI0EJ1FGzaoHgCBMZdotvngjvnecWa6wcOm0uJv8JEjcNow1lkiiAf4FZXGbKkkOTcXarbxtF/MErWrGPSru57WLHYwgfUZVIbEzWc2OEP12hZ5zJCUm4K9g8Us8Ja4ZvrJfjntsHmfXqMfPkuQDZBa2RdK1vzpxAPpMFoKzoKSk/uwjsC9GCbd54x1Ysfetebj76pn+MIUSh+txwCyHNU58auc/DL35/0a/0zThg3zSF86/GaeXU2Nq32JqGcCy+Wl96Zb9kob3p3n0YYC57Z8K+Pkw6j6OWHAMtFysuvHNW+dW+kp2slPr9aPKDbMddQ9LANAjK9n5OPeEknCcecPUsrrr0nmWFxPzNlxALvRO31lg6h6vhwM7Ro2w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

secretmem_fault() charges a folio against the user's RLIMIT_MEMLOCK
allowance before adding it to the page cache.  The page cache only
serialises the insertion itself, and filemap_invalidate_lock_shared() is
a shared lock, so two faults on the same pgoff of the same inode can
both find the offset empty and both try to charge.

When the remaining allowance covers one page but not two, the second
fault fails at secretmem_account_folio() and returns VM_FAULT_SIGBUS
while the first fault goes on to insert its folio.  Both faults only
ever need a single page, so the second one is rejected spuriously; a
retry afterwards succeeds, because the folio is in the cache by then
and needs no further allowance.

Add a per-inode mutex covering allocation, charging and insertion, and
re-check the page cache under it.  A fault that waited for the lock
then finds the winner's folio and reuses it instead of charging again.
Faults that find a folio already cached never take the lock, so
re-faulting an existing offset stays parallel.

Accounting is unchanged: the allowance is still charged once per folio
inserted and every error path still refunds.

A reproducer maps one memfd_secret fd MAP_SHARED into several
processes, leaves room for a single page of RLIMIT_MEMLOCK allowance
and faults on the same offset simultaneously.  A control run faults
distinct offsets, where no folio can be shared and a SIGBUS is a
genuine over-limit failure.  64 children over 50 rounds for the shared
case, 8 children over 5 rounds for the control:

                              faults   SIGBUS  retry_ok  retry_fail
  before, shared pgoff          3200      939       939           0
  before, distinct pgoff          40       35         0          35
  after,  shared pgoff          3200        0         0           0
  after,  distinct pgoff          40       35         0          35

All 939 SIGBUS in the "before, shared pgoff" row succeeded on retry,
which shows the folio was available and no extra allowance was needed.
All 35 in the control rows failed on retry, which is what an over-limit
fault looks like.

Disclosure: an AI coding assistant helped analyse the race, write the
reproducer and draft this changelog.  The fix and all measurements were
reviewed and run by the author.

Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
Signed-off-by: Qi Wu <shijing.wuqi@linux.alibaba.com>
---
This is an RFC because the mutex serialises first-time allocation across
all offsets of an inode rather than only the same offset.  A per-offset
wait would be finer but needs more machinery, so feedback on whether the
coarser scope is acceptable would be welcome.

Note: the reproducer measurements above were run on 7.3.7 with the
equivalent patch; this patch is compile-tested on mainline b83b037f934e.

 mm/secretmem.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56790..d977db890ba7 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -11,6 +11,7 @@
 #include <linux/mount.h>
 #include <linux/memfd.h>
 #include <linux/bitops.h>
+#include <linux/mutex.h>
 #include <linux/printk.h>
 #include <linux/pagemap.h>
 #include <linux/syscalls.h>
@@ -52,6 +53,8 @@ bool secretmem_active(void)
 struct secretmem_inode_state {
 	struct user_struct	*user;
 	atomic_long_t		nr_pages_accounted;
+	/* Serialises allocation, charging and insertion in secretmem_fault(). */
+	struct mutex		alloc_lock;
 };
 
 static bool __secretmem_account_pages(struct user_struct *user,
@@ -127,14 +130,41 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 retry:
 	folio = filemap_lock_folio(mapping, offset);
 	if (IS_ERR(folio)) {
+		/*
+		 * Serialise allocation, charging and insertion against other
+		 * faults on this inode.  The page cache only serialises the
+		 * insertion itself, so without this a fault that looks up the
+		 * cache while another fault sits between charging the
+		 * allowance and adding its folio finds nothing, charges a
+		 * folio of its own, fails and reports SIGBUS, even though both
+		 * faults only ever need a single page of allowance.
+		 *
+		 * Faults that find a folio already in the page cache never
+		 * take this lock, so re-faulting an existing offset stays
+		 * parallel.
+		 */
+		mutex_lock(&state->alloc_lock);
+
+		/*
+		 * Another fault may have inserted a folio while we waited,
+		 * in which case it charged the allowance already.
+		 */
+		folio = filemap_lock_folio(mapping, offset);
+		if (!IS_ERR(folio)) {
+			mutex_unlock(&state->alloc_lock);
+			goto mapped;
+		}
+
 		folio = folio_alloc(gfp | __GFP_ZERO, 0);
 		if (!folio) {
+			mutex_unlock(&state->alloc_lock);
 			ret = VM_FAULT_OOM;
 			goto out;
 		}
 
 		if (!secretmem_account_folio(state, folio)) {
 			folio_put(folio);
+			mutex_unlock(&state->alloc_lock);
 			ret = VM_FAULT_SIGBUS;
 			goto out;
 		}
@@ -143,6 +173,7 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 		if (err) {
 			secretmem_unaccount_folio(state, folio);
 			folio_put(folio);
+			mutex_unlock(&state->alloc_lock);
 			ret = vmf_error(err);
 			goto out;
 		}
@@ -158,6 +189,7 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 			 */
 			set_direct_map_default_noflush(folio_page(folio, 0), 1);
 			folio_put(folio);
+			mutex_unlock(&state->alloc_lock);
 			if (err == -EEXIST)
 				goto retry;
 
@@ -167,8 +199,10 @@ static vm_fault_t secretmem_fault(struct vm_fault *vmf)
 
 		addr = (unsigned long)folio_address(folio);
 		flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
+		mutex_unlock(&state->alloc_lock);
 	}
 
+mapped:
 	vmf->page = folio_file_page(folio, vmf->pgoff);
 	ret = VM_FAULT_LOCKED;
 
@@ -273,6 +307,7 @@ static int secretmem_init_inode_priv(struct inode *inode)
 		return -ENOMEM;
 
 	state->user = get_uid(current_user());
+	mutex_init(&state->alloc_lock);
 	inode->i_private = state;
 	return 0;
 }
-- 
2.47.3


