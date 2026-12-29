Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A05AE606A682
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p9C5VVbG
Received: by kanga.kvack.org (Postfix)
	id CF3946B00EF; Tue, 29 Dec 2026 10:50:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA37E6B05B0; Tue, 29 Dec 2026 10:50:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B914F6B05B2; Tue, 29 Dec 2026 10:50:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3AD916B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 10:50:17 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 94A17160747
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:50:16 +0000 (UTC)
X-FDA: 85597457232.07.8799E6C
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	by imf18.hostedemail.com (Postfix) with ESMTP id CF9061C000C
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 15:50:14 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p9C5VVbG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798559414;
	b=4Dfm2nkWQ6uE+dgBSAr70Oe5ZTAwIGKK+geeQYtAtL71x9UA1kwnZAmADzjMGARaHZAxcK
	WxlPhXerzLEYOobLYBrlv5WhwtDzzveRDXhBDqcqsf1+ZVGKu51vNjZC6dqmgTb8CTjQsa
	HfO9N3ynquLGoLEF9KwOKqawufUKwN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798559414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=P9JeUTq5dSoHOD5LLo9U2a22vCW++RDSuwVAzRwaTn8=;
	b=uioetx6RvMfDBbXePS1MMo99lSxkntEFjiwUJiz7iUbQOPEvsnalatH5REVNJhK9JlsGEw
	XlZSbGxarx9K95qwzMMIHdqlJu9GrNOWIMQXkY/FZW7UdRsJED9K61fASbsKCDD+pefxMV
	qzMkeNpOhZebpEM8wES1O7/9Gdv6weM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=p9C5VVbG;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of moha.bekh.pro@gmail.com designates 209.85.218.47 as permitted sender) smtp.mailfrom=moha.bekh.pro@gmail.com
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56c8410f28so1186001766b.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 07:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798559413; x=1799164213; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P9JeUTq5dSoHOD5LLo9U2a22vCW++RDSuwVAzRwaTn8=;
        b=p9C5VVbGF/phAvk9bVBKGpKklr5uGizXPdHWhYBPN9Xtkb8IrZqU0PUORHAm7CZl+R
         hoEewWvUFJTswdMKTmxSEbgfF7rhoYru/w+dKMjvjQ4enZQ3k/KXa7beTsftcwLVj+c5
         ESVR2MCqyuHFUELVZU1619Er6jsTFVgrfKGKfzivmb2mQnTlptDhgFNABKwBkk521dV5
         AmmscdcKDjT3NZqwNLwVAasGB94Pr9i1/czXKpA9Vq7Jxmf76Dzas1tQvyehoBrOUpiX
         u/Ajin7LOj+M1xBtYmPFAbDGL8Ap3JBNwZSBKuYBGYgqDYPDMTKP2DQX5HbXVIohVglh
         6nsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559413; x=1799164213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P9JeUTq5dSoHOD5LLo9U2a22vCW++RDSuwVAzRwaTn8=;
        b=E0mWYJTDb9tDzibQzAAVAvsTdpPjy6ap/w4dhF27BiBxfweeuuoFDD+xREPnFi0Iio
         N2zn76WjzpNHanlJ/TV5VOOWR58I/9mCy+LTqZZ5gSRnCCOAUg+wNjGqdnB/Ke+ADp/V
         6vgzs6jdLMVA9nDjQWd8cAqqtdml3sX3fR01Wv/r8pKv8u0BfhYEnD/K12SNOBFK60DZ
         uEOcuXOS1xQyJN04/VQ0qUDqrCceCCAAVlfdI1bIywTAVD0B9vPbYwVorQnN55Tkenx6
         hfZtbysFCW1zluj/WozgEyZ5oMNo4ym+BtUHx0gqMuqxxAFqKX5zEUj0KVM9L8r7Iau7
         VvVQ==
X-Forwarded-Encrypted: i=1; AL+hErGgjU2KTDUVKmTg8Veb/9wFcs3KkWDBBYWF0iEpgum5tY3Te/X7X+2PcsnkznOe0K/zoa6/A12B9g==@kvack.org
X-Gm-Message-State: AB4q+uGs+VOFF+x7+ruyesLDjFpVWHvRUO67U+iG4VtlpFN64AOQiJ7R
	dA79+TEE2SXG3FEVbiIA+jRW3qXXrhs+EiZETSlYVwc1/n2vYDXK4ZUN
X-Gm-Gg: AZFdTZdlNcwJHWcAJ75YepD0LzP4FiHnMdZcy2owj0hvSxiGRUX/WN8UaH/kdd2bSfe
	3h7rCdNrI3QirHs0+VnK/uYOZy8iRysGiGT0mT9eURdnYdW8e4vV+f7btrVuel/QtQTEHLHvQdF
	G9gKTyCBfdkkENclaKitSebfsYglEHRE/5tolEgTSlycJjfwcVIpwKk/QsxnF/5premX2+u8yld
	BX1MyNCnuRfRARYCyjrcajBJwhMXMSVXU+JXxgA6vPBypVcBFjjBQBCI9XbC6qnhbu3Q6rUfD0W
	X82irL4gEqrncQ6GxLdcsH7SUV5ZzJvqPMyWWQACip9qrvFHtO/+RxkIaKQWqvk/n5nLxS/Kimq
	kP986mg/akqJyGuh6xpzXYZTk+BL5GnBJXgtMwl/LlCL/+EAd0DfwEJGsGlAZ8PqNWxpkzhaJjg
	boGo4E38orvk1JPfc1So//3J2ZJtzNEgdLUwUSWqfaaMsFoWC9I7UbdqHiRoZaKDJUzb0cQ87Ho
	FSaoYQtDeIn/t2fu1Vtvyo1sauG3QtV3OAhK6P1Q63BYQ1BmuRsYZ8yxNJ3Muqu9FzOcIb4KDHq
	NyEtQVw5P8iLbngu/CEHzA3JP98sLaWVTTG1HJKEhI5cD2kaiCkAvpUKD2zSpYR2mQ63y2ZCuTu
	0Owf4YB6DNGmycJAS11Zt4oEdXL5WmFiBKg==
X-Received: by 2002:a17:907:ea6:b0:c59:b492:fe78 with SMTP id a640c23a62f3a-c59ea7f8778mr1420592366b.13.1798559412950;
        Tue, 29 Dec 2026 07:50:12 -0800 (PST)
Received: from arch-btw.tailf950c7.ts.net ([2001:861:6694:f720:d072:fc40:ecbf:7b2d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm889786766b.9.2026.12.29.07.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:50:12 -0800 (PST)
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
Subject: [PATCH 0/1] mm: memcg: kmalloc_nolock() can release a dying memcg under a runqueue lock
Date: Tue, 29 Dec 2026 16:49:54 +0100
Message-ID: <20261229154955.141199-1-moha.bekh.pro@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: qtoxibykx4qqm9sfau1heptwaixpbyzs
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CF9061C000C
X-HE-Tag: 1798559414-123149
X-HE-Meta: U2FsdGVkX1+AXtGNqR/gqKvXF9SZlg8JIieqUvqIesowDimfHb0jB5sVzgjVk9dM80PHKlJ0g/C/cUU6jJan57lpa++/Tqj/LdHA3rNi3teW4CzuiBS+EjTRyuzaUwcpJ0kj01Eq4mFlJYKSqyrs0Gw1bhJi0nmrqQj32vXz/IO+NE5VQvAy8svLukna0puASb94Se1xLEiVZ+kp0hg89bH2EWEkxvwO+CPYd1T76rpZjfVWhtLCOx5L0t5LfRkWIm64Cju4d1E2PWUd1Dzy+fc4ofb8lh/suTgAOjvjpxsrqTYpyb3eJhh48NVvGsVW9SDAqfcYHwRKp1WZeO9bp4dugWJpTav1TadpDfzdspRRC3bpBjV36jS/uHGwMcstcrzzsQxN/+urhCcGEg+Dc6XrhmGoO+F3tUhmuCfRFq70z3iGi11Bqq+vWCzR0GsJSSr848J916SUOB9dRTZh1NWJWBfcairLbUkis7/nRgaMaMbqryoeTnXzNJRvUDwtsbALOTNWNskubf76LjYJz0qs8Rx/m1fbWY4hs681d4yuBEVQNMa8/oVJRwOJgIO98bD4x5edb82KfWlBw2BW9oMVNkkqvjaJWRnEcFyWM5cr6cGbV0aJkRXcPth8twUjinRmnWOdPDlQxEfZ3+1P96XsVy3bYP7/aLW1B1m+edCTHQ/Q3kZ/r6jyWBiJAE2vDrAslr+6wieZ3yyPmEQ350B8Heo4GeZDRE9L7+KaM85MJ2qnFR4hxRwABfa+3+LHKuyyuhEb4WA8PVYAXWFnJ64GwJ7+nWPeHtODN0vJYHZNIF7rg06u4khD57vIs4DfM0FwXescmNNmL78nk5oVgFIMtowCZIxTrSnzSaFYkI4nkgYg7htMdmdrpNvME7LuenRfC1isQAHJ4LFsPk+ViRWnGpCDaM9P5AS1CCT/UXHhQbxL6Co2HDLTFIfTzN1w7RKvIkNTln1Isy4sOy+
 uUAFaGyB
 CV6zm7U/suRfJRN14az0mftDA4LjbuE5l7dKF6bCmug75xcwQXoEg7AowiGQSArpWAbXla1BVqJln2c1HJAnnG5wpiwLi8J4KQ68HGQ6BA33ffUaKi7dhANxlf29UGdAjIaxIBzlmD9vhDMjKcIycTGYxl8dQ0V5fNvBVE2xwyiovxpV0+UFzypCuztgCUmDlu0zhgQuVp0xzw0BsHD454R8IzfvqpaRaGbn5559acqrMU4hB288YBoI3Irb85bbsIRtUCJn4GecVC/D1G/uB0Kl3n9yDiuZ8KQCwvwZmlyIEtYl5tPm0XLBbaqAnLEcGKhqE9LDfIq7zQpu5iRnI3QmbVfhTm9WutuXCcHxpmCzQiciGaSW2U1uipKzRidgEfXcj1iufoVsrGrp/8YTNJMhEQbZMLOIcC2xngPEeS8IbCiQ7OQd80qaigxyG+bETHL8D66oskL88gniizITdTV/UJbPb66kmuMKasVHiRCluc74fo8I85nyo96b+Wv0RfsSnjToy7h20qs1orwF/ujwruf5wG/1xUknm/RWQQmaWm+2rXISqJDnIJc/1lqYsb8S3HlTT5reQdW5lzfCRqFt/cBecjoPJG0kMha1awhVTCb7svHy7acz0YjDdd4/qikcdM+l7D3deP3f67jassroNqvyCBb6dctqHM1HHnDheE0LWgNTYqazluDSY3LsLjyXP+Chn7JaxME3GZKTXKB14TTELuf6TcCQAfal97xDltvOGNS2Rj0yL6jqr6rK57TYjFyL0+04slkM+dlIP97NG4vs8sUvjOxUiS4PFYYth8Coh7F57qfdJv4BxLVef3evg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

A sched_ext scheduler whose ops.running() creates BPF task local storage
deadlocked a 24-CPU machine (v7.3.7) while Docker containers were being
started and stopped. The BPF allocation goes through kmalloc_nolock()
with the runqueue lock held and charges the map's memcg. The objcg stock
refill then uncharges a page into the memcg stock. refill_stock() evicts
another memcg there, and the css_put() of that slot is the last
reference of an offline memcg (a container that exited with live
sockets: its socket memory is charged and uncharged through the stock
after rmdir). css_release() then queues a work item and try_to_wake_up()
spins on another CPU's runqueue lock. Meanwhile that CPU waits for ours
in sched_ext's switch_rq_lock():

  CPU 16 (rq lock held)                  CPU 15 (rq lock held)
  __schedule                             __schedule
   set_next_task_scx                      ops.dispatch
    ops.running -> bpf_task_storage_get    scx_bpf_dsq_move_to_local
     kmalloc_nolock                         switch_rq_lock
      __memcg_slab_post_alloc_hook           raw_spin_rq_lock_nested (rq 16)
       obj_cgroup_uncharge_pages
        refill_stock -> drain_stock (v7.3.7)
         css_put -> css_release -> queue_work
          try_to_wake_up
           raw_spin_rq_lock_nested (rq 15)

This does not need sched_ext. The reproducer below, a
tp_btf/sched_switch program that creates task storage, hangs a 4-vCPU
lockdep VM within the first few rounds (6/6 boots on v7.3.7, 3/3 on
mainline) once offline memcgs pinned by sockets sit in the CPU's memcg
stock. The first lockdep report is either the circular dependency
rq->__lock -> pool->lock (refill_stock's css_put() -> queue_work) or
"Invalid wait context" on objcg_lock (drain_obj_stock_slot ->
obj_cgroup_release). The CPU then hangs in try_to_wake_up() under that
css_put().

The objcg part overlaps with bug 1 of Harry's RFC "[PATCH RFC 0/4]
memcg,slab: kmalloc_nolock() fixes" (June 2026), and the
__refill_obj_stock() hunk here follows the same idea as its patch 1/4.
The memcg stock path (refill_stock() evicting a slot -> css_put() ->
css_release() -> queue_work()) is not covered by the RFC, and it is the
one that deadlocked the machine. This is also the realistic scenario
asked for in that thread: an ordinary BPF user and an ordinary workload.

The patch makes the nolock uncharge bypass the memcg stock: it uncharges
the page counters directly, under RCU instead of a css reference, and it
does not evict another objcg from the objcg stock. That mirrors
try_charge_memcg(), which already skips the stock refill when spinning
is not allowed.

Testing (KVM guest, 4 vCPUs, x86_64_defconfig + kvm_guest.config +
MEMCG + PROVE_LOCKING + DEBUG_SPINLOCK):
- v7.3.7 without the patch: 6/6 boots hang (RCU stall, lockdep report
  as above).
- v7.3.7 with the patch: 0/15 boots report anything (2830 trigger
  rounds, debug_locks still 1 at the end). After the map is destroyed
  and memory.max is set to 0, memory.current matches
  anon+file+kernel+sock exactly (0 pages off, 2/2 boots), so the direct
  uncharge neither leaks nor over-uncharges.
- cgroup selftests (test_memcontrol, test_kmem): the same results with
  and without the patch. test_kmem_memcg_deletion is flaky on both
  kernels in this guest (per-CPU precharge above its 256-page margin).
- mainline a79543c10b20 (the base of this patch), same guest: without
  the patch 3/3 boots hang (the same circular dependency, then RCU
  stall in try_to_wake_up() under refill_stock()'s css_put()); with the
  patch 0/5 boots report anything (1000 trigger rounds). Selftests:
  test_memcontrol 13 ok / 6 not ok and test_kmem 5 or 6 of 6 on both
  kernels (again only test_kmem_memcg_deletion fails, on both).

Not covered by this patch: the obj_cgroup_put() at the end of
__memcg_slab_free_hook() under kfree_nolock() (bug 1 of the RFC),
free_pages_nolock() of an accounted page (the flag would have to cross
the page allocator API), and the memory.high schedule_work() for
!in_task() nolock charges. The kfree_nolock() path through
__refill_obj_stock() is patched but my reproducer does not exercise it.

About the Fixes: tag: af92793e52c3 is where kmalloc_nolock() started to
charge memcg. Tell me if you prefer the commit that added the
multi-memcg percpu charge cache, or the one that moved BPF local
storage to kmalloc_nolock().

This work was prepared with the help of Claude (Anthropic's AI coding
assistant): the analysis of the host lockup, the reproducer, the patch and
the test runs. I reviewed them and ran the tests described above.

Reproducer (run as root on cgroup v2; build: bpftool btf dump file
/sys/kernel/btf/vmlinux format c > vmlinux.h, clang -O2 -g -target bpf
-c memcg_nolock.bpf.c, bpftool gen skeleton memcg_nolock.bpf.o name memcg_nolock_bpf >
memcg_nolock.bpf.skel.h, cc memcg_nolock.c -lbpf;
usage: ./memcg_nolock [rounds] [cpu]):

---8<--- memcg_nolock.bpf.c
// SPDX-License-Identifier: GPL-2.0
/*
 * MEMCG-NOLOCK reproducer, BPF side.
 *
 * tp_btf/sched_switch runs inside __schedule() with the runqueue lock held
 * and interrupts off. Creating a task local storage element there allocates
 * with kmalloc_nolock() and charges the map's memory cgroup
 * (bpf_map_kmalloc_nolock()), the same path as a sched_ext ops.running()
 * callback calling bpf_task_storage_get(BPF_LOCAL_STORAGE_GET_F_CREATE).
 *
 * The value is sized so that the element lands in kmalloc-4k: every charge
 * then needs two pages and leaves a remainder of almost a page in the per-CPU
 * objcg stock, which makes the objcg stock refill uncharge a page (and hence
 * refill the memcg stock) whenever the map's objcg is not cached on the CPU.
 */
#include "vmlinux.h"
#include <bpf/bpf_helpers.h>
#include <bpf/bpf_tracing.h>

char _license[] SEC("license") = "GPL";

#define VALUE_SIZE 3900

struct value {
	char data[VALUE_SIZE];
};

struct {
	__uint(type, BPF_MAP_TYPE_TASK_STORAGE);
	__uint(map_flags, BPF_F_NO_PREALLOC);
	__type(key, int);
	__type(value, struct value);
} tstore SEC(".maps");

/* set by user space before attach */
const volatile int target_cpu = 1;
const volatile int target_tgid = 0;	/* trigger children have this parent tgid */

__u64 nr_created;
__u64 nr_failed;

SEC("tp_btf/sched_switch")
int BPF_PROG(mnl_switch, bool preempt, struct task_struct *prev,
	     struct task_struct *next, unsigned int prev_state)
{
	struct value *v;

	if (bpf_get_smp_processor_id() != target_cpu)
		return 0;
	/* only the trigger tasks forked by the driver */
	if (!next->real_parent || next->real_parent->tgid != target_tgid ||
	    next->tgid == target_tgid)
		return 0;

	v = bpf_task_storage_get(&tstore, next, NULL,
				 BPF_LOCAL_STORAGE_GET_F_CREATE);
	if (v)
		__sync_fetch_and_add(&nr_created, 1);
	else
		__sync_fetch_and_add(&nr_failed, 1);
	return 0;
}
---8<--- memcg_nolock.c
// SPDX-License-Identifier: GPL-2.0
/*
 * MEMCG-NOLOCK reproducer, user space driver (run as root, cgroup v2 mounted
 * at /sys/fs/cgroup, at least 2 CPUs).
 *
 * Goal: make a kmalloc_nolock() charge, issued with a runqueue lock held,
 * evict a per-CPU memcg stock slot whose css reference is the last reference
 * of an offline memcg. On an unpatched kernel css_release() then queues a
 * work item from under the runqueue lock: lockdep reports the inversion
 * (rq->__lock -> pool->lock -> p->pi_lock -> rq->__lock) on the first hit.
 *
 * Everything runs pinned to one CPU (TARGET_CPU):
 *  1. The BPF map is created from a non-root cgroup "mnl/map", so the BPF
 *     allocations charge that memcg (the map memcg, M).
 *  2. Each round fills the CPU's memcg stock (NR_MEMCG_STOCK = 7 slots) with
 *     offline memcgs: open a TCP socket from inside each of 7 fresh cgroups
 *     (sk->sk_memcg pins it), leave and rmdir the cgroups, then send data
 *     and abort the connections. The socket memory charges and
 *     uncharges after rmdir go through the memcg stock of this CPU
 *     (try_charge_memcg() refill, mem_cgroup_uncharge_skmem()), and closing
 *     the socket drops its css reference: the stock slot then holds the last
 *     reference of a dying memcg, exactly as when a container exits with
 *     live sockets. The 7 socket allocations also cycle the objcg stock
 *     (NR_OBJ_STOCK = 5), so M's objcg is evicted and leaves its sub-page
 *     remainder in objcg->nr_charged_bytes.
 *  3. A trigger child is forked on the CPU. When it is switched in, the BPF
 *     program creates its task storage: kmalloc_nolock() charges M, the objcg
 *     stock refill (new slot, nr_charged_bytes + remainder > PAGE_SIZE)
 *     uncharges a page, obj_cgroup_uncharge_pages() -> refill_stock(M)
 *     evicts a slot -> drain_stock() -> css_put() of a dying memcg.
 *
 * The driver prints, per round, the number of dying memory cgroups below
 * mnl/ before and after the trigger: a drop after the trigger means a dying
 * memcg was released from the BPF program's context.
 */
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <sched.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>
#include <bpf/libbpf.h>
#include "memcg_nolock.bpf.skel.h"

#define CG "/sys/fs/cgroup"
#define NR_SLOTS 7	/* NR_MEMCG_STOCK in mm/memcontrol.c */

static int target_cpu = 1;

static void die(const char *what)
{
	fprintf(stderr, "memcg_nolock: %s: %s\n", what, strerror(errno));
	exit(2);
}

static void write_file(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY);

	if (fd < 0 || write(fd, val, strlen(val)) < 0)
		die(path);
	close(fd);
}

static void enter_cgroup(const char *cg)
{
	char path[256], pid[32];

	snprintf(path, sizeof(path), CG "/%s/cgroup.procs", cg);
	snprintf(pid, sizeof(pid), "%d", getpid());
	write_file(path, pid);
}

static long cg_stat(const char *cg, const char *key)
{
	char path[256], line[256];
	long v = -1;
	FILE *f;

	snprintf(path, sizeof(path), CG "/%s/cgroup.stat", cg);
	f = fopen(path, "r");
	if (!f)
		return -1;
	while (fgets(line, sizeof(line), f)) {
		size_t n = strlen(key);

		if (!strncmp(line, key, n) && line[n] == ' ')
			v = atol(line + n + 1);
	}
	fclose(f);
	return v;
}

static long cg_long(const char *cg, const char *file)
{
	char path[256];
	long v = -1;
	FILE *f;

	snprintf(path, sizeof(path), CG "/%s/%s", cg, file);
	f = fopen(path, "r");
	if (f) {
		if (fscanf(f, "%ld", &v) != 1)
			v = -1;
		fclose(f);
	}
	return v;
}

static long cg_stat_file(const char *cg, const char *file, const char *key)
{
	char path[256], line[256];
	size_t n = strlen(key);
	long v = -1;
	FILE *f;

	snprintf(path, sizeof(path), CG "/%s/%s", cg, file);
	f = fopen(path, "r");
	if (!f)
		return -1;
	while (fgets(line, sizeof(line), f))
		if (!strncmp(line, key, n) && line[n] == ' ')
			v = atol(line + n + 1);
	fclose(f);
	return v;
}

/* memory.current against what memory.stat explains (as test_kmem does) */
static void print_map_cgroup(const char *when)
{
	long cur = cg_long("mnl/map", "memory.current");
	long anon = cg_stat_file("mnl/map", "memory.stat", "anon");
	long file = cg_stat_file("mnl/map", "memory.stat", "file");
	long kernel = cg_stat_file("mnl/map", "memory.stat", "kernel");
	long sock = cg_stat_file("mnl/map", "memory.stat", "sock");

	printf("map_cgroup %s: memory.current=%ld anon=%ld file=%ld kernel=%ld sock=%ld unexplained_pages=%ld nr_cpus=%ld\n",
	       when, cur, anon, file, kernel, sock,
	       (cur - anon - file - kernel - sock) / sysconf(_SC_PAGESIZE),
	       sysconf(_SC_NPROCESSORS_ONLN));
}

static void pin(int cpu)
{
	cpu_set_t set;

	CPU_ZERO(&set);
	CPU_SET(cpu, &set);
	if (sched_setaffinity(0, sizeof(set), &set))
		die("sched_setaffinity");
}

static int listen_sock(int *port)
{
	struct sockaddr_in a = { .sin_family = AF_INET };
	socklen_t len = sizeof(a);
	int s = socket(AF_INET, SOCK_STREAM, 0);

	a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	if (s < 0 || bind(s, (void *)&a, sizeof(a)) || listen(s, 64) ||
	    getsockname(s, (void *)&a, &len))
		die("listen");
	*port = ntohs(a.sin_port);
	return s;
}

/*
 * Fill this CPU's memcg stock with NR_SLOTS offline memcgs whose last css
 * reference is the stock's. All cgroups are removed before any of them is
 * charged again, because the drain_all_stock() of each rmdir empties the
 * whole local stock.
 */
static void make_dying_memcgs(int lsock, int port, int round)
{
	static char buf[64 * 1024];
	struct sockaddr_in a = { .sin_family = AF_INET };
	struct linger lg = { .l_onoff = 1, .l_linger = 0 };
	int c[NR_SLOTS], srv[NR_SLOTS], k;
	char name[64], path[128];

	a.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
	a.sin_port = htons(port);
	for (k = 0; k < NR_SLOTS; k++) {
		snprintf(name, sizeof(name), "mnl/r%dc%d", round, k);
		snprintf(path, sizeof(path), CG "/%s", name);
		if (mkdir(path, 0755))
			die("mkdir");
		enter_cgroup(name);
		c[k] = socket(AF_INET, SOCK_STREAM, 0); /* sk_memcg = this cgroup */
		enter_cgroup("");
		if (c[k] < 0)
			die("socket");
		if (connect(c[k], (void *)&a, sizeof(a)))
			die("connect");
		srv[k] = accept(lsock, NULL, NULL);
		if (srv[k] < 0)
			die("accept");
	}
	for (k = 0; k < NR_SLOTS; k++) {
		snprintf(path, sizeof(path), CG "/mnl/r%dc%d", round, k);
		if (rmdir(path))		/* offline, drain_all_stock() */
			die("rmdir");
	}
	usleep(20000);
	for (k = 0; k < NR_SLOTS; k++) {
		/* charge after offline: the stock caches the dying memcg */
		if (send(c[k], buf, sizeof(buf), MSG_DONTWAIT) < 0 &&
		    errno != EAGAIN)
			die("send");
		setsockopt(c[k], SOL_SOCKET, SO_LINGER, &lg, sizeof(lg));
		close(c[k]);			/* abort: uncharge, css_put */
		close(srv[k]);
	}
}

int main(int argc, char **argv)
{
	int rounds = argc > 1 ? atoi(argv[1]) : 200;
	struct memcg_nolock_bpf *skel;
	int lsock, port, r, hits = 0;

	if (argc > 2)
		target_cpu = atoi(argv[2]);
	setvbuf(stdout, NULL, _IOLBF, 0);

	write_file(CG "/cgroup.subtree_control", "+memory");
	mkdir(CG "/mnl", 0755);
	write_file(CG "/mnl/cgroup.subtree_control", "+memory");
	mkdir(CG "/mnl/map", 0755);

	/* the map (and every element) is charged to mnl/map */
	enter_cgroup("mnl/map");
	skel = memcg_nolock_bpf__open();
	if (!skel)
		die("open skeleton");
	skel->rodata->target_cpu = target_cpu;
	skel->rodata->target_tgid = getpid();
	if (memcg_nolock_bpf__load(skel) || memcg_nolock_bpf__attach(skel))
		die("load/attach BPF");
	/*
	 * The driver itself runs in the root cgroup (root charges bypass the
	 * stocks) and never faults in new memory inside the dying cgroups.
	 */
	enter_cgroup("");
	if (mlockall(MCL_CURRENT | MCL_FUTURE))
		perror("mlockall");
	pin(target_cpu);
	lsock = listen_sock(&port);

	printf("memcg_nolock: rounds=%d cpu=%d\n", rounds, target_cpu);
	for (r = 0; r < rounds; r++) {
		long before, after;
		pid_t pid;

		make_dying_memcgs(lsock, port, r);
		usleep(20000);	/* percpu_ref kill confirmed after a grace period */
		before = cg_stat("mnl", "nr_dying_descendants");

		pid = fork();
		if (pid < 0)
			die("fork");
		if (!pid)
			_exit(0);	/* switched in on target_cpu: BPF creates storage */
		waitpid(pid, NULL, 0);
		usleep(20000);
		after = cg_stat("mnl", "nr_dying_descendants");
		if (after < before)
			hits++;
		printf("round %d dying_before=%ld dying_after=%ld created=%llu failed=%llu hits=%d\n",
		       r, before, after,
		       (unsigned long long)skel->bss->nr_created,
		       (unsigned long long)skel->bss->nr_failed, hits);
	}
	printf("memcg_nolock: done rounds=%d hits=%d created=%llu\n", rounds, hits,
	       (unsigned long long)skel->bss->nr_created);
	memcg_nolock_bpf__destroy(skel);
	/*
	 * Accounting check of the nolock uncharge path: once the map and its
	 * elements are gone, what mnl/map still has charged beyond what
	 * memory.stat explains (anon/file pages faulted in by the loader, kernel
	 * memory) is the per-CPU stock precharge, up to MEMCG_CHARGE_BATCH pages
	 * per CPU.
	 */
	sleep(3);
	print_map_cgroup("before drain");
	/*
	 * memory.max = 0 makes the kernel drain every CPU's stocks for this
	 * memcg (drain_all_stock()) before it tries to reclaim. With no task
	 * inside, the write then gives up. What is left charged is the real
	 * residue: kernel memory still accounted, plus objcg->nr_charged_bytes
	 * (less than a page). A page_counter underflow would WARN instead.
	 */
	write_file(CG "/mnl/map/memory.max", "0");
	sleep(1);	/* remote stock drains run from a workqueue */
	print_map_cgroup("after drain");
	return 0;
}
---8<---

Mohamed Bekheira (1):
  mm: memcg: do not drop stock references from kmalloc_nolock()

 mm/memcontrol.c | 67 +++++++++++++++++++++++++++++++++++++------------
 mm/slab.h       |  3 ++-
 mm/slub.c       | 16 ++++++------
 3 files changed, 61 insertions(+), 25 deletions(-)

-- 
2.56.1

