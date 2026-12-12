Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE8AB606A32D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 10:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iic7ofPU
Received: by kanga.kvack.org (Postfix)
	id 1ADA26B00EF; Sat, 12 Dec 2026 05:38:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 15FE26B05B1; Sat, 12 Dec 2026 05:38:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04D666B05B4; Sat, 12 Dec 2026 05:38:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CA9F86B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 05:38:06 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A7FD9809CA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:38:03 +0000 (UTC)
X-FDA: 85534980846.21.0FDAE61
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 96D05140005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:38:01 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Iic7ofPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797071881;
	b=5pR75a8dRFyp0FFDAvBskf1jmag/7oFukw4v2m0M5Si1xidEU6Dyx5sfG15RkVIU578kaX
	dZIMUF2mT2nCs5CLtRdImkUERw7X6f11hzgAjxB67Yj/X9Akb+FFrFN/7ruwB8drTFhXdn
	SJkzNMJyb6ALqWRur0KydOsv8QOETkI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797071881;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=BeXe1Xp9Di09mU7ohVtydaTi+hMSnm3FhJZYoE3Q5A0=;
	b=WoOcgna/4n0AFt/VwJpEO31XvjfiN9eN/rlT8IRiJFDGbwrOauSEXfEwZZx0jUEeMuLYER
	W1B9YSsEcnYToBa3AiYsLl6BgO6ZxtdXIINhpBH0X6kMOPBZFqpd1fAgWIqje7sB2ytkya
	EC677VOm7eHAOJQSsrRcyCi9x2bhJFE=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Iic7ofPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B2D9D611FB;
	Sat, 12 Dec 2026 10:38:00 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797071880;
	b=uUBByVXHB01wfdDcK//bYi6JnYcJSrrUAXe00USH1Ji4TYyGPXjTfpOBIsyXBGjjTrgo
	 ufxeAZD1/PKVxxuvmKpJSKz6AG+WyKY3d+5plj5dZte4gvpncWrul6TU289akNTd3LXzd
	 qO33rcOb0+hwQ9NYV1JvMGSBcDymlNWjBxxWx0rkcwCr8UncUAP1fX06PcZexQrUitoTw
	 XPJf9pBLoM0eWodEEwk1tJ4oMmPjyPVR/gwKYSdmdV6DPPmYaBq2JIDtFNuyYoskK7tgL
	 QaolQYLACqtfT5uDIzhwbNLs68hLD3j7Hf7w9OSRP6WdU6ouBi2etjRe+eQ4oy/7fCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797071880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BeXe1Xp9Di09mU7ohVtydaTi+hMSnm3FhJZYoE3Q5A0=;
	b=c8SVcCv89yu3uv+Mhzg6RlprAVwI1ZBkxfXTQOmNg2ffO7eHNDrJJNf3SygcY5STFx/L
	 ipkkAc350gUdRt3Otv5q54cnHJZgDxPMnj080fO0RYDeQvllWCTSWakrfotSsB1IAC28Z
	 FuAPwpg7WYdw0PI7P7myK/1/wjVXHzB+Vgkn2SLv4NaIN+KmnhCQ6JpDahHkuSLKcbN8u
	 jywTaM42ycK8571GVceQVb8XcyKqjchp9cRy6hx95zBPwM83KB+/3pvEDAh8wKh/o+DXL
	 iKLM8eU0SnMvpTRiIHUQQsaqPp+hNcDJVutSb14gxPd1KQ7F7kwtSDQ0g9FD+VpHtbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A2D91F00936;
	Sat, 12 Dec 2026 10:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071880;
	bh=BeXe1Xp9Di09mU7ohVtydaTi+hMSnm3FhJZYoE3Q5A0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Iic7ofPUiFP2Bu2dCgQ3kC+1u029dDZ45nhyIyQbXZdU34HeK+BwBnQej9ucAWHuf
	 wS2ieMK/JdWK3eH+TKDl01a1l/VvPngBlLyeIpWhwHzbLxGnyFFEk+AR2j2Nz5tIJS
	 rylbYdopz67FujkfyJ8c5LxTQRy9iwscoNa/EMw/orqmuP1RaBpVtDJRLbBcjeRPo1
	 f8U94ZQLwLwv2pSpSYtcOnhr576WeNrKV4H9+4oc5HbYz59pUNbnHwLb8/6O9JCeQW
	 H3hMpvXeSqSwiQZnjRQGG9Nf2y3bmI4FAmk0qw/BEPpS2NqkZK7JOyD8uGNDqg04vI
	 yDn69zKQnzzLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1861052DF8;
	Sat, 12 Dec 2026 10:37:59 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 18:37:54 +0800
Subject: [PATCH] mm/slab: always queue irq_work in defer_free() and
 defer_kfree_rcu()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNSw7CMAwFr1J5jSWSokZwFcQiTRwaoD+7BaSqd
 68py5HmzVtAiDMJXIoFmN5Zct8pmEMBofHdnTBHZbBHWxlrLA5+Cg2m/MW2LVFec42REjEmJpV
 5/PT8xMq709mVNroYQFsDk072n+vtzzLXDwrTLw7rugHCoR9kiQAAAA==
X-Change-ID: 20261212-patch-fix-mm3-slub-defer-free-irqwork-6a749732d7dc
To: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Alexei Starovoitov <ast@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797071877; l=5135;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=niiPw+ukvZBgXqdZqI3J6q9eixPPEY4eNtWO+dE5wUI=;
 b=BtH2E7rmpb4fHGGxNC0eRNjUM6tp++OOsLOjqxowR1HDcL7zTgyQchLGbKTlJ6fwBdxJn8kdV
 fRl8k+Mfs8nBp5zv8Adas3t+M1r6DHlRgJshBWkhlCmdAlgkcUYojN+
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 3woimir515o39mj76g6ou8d8p6orrjmj
X-Rspamd-Queue-Id: 96D05140005
X-HE-Tag: 1797071881-852934
X-HE-Meta: U2FsdGVkX18oxv4wDOdyCDSewHkDhnrMiG3ZMKYbUCPg4XuyYOGJzgoy6lYQ3hHeZQNPQGFccaWa95WbjcFWt4TgV/OOAzEFVdLUwMtHL7FEYJqSElJ+adrbqOR/d3JWnSDVZiuhVJwQbY0jWXv4aBQTWpA94/MqD3EAXv9mIlwInbRV8/fiEnDjM37ZG9Qxp2oZVquOuG5RwZxSE9TsUgoolVqez/lCzHJKNGGY+snvZF1oAZdExQVWyt2Btij6+deRdoKAqAyA54jZddX4XStP+l01lzamPDzNDQ6UEJpmVA8sRzwXeTiHcK7OhbXZBbBq6P0H9wwEWiicxRneayKIq1VsdkqXRSo1Sz9NtlR3kBeTFL4Z7vc58NjbvhWZqrM12CLbQgqr5wU6BfwUYnpT+P71jJA8faNVuYnvlaQH0tCmcSiNIpvFmJQ1zYFpDkb7yl4S8EXGeei71ptyQkGztTYKGMeLF3Bwou7ClsoRPFS30/5/5KNJEhL540gm07k0UVdaBlfXmGy8fBqO7M+ZfDC1IotJUIAi+RXoIfCN87hSGTH/JFIGkSIHAlqvQ/WuCVKI4by8sbQZ8LLQdDmvpt+Pd/0l4I+jbZHbecZdvo2KrHUmXG3HeQa96T7PAdyee7TAmTLTDWHb619Bqer7rwO/AZu2/IFgoKDZ3cWXF8aQjck+S+PflWRw5t8Ur3JrG5JsJAAy4TxIETT5O7VZWZ68Q7J2AwTil7xQfiN0g6yxlAHpKnYrlfS3lCwt/zfOZnOjJhnWq15OjN7ycbzWAemJz3Yz64K7YMIbpjR4EF8L2ZG+wgiSVS/WEubly6jeNKmF8awzjdgPWKKsZS8Xu9wN+P0jlYa8I9VrhWPasX7GualI0hlo8Z3zOY01Csr10OVTdZxj0pMhe5EXrWIWatnYcNKImPTPbfbLyJPsy7jfHnuI3+nO6tt1SGy9NAZkisa4hjqURSOK+tT
 SNoFiwF1
 v3/2a/U5N+8arpyHHVBq7TYyilinac0xZdllwlqtjLZo7SEaqmkW3dkE11TA03gtT5J8vZmOzeKF+o6UVaN+fc9zEacaPU7llR1Kc1utJ1VRLqWmqJa7zuxq+YjVQqiImWGWG8DtwGQKhr74hYhJihMB7WpP5FH5pHDvn3hbc33cVF7yrslvD9w/zZUFTsEgGD6yusFWMasT/4WeGgDo1z2w2j/zyyYqLOQmmeOHjKL8nKtklRL5wDC9Wh+Bz+ZlAV/C9Vm6jzx+OCQJ7YT0FIo1JxuU2An3qjF2k4SNra3pDNipUOpICSMEA1MfQwQxaPcNz2u8vfi2AV2vAyeHaaOET2QD+eM+MOn74GBxplyl9707WPNC1zkz5oOvNXIA9fRLCUYxoQdKUCG4wUGUgYPwbWOYh+W2XA+tukU3m/MelXnv4i6fqTqLTVuiVgssiPR04OER8ZnL4giVRkRO8YEkZim4tDQcQyVvfACvouVdU79zVZCylsITT6rKp0MiQEZ9btnL+N9z2X+gsTDMR1J73vgGOpG+6vQbhh7Cj9nEYM/t9haeGNJd1S3GpB0bUs8/4KsuqOEzRqzHz8dRguDR8JvEKwLIhLUnGctf8OADyvvG26IHD1NBJmlhcBOrFFZspra4eBI48L3hwAmt/lmfR0Th1wnhFxx20QlnS2XkW48hm83nLhtwpvp9C6rvSXeLK7pZ6IB0R58+cqeolO4QqSAEcTZI9AdNxbAiXotyOul0ifWeEB5cmItnkx5/m+xUyMHb8WyPz4efdDhmusG+FCRoaJkCcTakRpy9Npi898c8S/ji2mTgu9NCKNyHB7oEbGpseAsMH8VVhzj6W3H4j4Fp1np6+1oXqmYd1deapBOLejllvRzNTVGRvEZke7yd8+fhfP7lmsxN86Be7upTLWmxGl5sqzDt2Yqk4OzRhB92s7CqoPu0YIpViRvBkcnlnOo3CAEeNCFAeR7EzpSLJ75Qp
 5BcB5M5A
 X9zSxciSRDlPOA2nawI/l9TPci4I/JedT+BkJhtuuJsB0QmrrmIFemEMM1qsVcg2rB5IpJRkihrv2KHgW0Z2AU6k/kypT7dU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

defer_free() and defer_kfree_rcu() disable preemption via guard(preempt)()
but can still be interrupted by an IRQ, NMI, or instrumentation handler
between llist_add() making the list non-empty and
irq_work_queue(&dpw->work) claiming the per-CPU work item.

If the interrupting context calls the same function (adding to the same
list), llist_add() sees the list already non-empty and returns false,
skipping irq_work_queue(). Once that nested call returns, another CPU
entering deferred_work_barrier() (such as from kmem_cache_destroy() or
kvfree_rcu_barrier()) can see IRQ_WORK_BUSY clear on the interrupted CPU
and return immediately while the nested caller's object is still pending on
dpw->objects or dpw->objects_by_rcu. During kmem_cache_destroy(),
__kmem_cache_shutdown() then detects remaining objects, causing
kmem_cache_destroy() to emit a WARN and leak the cache.

Call irq_work_queue(&dpw->work) unconditionally after llist_add() in both
defer_free() and defer_kfree_rcu(). irq_work_claim() uses a full-barrier
atomic_fetch_or() to set IRQ_WORK_PENDING | IRQ_WORK_BUSY, ensuring
IRQ_WORK_BUSY cannot be observed clear after defer_free() or
defer_kfree_rcu() returns until an irq_work_single() that cleared
IRQ_WORK_PENDING and executed its pairing smp_mb() after the llist_add()
has finished running deferred_percpu_work_fn(). With producers stopped
prior to the barrier, deferred_work_barrier() cannot return before all
previously deferred objects have been passed to __slab_free() or
kvfree_call_rcu() (with subsequent RCU reclamation still synchronized by
kvfree_rcu_barrier*()).

When IRQ_WORK_PENDING is already set, irq_work_claim() returns false
without re-queuing the work item or raising an extra IPI, and the normal
per-CPU sheaf fastpath is untouched.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Fixes: 3bc999d944b3 ("mm/slab: introduce kfree_rcu_nolock()")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
This issue was investigated and the patch drafted with the assistance of
an AI coding assistant, and the change has been reviewed and verified by
the submitter.

Testing:
- Built arm64 kernel with CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_SLUB_DEBUG=y,
  CONFIG_SLUB_RCU_DEBUG=y, and CONFIG_SLUB_KUNIT_TEST=m (also
  compile-tested CONFIG_KVFREE_RCU_BATCHED=n) and booted under QEMU
  (4 vCPUs).
- Unpatched (slab/for-next 634df9537f52): an out-of-tree kprobe-assisted
  SMP test module hooking irq_work_queue() entry to deterministically hit
  the nested re-entry window reproduced deferred_work_barrier() returning
  prematurely and triggering "Slab cache still has objects" WARNs in
  kmem_cache_destroy() on both default and slab_tiny=1 boots.
- Patched: the exact same kprobe-assisted tests passed (0 failures across
  default and slab_tiny=1), and module-built slub_kunit.ko passed 9/9
  tests on both default and slab_tiny=1 boots with zero KASAN or lockdep
  warnings.
- Scope note: reproduction used an out-of-tree kprobe to inject the
  nested re-entry; bare-metal cycle benchmarks, PREEMPT_RT runtime
  testing, and KCSAN were not run. If the extra irq_work_claim()
  atomic_fetch_or() on batched slowpath frees (e.g. slab_tiny or
  cross-NUMA kfree_rcu_nolock bursts) is a concern, an alternative is
  gating irq_work_queue(&dpw->work) with !irq_work_is_pending(&dpw->work)
  (relying on llist_add()'s full barrier paired with irq_work_single()'s
  smp_mb()).
---
 mm/slub.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index f0ba388d573a..cd80b5d7f754 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -6659,8 +6659,15 @@ static void defer_free(struct kmem_cache *s, void *head)
 	head = kasan_reset_tag(head);
 
 	dpw = this_cpu_ptr(&deferred_percpu_work);
-	if (llist_add(head + s->offset, &dpw->objects))
-		irq_work_queue(&dpw->work);
+	/*
+	 * Queue irq_work unconditionally: an interrupting IRQ/NMI may add an
+	 * object after llist_add() here makes the list non-empty and before
+	 * irq_work_queue() claims the work. If that nested call skipped
+	 * queuing, deferred_work_barrier() could observe the work as idle and
+	 * return before the object is processed.
+	 */
+	llist_add(head + s->offset, &dpw->objects);
+	irq_work_queue(&dpw->work);
 }
 
 void defer_kfree_rcu(struct kvfree_rcu_head *head)
@@ -6670,8 +6677,9 @@ void defer_kfree_rcu(struct kvfree_rcu_head *head)
 	guard(preempt)();
 
 	dpw = this_cpu_ptr(&deferred_percpu_work);
-	if (llist_add((struct llist_node *)head, &dpw->objects_by_rcu))
-		irq_work_queue(&dpw->work);
+	/* See comment in defer_free(). */
+	llist_add((struct llist_node *)head, &dpw->objects_by_rcu);
+	irq_work_queue(&dpw->work);
 }
 
 /* Must be called before flush_rcu_sheaves_on_cache() */

---
base-commit: 634df9537f520b325d7da52eb50acb2360f7ee4c
change-id: 20261212-patch-fix-mm3-slub-defer-free-irqwork-6a749732d7dc

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>



