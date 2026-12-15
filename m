Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F41B5606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:09:38 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 22C9F6B05B2; Tue, 15 Dec 2026 08:09:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B5A26B05B3; Tue, 15 Dec 2026 08:09:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CBEB6B05B4; Tue, 15 Dec 2026 08:09:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E3E3F6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:09:37 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9CC021C4014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:09:37 +0000 (UTC)
X-FDA: 85546249194.20.BA0D814
Received: from outboundhk.mxmail.xiaomi.com (outboundhk.mxmail.xiaomi.com [207.226.244.123])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6BE4C80012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:09:34 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=quarantine) header.from=xiaomi.com;
	spf=pass (imf02.hostedemail.com: domain of donghui@xiaomi.com designates 207.226.244.123 as permitted sender) smtp.mailfrom=donghui@xiaomi.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340175;
	b=orLikCZSeLGw2PDPNCDiGzPmkMysf/dVsbswX9vhomcwFvU6J4g8L3379AXiXBfFJanpSS
	CrHLQcmJ1CfSXOqAXdUYdr2va0tquHgmMDh3hVMFz/6x4sKx0+wSDVCrHmABKq6wisind4
	wlP+ezALV8qTBnvpCWKOrU1k5wmJArs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cKfyTEqs8qVFU+q9AbjEUUEX2D8+lhxVMdxyfxTGhGE=;
	b=fDoC2ijT66T5W+/iuZZww5hvAgo6Svg5+/d30jWPYlpYOq7NlYY0eAr3lSqYvD5BzveYWy
	r5A+bzpdwNNjjnCNFRiWGRa6DkRX2xqvWHhd3zcnyWUa8dZ6s66QVVc1A0OfHv4OYXkdNW
	dHx+KbT5aXaVLH08dFZl9pO3TRgs+Bs=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=quarantine) header.from=xiaomi.com;
	spf=pass (imf02.hostedemail.com: domain of donghui@xiaomi.com designates 207.226.244.123 as permitted sender) smtp.mailfrom=donghui@xiaomi.com
X-CSE-ConnectionGUID: n+FubUSxTuuX/b2oSKJlqA==
X-CSE-MsgGUID: 41fc/bctQge4A+y3UFWExQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794844800"; 
   d="scan'208";a="199215118"
From: Hui Dong <donghui@xiaomi.com>
To: <linux-rt-devel@lists.linux.dev>, Matthew Wilcox <willy@infradead.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
CC: <linux-mm@kvack.org>, Andrew Morton <akpm@linux-foundation.org>,
	<linux-kernel@vger.kernel.org>, <sashiko-bot@kernel.org>,
	<sashiko-reviews@lists.linux.dev>, <tianxiaobin@xiaomi.com>,
	<xiaoyaoli@xiaomi.com>, <ningzuobin@xiaomi.com>, <ningbo1@xiaomi.com>
Subject: [RFC PATCH v4 0/1] mm/filemap: wait for the xarray lock instead of spinning on a frozen folio on PREEMPT_RT
Date: Tue, 15 Dec 2026 21:09:26 +0800
Message-ID: <20261215130927.1586-1-donghui@xiaomi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <sashiko-outbox-263293@kernel.org>
References: <20261210114352.2936-1-donghui@xiaomi.com> <sashiko-outbox-263293@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: bj-mbx09.mioffice.cn (10.237.8.129) To YZ-MBX13.mioffice.cn
 (10.237.88.133)
X-Stat-Signature: y4hrgi131pf8gjjkty6ufjmg3sg9s3rs
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 6BE4C80012
X-Rspamd-Server: rspam07
X-HE-Tag: 1797340174-554544
X-HE-Meta: U2FsdGVkX1/L+SQh9DQngPXRq9DSJSh5bjT2gecTEmE9ob2qcdclPPnTOEZ4VZcZYUYJIfHGkViPs1DvEk4uuwS6bgPCyG+rAsP/5HpsG5H5sK3tWaMDXNxmaqIobbygbNDH3g+YG1GjNtAwM5ekSaaaZwkqaHNBBpf2Ef5MNfxQmDqllMi5yDGbk5EXWl3XSgjBVsP35hh6dhNAb7Sn2UxJ+OjDrtDNmZaDY2eEcwBBssEDNXl5aHxuTsYAERYUfYhvX+hOTvin8p74lBOX/ApI1KFLnQ5tEImbsYRxvCRUxbXwmeLhgsiO58h3J3LFOhd1cEq3oTmdZaJv7OnkBH7cuM9qcSQRtVgWgMO9E/+YnPAvC8Vw3iv2bSRXhHhgTWCQPpOfHht+EjIAtteBUnquudMc64ZBcA3m6ez8fLO1g1x715KTrXpthDpPr4sjM1tcgHnMtlRVAPvhsEBtRxsiL8b0VNMNXBKIOuNZ7ZmD3U6gIN0GwWEMXSZTDgW/7nLEKuXUsosaECYxx6I5L1POTdKJmihWFQexk2In7BWOl9ce8TJRp+/Z0x5topeAp/YFmX5tyWT1mweeh3bFUTAyp16g7jgpZRFXw6BNkKc05/nVU+EwEkpfwlqnfwUukwk7Rl40XI3bmvYX73f29LV4fXC0iwqRnVr+vhrMkmlMWOt6K5DXKtfCa4eggIbypwb6z31WyDFI9QKwc8NJc5VdDv7gyVPnseTx+o9sLMqd5Wa+8+mPYA0+91JGJ85GQXy0QZl0uqZpnrhEALTAAVo0JPBG1YU+OnledfkgTyfDeDBQL7sSxf6PCPJI9thxZXB9th+EqtXXgi96IpuDV5doem/9TAcPFmmSeyjCXnDVNJL6c+N09rkSSUBNwgsJh/vflSq4++AvkX4iRgnl5msl76IRHIHs/NH6VqaLQXXr2iMq5iZ7SPqa5mPmVvTKAw01AfreEYpbP+gNyBd
 lVnp/E2N
 yM4Zt4aTJeGjRY2LGeNVnOdLPUxuiIVMSecQpu6t610qGOBaOJHBwrpDrihe2D4b+Fj7aOGWIS7lke6KbHM4eD2hoI/I4QaYfoMl1o7ToL2MmY7rYOyJrpSK7BDJgdy55E9WsKjzGyEwhdj0tVQQrdZ2UI+vPNIAl6WzIr9ROOmSCgI5xlhcShdI8yV6iDO0hFUqn7jCIfcJe3fu88q8BNub9GQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v4, a single patch.  A review of v3 raised three issues with the
locking approach; I verified each against the tree and they are real.
They all come from the v3 shape, which dropped the preemptible() wrapper
and made might_lock() unconditional: that assumes a lookup loop is never
reached from a non-preemptible context, and the in-tree BPF page cache
readers prove otherwise.  v4 fixes the three points and is posted below.
Here is what changed, why, and what I deliberately left alone.

1) Sleep / self-deadlock in atomic callers (High)

Confirmed.  Two in-tree paths reach filemap_get_entry() in atomic context.
bpf_dynptr_from_file() calls make_file_dynptr() with may_sleep=false, so the
later bpf_dynptr_read()/bpf_dynptr_data() of that dynptr runs in the same
non-sleepable context; build_id_parse_nofault() is called from the BPF
stackmap (bpf_get_stackid) in NMI/IRQ.  Both end up in freader_get_folio()
-> filemap_get_folio() -> filemap_get_entry().

Fixed by gating the wait on exactly the condition that makes sleeping legal:

	static inline void filemap_lock_xa_lock(struct xa_state *xas)
	{
		if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible()) {
			xas_lock_irq(xas);
			xas_unlock_irq(xas);
		}
	}

An atomic caller therefore keeps retrying, exactly as it does without this
patch.  I did not make that retry bounded and return NULL on failure: a
frozen folio is either on its way out or about to be replaced by migration,
so returning NULL would turn a transient freeze into a spurious page cache
miss, and sleeping is not an option.  So the atomic case is intentionally
unchanged from the unpatched kernel; only callers that may sleep take the
wait path.

One point I left out of this patch: the tracepoint re-entry self-deadlock (a
probe on mm_filemap_delete_from_page_cache doing another page cache lookup on
the same mapping while xa_lock is held).  On PREEMPT_RT the rt_mutex does not
raise preempt_count, so preemptible() cannot see that the lock is already
held, and there is no cheap "am I holding this lock" test to branch on.  This
is already a self-livelock without this patch -- the probe spins on the same
frozen folio -- so it is not a regression.  My instinct is that it is the probe
author's to avoid rather than something to handle here, and for the same reason
the unconditional might_lock() of v3 could still report recursive locking
there.  But if you think it belongs in this patch, or know of a cheap way to
detect the re-entrancy, I would like to hear your view.

2) IRQ-state splat on non-RT (Medium)

Confirmed: __folio_end_writeback() takes the same xarray lock from bio
completion with interrupts off, so a might_lock() from process context marks
the class used with interrupts enabled and trips the inconsistent-lock-state
check.

Fixed by firing the annotation under exactly the same condition as the lock
above: CONFIG_PREEMPT_RT and preemptible().  On non-RT the lock is compiled
out entirely, so the lookup never takes it and there is no ordering to prove
-- an annotation there would assert a dependency the code never creates, and
as the review shows it would not be harmless either.

I did not take the lock_map_sync() suggestion.  lock_sync() is documented as
an annotation for synchronize_{s,}rcu()-like APIs, used to wait for one or
more existing critical sections; it says "I wait for those sections", not "I
may acquire this lock".  might_lock() (acquire+release) is the right
annotation for the latter, and gating it to when the acquisition actually
happens solves the IRQ-state problem without lying to lockdep about what the
code does.  For comparison, mnt_get_write_access() does use an unconditional
might_lock() on mount_lock, and it does not splat -- because mount_lock is
never taken in IRQ context.  Our xarray lock is.

3) might_lock() per entry inside rcu_read_lock() (Low)

Confirmed and fixed: the annotation moved out of find_get_entry() to its five
callers (find_get_entries(), find_lock_entries(), filemap_get_folios_tag(),
filemap_get_folios_dirty(), mapping_seek_hole_data()), once each and ahead of
rcu_read_lock(), which is also where the other three lookup loops put theirs.

Both helpers fire only where the lock is actually taken -- an atomic caller
never sleeps, and a non-RT build takes no lock and claims none.

v4 in short: two helpers, filemap_lock_xa_lock() for the wait and
filemap_lock_annotate_xa_lock() for the lockdep annotation, both gated on
CONFIG_PREEMPT_RT and preemptible(); four call sites of the wait on the
folio_try_get() failure path; eight call sites of the annotation (three loops
directly plus the five find_get_entry() callers).  Tested with a
deterministic in-kernel reproducer: all four loops take the wait path with no
reader spinning, longest wait 100 us; a 7.4 hour run under continuous reclaim
with no stall and no warning; and a PROVE_LOCKING kernel that took the wait
path several hundred thousand times with no lock-order report.

Hui Dong (1):
  mm/filemap: wait for the xarray lock instead of spinning on a frozen
    folio on PREEMPT_RT

 mm/filemap.c | 64 ++++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 60 insertions(+), 4 deletions(-)

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.25.1

