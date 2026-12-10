Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E583E60A2602
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ad6s7DPo
Received: by kanga.kvack.org (Postfix)
	id AFAFA6B08F1; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAAEB6B0862; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C0C66B0901; Thu, 10 Dec 2026 12:52:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 00F506B0862
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:52:28 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D5870C0800
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:26 +0000 (UTC)
X-FDA: 85528817892.23.185FCDC
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2E3CB4000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:52:25 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ad6s7DPo;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 31-YaawoKCHAjRcbbSTcfhUccUZS.QcaZWbil-aaYjOQY.cfU@flex--vdonnefort.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=31-YaawoKCHAjRcbbSTcfhUccUZS.QcaZWbil-aaYjOQY.cfU@flex--vdonnefort.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925145;
	b=rSe5esv28M/1+nqyBNb0Ui7NfHvQNoqRYH67Ra72Ed9HeRzbhhhmYRuxbIo2Fm9/L6lO8g
	JXgyYjakMefU0MJfPVRe6eqNFZEyi8/cl971VtuyNKcaepd8EkWXEBDzV0Hgc6QYPVGAda
	OGX7fHXLmiI1AO5d/ERBq4Qc4TR14Xw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925145;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
	b=ic4CTrLFt0c+nU6PqjdYwVL0pTTNUzdgujy57YQ1zOWerm0VFfYB1MZ0d+y/aPQgqL4Zwh
	drq1KxBEBV1OIWevgz3/hrMHSiv0vthaQAYu+STLD9Q3Hac38FItaZzPfZMPhk8A3CHKGD
	Y1pvpUpSBs/MyfNmOsTbrywCz+OSdk8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ad6s7DPo;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf12.hostedemail.com: domain of 31-YaawoKCHAjRcbbSTcfhUccUZS.QcaZWbil-aaYjOQY.cfU@flex--vdonnefort.bounces.google.com designates 209.85.221.70 as permitted sender) smtp.mailfrom=31-YaawoKCHAjRcbbSTcfhUccUZS.QcaZWbil-aaYjOQY.cfU@flex--vdonnefort.bounces.google.com
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so10952f8f.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925144; x=1797529944; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=Ad6s7DPohVcLLSS7LtldAOrgbV9cDtl3H5I3lqXi7I/M89jUsXcusV6s92vaqUYBs1
         kDwqvpkr3ie/FK30cJNNiFwaqp0yomaUNzKavaq1h6uuAb3yZQLt4fwQIWas1dyQB3fD
         vs6Qtt9zflZfGzmCmK5i99rGTv2hOHFd1gn8TIKXimDsV3KKyA96SOAGWHEfPtepdSfz
         E6+oQqlAaMPnviuimC1zU3sU8FpbqQDC9PxSsXYKqzmGTmI9LHmRNes2VXXblwNF9yrA
         xMiP2Vy//dSxamBblVf1tcEbSUxepoGXGynvuAtt8j3dA92LgGifc4pzbVE4GfoKI6jI
         m3vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925144; x=1797529944;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tOrj3kmQggkMDzxgdW7kk8iW8pQGbK17PdfMYv4iD50=;
        b=qnEfnk+qNkg94hLwRP+7tOvUA75aRyi7BKos1h9LRNebWR25CIS4o1x50CQX4+My/I
         bqLbCNwCCyBhOlj4/xEKlpzOjvgsKexFMrPu84zCAl/Mys2DtcA943gpydF+brtT1Z6o
         zwtSJQuN2WY64ZWRn3xdTFf9NqnIOKyKl1gb4HB6NvDUygPHkolGjVGgZyp4xdw/Kbsm
         D+eQURKjDwtXDnjbPE6Dzv/IMf9xkRfKIxGIyVAq24dwslFGiO7SlXODHYGF7frK+BIp
         nAPmFHy2MByD68Ac1d0/Ot4/S495deDj3eE1H/9OvyHkD/rEEJGkTEY32nTXEMv6S9xs
         4KiQ==
X-Forwarded-Encrypted: i=1; AL+hErHZN4phbAcevzwAjtxvS6GhhTZyEtXxH1d3mfx03ykeYSkyWEgEUuke2HmcD8c63tTP9WyzzbRiow==@kvack.org
X-Gm-Message-State: APuU4Z/SAqw3TW32NubxBoE96j1eSJEoy34Ak4mROWiYKscLZrrOIzca
	usVWHPMYT0vnW9yx/9zBo+VaTqO2K39IDOX8kIX8IxafZsShkKPx16W1EyHjnhQMsjS4oLqapnf
	gHW/kbIPLDvm5It6r5ly2jQ==
X-Received: from wmbjw11.prod.google.com ([2002:a05:600c:574b:b0:4bc:1299:841a])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:34c8:b0:4bc:31e:98ef with SMTP id 5b1f17b1804b1-4bc27a0d9cbmr2086705e9.9.1796925143480;
 Thu, 10 Dec 2026 09:52:23 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:00 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-1-vdonnefort@google.com>
Subject: [PATCH v4 0/9] arm64: Unmap FF-A lent memory from direct map
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: aotha1xppr7i8fr6bxojaxwnodtz7ce5
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 2E3CB4000E
X-HE-Tag: 1796925145-889299
X-HE-Meta: U2FsdGVkX1/wnb/+ImTbgmwtcgtb0/qfgdruOs36IWbmRAY1ZkaCePixGeaLVdApot3F6P4F95xPaXpCX8J2zGvhwMMfQPHRH172AVss/Q0B+O9PukunSdyDWmWavr+avylJTbU/52g1akUAQyRcGxbXSl67nE8nhwtEA7n2Ieqrejh5koRdcWq5bjy3dBL84wvVe2Bo68St0wZgg5/9mth8k5Y3x2yZjuqQGQMikn07iDYB/zzbRFQpxH39pcPiPAuOHJTc6IJoxKMnKmYqB0PEO2TyihyEMmJz3a2GtcXrhbXn0Ve9BkPSfFrwOkpFHCHS59LNy8lzsVgJOzCWjFJixogpVSxyyYlVQlS3EhoMhzMaQnncnoYrZsnankr/9vCaJqDGVTDibPkkLNLItc193pmYBASyNusFPnZX7FZlx5aemeapdiDkCein/ZYlpMLfeVWnQF6ku2dmtBW/c/5NsAcAmOqWY3tJ+komevAlkU6oESh4IsNjpXk78AupuCQmTz0/eJijX6BnoS7wT3a/n32FLuyjMaVBMmwpE+0/hfJCPL0tPCFd3+JZkWzUdlC8W0grGzFGxEPei0Q3fGw/CLTcO5lvrOIhsux0e0NgNdfylh4mKmkHovZECyG2euXYlwUYbNS1Yd4LeuhS/+jhvWMPWWLmDa6Z96I+TcCp1cd4bq7Bz5bU2KI/Rm0mBjCWlge2wVORYq4lnMj8kBeARg51DzahN9mPINSkx25Fqve8mDVXzYt2+Lp4os/fmkZBHr5god97CLvXtivXcVKv8DUoKWYd1L5I76uhAKfPHNmXHstNKbxOPJoPSBdagyexrfqw+I4Al9F1EFWlhQzdLn/q1Y1asRs1so2U4ZB5xPRyW79OmJ8MlvBzs71+JTuWLYUynbxq9t71D4mKW60NEHg1zaEonDgKwDcPIrf9n39MJq22w25uLodTBPfaEFBOs4PO4HVslTVuME5
 yl/ovKk7
 I2q3CceNrYieg8RurPfrvTtK96NeE3Ky0yHbT8t6goBqsD5+yNxK4cf6Wi6Z9R0P1S9zmkU1BkMywXsq604jzqrwTynJh3+1MoDavVdgTD5yrx69O77+JfZUc95KonVSC6Is1Z0Wq78EcY1nCxZtiw8ts2OkzxfLz6UCjfDS5HLj8MGGR5V6QuWTvxcA+T49s9Auw/CR+r/hnpRBdPW87rtHeoA5LdjbpGD+sB7rPTakH5gFoDQQ9lbdxDjtmFDPbT//G0oz9XcRoWjEuhMZ/yNvQCuDJieevjdhx2CMGO6lZipx1WIakI2wkblgo+m1yI0+AXk0bjNqn3CYgUWV2PnP/rqLjv/+DszR4V2Wnqr2JIOm7xIVuH062edN+f0F+d1iRqPbwE7lfGVAsQbu113xsOmjZkageledXvmGZFaZZ6WxXcwzMfQ3Q7aPy7lTDV73zSfuGbCt3hu3bN6EaxygO/EB2n/uzo0MfLBqAcsWVJMUUiI3XLt3Vn7sQuvIi8Zku48rkyd/7ptf0UfFXUKWRp49bBo2wB5VbtL+CYfFpNFcI9XDaLrCfrvn24UNOgM0S+9UT8a7TBLqqrweC9H1XX+RoSytT6iWbz/Jz8kNx2l7i/UyWZa7NRFAAhUBLL+IhJV9Th006JAJ24BTKGXuZca/XRXTX/M7uTZxcx8QDVXCzFs066Z+gFn9rCmmvovd7X7JHaMwsqxgFOLocA3SQuGwXmgpTvoVvppwtKbxF6rv9EKc3X71L8ppH9eQz3g1IgGtH0idOtsGqoeQOdM//MQ5VzbjX8pPLY7HzAhV9MRx0jQEomzmqT1J3RHEnvLzMykbPzJqjhJu2Y3UnE4wCHfpsYAmcA3St4jx3mJuwwInjxA3V00qxmER4CfqhmQ2T2jYwukXm17XnNo9Ng+goS87i/MyRmuS6FCpZr+ufOexJhfyvHGe5fYe437L6F1cl/fVLNMTLIa9rnlmAzESWCSkD
 w4cUYXpf
 S+Cjw8WC0NClD8tDXfuM0Xy2fryNO41ejaq6UKa4LXMYz6/ZHuplVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series is a follow-up to the discussion that has started here [1].

When memory is lent to the Secure world via FF-A, CPU speculative
accesses from NS to the lent pages can still occur as long as it retains
a cacheable mapping to it.

Ideally, lent memory would be "no-map" but that would mean giving up
MiBs of useful memory, so let's try to do better with the help of a CMA
pool.

On arm64, modifying the direct map at runtime is generally restricted
because the linear map defaults to block mapping and splitting blocks at
runtime may trigger fatal page fault, unless the CPU implements BBML3
or the entire direct map was mapped at page granularity from boot.
Forcing last-level mappings system-wide incurs a severe penalty we want
to avoid. Instead, this series introduces targeted last-level mappings
for designated memory regions, along with zap_direct_map() and
restore_direct_map() to unmap and remap pages on lend/reclaim
transitions:

1. memblock:
   - Introduce MEMBLOCK_PTEMAP to force PTE mappings only for a specific region.

2. dma-mapping:
   - Introduce the "lendable-dma-pool" CMA reserved-memory driver, which marks
     its region with MEMBLOCK_PTEMAP.

3. arm64 direct map support:
   - Introduce zap_direct_map() and restore_direct_map() to unmap and restore
     pages from the direct map (with hibernation protection), supporting both
     MEMBLOCK_PTEMAP regions and globally modifiable direct maps
     (can_set_direct_map()).

4. OP-TEE support:
   - Hook OP-TEE dynamic protected memory allocation (tee_shm_alloc_dma_mem()) to
     zap_direct_map() and restore_direct_map().

Testing:
========

Tested with QEMU v8 using OP-TEE OS (built with CFG_CORE_DYN_PROTMEM=y)
under both SMC and FF-A transports [2]

static void dump_direct_map(const char *label)
{
	printf("\n=== %s ===\n", label);
	fflush(stdout);
	system("sed -n '/Linear Mapping start/,/Linear Mapping end/p' /sys/kernel/debug/kernel_page_tables");
	fflush(stdout);
}

int main(int argc, char *argv[])
{
	int heap_fd;
	int dmabuf_fd;
	struct dma_heap_allocation_data data = { 0 };
	size_t size = 1024 * 1024; /* 1MB */

	if (argc > 1)
		size = strtoul(argv[1], NULL, 0);

	dump_direct_map("BEFORE ALLOCATION");

	heap_fd = open("/dev/dma_heap/protected,secure-video", O_RDWR);
	if (heap_fd < 0) {
		perror("open /dev/dma_heap/protected,secure-video");
		return 1;
	}

	printf("\nOpened /dev/dma_heap/protected,secure-video\n");
	printf("Allocating %zu bytes of protected memory via DMA heap...\n", size);

	data.len = size;
	data.fd_flags = O_RDWR | O_CLOEXEC;
	if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
		perror("ioctl DMA_HEAP_IOCTL_ALLOC");
		close(heap_fd);
		return 1;
	}

	dmabuf_fd = data.fd;
	printf("Successfully allocated %zu bytes! dmabuf_fd = %d\n", size, dmabuf_fd);

	dump_direct_map("DURING LEND (EXPECT HOLE IN DIRECT MAP)");

	printf("\nReleasing dmabuf_fd...\n");
	close(dmabuf_fd);
	close(heap_fd);

	dump_direct_map("AFTER RECLAIM (RESTORED DIRECT MAP)");

	return 0;
}

[1] https://lore.kernel.org/all/20260807-tegra-vpr-v4-7-5510d16af89e@nvidia.com/
[2] https://optee.readthedocs.io/en/latest/building/gits/build.html#qemu-v8

Changelog:

v4:
  - Replace dma_{zap,restore}_direct_map() with generic {zap,restore}_direct_map()
    in <linux/set_memory.h> and move range tracking and hibernation protection to
    arch/arm64/mm/pageattr.c so non-CMA callers can share the interface.
  - Use PAGE_ALIGN_DOWN() and clarify the commit message in
    "arm64: Add support for MEMBLOCK_PTEMAP" (Mike).
  - Do not restore OP-TEE dynamic protected memory if reclaim_protmem()
    fails (Sashiko).
  - Drop Sumit's v3 tags on "dma-mapping: Introduce lendable-dma-pool" and the
    OP-TEE patch due to the API and error-handling rework.
  - Rebase onto v7.4-rc4.

v3 (https://lore.kernel.org/all/20261111110738.872947-1-vdonnefort@google.com/):
  - Replace "arm,ffa-lend-pool" and OP-TEE "memory-region" DT binding with generic
    "lendable-dma-pool" compatible with "linux,cma-default" (Sumit).
  - move conflict check to flag-setting time in memblock_setclr_flag()
    (Mike)
  - Rebase onto v7.4-rc1.

v2 (https://lore.kernel.org/all/20260921110050.3977591-1-vdonnefort@google.com/):
  - Rename MEMBLOCK_LLMAP to MEMBLOCK_PTEMAP (Mike)
  - Warn on conflicting MEMBLOCK_NOMAP and MEMBLOCK_PTEMAP flags (Mike)
  - Drop DT "ll-map" property and mark MEMBLOCK_PTEMAP from ffa_lend_pool_setup() (Rob, Thierry)
  - Drop "reusable" and "no-map" property checks from ffa_lend_pool_setup() (Rob)
  - dt-bindings: Document arm,ffa-lend-pool (Rob)
  - Rework the Optee support with a separate ffa_lend_pool.c file.
  - use walk_kernel_page_table_range_lockless() for
    can_set_direct_map_range() to fix folded page table (Sashiko)
  - Add missing TLB flush in ffa_prepare_lend()
  - Disable hibernation
  - Rebase on linux-next (next-20260918) to use the new set_direct_map*() ranges (Mike)

v1 (https://lore.kernel.org/all/20260902104712.2399797-1-vdonnefort@google.com/)

Vincent Donnefort (9):
  memblock: Introduce MEMBLOCK_PTEMAP
  arm64: Add support for MEMBLOCK_PTEMAP
  dma-contiguous: Expose rmem_cma_ops
  dt-bindings: reserved-memory: Add lendable-dma-pool
  dma-mapping: Introduce lendable-dma-pool
  arm64: Introduce direct_map_is_ptemap()
  arm64: Extract non-splitting direct map helpers
  arm64: Introduce zap_direct_map() and restore_direct_map()
  optee: Unmap dynamic protected memory from direct map

 .../reserved-memory/lendable-dma-pool.yaml    |  58 +++
 arch/Kconfig                                  |   5 +
 arch/arm64/Kconfig                            |   1 +
 arch/arm64/include/asm/set_memory.h           |   4 +
 arch/arm64/mm/mmu.c                           |  22 +-
 arch/arm64/mm/pageattr.c                      | 355 +++++++++++++++++-
 drivers/tee/optee/protmem.c                   |  55 ++-
 include/linux/memblock.h                      |   9 +
 include/linux/set_memory.h                    |  18 +
 kernel/dma/Kconfig                            |   4 +
 kernel/dma/Makefile                           |   1 +
 kernel/dma/contiguous.c                       |   4 +-
 kernel/dma/contiguous.h                       |  10 +
 kernel/dma/lendable.c                         |  78 ++++
 mm/memblock.c                                 |  39 +-
 15 files changed, 630 insertions(+), 33 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
 create mode 100644 kernel/dma/contiguous.h
 create mode 100644 kernel/dma/lendable.c


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1.987.g2ec0ab4260-goog


