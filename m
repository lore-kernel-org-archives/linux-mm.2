Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B40DC606A337
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzpO/wEm
Received: by kanga.kvack.org (Postfix)
	id CBA5E6B05C0; Mon, 21 Dec 2026 21:51:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6A8F6B05C1; Mon, 21 Dec 2026 21:51:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B80B16B05C2; Mon, 21 Dec 2026 21:51:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 478A76B05C0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:51:46 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9F3C81C548C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:45 +0000 (UTC)
X-FDA: 85570093770.28.CBA8303
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf29.hostedemail.com (Postfix) with ESMTP id CF00C120014
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:51:43 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="xzpO/wEm";
	spf=pass (imf29.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907903;
	b=i2FUB+2DYmGF0S5jHzqQzd7ETifydy+1Lwf4SgQfwOX5yNMV6TZLJCVuO6UcIG83NVDW5C
	ZkpHvnoXCzArD92hcZaUfCvYYq7QCEFvDRpV2OvLdbXjymretE9MbI3BYvh7bm6wea4pJD
	aNhzMXT8NZEodmLpqHayDql8q9Th8UE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x3W/m7dy++GpY23OJFOjgLiBiEJDTPs39pezvd5dLRQ=;
	b=z6iOee9EbbyoGXBNIjQHf3NPxOO7LznvWj32AEPlzvg6ODUyzMn4qyfgXzmpJ5PGvmElOA
	MnUmcK8qsmL2kEmjlVTkmBOdD0qisnLH2YvaDcQmBMfQQl5hEVullI/ci0lCtg7A3o+ITr
	adM8FTjiSz57btb/YiCZrqkPrvM2rIk=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="xzpO/wEm";
	spf=pass (imf29.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f22cb83019so186737b3a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907903; x=1798512703; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x3W/m7dy++GpY23OJFOjgLiBiEJDTPs39pezvd5dLRQ=;
        b=xzpO/wEmdEYZSZKm9nOTKusXEVHAV4CdovDiSpdExoSfGqV/TyzVtJpfz+8ROQvfOf
         +y5DbBjNrWv8PMmhB1rupDx85XmMAkFpCT0uVe9DhxkomJkvJWLAvx5pg/gxVG1tSbVa
         oV7UdexmtRQjRCSLsWY/vx3o6GjJB47NNOY1NRc2hbBu9YJi5ntK1FGZFvwz9gbFJtZM
         7Ds+BZiFYArA6Bk6y9OXKtQJ27K4n9a+cwJn1uOd0mWlVm9KxpqXHAqVR1kyAXCpfqkn
         wMEiVjyRqPTG+5gkl/KEnDDOS+/q+RdQ9MykKdpw4pDy/vL6t1TtA2/Lrr74G7qujmaU
         9eNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907903; x=1798512703;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x3W/m7dy++GpY23OJFOjgLiBiEJDTPs39pezvd5dLRQ=;
        b=nRr0/K8MVH0o07wY4gFIGMgj5k9zH9FxZfcVpUNPOiqZy5q/3hLUzXa5UPReLeisX2
         Y02P2mOGQc1E7rKCchw0HNkVPBnJnAJFRhOikECduWy0TQxUwhj5A42bADNE4iVUHZlA
         pWlh9/Aaw1Uo6bnQbXHLaN5uSDIkNkF7tiI9rQ60y46U9ZvJCzcuTEE235naruGjv+g4
         yQ/WJAqVORfs7H6fLyPRYv40VUNaJUhZvgx4IqlWE0L8Ym/9/yzJw+GQz/JOh1tqGeNB
         5KPwdxjGdnU9xK/joTeg0X5/kLnxCBywSDhYIWXGKx30eCCv92TnBlRn6HHkl8egVJxw
         NQxg==
X-Gm-Message-State: AB4q+uELrNbFCZKB4mf73JM0xDHGnFMc/bkLNfx7yT/w53WjtCSyKpNX
	0GWLKAFBT4xFj4t7sZ19cTD+gUaSrcirCN0gh+kg8jQ0grusTvIg7N/8M4fRsO9cUtg=
X-Gm-Gg: AZFdTZev+4qNRRbwaxGkSy8bX9D/q2SaddymyPfUk6K1DRaQtN8jIRa7uHXUKDl5g0e
	DxLuIgbQ8xurDkJl6YHM4ZmScoJyMQ3+gGznCLlvmflq3FG5k2MuzjmhgrMRbsqBn8zO+3qCtND
	f1h0353QbeHuVHP949esu/yqbcpxDBQsPQ/BdpuBQaKzcHfze9B8PXggJVM53n6Pwc6BQ30XCG8
	LHA+5FhgS8jFLvMEkC0IxRpi5stjd6/RhynIWMowsVIGrlyeBuy3eAO4mAgNLdmFzhcu7tE1UNi
	tgyxvsAD/XwY6R6BJYOqp3zqGC6uxyGp+2rR+MY5Vh2/8dm3p0DwTZOlUMSli2Sj+dk9cz1xWqy
	hBN6uVBMeVPEfYyY9vCscuWyrYpXheMZpWpnA3h1sOqaR3aJcClRA+u7HpCkiPJ9cASPidHuNbD
	IOfl8tVsRspzAxzO39ShfYOkOQZmn49xvIPD4jwBYi4U1VfKRfxN+Xk0oU5jWvl1qw7ulsI/52X
	4jr7OayRdfV12EbNni5aVeQCH9y9Am4im0CWbzm9k0GlQ74GyczRR8Kx4OcaqXwrj6Ahj1tHBVj
	6v5wJTgSPHqiYRSgFS8ylsYBrjuA32KAoRxfNwbVjAADvVi+D/g8S5omP1phhbN7rnakETL7sE8
	CRxiC/P4=
X-Received: by 2002:a05:6a00:a244:b0:8e1:3ccf:bc40 with SMTP id d2e1a72fcca58-8f274dad7e6mr470066b3a.46.1797907902550;
        Mon, 21 Dec 2026 18:51:42 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:42 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 06/15] mm/swap: change the swapon lock into a percpu rwsem
Date: Tue, 22 Dec 2026 10:50:46 +0800
Message-ID: <20261222102026.16f384397572-7-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: j7nxjq6d1uw3tyzknip98ptkgw1gdkzt
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CF00C120014
X-Rspamd-Server: rspam01
X-HE-Tag: 1797907903-66877
X-HE-Meta: U2FsdGVkX1+rvrkWbpnr9S4Skb5MhuygTbJJbhWWvqe/+QHx+sK0rVLJz8LTKTUmATHN4QmmypgmbBtmfk//9bidWNynWbbFsTCSdJmsovJPPCDffIcKfr3yfDQGu+wwy22ZJPyPicU+bSpBAdJkP5iQH1JMY9NU1UEjWjQ9vFFs0zQSX755ZZQ7DZeLJrKdlyjNuQB7wDOUEkqbGWP+nZALcv7SPAZC/dd9Ra+Gs5LvqrH8lJezBx3xwhKtYYEcYOddRn7GZIQOZUih7s/uLqUDCfYz2Mfc5imjwJ2JXmhl46ZiQhkF7zJ5vpBvaaFZd4sS8o/u4hjog/ctx2NCyJ6W1XB+phkxYX0gDOGAfuDcdVHHA+tclYDkZiNUi0NiLqTR3Ph+ofRJdllh7i3GGmkRmuYNRgoFPb5dLfV9Dk4KoajTqE7VdZZL2xk4D0qW9d8kInZr4es6JAiop2yTXEYBjRKi5UPpz9coV+Wc0ncRnRfGNY7VaO2PRzP5F9lmT4u+Z5wVzpK+N5vAM313954H7SSDwL2HMGlZxhjMXx/Bp+gKMBx68H4IF3FULRBqlkEtuVIHIJz/Rns+Q+IQLeXkGcUea2e0BAIfDb50ZnNiWb3/MVSMIzkWohWOvwoueWmlFVu8icWkqp+iltWnvLHopooUAxVkioX58+hR4O7Yq1OSm+gdZQ1ETY/qRlhWYgVO0b/4JzPNZdtda+Eb5AkacX3l0j8u/eZDbzKA9brPBXEQStvlY+lQIdvqoaFliiJOgkwW9SrrF0Ncya27A/kPuUMb3FnfYf4x60kaRDQwM2gW3JfqyNeoT64XfArpWm9LwoZpe7hzDZp2+tj9nKG4CfkvNR2q1frgRNqCGZU19Z6Eq4gxCfSa3eZsJlSGXqFZ6lfw/QoL1bUPlcgMUMmX72v3TMN0kiX87RdlvxZf/MREq6NtbwmfDYbQDFy1EFp3jdyC3Ax9QH821s5
 AqWfchGh
 ZiCbcXAMT1NVzOTHAlaQ9Dh9LU0Rveen6UN3fmFJQuMQ5GOzLMdsD4Q36PKusBFQvpG+jB5MOmqt7R98S9fxI6i67SBZvkyGjjxFp4krjAWzbEVljdtkq8KGhh/FvR2pXRbsi+PoncNhrjrXGEP2wRH+y1lVR0aU9MOqZ4uGhLmNnKmXonkyJios9M8r+s2izByeCDTfheAIcgL9SWa27SndpAJ4a1l4Zc5r1u8IHuAuU8y6H7Jf2qY3MR5FbRD2zR/aE25msFBsbEVe8iJdpgF85DjpV+jm2HHwSZkObC0LmBW8KEh7n+/oWBrXJysNVW0LM7mYutw25/yZgdXN7m/CJlZ9VX+2QChkOrUJ00hQikORSC/j+sX6GI72jpgyttqtzefRiqa91RgU6SZxMpE/MjclbcXEHfVEgxBW0M4YGkcFCet3E+zDHhSEw0hjNMIMJnZDBwpFEJKzEhIWdPhNyEYfADGJvFPNdzIuS4rA/xSfK5ziTi2iCWSx7WVTyVzeTrra4TFUjusuN2f2iu0zy0qVvEyUF+4OQbMCN5O8MYki5z/A2PmT5xUZupaKK6v6/B1fnatkXGGGKXqd+TolpzecJaqD6XR7FYCh6YT2BNz7xR+udPn4qaOnqDGowpHYNRCQ7MaoORnwLlGTENWHHHm6GRmVJgu0E10zsq9JK2QGlK1MlY650rrhdVwbm/jROvSZA26HFpj58FGwxEWydU4OvwwDNZmBTdZ4qmYRUPP4aOAJX/cLwy8Uw+f+++CpC2zSTC619WyRW63obfJfUyYO4oLp3Ndg1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kairui Song <kasong@tencent.com>

Reading swap metadata is a common hot path, while swapon and swapoff
are costly and rare. Convert swap_lock from a spinlock to the
swapon_rwsem percpu rwsem so metadata readers (si_swapinfo,
swap_sync_discard, hibernation lookups) can run concurrently with only
a per-CPU counter update. Writers (swapon, swapoff, hibernation pin
updates) still serialize topology changes and exclude readers.

The existing swap_avail_lock protocol for writable/off-list/available-list
transitions is unchanged here; a later patch uses swapon_rwsem on the
device-selection path as well.

Also update comments in swap_info_struct and mm/swapfile.c to reflect
the lock rename.

Signed-off-by: Kairui Song <kasong@tencent.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
 include/linux/swap.h |   6 +--
 mm/swapfile.c        | 113 +++++++++++++++++++++----------------------
 2 files changed, 59 insertions(+), 60 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index e1589b995bd2..2aa48afa5ae3 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -192,15 +192,15 @@ struct swap_extent {
  * Most flags are immutable while the device is active. Teardown clears
  * SWP_ACTIVATED after draining allocations and live references.
  *
- * - SWP_USED reserves the descriptor under swap_lock. A failed swapon
+ * - SWP_USED reserves the descriptor under swapon_rwsem. A failed swapon
  *   or a completed swapoff clears it so the descriptor can be reused.
- * - SWP_WRITEOK updates take swap_lock, si->lock and
+ * - SWP_WRITEOK updates take swapon_rwsem (write), si->lock and
  *   swap_avail_lock, in that order. Readers holding any one of these
  *   locks serialize with the update.
  *   Cluster locks are taken separately. After clearing SWP_WRITEOK,
  *   swapoff takes and releases each cluster lock to wait for users
  *   that may have seen the flag set. This does not wait for pending I/O.
- * - SWP_HIBERNATION pins the device under swap_lock.
+ * - SWP_HIBERNATION pins the device under swapon_rwsem.
  */
 enum {
 	SWP_USED	= (1 << 0),	/* is slot in swap_info[] used? */
diff --git a/mm/swapfile.c b/mm/swapfile.c
index f1eec98a8ad4..8b32734af98a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -57,13 +57,12 @@ static void move_cluster(struct swap_info_struct *si,
 			 enum swap_cluster_flags new_flags);
 
 /*
- * Protects the swap_info array, and the SWP_USED flag. swap_info contains
- * lazily allocated & freed swap device info struts, and SWP_USED indicates
- * which device is used, ~SWP_USED devices and can be reused.
- *
- * Also protects swap_active_head total_swap_pages, and the SWP_WRITEOK flag.
+ * Serializes swapon/swapoff (writers) and protects the swap_info
+ * array, nr_swapfiles, total_swap_pages, and part of swap device
+ * info content (see comment of swap_info_struct). Read-side users
+ * take percpu_down_read() while inspecting this protected state.
  */
-static DEFINE_SPINLOCK(swap_lock);
+DEFINE_STATIC_PERCPU_RWSEM(swapon_rwsem);
 static unsigned int nr_swapfiles;
 atomic_long_t nr_swap_pages;
 /*
@@ -72,7 +71,7 @@ atomic_long_t nr_swap_pages;
  * check to see if any swap space is available.
  */
 EXPORT_SYMBOL_GPL(nr_swap_pages);
-/* protected with swap_lock. reading in vm_swap_full() doesn't need lock */
+/* protected with swapon_rwsem. reading in vm_swap_full() doesn't need lock */
 long total_swap_pages;
 #define DEF_SWAP_PRIO  -1
 unsigned long swapfile_maximum_size;
@@ -85,7 +84,7 @@ static const char Bad_offset[] = "Bad swap offset entry ";
 
 /*
  * all active swap_info_structs
- * protected with swap_lock, and ordered by priority.
+ * protected with swapon_rwsem, and ordered by priority.
  */
 static PLIST_HEAD(swap_active_head);
 
@@ -95,10 +94,10 @@ static PLIST_HEAD(swap_active_head);
  * This is used by folio_alloc_swap() instead of swap_active_head
  * because swap_active_head includes all swap_info_structs,
  * but folio_alloc_swap() doesn't need to look at full ones.
- * This uses its own lock instead of swap_lock because when a
+ * This uses its own lock instead of swapon_rwsem because when a
  * swap_info_struct changes between not-full/full, it needs to
  * add/remove itself to/from this list, but the swap_info_struct->lock
- * is held and the locking order requires swap_lock to be taken
+ * is held and the locking order requires swapon_rwsem to be taken
  * before any swap_info_struct->lock.
  */
 static PLIST_HEAD(swap_avail_head);
@@ -110,7 +109,7 @@ static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
 {
 	int _i = *i;
 
-	lockdep_assert_held(&swap_lock);
+	lockdep_assert_held(&swapon_rwsem);
 	while (_i < nr_swapfiles) {
 		struct swap_info_struct *si = __swap_type_to_info(_i++);
 
@@ -134,7 +133,7 @@ static inline struct swap_info_struct *__swap_iter(int *i, unsigned long flag)
  *
  * Visits all allocated swap_info descriptors, including unused ones.
  *
- * Context: The caller must hold swap_lock. The lock may be dropped during
+ * Context: The caller must hold swapon_rwsem. The lock may be dropped during
  * the loop body but must be re-acquired before the next iteration.
  */
 #define for_each_swap_dev(si) __for_each_swap_dev_flag(si, 0)
@@ -1306,10 +1305,11 @@ static void del_from_avail_list(struct swap_info_struct *si, bool swapoff)
 	if (swapoff) {
 		/*
 		 * Forcefully remove it. Clear SWP_WRITEOK for swapoff under
-		 * swap_lock, si->lock, and swap_avail_lock so the update is
-		 * visible to add_to_avail_list() and isolate_lock_cluster().
+		 * swapon_rwsem (write), si->lock, and swap_avail_lock so the
+		 * update is visible to add_to_avail_list() and
+		 * isolate_lock_cluster().
 		 */
-		lockdep_assert_held(&swap_lock);
+		lockdep_assert_held_write(&swapon_rwsem);
 		lockdep_assert_held(&si->lock);
 		si->flags &= ~SWP_WRITEOK;
 		atomic_long_or(SWAP_USAGE_OFFLIST_BIT, &si->inuse_pages);
@@ -1534,12 +1534,12 @@ static bool swap_sync_discard(void)
 	bool ret = false;
 	struct swap_info_struct *si, *next;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
 		if (!(si->flags & SWP_PAGE_DISCARD))
 			continue;
-		spin_unlock(&swap_lock);
+		percpu_up_read(&swapon_rwsem);
 		if (get_swap_device_info(si)) {
 			ret = swap_do_scheduled_discard(si);
 			put_swap_device(si);
@@ -1547,11 +1547,11 @@ static bool swap_sync_discard(void)
 		if (ret)
 			return true;
 
-		spin_lock(&swap_lock);
+		percpu_down_read(&swapon_rwsem);
 		if (plist_node_empty(&next->list))
 			goto start_over;
 	}
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 
 	return false;
 }
@@ -2355,7 +2355,7 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	int ret;
 	struct swap_info_struct *si;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	ret = __find_hibernation_swap_type(device, offset);
 	if (ret < 0)
 		goto unlock;
@@ -2379,7 +2379,7 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	si->flags |= SWP_HIBERNATION;
 
 unlock:
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	return ret;
 }
 
@@ -2391,7 +2391,7 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
  *
  * Look up the swap device for @device/@offset and atomically transfer
  * the SWP_HIBERNATION pin from @old_type (if valid) to the new device,
- * all under a single swap_lock critical section. This closes the
+ * all under a single swapon_rwsem writer section. This closes the
  * swapoff() window that exists when callers unpin and re-pin in two
  * separate operations.
  *
@@ -2411,28 +2411,28 @@ int repin_hibernation_swap_type(int old_type, dev_t device, sector_t offset)
 	struct swap_info_struct *old_si, *new_si;
 	int new_type;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 
 	new_type = __find_hibernation_swap_type(device, offset);
 	if (new_type < 0) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return new_type;
 	}
 
 	new_si = swap_type_to_info(new_type);
 	if (WARN_ON_ONCE(!new_si)) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return -ENODEV;
 	}
 
 	old_si = swap_type_to_info(old_type);
 	if (new_si == old_si) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return new_type;
 	}
 
 	if (WARN_ON_ONCE(new_si->flags & SWP_HIBERNATION)) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		return -EBUSY;
 	}
 
@@ -2440,7 +2440,7 @@ int repin_hibernation_swap_type(int old_type, dev_t device, sector_t offset)
 		old_si->flags &= ~SWP_HIBERNATION;
 	new_si->flags |= SWP_HIBERNATION;
 
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	return new_type;
 }
 
@@ -2458,11 +2458,11 @@ void unpin_hibernation_swap_type(int type)
 {
 	struct swap_info_struct *si;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	si = swap_type_to_info(type);
 	if (si)
 		si->flags &= ~SWP_HIBERNATION;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 }
 
 /**
@@ -2487,9 +2487,9 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 {
 	int type;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	type = __find_hibernation_swap_type(device, offset);
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 
 	return type;
 }
@@ -2499,13 +2499,13 @@ int find_first_swap(dev_t *device)
 	int ret = -ENODEV;
 	struct swap_info_struct *si;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	for_each_avail_swap_dev(si) {
 		*device = si->bdev->bd_dev;
 		ret = si->type;
 		break;
 	}
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 	return ret;
 }
 
@@ -2534,7 +2534,7 @@ unsigned int count_swap_pages(int type, int free)
 {
 	unsigned int n = 0;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	if ((unsigned int)type < nr_swapfiles) {
 		struct swap_info_struct *sis = swap_info[type];
 
@@ -2546,7 +2546,7 @@ unsigned int count_swap_pages(int type, int free)
 		}
 		spin_unlock(&sis->lock);
 	}
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 	return n;
 }
 #endif /* CONFIG_HIBERNATION */
@@ -2872,10 +2872,10 @@ static unsigned int find_next_to_unuse(struct swap_info_struct *si,
 	unsigned long swp_tb;
 
 	/*
-	 * No need for swap_lock here: we're just looking
+	 * No need for swapon_rwsem here: we're just looking
 	 * for whether an entry is in use, not modifying it; false
 	 * hits are okay, and sys_swapoff() has already prevented new
-	 * allocations from this area (while holding swap_lock).
+	 * allocations from this area (while holding swapon_rwsem).
 	 */
 	i = prev + 1;
 	while (i < si->max) {
@@ -3013,8 +3013,8 @@ static int try_to_unuse(unsigned int type)
 
 /*
  * After a successful try_to_unuse, if no swap is now in use, we know
- * we can empty the mmlist.  swap_lock must be held on entry and exit.
- * Note that mmlist_lock nests inside swap_lock, and an mm must be
+ * we can empty the mmlist. swapon_rwsem must be held on entry and exit.
+ * Note that mmlist_lock nests inside swapon_rwsem, and an mm must be
  * added to the mmlist just after page_duplicate - before would be racy.
  */
 static void drain_mmlist(void)
@@ -3166,8 +3166,7 @@ static int setup_swap_extents(struct swap_info_struct *sis,
  */
 static void swap_device_enable(struct swap_info_struct *si)
 {
-	spin_lock(&swap_lock);
-
+	percpu_down_write(&swapon_rwsem);
 	spin_lock(&si->lock);
 	spin_lock(&swap_avail_lock);
 	si->flags |= SWP_WRITEOK;
@@ -3177,7 +3176,7 @@ static void swap_device_enable(struct swap_info_struct *si)
 	atomic_long_add(si->pages, &nr_swap_pages);
 	total_swap_pages += si->pages;
 	plist_add(&si->list, &swap_active_head);
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 
 	add_to_avail_list(si);
 }
@@ -3190,7 +3189,7 @@ static int swap_device_disable(struct address_space *mapping,
 	unsigned long offset, end;
 	int err = -EINVAL;
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	plist_for_each_entry(si, &swap_active_head, list) {
 		if ((si->flags & SWP_WRITEOK) &&
 		    si->swap_file->f_mapping == mapping) {
@@ -3224,12 +3223,12 @@ static int swap_device_disable(struct address_space *mapping,
 
 	end = ALIGN(si->max, SWAPFILE_CLUSTER);
 unlock:
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	if (err)
 		return err;
 
 	/*
-	 * The swap allocator doesn't take swap_lock. Looping through every
+	 * The swap allocator doesn't take swapon_rwsem. Looping through every
 	 * cluster lock after clearing SWP_WRITEOK ensures that allocators see
 	 * the updated flag and that no allocation remains in flight.
 	 */
@@ -3342,7 +3341,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 		atomic_dec(&nr_rotate_swap);
 
 	mutex_lock(&swapon_mutex);
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	spin_lock(&p->lock);
 	drain_mmlist();
 
@@ -3353,7 +3352,7 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	p->max = 0;
 	p->cluster_info = NULL;
 	spin_unlock(&p->lock);
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	arch_swap_invalidate_area(p->type);
 	zswap_swapoff(p->type);
 	mutex_unlock(&swapon_mutex);
@@ -3373,9 +3372,9 @@ SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
 	 * can reuse this swap_info in alloc_swap_info() safely.  It is ok to
 	 * not hold p->lock after we cleared its SWP_WRITEOK.
 	 */
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	p->flags = 0;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 
 	err = 0;
 	atomic_inc(&proc_poll_event);
@@ -3538,13 +3537,13 @@ static struct swap_info_struct *alloc_swap_info(void)
 		return ERR_PTR(-ENOMEM);
 	}
 
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	for (type = 0; type < nr_swapfiles; type++) {
 		if (!(swap_info[type]->flags & SWP_USED))
 			break;
 	}
 	if (type >= MAX_SWAPFILES) {
-		spin_unlock(&swap_lock);
+		percpu_up_write(&swapon_rwsem);
 		percpu_ref_exit(&p->users);
 		kvfree(p);
 		return ERR_PTR(-EPERM);
@@ -3569,7 +3568,7 @@ static struct swap_info_struct *alloc_swap_info(void)
 	plist_node_init(&p->list, 0);
 	plist_node_init(&p->avail_list, 0);
 	p->flags = SWP_USED;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	if (defer) {
 		percpu_ref_exit(&defer->users);
 		kvfree(defer);
@@ -4004,9 +4003,9 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	 * Clear the SWP_USED flag after all resources are freed so
 	 * alloc_swap_info can reuse this si safely.
 	 */
-	spin_lock(&swap_lock);
+	percpu_down_write(&swapon_rwsem);
 	si->flags = 0;
-	spin_unlock(&swap_lock);
+	percpu_up_write(&swapon_rwsem);
 	if (inced_nr_rotate_swap)
 		atomic_dec(&nr_rotate_swap);
 	if (swap_file)
@@ -4024,7 +4023,7 @@ void si_swapinfo(struct sysinfo *val)
 	struct swap_info_struct *si;
 	unsigned long nr_to_be_unused = 0;
 
-	spin_lock(&swap_lock);
+	percpu_down_read(&swapon_rwsem);
 	for_each_swap_dev(si) {
 		unsigned long flags = READ_ONCE(si->flags);
 
@@ -4033,7 +4032,7 @@ void si_swapinfo(struct sysinfo *val)
 	}
 	val->freeswap = atomic_long_read(&nr_swap_pages) + nr_to_be_unused;
 	val->totalswap = total_swap_pages + nr_to_be_unused;
-	spin_unlock(&swap_lock);
+	percpu_up_read(&swapon_rwsem);
 }
 
 /*


