Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE94E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 08:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W7zvwHpI
Received: by kanga.kvack.org (Postfix)
	id 054846B0740; Thu, 10 Dec 2026 03:39:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 02D2B6B0741; Thu, 10 Dec 2026 03:39:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EABC46B0742; Thu, 10 Dec 2026 03:39:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C45AB6B0740
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:39:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 6502C1A061E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:39:28 +0000 (UTC)
X-FDA: 85527424416.27.0AC5085
Received: from mta1.migadu.com (out-74.mta1.migadu.com [95.215.58.74])
	by imf17.hostedemail.com (Postfix) with ESMTP id 4B8D640010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:39:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W7zvwHpI;
	spf=pass (imf17.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.74 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796891966;
	b=kzgtbKAOMrd5en9S9f9ADK/B2zY9kl7IV3z1c4FyT74Xfp2sIcEshD/KkgNL0Xmv0UJC3O
	o4H4iHvrOIPR5mpQ0kMhkfdogEebeyJukQdly2S3qL9FJm25r7eLEFvksCV3Za625Dkys2
	k1IQXkewcBZYfZRNc3nIjYa3XGriDMs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796891966;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=mabQUIfuMN/XuX0lNuPop/11ZHs8vRchHCFv2yvcBpw=;
	b=FqoBdtFYzmh8kIr0lTKu3Rsp2S0B/aQRhkoF9ZbWcle6aJcPhNe5wVgnn+tjhcoFadsCo5
	kwWhtU6Jtw2NVDyuM1uOzB2NrytcPE0FtqJZYrwTQDPwfEayiAoQmPXR6UNIgqn0tc5c7y
	Wa399vbNKr5zmWT3WwmS1pvRvaXk5hQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=W7zvwHpI;
	spf=pass (imf17.hostedemail.com: domain of hui.zhu@linux.dev designates 95.215.58.74 as permitted sender) smtp.mailfrom=hui.zhu@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+fxOuZqK35LXwmuTD9RZLmYeyM6f5GeSQLE4lwN1IS0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796891964; v=1; x=1797496764;
 b=W7zvwHpI6hZ+Rj35/SO8i7ljcjrdvZMUAGW0SoKDO4sGDRbB1sCRLBHFV15Ne65qwHWjarir
 1SJ3ssDqHH8wv+qbvzy2E6zj5PJVLmcLZsKgzEpf9gXS3ptT+iRXEhpQHK4dvkdNoDQYXE9FKPN
 tvMf6Ft+IxYhhGWMcZ88mB4c=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 2bf812f6b815b4f8;
	Thu, 10 Dec 2026 08:39:24 +0000
X-Mizu-Trace-ID: 2bf812f6b815b4f8
X-Migadu-Flow: FLOW_OUT
From: Hui Zhu <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] Revert "mm: memcg: skip the RCU lock when the memcg is not dying"
Date: Thu, 10 Dec 2026 16:38:55 +0800
Message-ID: <20261210083855.482119-1-hui.zhu@linux.dev>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fq6z6poj1qhchnqqaasksknhmyrd5m1c
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4B8D640010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796891966-486146
X-HE-Meta: U2FsdGVkX1/f642+q2wlQ5HFXnngKeCRaC4Z3xsE644Clgj+J/vwLrYGRCuG2dOcXk+xqIQ0yvLCGQ6a/Pitu5aNbm3mU/2TDpWZn3zKSdpeuI2vYvqIkqbv9R+DjGd+BfDFC/RVT5s/AGTfGNB+KbJBlD8cSOdqKH1l/jusn8EohFMO9zdkwSWKlH86ACPnbeKVNRzlP/FPInK5iWo3Ly7GlLaa4BarASuWnu631RNVHmb2tK52GLtcNRzBHq21gZVM2J0eyBRf/F/mb8r+KzBVd6l6v5MFDG11O/7ZFzHDPuZ7fl96Nz4c9rNQGmjECzIBNL9tj2WqZjg/QU+5CpWXp/vgnZ/KNZxUEWZfNAdnocN6vMPEVeDpdSb8cIl5JN9WwEx6VIA8YMSayj24mVcVbpZFs0q30Yf9b+U5/WDi0A377MMvpR4hpOs1hD8oWuzbMhfb/Bq6K6WXKpgI4qDjei0RRHLMlcmfefn7HCE4WJxDyhKp1ScBn2RCbN1W6u0/NNEvbqlFezXWBPILGLmGSxK8KJMF4TkLn0r4o2ErLkB7VrUyOQ/w78zZFZQHxe7s/a1wHnx/XVonQMQTAhJzsmIbWtAIOc8JPp/joraJ6JWSjB5YCF388JxOOg5XwFWkIfU+T+bGiPuw+kUHt3B5sC4VAjwV2vhE2kG3k/zV+OkdIkD6jBjtdhJoxsEgT+DAigmLE9C0yPNNUCNaNttl8ip7Oowlfi3KM/2oDEnFUCJGKADuQo3eGuRusOW/O3y7Isl9FaTwfLU2Q+ISEe6w5a+DZYfYh09eOnz64p2YXQZci2zv/dgyyfoa5z30MdTP4w+mNoWGxHlIfRhU1cjTVlqECWESb2RlMopzZ6jKXAPTExBvf7pdNCMEKDc+w76YXEOS2g3LcXdFpZFVxcVUwT3n4Nk3o25fIl1Ophg23bT9Tr0AEYaCg0EH4snUJFtdNOWjerP8mLa6YDX
 4EaFeHCI
 u/rPc8QYNIfalyDZIO1iH9KQXxAWekAx6fN19+p5iGVZY8X288P+uHZLQHBQSQqTD+8aMEJbWZ2GwO/lSdkyZNikidwqnIUamQNDjnikmWbxginqOf62uPtXZzaTxMErFpO0ZuAoG+nZ98zPJsqEv9UspLdrwP8FYQ0KzS6L7QDeRETXb3zKg2e2802fjH0LqJv9TJmayr0D1whcL+pSrkLO42SzHGSO7HhY8R3aC9lFq10qQfgeZLpWaBGETZIj5znPlV5eySUac0uIus89vm549NV7mlhbjViJV0olLWoYZ2AhwlVnboyPpuhjuhVvD4yf7oS8IwKQWU4rytBpMO8Vge64LnlRhFFZ2xl1RFMu03kNTtM26wwHaXoV1vRzKntgzJVZr4tOqahEzNmadSR670sNP3c1Kg74P9j3NqgA2gx1yHEC7VxVAmfmJRRtwAE7yxH0Iv7fHBDrSXxUkwEoIX7wtX3OutHJfpeeSG0p+cE2aTvoY/XhxeHPgjwj0KLLEV2rNGlIV9GhLcqbfzXKdvCvfsYhEiqBSGovMtLx855w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hui Zhu <zhuhui@kylinos.cn>

This reverts commit 7c0a645068deaf4c3a8c619ddbb8b84c477f9a9a.

The dying-memcg stat redirection relies on a synchronization
contract: an updater that observes !CSS_DYING must land its
per-cpu increment before reparent_state_local() moves the local
stats to the parent.  The original code held rcu_read_lock()
across the check and the update, and the css kill path keeps at
least two RCU grace periods between setting CSS_DYING and
reparenting (percpu_ref_kill_and_confirm() + queue_rcu_work()),
which drains any in-flight updater.

The reverted commit dropped the RCU lock from the fast path and
only disabled preemption later, at get_cpu() inside
__mod_memcg_state().  On PREEMPT_RCU the updater can be preempted
between the CSS_DYING check and the update; the context switch
reports a quiescent state, the grace period completes, and
reparenting runs before the increment lands.  The delta is then
stranded in the dying child and lost permanently.  This affects
local stats only (cgroup v1 memory.stat, lruvec state_local/
shadow), typically via workingset_refault(); v2 hierarchical
stats uploaded through the rstat tree are unaffected.
CONFIG_PREEMPT_NONE/VOLUNTARY are unaffected as there is no
schedule point in the window.

An alternative fix was attempted: move get_cpu()/put_cpu() into
the helper and preempt_disable() before the CSS_DYING check, so
no quiescent state can be reported between check and update.
This closes the race but regresses the fast path.

Testing was done in QEMU (x86_64, 10 vCPU, 8G, KVM) with
PREEMPT_DYNAMIC + PREEMPT_RCU, CONFIG_MEMCG_V1=y, classic LRU
(lru_gen=0) and preempt=full.  Correctness used a deterministic
A/B race test: a debug patch widens the check->update window of
workingset_refault() updates and counts increments that land
after reparenting (debugfs "stranded").  The optimized kernel
stranded 50/50 rounds (positive control); the preempt_disable
fix stranded 0/50, confirming it fixes the race.  Performance
used an anon churn benchmark (madvise(MADV_DONTNEED) + refault
loop in a memcg, pages/s median of 7 runs), with an A/B/A boot
order to cancel drift.  The fix measured ~1.2% slower than the
optimized kernel and ~0.5% slower than this revert (1172714 vs
1178173 pages/s).

The unconditional rcu_read_lock() restored here is only a
nesting count under PREEMPT_RCU, so reverting fixes the race at
lower cost than the preempt_disable fix and avoids its
overhead.  Revert the optimization.

Fixes: 7c0a645068de ("mm: memcg: skip the RCU lock when the memcg is not dying")
Cc: stable@vger.kernel.org
Reported-by: Muchun Song <muchun.song@linux.dev>
Link: https://sashiko.dev/#/bug/linux-af13cf54-9e88-4cbe-98b0-9232cb232a7a
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 5b607a0269d9..6c5c7ef3f3d2 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -890,17 +890,6 @@ static long memcg_state_val_in_pages(int idx, long val)
 static inline struct mem_cgroup *
 get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 {
-	/*
-	 * Fast path: the caller holds a reference to @memcg, so reading
-	 * its CSS_DYING flag without the RCU lock is safe.  The RCU lock
-	 * is only needed to walk up to a non-dying ancestor, which
-	 * happens only while a memcg is actually being offlined.
-	 */
-	if (!memcg_is_dying(memcg)) {
-		*rcu_locked = false;
-		return memcg;
-	}
-
 	rcu_read_lock();
 	*rcu_locked = true;
 
@@ -912,9 +901,6 @@ get_non_dying_memcg_start(struct mem_cgroup *memcg, bool *rcu_locked)
 
 static inline void get_non_dying_memcg_end(bool rcu_locked)
 {
-	if (!rcu_locked)
-		return;
-
 	rcu_read_unlock();
 }
 
-- 
2.43.0


