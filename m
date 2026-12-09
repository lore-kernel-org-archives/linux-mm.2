Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C602606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HI2yMfz8
Received: by kanga.kvack.org (Postfix)
	id 89A9F6B05B8; Wed,  9 Dec 2026 14:45:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 824906B05BB; Wed,  9 Dec 2026 14:45:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EC096B05BC; Wed,  9 Dec 2026 14:45:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4776F6B05B8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:45:06 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B31CFA052A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:05 +0000 (UTC)
X-FDA: 85525472970.27.EC30D85
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id E352B2000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:45:03 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HI2yMfz8;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845504;
	b=6KOQVSE19H4VWCpK69sEHyBSbiVBBCeH8bOwDTUZbBll7UynnMfq+nvL5QZfZxCTPLvEyA
	hSX/KfhDo6tRpskomW6vOpR4Exh7xylEFrfuLr7c4Tz63mpV82Wuk24bZd0BKNqZTBVTjB
	+jBJev4oFcIafkGxUtLRfJnA3mujIxM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845504;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SWQHgmtZg6MEF8fKyRXhuIYyTq6vii+mfz7UfV0OxOc=;
	b=6Au0ZUXv+otMcjatpFba4+JPXy5QKqmi4F4kmAkyykoPMMiDiCg+J6pLYhNE80HKeouR74
	sty14zzFMPC4XEejavSo2U9beedeb/Oa8brEBxMXe3AVNJCuHQ4dElVC2BvPNBEmdWAyIu
	2A9W/gFvkr/sVruJVAoneJbrjmD/QkI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HI2yMfz8;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E03941970;
	Wed,  9 Dec 2026 19:45:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0747D1F00A07;
	Wed,  9 Dec 2026 19:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845503;
	bh=SWQHgmtZg6MEF8fKyRXhuIYyTq6vii+mfz7UfV0OxOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HI2yMfz8S6go8Vr3WvoDOLQZ9b+qIy9Vo0p5q+eOFoi1i88x9oi1TEUaSu4Ly20I3
	 aF+jLBx2Yc4mCmlUjhZYllUQndrN9gKg8qdQ8aWuJ/fXLjfVNoiW5Ohwi82lkfSqWI
	 RMk7PyD4X6ASRaYCkpbUt8qKYgAi8q6zXW9y6qr6wwCvgHcs3cwZ1vNviz1TXA+zov
	 WUCXjXwzrSw3WWvrTsb6oGtoLGXBC1a6DH8ebMarZzMIeQdDr3JSWxd8zi5UrDoQbH
	 8E5qzXngc71bCtJD3CMZwq056dGhfho38EGN+7+gh0HwIzPrjOtNn9sLXd5VmzLo5R
	 MPPRBnFeftOOg==
Message-ID: <sashiko-outbox-259535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/5] selftests/mm: add a test for MADV_UNFREE
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Hirotaka
 Yamagata" <hiro@pisnp.net>
Cc: ljs@kernel.org, david@kernel.org, akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, shakeel.butt@linux.dev, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, jstultz@google.com, minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261209183228.1312235-3-liam@infradead.org>
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-3-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:45:01 +0000
X-Stat-Signature: ewe9msrurmp19x5fmarfq7yz536cecdr
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E352B2000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796845503-931358
X-HE-Meta: U2FsdGVkX19OQom/2LR4GWbi9lr/FqsA7+Xfp+/B6IrYSNkdQU5SSatWoBAidValrVacG8SLtnXUpRjyHhghO8njikfrEEHwhhCorwvahe1u/qw1JWzHXr0SEvLHBBY34AdsIQRKNRpEZUUt8BRGyqBWqbh9iuR1XBWGpfYug49O1Cfp0HY14y40If5x1sWY10tC8SDVktVBoimckJo9OR82ZalQrB33cHk/vs1SBBfjFJzQdagvgbN1higtZOdtB6Xpla02uQl7PxsB1+DviGr5rPOx+7aBeeCAZmzkxrNb47Iz/istla2MSnA3tOtMQ06NAvje4HJv4T2GDx5WuBfUBHlLJqewm143CsTCaNW8hD/tCWqbava73i9kKfyhIYp0A/IQF2QK8LGTdHKH58DimTFSR7GyTOfB/ZFfpsuVk/iIRarr7wyiHXMhnODBUQbRLHsbGbpUaslFNWQneHfn09EEttikPtgCuh07NstnI59DhmHtvChZT5Ts9MUFTVXgJfY6OHaZY3qKU7j8pJxckx8OPpiCBpZZ1mVkgFtWRdGKCIKVOmlg6oayeMnLGURzi1CVZWyr/PO4xJY6fdDnOH52SmQxXoVv7c+7mbqS+dAVfgaAPgtn8wGXGIP6RZEGhyioAv9jAL/hGAsPXN0zIuzxHmhVdrYeK/T+uFTl/+QpqeIjvyf5G7266a1Pp/v0R3reGkjJGFzwKsGBY0fy41iehcOALETFbCf4hVDGJzGGDBEoFIql8XPxwTrR49yzGOJ2O6eh3T39g9J/wrjfLk9BKl7SkPWWTe6LV1ez7uHAmlzNHvhXnKHhPHRznbNDV1JJNUGOwyntZRdYlb6BuRW1Uyu85S7iVm9X1Pkp9W2n+5s6lixvwfzQ1kpUgH/5P37Uj0qy3duhwAcmBa8uUg5Q0ZSxRtcYTQElYjSvxncH001oCIc6ExiRvno0yWjME5bRMb2lyaEqthy
 NQW4+Qz7
 FGTiFN2PQA9L/m/FXxq8ID2wSE101ygEOOi3dM+ZgEwyjfvPF3HULdaLyPnBJ1C44KytqL5p6WbMVvMqqUyij57+Er0D9bF4hJ+AKz8piOXULVArhLpCPHIklHfvN++uw3+eL/ouz6qe/c589WiuuFPLsVxZwT7oadIap46rUkCY+mIFCtmi/xE1c897BoArPuq71dPIERP0PbxraditYkandPWMrKvHa7DMDLNCxX0xN+HwwH0JJsLiMuhm2ZKh/jg/RvA3mfcLwEqMaCzs7iNcsyzgRe3nPRdq0HZyesMiXhokVMPkKufxe6s8ovaDJ7wTS7TmLQiep6bqLdOX4DJ+f+I8VPmCozMDdOS5kaPXxnBO5gP83wuI0G+PWQ6mMbwliC6P3Fll3H16CPXyJD7UIIp/wwexp8rFSDKQ7y9jdWRx3s8EUX3n9+J21X/7r2LmNsxqcDUASNKwx9v1EohV3/7IBSjrqR2UlQ41TpSzXSQfa5hkwMERxBo2e8NSFXE61vpK6VGXDBMUVmAbByOb4aok6zTbd0bwazlN/cKnjhPJIAYYWl5+TMxcMdwnS9T9/eGe0Fq4OagaM2/OmWyQJ/aEA4rjD0SSaDXrXIbgfuvv6JV3F9stxTygtEH1t7pvoMwWZVMmYHqhnn+Bbjcro3KS3g+CsSgJ8rSlbyERfsF8sMZuEhsEnVAJZuwgBPy5Zjhf/H76icgzCY/dzVCQ3aE+DYrqfWme2tYWUST8wlfVaIXGClhTBFyosQhAAkcctN6PqW1NOmeCJjw06dRZMIcrA2IjBYKKe4CnytluNiM/tlSBRxxRG77ev2Boip0BXfULZJGxeFvXTg7MPJbMHoGoSUSXlfMmZKXn5QVOFHKFotEC+enSiHeKEXloikilg2eEq38gNW9o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/mm: TEST_F(unfree, half) never runs MADV_PAGEOUT on
  the unfreed half
- [Low] selftests/mm: huge_pmd fails instead of skipping when
  pmd_psize() returns 0
- [Low] selftests/mm: FIXTURE_SETUP(unfree) fixed cpu_set_t breaks
  >1024-CPU pinning
- [Low] selftests/mm: TEST(refused) silently skips MAP_DROPPABLE on any
  mmap() error
- [Low] selftests/mm: small_pages fixture allocates PMD-sized region on
  large-PMD archs
--

commit abe94e323e2b7e7c4daabe9329f62d5fc2335140
Author: Liam R. Howlett (Google) <liam@infradead.org>

selftests/mm: add a test for MADV_UNFREE

This commit adds the madv_unfree selftest to verify that MADV_UNFREE
preserves pages across MADV_PAGEOUT for small and PMD-mapped huge pages,
leaves already freed pages freed, and rejects shmem and droppable VMAs.

> diff --git a/tools/testing/selftests/mm/madv_unfree.c b/tools/testing/sel=
ftests/mm/madv_unfree.c
> new file mode 100644
> index 0000000000000..a9aa2cbd0235e
> --- /dev/null
> +++ b/tools/testing/selftests/mm/madv_unfree.c
> @@ -0,0 +1,303 @@

[ ... ]

> +FIXTURE_SETUP(unfree)
> +{
> +	cpu_set_t one;
> +	int cpu;
> +
> +	page_size =3D getpagesize();
> +
> +	/*
> +	 * MADV_FREE moves pages to the lazyfree state through a per-CPU batch
> +	 * that later calls drain on the CPU they run on. Stay on one CPU so
> +	 * that the tests know which state they are looking at.
> +	 */
> +	cpu =3D sched_getcpu();
> +	if (cpu >=3D 0) {
> +		CPU_ZERO(&one);
> +		CPU_SET(cpu, &one);
> +		sched_setaffinity(0, sizeof(one), &one);
> +	}

[Severity: Low]
Can this silently leave the test unpinned on systems with more than 1024
CPUs?

When sched_getcpu() returns a CPU at or above CPU_SETSIZE, CPU_SET() leaves
an empty mask and sched_setaffinity() fails with EINVAL, which is ignored.
If the task migrates, folios stay queued on another CPU's lazyfree batch,
causing spurious skips or pageout_until_zero() timeouts.

Allocating the mask dynamically with CPU_ALLOC(cpu + 1) and checking the
return value of sched_setaffinity(), as pin_to_current_cpu() in
madv_cold_pageout.c does, would avoid this.

> +
> +	self->len =3D read_pmd_pagesize();
> +	if (!self->len)
> +		self->len =3D 2UL << 20;
> +	self->area_len =3D 2 * self->len;
> +	self->area =3D mmap(NULL, self->area_len, PROT_READ | PROT_WRITE,
> +			  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);

[Severity: Low]
Does the small_pages variant need a PMD-sized region here?

On architectures with 64 KiB base pages such as arm64, PMD size is 512 MiB,
so each small_pages test maps 1 GiB and faults 512 MiB multiple times even
though it disables THP with MADV_NOHUGEPAGE.  That risks OOM in small test
VMs or hitting the 30-second harness timeout when swap is enabled.

Using a modest multiple of page_size when !variant->thp would avoid tying
small-page tests to the architecture's PMD size.

[ ... ]

> +	if (variant->thp) {
> +		if (madvise(self->p, self->len, MADV_HUGEPAGE))
> +			SKIP(return, "MADV_HUGEPAGE is not supported");
> +		fill(self->p, self->len);
> +		if (!check_huge_anon(self->p, self->len, 1, self->len))
> +			SKIP(return, "no huge page was given");

[Severity: Low]
Will the huge_pmd variant fail instead of skipping when sysfs does not expo=
se
hpage_pmd_size?

When THP is enabled in the kernel but hpage_pmd_size cannot be read,
read_pmd_pagesize() returns 0, self->len falls back to 2 MiB, and
madvise(MADV_HUGEPAGE) still succeeds.  check_huge_anon() then calls
__check_huge(), which exits with KSFT_FAIL instead of returning false:

tools/testing/selftests/mm/vm_util.c:__check_huge() {
    ...
	pmd_pagesize =3D pmd_psize();
	if (!pmd_pagesize)
		ksft_exit_fail_msg("reading PMD pagesize failed\n");
    ...
}

The 2 MiB fallback also does not match the real PMD size on architectures
with non-4 KiB base pages, and read_pmd_pagesize() is only a temporary
compatibility alias for pmd_psize().  Calling pmd_psize() directly and
skipping when variant->thp is set and it returns 0 would avoid the failure.

[ ... ]

> +/* Only the half that was taken back is kept. */
> +TEST_F(unfree, half)
> +{
> +	size_t half =3D self->len / 2;
> +
> +	if (variant->thp)
> +		SKIP(return, "one huge page is kept or freed as a whole");
> +
> +	ASSERT_EQ(madvise(self->p, self->len, MADV_FREE), 0);
> +	ASSERT_EQ(madvise(self->p, half, MADV_UNFREE), 0);
> +
> +	ASSERT_TRUE(pageout_until_zero(self->p + half, half));
> +	ASSERT_EQ(count_intact(self->p, half), half / page_size);
> +}

[Severity: Medium]
Does this test ever subject the unfreed first half to MADV_PAGEOUT?

pageout_until_zero() only passes self->p + half for length half, so
MADV_PAGEOUT never runs on [self->p, self->p + half).  Even if MADV_UNFREE
were a no-op or broken on partial ranges, count_intact(self->p, half) would
still pass.

Running MADV_PAGEOUT on the first half as well (or across the full self->len
range) before checking count_intact() would actually exercise preservation.

[ ... ]

> +	/* Droppable memory is freed whatever was written to it. */
> +	p =3D mmap(NULL, len, PROT_READ | PROT_WRITE, MAP_ANONYMOUS | MAP_DROPP=
ABLE,
> +		 -1, 0);
> +	if (p !=3D MAP_FAILED) {
> +		ASSERT_EQ(madvise(p, len, MADV_UNFREE), -1);
> +		ASSERT_EQ(errno, EINVAL);
> +		ASSERT_EQ(munmap(p, len), 0);
> +	}

[Severity: Low]
Should this report a skip reason when MAP_DROPPABLE is unsupported, and fail
on unexpected mmap() errors?

Checking only p !=3D MAP_FAILED silently bypasses the check when do_mmap()
returns -EOPNOTSUPP on kernels without VMA_DROPPABLE, and masks unrelated
failures such as ENOMEM as a pass.

Splitting the droppable check into its own TEST() that skips on EOPNOTSUPP =
or
EINVAL and asserts otherwise, as droppable.c does, would make both visible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183228.1312=
235-1-liam@infradead.org?part=3D2

