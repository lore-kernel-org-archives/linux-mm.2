Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE880606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 14:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ+b7LsM
Received: by kanga.kvack.org (Postfix)
	id 517286B05B4; Wed, 30 Dec 2026 09:00:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C7476B05B5; Wed, 30 Dec 2026 09:00:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B6426B05B6; Wed, 30 Dec 2026 09:00:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BC4E06B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:00:00 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 42C74120BDA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:00:00 +0000 (UTC)
X-FDA: 85600808160.18.1CD71BE
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	by imf20.hostedemail.com (Postfix) with ESMTP id 66BD31C0005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:59:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UJ+b7LsM;
	spf=pass (imf20.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798639198;
	b=10HG4JLnV8SvFQdN7vrGkXLN9KDJVeCnTshh/r6zgEM59/XpZqaYK/1SUAjyeNdnIlzROn
	Zw6NzxkWgCVZHl8drEgtRwaNJcpwQEEP4SRt/z6VZJW0pJX0lp+qo5bIe92SSpkA++Fbug
	VOQSzWk3t6qSWezNVVcLD6EeEm71+U4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798639198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j67AI6ho00O7yGdyDcqRsKCh66zqb/HLheLU5/lYnJA=;
	b=NRe0zRnBCxECr12FF3iiJH0ocbHOudiF+Kjaspi3i/dnIFU4AbXO0K3kzUGDNx4OFCyP6X
	M5gqUDXi4wXECTIkbpYfO5SHl/KVdCgjrqKFLDn+FzN/V0xswJ3XqykrKSHBSt5ajVBSPe
	elQ8rSJhYoz0jHGxdgp9kgTjVQTV5p4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UJ+b7LsM;
	spf=pass (imf20.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.53 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598afac7ebso911361566b.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639197; x=1799243997; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j67AI6ho00O7yGdyDcqRsKCh66zqb/HLheLU5/lYnJA=;
        b=UJ+b7LsMy8PtYrQffwvh91uQ7EMM7JwquqkGOiktxACwwXN7eYfEDixny4cd7tQg9+
         ZKUHICf104ayGm1PVsGo6CS960H+/4r5q1gHmbCoSwA219ME/WKVcffb70fg/pBBEH9E
         ZZYEbfDYjpOR7YAiUmeZH8l9ynme+DpEkJlX2AflqP/Zm6QBv6OvphAs5kQYpBbYLgP8
         r8gIMK2DmbJXmGr3ytDQMwde7DNPGjwFYLhra1JC29QcM7iNB6cMljJAeejbomLScc6j
         DqxcAuRQc41UwH2OYmx+3DjpTaqPiuNfbt4FZ2A72gwWlB0AE5vQzk5eLEbdWXNKEXJa
         0QLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639197; x=1799243997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j67AI6ho00O7yGdyDcqRsKCh66zqb/HLheLU5/lYnJA=;
        b=IjNsMlJHP34FX+VvfQVlkEOpD5Z2PqgdGyTlHxapQPLJ6U8L72lg5SZcA4f2LIJlel
         c0WBrnYRVZRyaDjHWk81sE7dIAQPicELqJWNGXNBl5NikNwKzIm1W7l7i0t0MRpMlqkt
         lB80O9zlj3KeBVbDV35HE+t4kwg2aTgS6jTmxYXQlWpKyzqvG2thF5VB3cIX4YZylZ/V
         WYfd4c8433xgXgLwRrKSG/EjFcMvl8P2ZySDaPoaNDS2Z9LhbdO9fgzLSVPKqAn737F0
         8190pxp48tbUEG7QzySnZEWIZfJ3k17lAVFBys6iDgyesKvgo4kqwJ8I3N+RIGfSXGbY
         +eyQ==
X-Forwarded-Encrypted: i=1; AL+hErHujjEF+XXFwp0QBRegwAdZk6wb2Qm2PNmleqrk6mQzSnp1ja2yyZD8+06R7wjrOvTOTuqk+LStxQ==@kvack.org
X-Gm-Message-State: AB4q+uE9etsEbVgpgQwr7/Yx3mPEJ/51LNnpeCVNBfKrS3s8bMGgruji
	sGilV8+BQMGwNqvvHZHm90IWZs7oz5ktEcWH45IWxu4sySB5n6c9k8EO
X-Gm-Gg: AZFdTZcy/ET5Hm2fnf/JsWhdiOEt+pUEvg2Ag7Z+Y6wTh5BdUX60xya6pQIfbAZGXN2
	eOdpVBeuBpe2W+mtxv9NSTfFkAWSPfM2FAB6zIjD4cxrMCY0+ZrbnxI9oEMMcHehPlFJvSxKwa3
	uIq0MaMUU4rD5mDOg146krtV/Zo6lI0TYwVjEKsoPlX7slY3mY5k+AOc4GG77R9QySdAZpP60HK
	uPoUdMkG/26hyEXspcFMIiIvBlv72EZQsnzTwHN8qP6BY7t1NKbY0728SR9YfaWeYDp8FjhcZu+
	YJCtZhZgVxOPpl47JBDsqpCSOC2ZirjUkhExTO+Kp6jpRnswJjkJTBqzivKj9FUjPlQlziVx3OR
	GZDpRlKql5sFpTFd3Q9K1QED8m9JVMKIFVl+OatG56Zs/kIqjVkb+7nbce6Ve3dPpNz5j/g0qR7
	gAv4u4A3oFTdzLo0rBC6nkCmVcAWB8MXj7ZKxjnWTt5+bSAvA2IZ9d6T/6XDeSBJQqgLmMb3f0L
	gfu4ViYtDT8QbJ0JohFfb0csLrBcPPNOO1aSOg6vdVWPJht7zztd0UROvqvueRVg+F65zH3njiQ
	lx9oq964FAI8OKzSMpYurJeBlxn6SRd+C7RckuEo9zzU4onNY9uc9ioLhQQbrd6ol1EaBGKPkWE
	EsgaLZWDuXrAet4zkFtqRhdXDWcCa3c/gqg==
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id a640c23a62f3a-c59ea5fc8c6mr1522113366b.3.1798639196457;
        Wed, 30 Dec 2026 05:59:56 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm997701066b.22.2026.12.30.05.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:59:56 -0800 (PST)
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
Subject: [PATCH v3] cgroup: queue css release work from irq_work
Date: Wed, 30 Dec 2026 14:59:34 +0100
Message-ID: <20261230135934.77825-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
References: <20261229214205.389094-1-moha.bekh.pro@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 66BD31C0005
X-Stat-Signature: ifnkxp7ejt4scg4zwpa5nkq7z6nyj8ax
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798639198-15543
X-HE-Meta: U2FsdGVkX182AUxA2x1ozubyEpi80j1Annhv0tI6TFHzYqBBgHHcjMS0QS7EbDZDRoI5BMSuA3dy6rcSIT3tywpG6K8VcgXNntrMzOn5cJGM9wICMfZBOVsO5cQai+ZHCNrg6JcxDOcWBPqWVky7BvIG2MUvLkZJ5/PJ90gslfp12ZQc9Trwk9TQmj99NPsPkTJZBz+CGdLaDVNDli13jZOfKAkmAUCUIZvx6i12P2+SKMRj5qWJe1RX293RS5BogfsZPMgACaUT7btNWGUyBWETwiGJlZewzmOddzacI4dhEEbtk1e9HYjPCMkwJ/Wd23q2RnQ9SgjchGs7pviNQ5BGF+DVPy5yMIMF2h+vtRjgEGnDHvBAbMymcSllwrMKn57wDcmMKJPoDaU69aQeGfZ6pa2ESSMFEvDg1xV4DIcd0Dn/yQxr15Ll8fSeD2upl2xokausG0F8wjMqnWb/kijfUQAnh5Xo3yyXoUgZiX4qP8cPH1rrwAQP52RG42BS7ZOqXfg/eWq0TEylk2ZDPRvmimx+USlEtxTIE/zfpfRO7B1XtBfoD+I4Zwtgw1ZMbkzHkGZ9yRRNQaYMshYJA5lhUA/P+LWbfgSm9V6iFDX1xrq0wS9W3VLsjQHzlwzFXDW6v2o02v4+kOYcsDKbD5RazejTCAkMzx1MUMjZNDENUIM5bF6ykTiQ3p29QyNTaUjZGdq1qaiK0FUdxYQVyVduZ64J9Wcrby7UYz6Vcmk3UsqxYjST40kK0Dk7ZzXxwz/cUHh80VK6N3cmpjEbqQZ4xDe6CxuO0cOsXX8DNvlfbnfJKeP7xsvKunIdD1Ojl6FvIiLcO481r9PbD8KVZIFFa2tZB1PPBA6iUwTJYhSUmgzAwirrpY0Bfr1khXv2MUWJmc9Fl7i5JP8jUweUgjOK4CCD9KiJBtSS01gTbyCLI5NeJs4Z1Noiqf4eAJoDK1YbMZdfcyNUQFOlV27
 jF0vXl1D
 cRTMlvjcVSRr/tI2yVWyvd35cdBNlEaYuUBpYn3W+ee6ff9jMfE+1J62wHY6hGkQvNqF5l3yHKnn24Qpf9Tbjvv7xqslq8BpkojoS8psYEcTp1U2BNpX3CuoFCdrZz1IUr34WkE7YQpYIK9kK4iXv0o8WDhGDvqSZC0pCnomRf2xJ+MSJ/mpY2bY5r2OLNrQEZ3j1oxHavg5fCwsOC+YbJbE7S9cTyrwrEQpvPFRqtErFzALnO64Io1drYawCzDF1Edr0abKMK4q0OadFJmCxWygmlacQfREy+e+P1pp1IhEPEJamhF1YbItEZJIMXSYwhWIeiM2gmujaZ4jcsAL92H3mn1jrqRMiyzwxFzqz7k1f7XBSSa4ZGAFF5s0+aFffGPvezKnhYSSJ75y/stcZWB+LeZmubYA40TqoKmg3m6aVXhrCq9vEq6NWwAtdEHgXVsMFvEXGxorzPCOn8mdkVz1qMpCtBxFX5R6CLnSkKgX5G98g3HQcyrmEmD0wA17rIq1OoSiBINNlR/IV4tFXL+jesPwds0wWpFm+X9krgWTQZmbZ1XCCW6x8xbNog+z2lRR2UClICJzALeglvPaEYv+fF4eWG70zDX5BKKqCg/NdsyZ6th15KfZsfKPS2Z28T/maEuMcOR7A4xKJ+lh/kO2UaZ+SD4AodNeUzsoDasOMn4QbThSr4/EqwypFfUcZ5xpSuX+JzSEXs+oTa/wyMceE22tJKgdJIHHIwgdPPo7LFLOvgTMv5iby9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kmalloc_nolock() can be called with a raw spinlock held. BPF local
storage uses it, so it runs from sched_ext callbacks and tracepoints
with a runqueue lock held, and charges the map's memcg there.

That charge can drop the last reference of an offline memcg: when the
per-CPU memcg stock is full, refill_stock() evicts another memcg with
drain_stock(), which calls css_put(). An offline memcg can be pinned
only by that stock, for example after a container exits with live
sockets. css_release() then queues css->destroy_work, and waking the
worker takes another CPU's runqueue lock while this CPU holds its own.

This deadlocked a 24-CPU host running a sched_ext scheduler that creates
task local storage in ops.running(), while Docker containers were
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
  [...]
  bpf_task_storage_get+0xb8/0xd0
  bpf_prog_a8bff38abf6f14c2_aegis_running+0x1e9/0x13a8
  [...]
  __schedule+0x155/0x17c0

and CPU 15, holding its own rq lock, waits for CPU 16's in
ops.dispatch().

sched_ext is not needed: a tp_btf/sched_switch program that creates
task storage gives, in a 4-CPU lockdep VM, on the first trigger:

  WARNING: possible circular locking dependency detected
  memcg_nolock/114 is trying to acquire lock:
   (&pool->lock){-.-.}-{2:2}, at: __queue_work+0x110/0x780
  but task is already holding lock:
   (&rq->__lock){-.-.}-{2:2}, at: raw_spin_rq_lock_nested+0x28/0xc0

followed by an RCU stall in try_to_wake_up().

Any css_put() from such a context can hit this, not only the memcg
stocks. Do what obj_cgroup_release() does: css_release() adds the css to
a lockless list and queues an irq_work, which queues css->destroy_work
on cgroup_release_wq as before. llist_add() and irq_work_queue() are
safe in any context. release_node shares storage with destroy_work,
which is only set up after the css has been taken off the list.

Suggested-by: Roman Gushchin <roman.gushchin@linux.dev>
Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Acked-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Mohamed Bekheira <moha.bekh.pro@gmail.com>
---
The deadlock was found while developing a sched_ext scheduler. The
analysis, the reproducer and this patch were prepared with the help of
Claude (Anthropic's AI coding assistant); I reviewed the change and the
test results myself.

Sorry about the verbose changelog in v2. These are among my first kernel
contributions and I am still learning the conventions; thanks for the
patience and the reviews.

v3:
- put release_node in a union with destroy_work, so struct
  cgroup_subsys_state keeps its size and css->parent its cacheline
  (Sashiko). destroy_work is only initialized and queued in
  css_release_irq_workfn(), after llist_for_each_entry_safe() has read
  release_node.next; css offlining uses destroy_rwork, not destroy_work.
- shorter changelog, AI note moved below the --- line (Harry Yoo).
- added Harry's Acked-by; the union is the only code change since v2.
v2: https://lore.kernel.org/all/20261229214205.389094-1-moha.bekh.pro@gmail.com/
- a different fix, as suggested by Roman Gushchin: make the last
  css_put() safe from any context instead of changing the memcg stocks.
  Nothing in mm/ changes.
v1: https://lore.kernel.org/all/20261229154955.141199-1-moha.bekh.pro@gmail.com/

Tested on a79543c10b20 with lockdep (PROVE_LOCKING, 4-CPU QEMU guest)
and the reproducer from v1:
- unpatched: lockdep report on the first trigger, then an RCU stall,
  3 of 3 boots;
- patched: 5 boots x 200 rounds, 91-95 offline memcgs released per boot,
  no lockdep report, no WARN, no hang, debug_locks=1;
- tools/testing/selftests/cgroup, 6 boots each: test_memcontrol 13 ok /
  6 not ok on both kernels; test_kmem 6/6 ok in 6 of 6 patched boots,
  and in 5 of 6 unpatched (test_kmem_memcg_deletion is flaky there);
- pahole: struct cgroup_subsys_state has the same size with and without
  the patch.
Not tested: PREEMPT_RT, the original sched_ext host workload on this
kernel.

 include/linux/cgroup-defs.h |  5 ++++-
 kernel/cgroup/cgroup.c      | 20 ++++++++++++++++++--
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
index 01b7b6ae1a..1b4ecd41c1 100644
--- a/include/linux/cgroup-defs.h
+++ b/include/linux/cgroup-defs.h
@@ -237,7 +237,10 @@ struct cgroup_subsys_state {
 	atomic_t online_cnt;
 
 	/* percpu_ref killing and RCU release */
-	struct work_struct destroy_work;
+	union {
+		struct work_struct destroy_work;
+		struct llist_node release_node;
+	};
 	struct rcu_work destroy_rwork;
 
 	/*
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


