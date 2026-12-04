Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9E84606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LiJyyX5O
Received: by kanga.kvack.org (Postfix)
	id B64B66B05B4; Fri,  4 Dec 2026 17:40:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B16236B05B5; Fri,  4 Dec 2026 17:40:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A537D6B05B6; Fri,  4 Dec 2026 17:40:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 436966B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:40:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 836CF16061E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:40:30 +0000 (UTC)
X-FDA: 85507771020.13.3D3F09B
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	by imf15.hostedemail.com (Postfix) with ESMTP id 792ABA000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:40:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LiJyyX5O;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.113 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796424028;
	b=CsVD6J68vMRAxrS6AikgoRxkCrgiODfEnDcJCu/U9lkGK7NGw2Nc+ZNhGZKFLALLQbgGGg
	B/61AQRQdQ3leNET/YndigedkO1llakGYK0xMN06XDPaZJqAcyH9x+nKwsSPozI5jjrSjO
	ayOe7Ld2QVfaa+a/8GoRSnpZde0ey0U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796424028;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=HeGNzG9J++qDY7YKAfy4uq29wp2WYiBH2vxyyiHEuEA=;
	b=fPZDbKnhOTe9OVIsWi5vfMIUyf9T40HUKwnLn9+AqqytGgVplOLNZfUZ1QdXP0UXv4etxJ
	Ic7/y+n/ai0iGKwAkHzivoRrddEqSUasgFfj/jNVqZmCOQ+l6PAGYStEwme29TlrABwlGo
	KGLAYcFThQlClyJfLMv+AMLxMCYrJ8Q=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=LiJyyX5O;
	spf=pass (imf15.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.113 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=gnIHUeMuDNMb/Cu0K0RhBjmX+QlydJwcJQxIxb1r9cE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796424027; v=1; x=1797028827;
 b=LiJyyX5OBu+vLTwkGRkkXO9nAUnk4QlfcidZ602l5JPjQUbM7YzkZeQtH/G+06ObP1leAnJV
 Xo5bZcKzFrFhxc5oH5wXg9iDc+amlcPy9+srTaMZHvgfVtR0MlWJkvwbpQbIsJ7vSV7Q6S9HdhZ
 h3Gglj6YE+fGRX34+CxOoKvY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 48970c2db55c258f;
	Fri, 04 Dec 2026 22:40:23 +0000
X-Mizu-Trace-ID: 48970c2db55c258f
X-Migadu-Flow: FLOW_OUT
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	David Vernet <void@manifault.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Meta kernel team <kernel-team@meta.com>
Subject: [PATCH 0/2] percpu_ref: make gets, puts and releases NMI safe
Date: Fri,  4 Dec 2026 14:40:14 -0800
Message-ID: <20261204224016.325944-1-shakeel.butt@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 792ABA000C
X-Rspam-User:
X-Stat-Signature: skjbuaa8au7qu3ajh3ihpyrequ4jyqsh
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796424028-902853
X-HE-Meta: U2FsdGVkX1+WEK8zXMoU9neUnX66ebRhITo13s5J3RtYbMwE72YKoc803xbZ1PEDdjK3s7FbZP5LpShBFbgiWQSsVBzzyeB+z6Q0ypSojKzfMQTZ/jjrx95VPDube+jTOpBCowhLTCtPAWyV0PYKAFCiQOU7lCKg3AGo2Rv5KgIJoxL7wHUTO0PyoFj9sHKJvuAYFE5leXyLhmMU57L5O3yZ7HXbFrtT3AnGOjqgvUXf8RaPybSPpvjGWQRcrRvvKTB4ndPDA7vLhCEQ+6tg4r9BFZIUSLjqPWKdV7eJTeBkXTi+uD1hT4+iqCDP5VyuUL3Rq2m9PnMmY9Ds0DwDPVDJLJsfHsXdj8XxWvXRQ2gG32T9a6Mfg84QSq2GIJ5pC59acUsEpVWCntbSKH3Nlwp/PBz9AOZt4OXZiB6L4blA867zYxn98JxlmkDOpTEIGYfyy16cYhOTDf+QJ3tMK7qvohDrNeLfk6LCXI3VNX71c2uW3Y5iKp7E/5VFSEOxoB0YgjZDPvIupglVA7iAGhl5TOqvDsszIKi/zfTgnpBo9AfnGVUVKRo7Z80U04cgdojtSU0bPCCJwMQgXrulb/+6W9ujoRbGmZPdb6XdGpQN0pNecCcacW535xsKUv2MEDXMZwPT10sM5+BAcurf8rHGpb6gmBxtN1MfLJXeR3fo2LdXveZCX8k+2Dpa0rqi5q+y1oUuJZqkKYA/24BX668GBaR3nrbooVHCoG86OnRx++v/GMQBz30C/NN8RrFgL9iziln23qE2HnIDhFENOpKp4i4J5hDhxYLpEa+oD9m+u9kXIrX4+6UY1C9Xujah1lIzBuO8s4hZu/rWS1hZ2I4Fglq79EDrMrfyrMskXBxhYrnPoBY6+osAnFg6xij1A4GJO20aAyB1YeulXrKowxb6AUwlml48P5lMMYY1P4wFUfO4O0546VaLBzC+AO6ooWXYP2sLX+A5xN+YFXg
 2/4YtLYW
 Kd2NJhSvEXSt00ZUoi3MvNfqeuxZoLvn/X6CZwT8T1fgQE/yolBxZbboYnSGqwXghsaQe+L5V6KtihcUt5GLB7Z3mePzggTWP1PZQjTy6q+9HWsKMBWt4KM3f9UveQ4C6eBlHPgmCWx9eD9H2LztUTmd9jsremzfIpr+p/Tann2pxaACVBfDi0JQIU28G1Npnw7po9UMDT6B2RWs+CcsWns0NG7ZIu39U4bTQq2dXCYjMO8b6oq8a+UysM4WPIyxd7uMCiYCSA9dnjZZ2gze2S4p2DYacyyXaCu5CmLhc6+Vul8sUNke2Vsb/CFsPcX712DdmgaD17RZzP8TWi+zJ1UkVcGR3TafqwHEAqXlo6YqoDrVwRCBx3kile6VN4J32r+u4XOfyahbAwazAJHVEu1WC1QeOtEZ/cmajQTc13RngFsL976nL1T3F0b1pRAwTs40iGZpQGajhD6kYQEGxe+pqDfnAi3lS6UFHBHvHF2+ajgI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

percpu_ref gets and puts can run in NMI. BPF tracing programs take and
drop cgroup references there, and memcg charging from kmalloc_nolock()
and alloc_pages_nolock() takes and drops css and objcg references.

This series fixes two problems:

1. Where this_cpu ops are not NMI safe, as on powerpc and sparc64, a get
   or put in NMI can interrupt one on the same counter, and an update is
   lost. Patch 1 keeps NMI updates in a separate atomic counter and adds
   it in when the ref switches to atomic mode.

2. On any architecture, the last put can happen in NMI, but release
   functions are not NMI safe. Patch 2 runs the release function from
   irq_work when the count drops to zero in NMI.

I fixed this in percpu_ref because the problem comes from both cgroup
core (BPF cgroup kptrs) and memcg. The other option is to defer the
release in css_release() and obj_cgroup_release() separately.

Cost: patch 2 puts its list node in the same memory as ->rcu, so struct
percpu_ref_data does not grow. Patch 1 adds a long to it and an in_nmi()
test to gets and puts, but only where atomics are NMI safe and this_cpu
ops are not. Nothing changes on x86, arm64, s390 or loongarch.

Not covered:

- Architectures without NMI safe atomics, such as mips. memcg already
  treats them as NMI unsafe (CONFIG_MEMCG_NMI_UNSAFE).
- Deadlocks outside NMI, when the caller holds a lock that the release
  function needs. For example, a BPF program on the
  workqueue_queue_work tracepoint runs with the pool lock held. If it
  drops the last cgroup reference, queue_work() in css_release() can
  deadlock. percpu_ref can't detect this.

The series is based on mm-nonmm-unstable, which has "percpu_ref:
replace the global switch lock with hashed locks". A separate memcg
series fixes memcg stat updates made in NMI. The two series don't
depend on each other.

Testing:

- Builds with W=1 on x86-64, and with LLVM on ppc64le (4K and 64K
  pages) and ppc32, where the new NMI code is compiled in. pahole shows
  struct percpu_ref_data at 56 bytes on x86-64 (unchanged), 64 on
  ppc64le (was 56) and 32 on ppc32 (was 28).
- An NMI test on x86-64, with ARCH_HAS_NMI_SAFE_THIS_CPU_OPS turned off
  so the new code runs. It enters NMI with a self NMI IPI. Each case ran
  three times:
  - Last put in NMI: the release runs once, from irq_work. Without
    patch 2 it runs in NMI.
  - Gets and puts in NMI in percpu mode: they go to the new counter,
    and the ref is released once, after percpu_ref_kill().
  - A get of LONG_MAX in NMI, put back outside, then percpu_ref_kill():
    one release, after the kill. If the NMI updates go to ->count
    instead, the ref is released during percpu_ref_kill() and again at
    the switch.
- cgroup selftests test_core, test_kmem and test_memcontrol in a VM:
  same results as the base kernel.

Shakeel Butt (2):
  percpu_ref: make get and put NMI safe where this_cpu ops are not
  percpu_ref: defer the release function when the last put is in NMI

 include/linux/percpu-refcount.h | 98 ++++++++++++++++++++++++++++++---
 lib/percpu-refcount.c           | 63 +++++++++++++++++++--
 2 files changed, 149 insertions(+), 12 deletions(-)


base-commit: d2cb9e321d95e790c9e7517b4c556e9d3f592cfe
-- 
2.53.1-Meta


