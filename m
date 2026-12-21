Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8177606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 22:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=airmail.cc header.i=@airmail.cc header.a=rsa-sha256 header.s=mail header.b=fJunZ1/K
Received: by kanga.kvack.org (Postfix)
	id EED906B05B4; Mon, 21 Dec 2026 17:03:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E9E916B05B5; Mon, 21 Dec 2026 17:03:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB45D6B05B6; Mon, 21 Dec 2026 17:03:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B32C76B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 17:03:28 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 305111212C1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:03:28 +0000 (UTC)
X-FDA: 85569367296.22.FDF31A4
Received: from mail.cock.li (mail.cock.li [37.120.193.123])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1FF291A0021
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 22:03:22 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=airmail.cc header.s=mail header.b="fJunZ1/K";
	dmarc=pass (policy=quarantine) header.from=airmail.cc;
	spf=pass (imf19.hostedemail.com: domain of mgrove@airmail.cc designates 37.120.193.123 as permitted sender) smtp.mailfrom=mgrove@airmail.cc
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797890606;
	b=rCoL5+EaKVuYrZiRojR8x1WrFoHkFtgrQp5gDiY1w10V+5BHp4LyNjScjs1I4v7GpW1Mgy
	sPkJj9rVAtJKbhA5DYT+UIP0svFTXlTe3ZrcE5V8yG5uf6+Y855WNmuSEM3iEcBeEhV4UG
	w3l9UHJWVuCEea8IlID8u1OIRJf0/+Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797890606;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LBY/osW67FqyW0xfIFlHj4/qIuFringZCqRl+UQolCY=;
	b=kx7Gq39yDFx/Cyb1xGXoeR93QzMrSKf9WfNvqOb3bqHM4DvYpAVZCc6ZMqRx+Q/i86XXdO
	bIn5po1yow9SsBlSPcXLYfcn5mDoewDwXu1cUpegOZipDMBZ61lOwmw/RmLI+UdChQ+DxH
	yGYwrojTCMiid1AzomXTrYyUqqGH+K8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=airmail.cc header.s=mail header.b="fJunZ1/K";
	dmarc=pass (policy=quarantine) header.from=airmail.cc;
	spf=pass (imf19.hostedemail.com: domain of mgrove@airmail.cc designates 37.120.193.123 as permitted sender) smtp.mailfrom=mgrove@airmail.cc
From: "M. Grove" <mgrove@airmail.cc>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=airmail.cc; s=mail;
	t=1797890599; bh=mPL5zGy7lLHGmRn1WdDYlGd9umBXKGG9nrv40S7oA8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fJunZ1/KEKzWMY8laeivrLVUarfBhgNQFWI03oaAePkUo0OsaNR2+5+3kHVnW3vLh
	 43JewBfbipY9VGQnUJq4XCtZtsCH+hwpYp+sKDg3129A3gJnyqTW5cfwlM74NnGsTZ
	 6XVq5jH1tbKPQOq1VbGng8yxSdJnuRF1PNhTh6v/ezbqAZldyjGqk/KAoocw8VhYWf
	 xJ+JIzhTo6fc8+BQQpaD+aV/2zcxXXcu1Njx2HiLCsGHmlj713BYeBRUX36qC3k2Vu
	 0XTlSj/Nn/w+eeKche/oaRpfXQxTIHB4rhAol+wqruUqX7r3+CjJs/SXMEf2xG5TEz
	 IpbFR3xzWLBJg==
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>
Subject: [PATCH v2] mm/filemap: queue non-exclusive folio waiters ahead of exclusive
Date: Mon, 21 Dec 2026 22:00:51 +0000
Message-ID: <179789045501.842117.5512830944167265831@airmail.cc>
In-Reply-To: <20261029194048.5faf664d805bff08d3001e29@linux-foundation.org>
References: <179296822701.680532.8543194155713536453@airmail.cc> <20261029194048.5faf664d805bff08d3001e29@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1FF291A0021
X-Stat-Signature: sb6p749rn8n7a8prm9axwryfb9gi9bdo
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,URIBL_DM_SURBL,URIBL_MULTI_SURBL_HEADERS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797890602-875673
X-HE-Meta: U2FsdGVkX18IIQKUl0dVsC8eBk8YpSZsfmpe3SRZGfBmv2RKaCEEXovagK7BXqwpjiFV/1WXEnGRlbBFAwGXYHLVdRAD5fZYQ1XYovJjHCujOqj7ldulMoqB8cvAfG5Mrw2bEhyBLdolcLvq4ZhhAWHx35aQThuq9H2fHMboksB7duXSZUZGWO3ZHjbLnhlYfejNAE5v1dfOLWWbjRvwk9KbW6Op4G/wU4yUFsbEhCBkzN3zmxrpUI55JYU1WNzugqXD+z3d0KzRqG8MeJMmWtQsfezWI5XJ9jCTd0QtS7MKRFMEghoJftEYECMu8CvJUbt3LRTRbxxxXOctMGkrbO4Hbrxg2zdDrbknQ67W7LxVP/lEooR9T0oYKbu7dA8UZUnYotGoHVMcX60cV3O6EPDoInBB95WxIP7uM5fjAFXtRcuukBWBoxEWNna1eD4nT9xUsOWfO2pggUdUsuePhFsxbide6aVJgzD3Aa1/cRlahrKBMGWPleqppW9D1SZAE1gFzJc6AdDGqrBI/JBGx/Zie75YkqTfbmOa6he8Yr0fogC9ZUQTtbTOzUEPs53zz/5CTUNTO8DLI1PI0P5OCHv/MzzWjpj8mOS/JHY7Wr3e/meDaChSoI73NayGPurYtPeBFwJackTp7QcuVOxMf81ACat9aELvvAE5CRYdrfCbX4nvI1x7Gs0n5CYSZT0Jx/0kTRGckglokzPI5EwSM9iffm6KGle53LSbbWGW385iAKMu3PO68zlThdSJAbTc2+foewPRMfjPZksB/TT1qFLOoLNAX6Am72R50ZEgy6CG+aEkAU5jd2Wws54V8sQtYLNmTxb/1Z41O/5qNcq4+FhCOdiUX/TJza+zDfsvmvIJe4I8Gfs3reKxQA62g/pYRSVBBwShmIuoHVWnEmZ7A3D0QKxzkK2gV+JHInqgpd7uPrDFx3JDiSgj+2zEq2hrxsBZLOBtnyQHEZLXiVd
 SRb6cKuo
 BMU0hHxjbydtOnr4pWyLffCavixYY3PkF1NoQjkKEETuNCi6nWEtQYRmMpR1ioI8bNKx46P+R01Dmr3zkuULDvi2CJN6LOkVh+0arxI5j5Ak9S+umIqr4YvMeHuLJieHsPFvbGMirelWnZVhV0K02xzGTsjuDdqcX7WXTIFV+cA9p967y5R/hSZ6vO2EBfWL9YUGVfzG1WbtUlBBU1XVIIcpiqAPIR+QysJfKIdBnuw+AWinzpRYT2fdYh4qix1gHAaxfk/18KiFdwmzooPm9fG3fxZdYC05NcwkZfJyNWNEJ+j96/36pykUdrrZX53kKZu/HubmOWM/pyX3ySMsAU+beQIhbrtFJONEeaTYoCZzzYVI3hUwU/NsoziKm2w5Ysfb060/pssHwTXHR6tXRqoH8Ipa0VbraYjvBKlCYIDmJLXUplZw1aKlqpPmZ9Zjdp21lzzZXpYoVeazaIyjffpTet22P6iK9IMatcV2/o34iLuedDO/z2/TZyAWOdFpd8pwM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task waiting on a locked folio can sleep forever even though the folio is
already unlocked, if it queued behind a task waiting to take the folio lock
itself.

When a folio is unlocked, folio_wake_bit() wakes its waiters with
__wake_up_common(..., nr_exclusive=1).  That function goes through the
waiters in queue order and stops as soon as it has woken one exclusive
waiter.  Exclusive waiters are the ones waiting for the folio lock (from
folio_lock()); non-exclusive waiters only wait for the unlock (shared
waiters, and the DROP waiters used by do_read_cache_folio() and
filemap_update_page(), which drop their reference to the folio before
sleeping).

folio_wait_bit_common() put every waiter at the back of the queue.  So if
an exclusive waiter was already queued, a non-exclusive waiter added after
it sat behind that stop point and was never visited: it was not woken, and
the waker never set its WQ_FLAG_WOKEN flag, even though the wakeup ran and
the folio became unlocked and uptodate.  The task stayed in uninterruptible
sleep (D state) in folio_wait_bit_common() until some later lock or unlock
of the same folio woke it; a fresh read of the page returned immediately in
the meantime.

How it is hit: a task adds a shared or DROP wait on a locked folio after
another task has already queued a folio_lock() wait on the same folio, and
the folio is then unlocked.  On x86-64 servers we saw reader threads stuck
in this wait while fresh reads of the same range answered in 4-108 ms; they
only progressed one page each time the same folio was locked and unlocked
again.

Measured with a temporary counter added to __wake_up_common(): after the
walk stops, it counts the matching non-exclusive waiters left behind.  On
an unmodified kernel one 10-minute userspace stress run counted 363 skipped
waiters; after changing the folio_wait_bit_common() site it counted 1, and
after also changing softleaf_entry_wait_on_locked() it counted 0.  A small
in-kernel test (one folio: one task holds the lock, an exclusive waiter
queues 50 ms later, a shared waiter 100 ms after that, then the lock is
released) counts 1 skipped waiter on the base kernel and 0 with this patch.
The counter and the test were only for measurement and are not part of the
patch.

Fix: keep exclusive waiters at the back as before (they keep their FIFO
order and are still woken one at a time), and put non-exclusive waiters at
the front.  Then the wake loop meets every non-exclusive waiter before it
can stop at an exclusive one.  This is done at the two places where
non-exclusive folio waiters are queued: folio_wait_bit_common() and
softleaf_entry_wait_on_locked().

Rebased onto mm-stable 68d9de88d78d.

Signed-off-by: M. Grove <mgrove@airmail.cc>
---
Answers to the review questions:

* What the bug is, how it is hit and how it was observed: see the commit
  message above.  A test kernel built from mm-stable 68d9de88d78d with the
  temporary counter and in-kernel test reports folio_skipped=1 on the base
  and folio_skipped=0 with this patch.

* syzbot report 9db0864859224b833108 ("INFO: task hung in read_cache_folio
  (6)"): no, this patch does not fix that report, and I am no longer
  claiming it does, so there is no Reported-by/Closes tag.  Its console log
  from the 2026-12-19 crash (arm64) shows that the reproducer's NBD server
  disconnected at t=43 s while four reads of nbd3's first page were in
  flight (read@0,1024,2048,3072, 1024 B each); with nbd's timeout set to 0
  the driver only prints "Possible stuck request ... Runtime 330 seconds"
  every 30 s and restarts its timer.  A read that never completes keeps its
  folio locked, so when udevd later scans the partition table,
  do_read_cache_folio() waits for a lock that those unfinished reads still
  hold.  That is a wait for I/O that never arrives, not the missed wakeup
  fixed here: in our bug the unlock has already happened, PG_locked is
  clear and the folio is uptodate, but the waiter was never woken.

* The 2026-10-26 series (now 8ccb6ded6a47 "mm/filemap: don't lose a folio
  lock wakeup to a signal", in 7.4-rc2 and in mm-stable): a different bug.
  There, an exclusive waiter leaves the wait loop on a fatal signal; if the
  unlock then happens before finish_wait(), the wakeup stops at that
  waiter, and the waiter returns -EINTR without taking the lock, so waiters
  behind it are not woken either.  Josef's fix retries taking the lock
  after finish_wait().  Our bug needs no signal and no such race: the
  non-exclusive waiter is put behind an exclusive waiter when it is queued,
  and the exclusive waiter is woken normally.  The test still counts 1
  skipped waiter on mm-stable 68d9de88d78d (which already has
  8ccb6ded6a47) and 0 with this patch.

* "#sys test": syzbot's #syz test email interface has been disabled since
  2026-11-11 (google/syzkaller issue 8122, still open), so I did not send
  one.

* Current mainline (after the wait-tail-only series merged for 7.5):
  __add_wait_queue() now adds at the back and the *_tail helpers are gone.
  There the same two places become: exclusive waiters use
  __add_wait_queue(), non-exclusive waiters use list_add(&wait->entry,
  &q->head).  That series' own comment in __wake_up_common() still says
  that non-exclusive waiters queued behind an exclusive waiter are not
  woken.  I can send that version if you prefer it against a rebased
  mm-stable.

 mm/filemap.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)
diff --git a/mm/filemap.c b/mm/filemap.c
index b529d7511cbd..d34d00a2ee26 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1295,8 +1295,18 @@ static inline int folio_wait_bit_common_timeout(struct folio *folio, int bit_nr,
 	 */
 	spin_lock_irq(&q->lock);
 	folio_set_waiters(folio);
-	if (!folio_trylock_flag(folio, bit_nr, wait))
-		__add_wait_queue_entry_tail(q, wait);
+	if (!folio_trylock_flag(folio, bit_nr, wait)) {
+		/*
+		 * A non-exclusive (shared/DROP) waiter must queue ahead of
+		 * exclusive folio_lock waiters: the nr_exclusive=1 wake walk
+		 * stops at the first exclusive match, so a non-exclusive
+		 * waiter behind one is never visited and never woken.
+		 */
+		if (behavior == EXCLUSIVE)
+			__add_wait_queue_entry_tail(q, wait);
+		else
+			__add_wait_queue(q, wait);
+	}
 	spin_unlock_irq(&q->lock);
 
 	/*
@@ -1451,7 +1461,7 @@ void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *ptl)
 	spin_lock_irq(&q->lock);
 	folio_set_waiters(folio);
 	if (!folio_trylock_flag(folio, PG_locked, wait))
-		__add_wait_queue_entry_tail(q, wait);
+		__add_wait_queue(q, wait);
 	spin_unlock_irq(&q->lock);
 
 	/*


