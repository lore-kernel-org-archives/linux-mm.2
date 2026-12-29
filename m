Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2C0D606A687
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdCzPrUl
Received: by kanga.kvack.org (Postfix)
	id A5BAB6B05B0; Tue, 29 Dec 2026 10:50:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A324C6B05B2; Tue, 29 Dec 2026 10:50:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 949666B05B3; Tue, 29 Dec 2026 10:50:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 57DE56B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:50:21 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B5495A864F
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:50:20 +0000 (UTC)
X-FDA: 85597457400.17.1A96978
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	by imf17.hostedemail.com (Postfix) with ESMTP id DCAF340003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:50:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sdCzPrUl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798559419;
	b=mXqwJHx5QKc7leTuE/q0n95N1OgcIjIVCsQsw10KJB68+5MsDWfsySgbjzkQ86g55T1pvp
	w3fhE4BymmKrv4/bAamL3iQqM91rT8YjXItl2zxSnLvfKfkrCavyf5KDz6IsD/t6npxys8
	4zV8vW9X8BXqDwmdCheilW6JUki1zXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798559419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o6Mb7vKz9DLsSHmlvbuMvn1bp7MjRECyKzGQrYxKZZo=;
	b=NkDu28DWYnEeGcmmypMBRHSZMJ0j4YOv9XR/E8c2QHls0psWZdMNduidQ/mano8h83cbXc
	Xy/byXDcYo0HpUwy2sCgNpgVFt4c/OM/Sv7ZoRdfOGsiNtuOTpUN5RehVutEy789TOdylI
	WIkNPndcqAcM42ZGVUaVZ7WZuYEb4d4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sdCzPrUl;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.50 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so990313766b.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559417; x=1799164217; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6Mb7vKz9DLsSHmlvbuMvn1bp7MjRECyKzGQrYxKZZo=;
        b=sdCzPrUlDjBlNHwhbukgQPDxuwBUMtA8IH8P45NoxGVLcy8NsscbFWZiXHf8EdOHgl
         jObijkJ2e36KE4dah2/ploLiQ4gZi2b+3qhOH4inhXJEnM1Ip3XGGyvwNmX2dCV6P5ZM
         sqI+197t7CpTEI3JjG1xJ1+xsvchkI1K8e0cZ6/RqRMZraGVo8DmtfyCW9L8lt15z0mH
         ne66OPhbBNpGWwPA1LWQhC0XCF1Ifar+MRoTrUg6GYP0LjGXZrnvBFm4I+F9AQzZW2Kf
         YN94IexyE3JtBsU37pdCEC5ydDNbiHnS9xl2yuaAzJzY8LYukWRL7uNBbnoFGtBTWwGe
         oInQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559417; x=1799164217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6Mb7vKz9DLsSHmlvbuMvn1bp7MjRECyKzGQrYxKZZo=;
        b=LmlSLSqbNdIyPY6qvjS1NEYek7kcPCmWGi3XJ8Uxed0cyKD7vqti0xjaMhVR/JBuZ8
         pEDs1dXPRWEW0Qs8GbhE8ajtqr++/DWC3MF0ZXWkj+6UNGr2FSfLWZjU5CxsthmH1x3A
         JF3N9dN77NqlN9PZzSDzl9hGqyerBpyy2GtyAXuAQL0mMzxk/V4sjHnFvBYI4y3Mosmj
         fHlSRquU3s/L9qLJFnm9/S7PjZYK7jDfDnuaSp5LezjWHVTNm5Olu2t++ubYH2GkV3Y5
         rTsE/FfyPOro+MEiWYTgSdNRug+yGO8GtgpY9fQxwcIW6w3XqAsRNfDM7njVCWAwI7Fx
         vDRw==
X-Forwarded-Encrypted: i=1; AL+hErG7POcS0K6Y7pbCrIkkHLmWYO9R5wncqVSkUKjVq5Bw+uM+AXVR3vixQh6SMmbSHsLQGfwJPllDJA==@kvack.org
X-Gm-Message-State: AB4q+uEi2RyaBcVbMdrbb6RVK3KMtLxf2nUH6nrh/aAgO88c/zn8RD2U
	w8m9N9Vust6I2nCMDCAiiiAe8Q1R7AWiI8jRFOrCKv6w3ANYnS1C3XAg
X-Gm-Gg: AZFdTZfj1q4/6t5S/aSE73ai/BBMUjV3KnC+b6V1sv+qgXnUvt8tKCUjicXnMsDTlDR
	AN5CiFeIz3va6rxURzeeEp2pEi/CdwcL2yycy9Co/6MVUGyWacxTc3rdTRvv3/h7NSm/5mGd4hq
	uplooZ15TWQnPYpqiynt0c53N+9days5OolwEbqa1JthvaRJhXpJafR/5P7HMroZ05WIvadlsrx
	focMDWvb63qMy7eP1y2T58uu49T+Bdjax3QKO9EqlUdSxow7pSCRjJOXf4XTc1bphVDIteZUfvQ
	kRHZ3bK0iUJwI7kXY78whL2zBLNWZjb7W5IhTIgZVdtNLgKeMfU1CduRn22cluK20qcjXBTTnHv
	uuJAICZXpSOe4bcLjII5lkgsExi0SJHyyUujICdqZONogkpUCXHcIAyYgOgdUY5LqEKQ2JGpwJH
	L5F4mlmUjo/km8RoBwbVHDepZgcmPZ77jthss5pMQOIrLbnoNgKIQ92kMDLfSXHVecNPYwg7vhq
	xx9ZLGLXOBcADd2c/4DhgNyjkScCqWqpsK240fPRxFqz3MddZ3tB/x3ZlzsGI0SXManPqaiEyQI
	VNKJS05AvR3NpZncrHq6IQgpCqrnaSNHSkdZtPARHytdTPtslBsrD5cB1j1/YZAnV/wa2cJAeXl
	SQaftkKIAcKNNZP/KFPtUx+nKX3T87A45xbQ=
X-Received: by 2002:a17:907:1611:b0:c35:babe:ab44 with SMTP id a640c23a62f3a-c59ea4a0363mr1401769866b.0.1798559417268;
        Tue, 29 Dec 2026 07:50:17 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm889786766b.9.2026.12.29.07.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:50:16 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/1] mm: memcg: do not drop stock references from kmalloc_nolock()
Date: Tue, 29 Dec 2026 16:49:55 +0100
Message-ID: <20261229154955.141199-2-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: mtichbanya3m4r8cbb8f11nwx1sxzmue
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DCAF340003
X-Rspamd-Server: rspam07
X-HE-Tag: 1798559418-115520
X-HE-Meta: U2FsdGVkX1+LehOgeAdLTAYVUyda2m+yNthhH3y+lC0MLe+LWn515I72D80BHZCSuWP9jDMY1M9tUtoJCTVUf5uB0zWkeSJj8jt1ukTrcJIpr7yNh0PznZUjHNiZgxLMF0LH1uxKWVg+cPoDQI6VSQ4tZyZaZCiFyBL/8w5JYDm5ibIu1SJRNt4t+o/4aX7Had8oYTYHzReuPlCuWTpOurZjbRrHwV0jTwBQeTHjL9Vtvz6ltCueIubRyeyoUU++SLOPA6w0GjjsGDH1TIA8Dvp2punwbSDmqvCkvEQ3sAYiZJqQ7kJxJGqMZF3GrmKecsk/ABb8Jm0xtRFBOw5WoMsnkU5X7O9pkm7ACfhWXL/65ZRKVHs43J6oqgc3o9ONyNSBPNSih4U85KOAKfzIeJRJmpnyRf4sMtqpNulBsRMDRhGe/sARwtYoYTgoY+r1YXR2+loYLMOo6Nikiw2LPjplR9D0KsCRr61IzmPouVgCW7e5jmH2+59SB9QWPI+HZT+kfLph1Ga6cGvJ1IBhuwwhrV50m3wD1/rvVzP7jWcdqoKjLnlTLjJqr/7er/LP1GvTB3vY3U3l3hAKMftAngZ8L4m8Ksl4YT5RLTck+CoYVfHyhnAPXMxlfVU8MCap0WMsPej+Whm8Q8b13xJLpNmvfqzPFT/IieTRN9XQx3u2aWJe1hu+Ey+4ih+j9iOEP882bX9zWn2/IZ2ms6Oewr4ELqfp9YgspTWzjBQhJQF9JHaK2Qdidz9HxIFzOFF1dcA6Fwnif76aVU97PZLH+lxewnRW2+s5EQFHdQ0MHYrRjf50GFWLFeOtS7BG/JZN8xfoH0XNWQwM1xAOAiOZG0vAbBBFVMXRQ1Uxn+ogwd95cOILjQ8sOrq2Njq2bzsHtYoFiG7UdKheEyS/035/t2XSuVBg4Pqq+9XaZyzNjjd29W/Xttb2HN3LL1gMd4BZ+T7z6iDJMqYj2YyqAEb
 7GdpqCs2
 6V0pza7U0sWsYqa2smvfJujkW+c6MSflCYt6U6snTapBD8bCWpfrYoapd6JVT8y/SIU+c6A1SvVSIvE6KYCQujEhr1FEP2EkVQoeeEigPJM9xKRVu21T0QNgmr7oH8hocXw2+FtyPqh6dVFFqH0TnCRwPl7TaUUu2I+leNOn64rjI+QaREoq9Cyg4W+HVVMjCv+VQj9NkjhF7dLhKzCcmaeIrjv65JPpsn2o7Ue/2vWOOrHyb7/XbwtBZV9z/+tLtak4by+FmCQO7OBiVEDYDEa0lLfWH3FxQM8qkfjFWthjA9RELW1ZSH4p1hicDYJw/u9HiNhGMMGzWv491Ynesp13DsA4Ye2ue9CZOLdGzpdp30cY0P72uyurW3ks5WvOsRTvlaugpHPZUe89pk2M3wMgkr2w3ozi4ih6VSrjiYGUOP4bSI5EB+1xh7BYwpA56lj2XVQf/9RoOuN4K6zKMb2M5pM4/f2u9nEIU0gksXnXX9BaUHxtEU6qfxXbHhYJZTpXODGGg0yBDiEM1xEvLSe3J+FcFtZCnGkPKtoVIrGZn6Cz7CABn6uNgkzkllLPr8OtBACu6U6Qy4zmIxE6vMKTTUbIer4PcH6mYjhQc2VpkK4iK/ToeXH83ltTLiqyPfIMEONGkdi2CcXTxqp2D/qZX2J00kmjE9v6bh2tOoS6uYvGNm+XkQQHPTWSwx89/weTuml45qVDjpen70vO5S9wk9KTdg+ohO/+N
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmalloc_nolock() is meant to be callable from any context, including
with a raw spinlock held. BPF uses it for local storage, so it runs from
sched_ext callbacks and from tracepoints with a runqueue lock held, and
charges the map's memory cgroup through __memcg_slab_post_alloc_hook().

That charge can end up dropping a css reference that is the last one of
an offline memcg. When the per-CPU objcg stock gets a new slot,
__refill_obj_stock() may uncharge whole pages, and
obj_cgroup_uncharge_pages() hands them to refill_stock(). If the memcg
is not cached in the per-CPU memcg stock and there is no free slot,
refill_stock() evicts another memcg from its slot and drops the stock's
css reference to it. A memcg that went offline while it still had live
sockets (a container that exits) can be pinned only by that stock slot,
since its socket memory is charged and uncharged through the stock after
rmdir. The css_put() then releases it, and css_release() queues
css->destroy_work, which wakes up a worker: try_to_wake_up() takes the
runqueue lock of another CPU while this CPU holds its own.

This deadlocked a 24-CPU host (v7.3.7, where the eviction goes through
drain_stock()) running a sched_ext scheduler whose ops.running() creates
task local storage, with Docker containers being started and stopped.
CPU 16 holds its rq lock:

  raw_spin_rq_lock_nested+0x27/0xb0
  try_to_wake_up+0x261/0x860
  __queue_work+0x191/0x5c0
  queue_work_on+0x91/0xb0
  drain_stock+0xaa/0xb0
  refill_stock+0xb3/0x1d0
  obj_cgroup_uncharge_pages+0x47/0xe0
  __memcg_slab_post_alloc_hook+0x405/0x540
  __kmalloc_nolock_noprof+0x473/0x4c0
  _kmalloc_nolock_noprof+0x4b/0x70
  bpf_map_kmalloc_nolock+0x46/0x80
  bpf_selem_alloc+0x6e/0x250
  bpf_local_storage_update+0x3d0/0x6a0
  bpf_task_storage_get+0xb8/0xd0
  bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
  bpf__sched_ext_ops_running+0x4c/0xac
  scx_start_task_running+0x10a/0x130
  set_next_task_scx+0x189/0x230
  __pick_next_task+0x1b1/0x230
  __schedule+0x155/0x17c0

while CPU 15, holding its own rq lock, waits for CPU 16's in
ops.dispatch() -> scx_bpf_dsq_move_to_local() -> switch_rq_lock(), and
other CPUs pile up behind both.

The same path can be hit without sched_ext: a tp_btf/sched_switch
program that creates task storage, with offline memcgs pinned by
sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM running
mainline, this gives on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/119 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x10e/0x800
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
  [...]
   __queue_work+0x10e/0x800
   queue_work_on+0x61/0xc0
   css_put+0x11d/0x130
   __refill_obj_stock+0xec/0x3e0
   __memcg_slab_post_alloc_hook+0x4a8/0x6f0
   __kmalloc_nolock_noprof+0x5bc/0x660
   [...]
   bpf_task_storage_get+0xaf/0xc0
   bpf_prog_2d1adad092bd89be_mnl_switch+0x81/0xa8
   bpf_trace_run4+0x205/0x4d0
   __schedule+0x921/0x1d60

(refill_stock() is inlined into __refill_obj_stock() and tail-calls
css_put() on the evicted memcg), and the CPU then hangs in
try_to_wake_up() (RCU stall).

try_charge_memcg() already avoids refilling the memcg stock when
spinning is not allowed. Do the same on the uncharge side:

- obj_cgroup_uncharge_pages() gets an allow_spinning argument. When
  spinning is not allowed, it does not touch the memcg stock and
  uncharges the page counters directly, and it looks up the memcg under
  RCU instead of taking and dropping a css reference.

- __refill_obj_stock() does not evict another objcg from the objcg stock
  when spinning is not allowed, because drain_obj_stock_slot() drops an
  objcg reference and a css reference of its own. It falls back to
  objcg->nr_charged_bytes, as when the stock lock cannot be taken.

- The flag comes from the slab allocation flags in
  __memcg_slab_post_alloc_hook() and from kfree_nolock() through
  memcg_slab_free_hook().

The deadlock was found while developing a sched_ext scheduler, and the
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant). I reviewed the change and the
test results myself.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
 mm/memcontrol.c | 67 +++++++++++++++++++++++++++++++++++++------------
 mm/slab.h       |  3 ++-
 mm/slub.c       | 16 ++++++------
 3 files changed, 61 insertions(+), 25 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index d2f747b..8497675 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3267,12 +3267,34 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
  * obj_cgroup_uncharge_pages: uncharge a number of kernel pages from a objcg
  * @objcg: object cgroup to uncharge
  * @nr_pages: number of pages to uncharge
+ * @allow_spinning: false when called from kmalloc_nolock() or kfree_nolock()
  */
 static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
-				      unsigned int nr_pages)
+				      unsigned int nr_pages,
+				      bool allow_spinning)
 {
 	struct mem_cgroup *memcg;
 
+	if (!allow_spinning) {
+		/*
+		 * The caller may hold a raw spinlock such as a runqueue lock
+		 * (e.g. a BPF program in a scheduler callback). Refilling the
+		 * memcg stock can evict another cached memcg and drop what may
+		 * be the last reference of an offline memcg, and css_release()
+		 * then queues a work item, which may wake up a worker. Neither
+		 * the css reference nor the stock are needed here: uncharge the
+		 * page counters directly, under RCU.
+		 */
+		rcu_read_lock();
+		memcg = obj_cgroup_memcg(objcg);
+		account_kmem_nmi_safe(memcg, -nr_pages);
+		memcg1_account_kmem(memcg, -nr_pages);
+		if (!mem_cgroup_is_root(memcg))
+			memcg_uncharge(memcg, nr_pages);
+		rcu_read_unlock();
+		return;
+	}
+
 	memcg = get_mem_cgroup_from_objcg(objcg);
 
 	account_kmem_nmi_safe(memcg, -nr_pages);
@@ -3366,7 +3388,7 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	obj_cgroup_uncharge_pages(objcg, nr_pages, true);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
@@ -3596,20 +3618,15 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 static void __refill_obj_stock(struct obj_cgroup *objcg,
 			       struct obj_stock_pcp *stock,
 			       unsigned int nr_bytes,
-			       bool allow_uncharge)
+			       bool allow_uncharge,
+			       bool allow_spinning)
 {
 	unsigned int nr_pages = 0;
 	unsigned int stock_nr_bytes;
 	int i, slot = -1, empty_slot = -1;
 
-	if (!stock) {
-		nr_bytes += atomic_read(&objcg->nr_charged_bytes)
-			? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
-		nr_pages = nr_bytes >> PAGE_SHIFT;
-		nr_bytes = nr_bytes & (PAGE_SIZE - 1);
-		atomic_add(nr_bytes, &objcg->nr_charged_bytes);
-		goto out;
-	}
+	if (!stock)
+		goto direct;
 
 	for (i = 0; i < NR_OBJ_STOCK; ++i) {
 		struct obj_cgroup *cached = READ_ONCE(stock->cached[i]);
@@ -3628,6 +3645,13 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 	if (slot == -1) {
 		slot = empty_slot;
 		if (slot == -1) {
+			/*
+			 * Draining a slot may drop the last reference of the
+			 * cached objcg or memcg, which cannot be done from a
+			 * context that cannot spin.
+			 */
+			if (!allow_spinning)
+				goto direct;
 			slot = stock->drain_idx++;
 			if (stock->drain_idx == NR_OBJ_STOCK)
 				stock->drain_idx = 0;
@@ -3657,10 +3681,17 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 		stock_nr_bytes &= (PAGE_SIZE - 1);
 	}
 	stock->nr_bytes[slot] = stock_nr_bytes;
+	goto out;
 
+direct:
+	nr_bytes += atomic_read(&objcg->nr_charged_bytes)
+		? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
+	nr_pages = nr_bytes >> PAGE_SHIFT;
+	nr_bytes = nr_bytes & (PAGE_SIZE - 1);
+	atomic_add(nr_bytes, &objcg->nr_charged_bytes);
 out:
 	if (nr_pages)
-		obj_cgroup_uncharge_pages(objcg, nr_pages);
+		obj_cgroup_uncharge_pages(objcg, nr_pages, allow_spinning);
 }
 
 static void refill_obj_stock(struct obj_cgroup *objcg,
@@ -3668,7 +3699,7 @@ static void refill_obj_stock(struct obj_cgroup *objcg,
 			     bool allow_uncharge)
 {
 	struct obj_stock_pcp *stock = trylock_stock();
-	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge);
+	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge, true);
 	unlock_stock(stock);
 }
 
@@ -3742,6 +3773,7 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				  gfp_t flags, unsigned int slab_alloc_flags,
 				  size_t size, void **p)
 {
+	bool allow_spinning = alloc_flags_allow_spinning(slab_alloc_flags);
 	size_t obj_size = obj_full_size(s);
 	struct obj_cgroup *objcg;
 	struct slab *slab;
@@ -3813,7 +3845,8 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				return false;
 			stock = trylock_stock();
 			if (remainder)
-				__refill_obj_stock(objcg, stock, remainder, false);
+				__refill_obj_stock(objcg, stock, remainder, false,
+						   allow_spinning);
 		}
 		__account_obj_stock(objcg, stock, obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
@@ -3833,7 +3866,8 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 }
 
 void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
-			    void **p, int objects, unsigned long obj_exts)
+			    void **p, int objects, unsigned long obj_exts,
+			    bool allow_spinning)
 {
 	size_t obj_size = obj_full_size(s);
 
@@ -3850,7 +3884,8 @@ void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
 		slab_obj_ext_set_objcg(slab, obj_ext, NULL);
 
 		stock = trylock_stock();
-		__refill_obj_stock(objcg, stock, obj_size, true);
+		__refill_obj_stock(objcg, stock, obj_size, true,
+				   allow_spinning);
 		__account_obj_stock(objcg, stock, -obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
 		unlock_stock(stock);
diff --git a/mm/slab.h b/mm/slab.h
index 47a6cc8..5a69aea 100644
--- a/mm/slab.h
+++ b/mm/slab.h
@@ -853,7 +853,8 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				  gfp_t flags, unsigned int slab_alloc_flags,
 				  size_t size, void **p);
 void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
-			    void **p, int objects, unsigned long obj_exts);
+			    void **p, int objects, unsigned long obj_exts,
+			    bool allow_spinning);
 #endif
 
 void kvfree_rcu_cb(struct rcu_head *head);
diff --git a/mm/slub.c b/mm/slub.c
index b7ed6a8..add87b7 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2571,7 +2571,7 @@ bool memcg_slab_post_alloc_hook(struct kmem_cache *s, gfp_t flags,
 
 static __fastpath_inline
 void memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab, void **p,
-			  int objects)
+			  int objects, bool allow_spin)
 {
 	unsigned long obj_exts;
 
@@ -2586,7 +2586,7 @@ void memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab, void **p,
 		return;
 
 	get_slab_obj_exts(obj_exts);
-	__memcg_slab_free_hook(s, slab, p, objects, obj_exts);
+	__memcg_slab_free_hook(s, slab, p, objects, obj_exts, allow_spin);
 	put_slab_obj_exts(obj_exts);
 }
 
@@ -2659,7 +2659,7 @@ static inline bool memcg_slab_post_alloc_hook(struct kmem_cache *s,
 }
 
 static inline void memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
-					void **p, int objects)
+					void **p, int objects, bool allow_spin)
 {
 }
 
@@ -3083,7 +3083,7 @@ static bool __rcu_free_sheaf_prepare(struct kmem_cache *s,
 	while (i < sheaf->size) {
 		struct slab *slab = virt_to_slab(p[i]);
 
-		memcg_slab_free_hook(s, slab, p + i, 1);
+		memcg_slab_free_hook(s, slab, p + i, 1, true);
 		alloc_tagging_slab_free_hook(s, slab, p + i, 1);
 
 		if (unlikely(!slab_free_hook(s, p[i], free_flags))) {
@@ -6562,7 +6562,7 @@ static void free_to_pcs_bulk(struct kmem_cache *s, size_t size, void **p)
 	for (unsigned int i = 0; i < size;) {
 		struct slab *slab = virt_to_slab(p[i]);
 
-		memcg_slab_free_hook(s, slab, p + i, 1);
+		memcg_slab_free_hook(s, slab, p + i, 1, true);
 		alloc_tagging_slab_free_hook(s, slab, p + i, 1);
 
 		if (unlikely(!slab_free_hook(s, p[i], free_flags))) {
@@ -6698,7 +6698,7 @@ void slab_free(struct kmem_cache *s, struct slab *slab, void *object,
 	if (slab_want_init_on_free(s))
 		free_flags |= SLAB_FREE_INIT;
 
-	memcg_slab_free_hook(s, slab, &object, 1);
+	memcg_slab_free_hook(s, slab, &object, 1, true);
 	alloc_tagging_slab_free_hook(s, slab, &object, 1);
 
 	if (unlikely(!slab_free_hook(s, object, free_flags)))
@@ -6742,7 +6742,7 @@ static __fastpath_inline
 void slab_free_bulk(struct kmem_cache *s, struct slab *slab, void *head,
 		    void *tail, void **p, int cnt, unsigned long addr)
 {
-	memcg_slab_free_hook(s, slab, p, cnt);
+	memcg_slab_free_hook(s, slab, p, cnt, true);
 	alloc_tagging_slab_free_hook(s, slab, p, cnt);
 	/*
 	 * With KASAN enabled slab_free_freelist_hook modifies the freelist
@@ -7042,7 +7042,7 @@ void kfree_nolock(const void *object)
 
 	s = slab->slab_cache;
 
-	memcg_slab_free_hook(s, slab, &x, 1);
+	memcg_slab_free_hook(s, slab, &x, 1, false);
 	alloc_tagging_slab_free_hook(s, slab, &x, 1);
 
 	if (slab_want_init_on_free(s))
-- 
2.56.1


