Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36E1C606A335
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 21:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpRDQhcy
Received: by kanga.kvack.org (Postfix)
	id 92C186B00EF; Tue, 29 Dec 2026 16:42:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BC9B6B05B0; Tue, 29 Dec 2026 16:42:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77DD66B05B1; Tue, 29 Dec 2026 16:42:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DE60D6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:42:18 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 45B0DA0910
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:42:18 +0000 (UTC)
X-FDA: 85598344356.10.FC92FE2
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6CF1B40007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 21:42:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fpRDQhcy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798580536;
	b=sa4wvOTHt0oyVohdeRhD0dXky7wLjjquikj/1czC+NFsn8NrpcJGOUAsjnrDyDW+R9Ln5C
	FMV2mKUZ0+SohEPPN+UwWOtnAvaK0IRPwSpduSkaC9B2q2izrUOepFZIKN530C7hq5ZbDA
	7tfBMec8cKatwZp/8wPfQJm3q6mMP+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798580536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
	b=BnuMEOR9bsm0Hopzt3PLQAVMhS042KQD3GHPH8PdOjw/aRXxZeFIiprTrt6SPdYhZQC49z
	EHNIWFIy5pfOCZNVg/ws1I7M1S19DR5MaKlbT3YSJOKJuwKL0WpWu22zshINBsYfXhBBLg
	o0tmsb4aCoW5uJdq91gJByeZbaKPpMQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fpRDQhcy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.43 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c56ac34384bso944100666b.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580535; x=1799185335; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
        b=fpRDQhcyLaHOD5dlCc9gN79RQwZjSqMOIwmz30mRLw6RdvdwZ67C2ItLDj9maq/4KN
         2rj5ISSPUcTmEYlkjwtV05cCs3emxu9bFyNRhJSjARj/BvbhKyA28f29sv1xJOpTj9YH
         hck0amzUzNQoWt3/uM1DZJi653Zuf2f3KVcZGfc7gyQbtoMYqhl1JVH3BiLeYJp09G46
         H87w8iALI6zHwwirhid01J0gDH2S+Mnd4nL2wi4g+925jUzG41A6AdbsRfy3z2mFoAXQ
         UFk7OqiPdpq9QILNK6sXtk/Fkm2qKX2Yue/fSEKnzTd/B4YGkhRcuBcLBXVohidxCkJ3
         +vxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580535; x=1799185335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ncHN1BacGlETfV8/3ZtyQCrptzzThFPAE51hgOGu+I8=;
        b=bpvGyxCVozWXVPYnUvxr5PJQ9YDdsbXS9VWT8TjF4HOpl1sFm2lc4LjDRX/ObWLZwS
         Va/xsvvNFiiJfU/S1orQjImmolhHzr+e03eZ129BMYPGeJe1e2RekMCvRAoqFxZWqyjc
         /Awv3Wi/h9ZB65N4Hd0Rv1tCl4tIF0wb4FWDRBu8g8kWCyKBWl7B4B8D0Y5nyFBCpLpo
         RXozR+J+8a/d6EjOsJCqjuDksyHtux35vitYcToZ+uzIund+qQDuNPPpDcGfszW4IoYj
         82OQ210d85q36DuRCdppGDg8fb8ZLqPec1aGuqM8K1qwRYGLbdtaO4KVlaZCNSZ4YDYy
         RVfA==
X-Forwarded-Encrypted: i=1; AL+hErEN6wxHS9FRcIXzv6e3Y4OsBk6eBJ2e4F3bEjmf17MYtE3THKaZRLL9pOlcVbpBCxn3f6gJHRuhjg==@kvack.org
X-Gm-Message-State: AB4q+uG+fAVt5Zqx2mKBGMDGtzQwtqLgwkBQU1YOi4bzLwyoD7zT2Obl
	c+mL1GxmkVjId3C14FuFQNt/Qw/4nn0AIWudUX1J4MESko5OxhqtG8/H
X-Gm-Gg: AZFdTZcmxqQaaJo4ZdbKluz90iLze8OwKloJxmJwCWfTWOYfjWNWqaoFOcZKoqBaU+j
	r94sPmzfI1wrKgY2juuGaysQDz8455Br4itudW6YRkgsPoAQ+HIVelXikxDQtHYqrzbRCHUa6qC
	NvGAwOYihH55FBUdRPnTaAgZ4FkHtZDdo2NEzLfPeALt6rT2m8djd4H3uKJZPxdyXWYWb4xazf7
	BWvYcE+0IETCnyMl26WpaRle+rGuOPrOpdOZjAdxOC8rWnmT2pSS9sNyLIb/8rpS2N+j7hEaGCu
	13N621vzpPZrK5SEAxEo0jg3HFCClSo0JaAqRx+pkiYIeJ8ao1x74JtRQpphfH5xcHAuzlGDyPN
	Op1CI7SjpPnsBngBcIx3gpxCEmHmLVHxJQIqhNQYrOYIeF+fEJgcw3br+YeVXL52isL9S7a75R+
	Txut7iD+GFiW71MXihpEYRJJtjGVleonE93tJJpbhYDTxLbX9WsSVGqsgpdlQuMPWgCJwybf/lN
	gGzlZHzXLTjwYb33Sixh8yXLG/it3WHn4BjafFOW+Age2EnGgB5207XnIp1+j5bv3G+R8WS/gNt
	0G07FLVsS9C3EX3DyE3dmE52c7NvsndewZWyR8hrqDml4XnOYNnTE8qbwYt2OGNI27g/CmHx2te
	QLjULgdQYGjqfnLqe8iMH782krdvzj/NnyA==
X-Received: by 2002:a17:907:d643:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c59ea7f87bfmr1565404266b.16.1798580534641;
        Tue, 29 Dec 2026 13:42:14 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca754sm921534366b.20.2026.12.29.13.42.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:42:13 -0800 (PST)
From: Mohamed Bekheira <moha.bekh.pro@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Roman Gushchin <roman.gushchin@linux.dev>
Cc: Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cgroup: queue css release work from irq_work
Date: Tue, 29 Dec 2026 22:42:05 +0100
Message-ID: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
References: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wgkm4j9x19mrbx5ure8ush8q4km6ywym
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6CF1B40007
X-HE-Tag: 1798580536-320524
X-HE-Meta: U2FsdGVkX19Vw4kALvF8CRKLXQVkHJsDjxYVBaJwHA2861s6J1hzM7/AuQKimEXRQ2cQXkuQzj9Ru93C2Tpaf7Uc9kubqOJKPYzAd4ZNMiZo/jXrEaacbAOVXwRVu8zARVypacAs3WFvbN+D0GDatdYKz6np2u+TzJ/1mkVqLqpDdCnqrUQhua8lWvlU69x1nXgW1G0y6f8HtT3aqvUECwt1/NB6w1FbX1OMGz/zUNUbUOeg4GIyq+PFeDs6gzyVa7FNf9HMwS1qaazu6irLwMkiNYfLz5FTYy2RgaSjtE/juxsnHda/C43I7cMnz5EgA+WFY3cd+CXRY6JR4nknFZ+EBulIS923OXysKWigEq24fMVJE3yeEgjBa0I9JAu6OqWTdD/7ezNc2E5unDweWYbZyKsqTHrNgIGJ8M7Zdo7zKWk9ZYObG8U9Oq1O1ADWzSI1g2U7ilWPhDmgrb3E62o/+JzFCg0pdmehMbHxuSDkEQYEMQFkzaUX2Ai3d0sQ0qmqG48sknJbJjPRFTUfesLd9iJELOVQzgro/re/4It2Wvq2k//1Bx+f5tJvLVe3KO2YJ7oNenKflJP1Pvhlm7UvrT8AqnSSpzjLsCu1ZEfc8/UGrtf7Z1FczEIwMJ7FLhGfduBxh2F65WgYQSncvrPbQSHOMElOx1Df5w5JLNIy1htuKgbUGzHnmp4Va5DeFle4PQuECfpOxBV/T4ulcabolXrXDUwyisPEmLoaNGrTzbDEofd9Q8ky9oCFtGE5ydvSxmrgeSknetOsVN005mbKcBN8nbzWDqldyw0crzg4j8Rk89BYwHUdNh1kBMuT63IBcqdBIqDhTnVKNKv91lRlJAuBrGul4CXoqhfqyQ47AcnmS2kMyUZniI0nyuH4Mu78uM4h0dyMYCieOOYjLMO+qDl6M/FOTVTaRSezR3IzK4fpFHElS3iLAu10jgDLOprAKG5SKu0FaByln8E
 Cs/ZLoO5
 sNrGQEGLMaO6/CTeN8vmgRYAS9wizvm1PV3TuGdxJDc5z/l/zVDe7gQsTJyakguu9jNMj73Iwsn2yyIAhnGeMovYG47RM4WYaULI6U1XYNXmukrVGQwJ1ys3jCGOeyHh77KXjGsazCjwQRv4QpmAmQTicFOoFNPUsyrP/4xVsD/6CGyGZpQx+euQDZvFlxRsMCYJK8QGWqy3Xq7ylzPrpHhOcdQMpf6z/I3l16PE6QWHeElN7QegnxFJxkI8ON+VMC+s2LA51XBU6bJhVYCgjdzo41gZAr2Zii70ouzeyW4eDdnG9VNgCm36JYcwHJlz8P07ibWP490Xe940SWd9ZF1gey1Qg/sqpGAE84OYHmXt7LzYT8k9sJXgNvNi4JAIaK7Rb0EbyzOmlRhltPCpW7woop4jSyzv62uqqnVvfUZ8noqrCjAEUDDtoSoSL4x4KITurkaM5W2rXvU4otxwATIYBqhJwkBfg+iuX98QOzt8paTRtIv74KnietTJKUmKX1uj3QJsiOozj2alPuyPUXBcjO0djUyI/7GRcwgiMEU8iJmLBXZR4fRggKVyeinmJ9nZJa3nCqoMtTmgekHYIpYdsDnZ8+parAHTchAvT5QItPAhMw6JAOGsI71tGedfs+fMpP3TPIWU2jrBOUIZE+gYutPn5oxZ5EwnJOzYlr2LK9zNdZvn4qpD1aHP6+qaQEDPhXCAyvl43iLzBdjIn58IYvHQAE3vj1/chXD0nXLIPcZgQmDRfE2xbOg==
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

That charge can drop the last css reference of an offline memcg: when
the per-CPU memcg stock has no free slot, refill_stock() evicts another
memcg with drain_stock(), which does css_put(). A memcg that went
offline while it still had live sockets (a container that exits) can be
pinned only by that stock slot. css_release() then queues
css->destroy_work, which takes the workqueue pool lock and wakes up a
worker: try_to_wake_up() takes the runqueue lock of another CPU while
this CPU holds its own.

This deadlocked a 24-CPU host running a sched_ext scheduler whose
ops.running() creates task local storage, with Docker containers being
started and stopped. CPU 16 holds its rq lock:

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
sockets in the memcg stock of its CPU. In a 4-CPU lockdep VM, this gives
on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/114 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0
  [...]
   __queue_work+0x110/0x780
   queue_work_on+0x61/0xc0
   drain_stock+0x179/0x180
   refill_stock+0x1f0/0x360
   __refill_obj_stock+0xcf/0x340
   __memcg_slab_post_alloc_hook+0x4bc/0x720
   __kmalloc_nolock_noprof+0x5bc/0x650
   [...]
   bpf_task_storage_get+0xaf/0xc0
   bpf_prog_2d1adad092bd89be_mnl_switch+0x8f/0xb7
   bpf_trace_run4+0x1ce/0x480
   __schedule+0x952/0x1d10

and the CPU then hangs in try_to_wake_up() (RCU stall).

Any css_put() from such a context can hit this, not only the memcg
stocks. Do what obj_cgroup_release() already does for objcgs: have
css_release() add the css to a lockless list and queue an irq_work,
which queues css->destroy_work on cgroup_release_wq as before.
llist_add() and irq_work_queue() are safe in any context, including NMI.
The release work runs one interrupt later; nothing else changes.

The deadlock was found while developing a sched_ext scheduler, and the
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant). I reviewed the change and the
test results myself.

Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
v2: a different fix, as suggested by Roman Gushchin: instead of keeping
the memcg stocks from dropping css references under kmalloc_nolock(),
make the last css_put() safe from any context by queueing the release
work from irq_work, like obj_cgroup_release(). Nothing in mm/ changes.
v1: https://lore.kernel.org/all/20261229154955.141199-1-moha.bekh.pro@gmail.com/

Tested on a79543c10b20 with lockdep (PROVE_LOCKING, 4-CPU QEMU guest),
the reproducer from v1 (a tp_btf/sched_switch program creating task
storage while offline memcgs are pinned by sockets in the memcg stock):
- unpatched: "possible circular locking dependency" on the first
  trigger, then an RCU stall, 3 of 3 boots;
- patched: 5 boots x 200 rounds, 83-125 offline memcgs released right
  after the trigger per boot, no lockdep report, no WARN, no hang,
  debug_locks=1;
- tools/testing/selftests/cgroup: test_memcontrol 13 ok / 6 not ok, the
  same as unpatched; test_kmem 6/6 ok.
Not tested: PREEMPT_RT, the sched_ext host workload of the original
report on this kernel.

 include/linux/cgroup-defs.h |  1 +
 kernel/cgroup/cgroup.c      | 20 ++++++++++++++++++--
 2 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a..a26aa89d88 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -239,6 +239,7 @@ struct cgroup_subsys_state {
 	/* percpu_ref killing and RCU release */
 	struct work_struct destroy_work;
 	struct rcu_work destroy_rwork;
+	struct llist_node release_node;
 
 	/*
 	 * PI: the parent css.	Placed here for cache proximity to following
diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index d10e455d35..c448714d77 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -6052,13 +6052,29 @@ static void css_release_work_fn(struct work_struct *work)
 	queue_rcu_work(cgroup_free_wq, &css->destroy_rwork);
 }
 
+static LLIST_HEAD(css_release_llist);
+
+static void css_release_irq_workfn(struct irq_work *work)
+{
+	struct llist_node *head = llist_del_all(&css_release_llist);
+	struct cgroup_subsys_state *css, *tmp;
+
+	llist_for_each_entry_safe(css, tmp, head, release_node) {
+		INIT_WORK(&css->destroy_work, css_release_work_fn);
+		queue_work(cgroup_release_wq, &css->destroy_work);
+	}
+}
+
+static DEFINE_IRQ_WORK(css_release_irq_work, css_release_irq_workfn);
+
 static void css_release(struct percpu_ref *ref)
 {
 	struct cgroup_subsys_state *css =
 		container_of(ref, struct cgroup_subsys_state, refcnt);
 
-	INIT_WORK(&css->destroy_work, css_release_work_fn);
-	queue_work(cgroup_release_wq, &css->destroy_work);
+	/* The last put may come from a context that cannot wake up a worker */
+	if (llist_add(&css->release_node, &css_release_llist))
+		irq_work_queue(&css_release_irq_work);
 }
 
 /*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1


