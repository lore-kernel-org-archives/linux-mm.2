Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53BCB606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 03:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IvW52V87
Received: by kanga.kvack.org (Postfix)
	id 65A646B05B4; Tue, 15 Dec 2026 22:41:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 633DA6B05B5; Tue, 15 Dec 2026 22:41:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 549446B05B6; Tue, 15 Dec 2026 22:41:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 284A16B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:41:47 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6AD3BA0969
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:41:45 +0000 (UTC)
X-FDA: 85548446970.22.AE44DA7
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1B5C1180012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:41:42 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IvW52V87;
	spf=pass (imf24.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.2 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797392503;
	b=U0/gquPSZvTUUvLhfrIsCDGDxn/AHVRk8ngvfBkFK/Ne34LhAYhgF5rPXsZEbWJeeOmHH0
	/RmY2E8sYIfrYMDNbtSfNjUaA+EYDgnJV2uKarezo2paqESPws8GN8Oxu+h/SnVriFNEu6
	K/Ru8KckA1hbGOQ3Xw4y8ehigWHEqbE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797392503;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=67PGGLyOpOS6UFhkYNNM3McLr2NIudz936m7NSXQJ5c=;
	b=tt6T0sufT9XbM4HH8G/kHKWP8dXeNrfS6QKcP0mxpj7EJxJh5wfIaYlfTNXDjgZDYvSXZV
	vF4Nh7DkqgL+hnOk2LQpydrvegGX5wpgWpvE95KwrLJ6NftF28XPr9CuLcb3IwLXbksdf4
	vlsTEFR7CmCEu2CT1QwTo0WjrkyEr44=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IvW52V87;
	spf=pass (imf24.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.2 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=w37WSEERpn244R9Eox7Vlu72J7d1XF8yulKd6lb3hhg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797392500; v=1; x=1797997300;
 b=IvW52V87wfddx8KFyswYz/yUbhN38rRl5W2CkJ4sNIw1cKWRiCqoFp64Dxc7aPQ5/c6GseFQ
 Kwlw9PMcbOTXvD7gRP2q3YVBjvVU/e5WlASnERYLGkx/MRNR1Nd95/EYEaJOmm9ME1WUXM25lAZ
 98LZlOx7tMvaZ5eBVhCmaHbg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5178c0dc09d81b31;
	Wed, 16 Dec 2026 03:41:40 +0000
X-Mizu-Trace-ID: 5178c0dc09d81b31
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	oleg@redhat.com,
	peterz@infradead.org,
	ljs@kernel.org,
	jannh@google.com
Cc: alexei.starovoitov@gmail.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	mhiramat@kernel.org,
	jolsa@kernel.org,
	akpm@linux-foundation.org,
	liam@infradead.org,
	surenb@google.com,
	david@kernel.org,
	vbabka@kernel.org,
	hughd@google.com,
	kees@kernel.org,
	mingo@redhat.com,
	tglx@kernel.org,
	x86@kernel.org,
	gourry@gourry.net,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when mmap_lock is busy
Date: Tue, 15 Dec 2026 19:41:22 -0800
Message-ID: <20261216034126.786115-1-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1B5C1180012
X-Stat-Signature: ke3e1tw8mde7khtc7edbd5zzung7z5cd
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797392502-264098
X-HE-Meta: U2FsdGVkX1/oVeCRri75Ecv6jRuoSTZ+/BC5EpuJTE8zPLAiFv+N89NrGD66nJMA5yo5Y//5lwDA0ajwrNyEyHVvOI3dOo9sQ47nOYyYaEn0BstO8PssW3J7ypWdH78o2WU+XDSTNnN7XbxmWP64tTl731bXPB86sIAIv9bUbaRJCgWDXLoc00IXj6uLamSehx8zZFINrv6eakJZXtmmLp15H+gu6jCiHFtvwMo7e9ikwgIWXtMJRJgegHgteG0nh69FV8v5rllJdXgrnEzyERHSu9B8zEz+byaqT38V9ZmHDXJbeBpja8F7h9/WO96n7ermAmtxaEu+zdtCpti6ldHDc7XKtXK8zsgRZymdjavRucH+IjZZXcuO2voMwl0IxoiOO7KnW7ObXLVfSbkUV68N+uZnYhTCA9cRKtF8ZeLU3nQcG9unySEcXXQUjkuhGKTZGw4D26yVQxkwUAYTYtoHHG7SyWMOI0YZELXOmNoTPwIJONIqUfD0M37Zos990bW7uao/Eg/d16xfai5OXsv1Tp5q9HabrESKIWiAgGacC3foI6bQnUIdIdrgXSfDyAd6qwzNLiHDqpkcrlPrLEnytLKgq+ZSSym2bNBVCHGaN8dRiGqskvJGy26Vf53t24CgFegVKtZXhpByvW+6Ig8WCzfysscjSmhL8rYOOGU8a0TnTDF9luC0rqO9dbWFQME57akGcfAr62dh3s8wh0wLbpZGo/pHISSRv4TiN9At/rx4MYL4beNXGczgN5kGRlu3p/J2mUN7xHI/mq+X7+vRGf43LByJJtBOZFcyzadO7D9VXG+Ust1Gc62fDN8J4r8W0j47ubjOWMbEnOnsL35miAJClgVsbg85PAPNmuuK475ls289HzvsVrgwqiYtfwuqlbagJXx2Qr0c4iZQ/5ZlN8vqYGXnF1Jf5i6cPDiFmnsaACWcz2BqeRrxRK1YmaNXA44sAAITxFWR89B
 q+5QxLRz
 Z7HL+1eylaxUmzAfx5ONGI0LwrKoF0K9uQRSknh6VHNsJG/biriZByIMgUOT9wg+dcGvX2SRr1KEskub9zdo1Tj19Hl64UbnLtkY3T3nUniD9DhthGYcruca/dsjRGpdVhi58g41XHUcyhnYWTJIwtNbD53dA8GpbFez4HsJsJJS96vGN+BEU9zdOGsPZwe7Lcgw5WR3n5A/0c0kzp4KYM5FRVHG53xQkS+kTuXednH2koU6pOvkRTvx7WT1Utslc0rWAv/JQdpbc9neKqjR9MNaixyOOr5qprizvSGcBKoIxICCqA0mg9A+n7Dc8gDw0RHWMQdFrUn5qaSgbVt5f/7/6h0Ovarlb7/7wa81DJREEfWesxhcEoA8sBv3EZDE/CwRpMwQjSmLbEtq/uMGsAQsavfi/S5dTEqPBV6AZGyclCErIUSBImcw2PEGxTPN9hsKx7TAcbIFQhbZsJljdZXTLBEIODTBnxbcOPVKShRS3RTehjSKv+TGHn4u/gewM0CcNF8DJhW7K3FrAfM0k0Bx5zvPIBLpj9kdsJzkTtzcnIMB+TDRzFdvEm4mDITD25iEkvQM3Z85HpRNGfW2meKIdumpOf2RRiiLw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

register_for_each_vma() walks every mapping of the probed file while
holding dup_mmap_sem for writing. As it visits each mapping it may sleep on
the mmap_lock of the owning process. Meanwhile fork() takes dup_mmap_sem
for reading. The semaphore keeps fork() from adding a child mapping after
register_for_each_vma() has collected them. But one process with a busy
mmap_lock can stall every fork() in the system.

Remove the semaphore and let the two sides detect each other instead.
register_for_each_vma() raises a per-file counter before it collects the
mappings. dup_mmap() checks this counter under i_mmap_lock after inserting
each child VMA, in case that VMA was added too late to be collected. On the
fork side, a new flag "in_fork" is set on the child mm's uprobes_state.
register_for_each_vma() checks the flag to identify when it has reached the
child too early. In both cases the breakpoint installation/removal is
queued on the child mm's uprobes_state for deferred fixup after the new mm
has been fully set up and assigned to the child's task->mm.

On a VM with 8 CPUs, a uprobe was toggled 30 times on a file mapped by two
processes. One kept its mmap_lock busy through repeated madvise()
POPULATE_READ and DONTNEED calls on an 8GB mapping. The other called fork()
and waitpid() in a loop and timed each fork() call. The data below shows
the median of the slowest fork() during each toggle.

uprobe action  unpatched  patched
enabling       204 ms     0.24 ms
disabling      256 ms     0.29 ms

With no uprobes, fork() latency stays within about 1% of the unpatched
kernel. This was measured with one process running the fork() and waitpid()
loop, and then with 8 processes each running the same loop concurrently,
one per CPU (pinned). Since fork() now checks the counter for each file
mapping it copies, both cases were repeated with each process mapping 1000
more pages of the benchmark binary separately. The data below shows the
median fork() latency.

forking processes  added file mappings  unpatched    patched
1                  0                      20.9 us    21.0 us
1                  1000                  133.3 us   133.9 us
8                  0                      45.2 us    45.6 us
8                  1000                 2199.2 us  2222.6 us

With stress-ng --fork, the difference between the kernels is smaller than
the observed variation between runs on the same kernel. The data below
shows the median bogo ops/s.

forking processes  unpatched  patched
1                  3438       3558
8                  18648      18670

This is a continuation of the series originally submitted by Alexei [0].
Patches 1 and 2 are x86 fixes from v1 that patch 3 needs. Patch 3 is new
and removes dup_mmap_sem. Patch 4 is the selftest from v1 with an
additional subtest to cover inherited perf events.

Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
I can rebase onto another tree if preferred.

Changes since v1:
- v1 kept dup_mmap_sem and avoided sleeping under it. v2 removes it so
  uprobes no longer excludes fork() (Lorenzo).
- No trylock or retry loop on mmap_lock (mm feedback from Jann, Lorenzo).
- The fix is now in uprobes instead of core mm (Lorenzo). dup_mmap() keeps
  its signature. task->mm is set where it was before. What fork() still
  does though is check the counter for each file VMA in dup_mmap(), queue a
  fixup if needed, and flush the pending fixups after copy_mm().
- Patches 1, 2, 5 and 6 of v1 are replaced by patch 3.
- Patch 7 of v1 is no longer needed. Breakpoints in the child are handled
  after task->mm is set.
- Patch 8 of v1 is dropped. v1 needed it because busy processes were moved
  to the end of the walk. v2 keeps the order, so it can be sent separately.
- Patches 3 and 4 of v1 (now 1 and 2 in v2) have updated changelogs but no
  code changes. Patch 4 of v1 (now 2 in v2) no longer says that all callers
  handle the error since handler_chain() ignores it (BPF CI bot).

[0] v1: https://lore.kernel.org/bpf/20261022015712.1297331-1-alexei.starovoitov@gmail.com/

Alexei Starovoitov (3):
  uprobes/x86: Finish an unoptimization which failed half-way
  uprobes/x86: Don't WARN if an optimized probe can't be written
  selftests/bpf: Test uprobes and fork() with busy mmap_lock

JP Kobryn (CrowdStrike) (1):
  uprobes: Replace dup_mmap_sem with per-file synchronization

 arch/x86/kernel/uprobes.c                     |  23 +-
 include/linux/uprobes.h                       |  32 +-
 kernel/events/uprobes.c                       | 154 ++++-
 kernel/fork.c                                 |  12 +-
 mm/mmap.c                                     |  12 +
 .../selftests/bpf/prog_tests/uprobe_busy_mm.c | 575 ++++++++++++++++++
 .../selftests/bpf/progs/uprobe_busy_mm.c      |  22 +
 7 files changed, 797 insertions(+), 33 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_busy_mm.c


base-commit: d4c2f1852c7e4fac2c291eb804715c485a54ac01
-- 
2.56.1


