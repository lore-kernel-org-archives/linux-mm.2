Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BD94606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qRZ9XxMp
Received: by kanga.kvack.org (Postfix)
	id 60CA86B05B4; Thu,  3 Dec 2026 11:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BDBF6B05B5; Thu,  3 Dec 2026 11:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FAC06B05B6; Thu,  3 Dec 2026 11:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 175546B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:43:53 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 82BB6A843E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:43:47 +0000 (UTC)
X-FDA: 85503243294.24.47F2CB4
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7085020005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:43:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qRZ9XxMp;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.27 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316225;
	b=a9Q7l0ytyqlg7BEFxXHkzufMHzPcWae1WmRghOsxptmDrL5n9rMKyItQeZUjRqF52Zjpcc
	12OleY6Q96PCZveSPW/WJ5WD0wiT11G1TIjgbF53yymhjdRp1sD3gP+giDVU+dX7jedMly
	/6N/Lb2QbcAaAChsz9FMP1OCj1dsgkM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316225;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=npBFOKXqA2YlqfFQNKIIpU0WcECUTagarbJk4mjguZs=;
	b=lQdLwYob9aHp+gjoOdCYxv5OdoEFndo99gCMGfQ+drgakbRMaPlqpzML+6jzTleKOYKnV3
	nggDMZ+uUAgg8cdxutgA+10S9HQ0+Iv7Lg5tac2LZYZ2TmwocMzlrg20vWo6msSRTxezJh
	SF9kFVUhoJYOD6i4bvMoWXp9/m/6NRg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=qRZ9XxMp;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.27 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=oieten3aRfWTTywYqk3JbVzqKg3EDP5y+QFbbdfdLQM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316223; v=1; x=1796921023;
 b=qRZ9XxMp2OrjY0r5gZEUCdRpJxTJC2rrz8HsMLkgkl8NBUL38FgFGtQGQGvFawKiPCOu29wL
 uCEu1FF3eQED9LoGijh+WJT7wMf6szwY/tvTG55zh/h8bCDbPCxlRI/D2rr2pl/bagbcPnt0ngh
 6dd7GZ7G1jJTmfT3EvoDD1dw=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 81d738d2fdc44aaf;
	Thu, 03 Dec 2026 16:43:43 +0000
X-Mizu-Trace-ID: 81d738d2fdc44aaf
X-Migadu-Flow: FLOW_OUT
From: Baoquan He <baoquan.he@linux.dev>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	corbet@lwn.net,
	chrisl@kernel.org,
	kasong@tencent.com,
	urezki@gmail.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	baohua@kernel.org,
	youngjun.park@lge.com,
	kunwu.chan@gmail.com,
	klarasmodin@gmail.com,
	baoquan.he@linux.dev,
	Baoquan He <hebaoquan@kylinos.cn>
Subject: [PATCH v8 00/14] mm, swap: extendable swap devices (xswap phase I)
Date: Fri,  4 Dec 2026 00:43:22 +0800
Message-ID: <20261203164336.864691-1-baoquan.he@linux.dev>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-type: text/plain
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 7085020005
X-Stat-Signature: 3sqtpmwhf7iwciwc77g8a4zsx5tesi7g
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796316225-643717
X-HE-Meta: U2FsdGVkX195MPPGNcgfbWU5r7UOJXTZVBmuxMwy88sy/GqzGDUrKLi76g5HsSPflidWKUecenmeroPJCNSyo/sFJTmMHThooA/4+VSHgKdAh6uXOtYCVt4ETBTrpfJIDYfnZO977m7uJVuJlz6NQX+LhdfLMBXHPr8OLAdfWS8Dwh94wXTN7cnWE/5Ep8YVU+rEAhn2sjvVVSGoh8TflG13Ym2wExdMOjI/jbIyCYmBtg9UtS1+6ZZfoh2e58TYaoUoQu9ZNNyZ/rgNi1ue80iNxFN2S7a7h/U+vYqODpmktS9nwlgYwlmwqf8H7tQr4QD7r0IbfaTiQHL5pIRJrgNzogzYi+lCiQrRQGW4VKM7qECvgoyUd4XldO0Spk1C3QV2evSsvr9GYNcAu5ZiVFDCNrvI75QKdz4IUGX+p7QNoH6JgSm0C3hc3PHu/RBAAF0UWbXBnnWYW/4OQXscTkMieUTxTDE4M+Jl9u0O2P9J1j3HFU57Jr/M8z/Dgv1AK9qeOscR/AuBDz6pdmgLYohqH0Z54+L4U4an7LWAcFAtCaaGDFZ2PjDcdkzd5kAD2R2CtGnuhgI5m5TGQxB7lEXhUvyQRmdCRq9+CCllkkUq/YVh9PHjTDaShYBAdpEjoiaYe6/9lE/iPzvcuiJOL0ghErzR25kZUFpSPO9vah+KbsOcJoAEoqlUFYnDgJ3eJdNaEHbChChdVIDvBMZLD+C7C+QzSDOY58sYDmKuiUeYbxKxDzm07uW16bIXwkAEQk4taZFKriDlm+SGaZ7vBNFtSqqz5e2CuDzt/BKdpKSVsfmG470FNDmcws0qM9poBAT9FegNUBDX8Io/XRtVrSPQ5wsPT+cMiCI151NVea26QeN3ioKzLdaeOgPgPuypTEJndWFbL+25CjVgA1L1YXC6CCrcTLsukGIubfb4aB8HqZME5f4kJBRF4Or0hg7CHrXIMzgPQo1F5fGOa7Z
 d3qc/n6w
 MS+Zw9FmUV7DECSh516xfoB8blnz7KSvgaMwVG1DVM8aDhdsdt2yi1vXWn+y4ZbLCKeSh8yitYhPsIO6NkR1NGBN7ipK9VKbteKszlsyi75X+SZSuRu/bnKFD+kokSNoIULemM1vXsePaOtaPSwS5wfSvgdzbJY94bzFQJ5J8/QzW0WMNmDKgN/gOslQ1k1svgexzH1heO9EoCFoM/K2Fev5hOCxpll6ifJpPMJI721AGpAhcyoZGAgXbUGQ5bhs7FPpAkHqzHAjGgQbMw3zamMXO4pR1a8Pz+aMhWC8rc49QpsW+4zyhH8NiyJtsBtUCY/tAp9wBV7tSa3m/dDayURtb4goGr1kDkIe98Rql4BxTpVnM1otjt5NzHnl65tJN4wZvybLTW0KZ/uducmBt6Z7TfY5bhkczNXI2OQ6Y80kNfLjy7Cb4LwNZop0JgKk2nOgKTrP7sildJqM2qcnQmzjqy0DDxsVdkQsMdOuaVtkqU4t4bPj8DI+ZOT/l1dN2ha+UmeL2oSveBGJMBZYKXKMPeDvtu4qYHd562kveM1T2VoQkNeBIAqt5cGuFJ/LryxrD2HrcaT1HAt+iXFGRMwIE0g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Baoquan He <hebaoquan@kylinos.cn>

A normal swap device has a fixed size, set when it is enabled. This does
not fit zswap well. With zswap the swapped data stays in RAM in
compressed form, so how much swap a machine can really use depends on
how well the workload compresses, not on a number we pick before we know
the workload. Size the device for the worst case and most of it is never
used; size it for the average case and the machine runs out of swap
while zswap still has free room.

xswap is a swap device with no backing file. In this phase its swap
entries hold pages in zswap, and its cluster_info array lives in a
VM_SPARSE area that is mapped a chunk at a time, so the device covers a
large swap address space and costs only the chunks it has actually
used. The device grows as the workload needs it.

This series is the device itself: the sparse cluster array, growth, and
the interfaces that create and destroy one. It is phase I of five; the
physical backend, the swap accounting, the swap-table backend records,
and the runtime shrink build on it.

Runtime shrink is left for a later series. The plan is to run it only
when the device has nothing live: no entry and no backend record points
into the tail, so no swap reader has to be tracked. It would lower
nr_clusters_mapped under si->lock and unmap the pages behind it; cluster
0 stays mapped because it holds the bad-header slot. The details are
still being worked out. Note that without shrink nothing breaks: the
device keeps the peak range, and only the cluster metadata for that range
stays allocated.

Design notes
------------

In this phase the device is only a swap address space. si->max is set
when the device is created and does not move for its lifetime; what
moves is how much of it is mapped. swap_info_struct carries
nr_clusters_max (the swap address space) and nr_clusters_mapped (how
many clusters are mapped, always from cluster 0). get_swap_device()
rejects an entry past the mapped range, and the walkers that scan a
device stop there.

Growth starts when 85% of the mapped range is in use and aims at 65%.
The call comes from the cluster allocation path: growing maps pages
into the VM_SPARSE area, and mapping can sleep, so it happens before the
allocation that would otherwise fail. One grow maps at most four chunks,
and one chunk is PAGE_SIZE / sizeof(struct swap_cluster_info) clusters:
85 with the current struct size. The four-chunk bound keeps the time
spent mapping pages bounded, so on a large device the in-use fraction
stays nearer 85% than 65%. Mapping a chunk and putting its clusters on
the free list happen in one si->lock section, and the larger
nr_clusters_mapped is published after the clusters are linked. An
allocator takes a cluster from the free list under si->lock, so it can
never see a cluster that the published range does not cover, and a
reader can never see an entry in one.

A burst of allocators can hold every mapped cluster off the free lists
while usage is still below the threshold. When an allocation finds no
usable cluster, it maps one more chunk and retries the whole scan once.

Creation and teardown
---------------------

The device has no path. swapon(2) opens the given name as a path first,
and only when that open fails with -ENOENT is the name taken as a
request name; the exact string "xswap" asks for the file-less device. A
real file or directory called "xswap" keeps precedence, a path that
fails for another reason is returned unchanged, and "./xswap" or an
absolute path is a file as usual. This is the same rule swapoff(2) uses,
and the path is copied from userspace once.

There is one xswap device per system; a second create returns -EBUSY.
/proc/swaps shows it as "xswap", so swapoff xswap and swapoff -a both
tear it down. Its counters are in /sys/kernel/debug/xswap/xswap.stats:

  type 0
  clusters_max 5120
  clusters_mapped 85
  usage_pages 0
  tail_free 84
  grows 0

With xswap.max=10G the device has 5120 clusters (with a 2 MB swap
cluster); an idle device maps one chunk of 85 clusters and the tail scan
leaves 84 of them free.

Hibernation device discovery skips xswap devices: there is no block
device to resume from.

Configuration
-------------

CONFIG_XSWAP depends on SWAP, 64BIT and ZSWAP. CONFIG_XSWAP_DEFAULT_MAX
sets the default size of a new device; it takes a percentage of RAM, a
size, or "max", and defaults to "200%":

  CONFIG_XSWAP_DEFAULT_MAX="200%"

xswap.max= on the kernel command line overrides it:

  xswap.max=8G          8 GiB
  xswap.max=300%        three times RAM
  xswap.max=max         the largest size the device can address

The address space cannot move once the device exists, so the size is
settled at creation. That is why this is a boot parameter and not a
runtime knob. The default priority is the highest, SWAP_FLAG_PRIO_MASK,
so xswap is tried ahead of an ordinary swap device; a lower priority can
be passed in the swapon(2) flags.

The device needs zswap: without it swapout takes a swap entry and frees
no memory, so creating one fails with -EOPNOTSUPP.

A cgroup that cannot zswap (its zswap limit is zero) is not given an
xswap slot; the allocator skips the xswap devices for that folio.

Limitations
-----------

This phase has no physical backend. If zswap refuses a page the folio
stays in memory, so an xswap-only system can run out of memory once the
zswap pool is full. Keep a real swap device on such systems; phase II
adds the physical backend.

An incompressible page is refused for an xswap entry even when the pool
has room. An xswap entry is not put on the zswap writeback LRU in this
phase, so a page stored uncompressed could never be reclaimed. Phase II
gives xswap a writeback target and the page can then be stored and
written back.

xswap does not allocate large folios in this phase. The allocation walk
stops at the first device for a large folio, and a new xswap device
defaults to the highest priority, so the folio is offered to xswap,
rejected there, and split into base pages; a lower-priority block device
never gets it whole. Creating the xswap device below a block device in
priority avoids the split, at the cost of offering every page to the
block device first. The data is still swapped, in base pages.

The device does not return its unused tail while it is enabled; destroying
it returns the whole range.

When every mapped cluster is held elsewhere, the allocator maps one
more chunk and retries the scan once. If that still finds nothing, the
folio stays in memory; it is not a correctness failure, but under
pressure it can look like a false OOM.

Overcommit
----------

An xswap device advertises its whole swap address space as swap
capacity: si->pages is what /proc/swaps and SwapTotal report, and what
nr_swap_pages uses to decide that anonymous memory can be reclaimed.
The backing is the zswap pool in this phase, and real swap devices in
the later phases; the swap address space is not backing store in either
case, yet it raises the commit limit that __vm_enough_memory() enforces.

Which semantics this should follow is not settled here. Counting the
swap address space lets a workload commit memory it can never back; not
counting it changes what SwapTotal means. swap_info_remove() skips its
commit-limit probe for xswap, so destroying a device does not fail on
headroom the device added and a workload may have committed into, and
real swap devices keep the probe. The limit can then fall below
Committed_AS; new allocations fail until Committed_AS drops. This is
left to a follow-up, together with the rest of the swap accounting.

Testing
-------

QEMU KVM guest, 8G RAM, booted with xswap.max=10G.

The shell's swapon(8) opens the path and reads the swap header itself, so
the util-linux swapon(8) cannot pass the request name through unless it
knows about "xswap"; a matching util-linux change that lets "swapon
xswap" do it will be posted separately. swapoff(8) passes the name to
swapoff(2), so "swapoff xswap" works as is. Without that change, create
the device with a small helper that calls swapon(2) directly:

  #define _GNU_SOURCE
  #include <errno.h>
  #include <stdio.h>
  #include <stdlib.h>
  #include <string.h>
  #include <sys/syscall.h>
  #include <unistd.h>

  #define SWAP_FLAG_PREFER	0x8000
  #define SWAP_FLAG_PRIO_MASK	0x7fff

  int main(int argc, char **argv)
  {
	int flags = 0;

	/* The request name is never a path; stay out of any cwd file. */
	if (chdir("/"))
		return 1;

	if (argc > 1)
		flags = SWAP_FLAG_PREFER |
			(atoi(argv[1]) & SWAP_FLAG_PRIO_MASK);

	if (syscall(SYS_swapon, "xswap", flags)) {
		fprintf(stderr, "swapon(xswap): %s\n", strerror(errno));
		return 1;
	}
	return 0;
  }

  # echo 1 > /sys/module/zswap/parameters/enabled
  # ./xswap_on 100
  # awk 'NR == 1 || /xswap/' /proc/swaps
  Filename                Type        Size        Used        Priority
  xswap                   xswap       10485756    0           100

The functional test reports 30 checks passed and 0 failed; the overcommit
case was run separately with vm.overcommit_memory=2:

  - create and read the size; SwapTotal stays fixed and SwapFree stays
    in [0, SwapTotal]
  - grow past RAM; stop at the device size (the cgroup runs out of room
    and the OOM killer takes the workload)
  - an incompressible page is refused and stays resident
  - a cgroup that cannot zswap gets no xswap slot
  - swapoff xswap, swapoff -a, and a recreate at the same size
  - 2000 create/destroy cycles
  - overcommit: with vm.overcommit_memory=2, 8.15G of RAM and
    overcommit_ratio 50 (CommitLimit 14.56G, Committed_AS 4.65G), a
    10.49G device and its swapoff both succeed

The whole matrix ran on the 14 patches alone, no later phase was
present. In addition:

  - swapoff name semantics, 11 cases: a real file keeps precedence, a
    dangling symlink reaches the device, a directory is EISDIR, only
    the exact name is accepted, a stale name reports ENOENT, -a tears it
    down, and destroying with 935,112 kB of live pages keeps the
    workload alive
  - 2000 create/destroy cycles: no per-cluster state is leaked (largest
    slab growth 263 objects; vmap_area's +1561 is the known lazy
    vmap_area freeing)
  - dmesg is clean; the only unusual line is the memcg OOM kill that the
    cgroup gate test asks for

Performance
-----------

The phase I configuration has no physical backend: the swap address space
only names pages that zswap holds, so the capacity is the zswap pool.

The measurement that matches this phase gives the base kernel a zram
swap device and xswap its sparse array, with both keeping every page in
zswap: memory.zswap.writeback=0 on the test cgroup, so nothing is
written back to the device, and THP off. The xswap arm has no other swap
device, so the physical backend added by later phases is not used. On an
x86-64 server (2 nodes, 72 CPUs, 252 GiB), usemem touches 64G in a 48G
cgroup, one thread, interleaved NUMA:

  kernel  rounds  median wall  swapout pages   pswpout
  base    6       151.8 s      6,833,914       0
  xswap   5       145.2 s      6,833,856       0

The medians differ by 4.3%, which is below the run-to-run spread (base
131-166 s, xswap 138-161 s): the sparse slot array does not cost more
than the zram slot namespace. This usemem run was taken on an earlier
mm-new snapshot (3d27e49eb905); the series in this posting is on
1a7610248a38.

The latest kernel-build run used the same no-physical-frontend setup:
a 1 GiB cgroup, THP off, zswap enabled, and memory.zswap.writeback=0,
so both arms kept every page in zswap. Five rounds were run for each:

  configuration   median wall   throughput   total CPU   peak RSS   zswap peak
  base kernel     225.58 s      15.96/h      5657.9 s    867 MiB    193 MiB
  xswap           225.21 s      15.99/h      5580.8 s    863 MiB    227 MiB

The medians differ by 0.2%, well inside the run-to-run spread. xswap
used 1.4% less total CPU and 0.5% less peak RSS. Its zswap pool peak was
227 MiB vs 193 MiB, and the zswapped total was 635 MB vs 516 MB, with the
same zswapout page count on both arms. Neither arm had physical swap I/O
(pswpout and zswpwb were both zero), so this run measures the sparse slot
array and the zswap frontend, not the phase II backend.

The earlier v6 pageout and kernel-build runs exercise the physical
backend added by later phases and are not repeated here.

Change history
================

v7 is here:
[PATCH v7 00/14] mm, swap: extendable swap devices (xswap phase I)
https://lore.kernel.org/all/20261129150755.191662-1-baoquan.he@linux.dev/T/#u

v7->v8:
- Rebased onto 1a7610248a38 (mm-new, 7.4.0-rc4).

- Patch 1: the struct page array is replaced under vn->busy.lock, and
  the old array is freed after the swap, so /proc/vmallocinfo cannot
  walk a freed array. (Sashiko)

- Patch 11: the fallback grow checks SWP_WRITEOK, and after a forced
  grow the whole cluster scan is retried once, so a cluster moved to a
  fragment list is still found. The four-chunk cap is kept; the 65%
  figure is a goal, not a bound. (Sashiko)

- Patch 13: no-cache allocations scan the fragment lists first; a folio
  that cannot zswap still reports MEMCG_SWAP_FAIL; and a split is asked
  for only when the avail list shows a real device with room. (Sashiko)

Baoquan He (13):
  mm/vmalloc: support vmalloc-backed VM_SPARSE areas
  mm, swap: refactor free_swap_cluster_info to take swap_info_struct
  mm, swap: use a VM_SPARSE cluster array for xswap devices
  mm, swap: widen swap_info_struct max/pages to unsigned long
  mm, swap: create the xswap device from swapon(2)
  mm, swap: refactor swapoff and add xswap_destroy
  mm, swap: require zswap for xswap devices
  mm, swap: let the command line set the xswap device size
  mm, swap: add CONFIG_XSWAP_DEFAULT_MAX
  mm, swap: add xswap grow trigger on cluster allocation
  mm, swap: add debugfs counters for xswap
  mm, swap: do not give an xswap slot to a cgroup that cannot zswap
  mm, swap: skip the overcommit probe when removing xswap

Chris Li (1):
  mm: xswap support for zswap

 .../admin-guide/kernel-parameters.txt         |    9 +
 include/linux/swap.h                          |   15 +-
 include/linux/vmalloc.h                       |    2 +
 mm/Kconfig                                    |   20 +
 mm/page_io.c                                  |   13 +
 mm/swap_state.c                               |   24 +-
 mm/swapfile.c                                 | 1118 +++++++++++++++--
 mm/vmalloc.c                                  |  183 ++-
 mm/zswap.c                                    |   34 +-
 9 files changed, 1285 insertions(+), 133 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.54.0


