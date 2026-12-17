Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C0E9606A682
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI5J4krv
Received: by kanga.kvack.org (Postfix)
	id 69ACC6B064B; Thu, 17 Dec 2026 16:13:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 670A46B0655; Thu, 17 Dec 2026 16:13:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5ADD46B0657; Thu, 17 Dec 2026 16:13:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CCD2F6B064B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:13:04 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4012A160439
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:13:04 +0000 (UTC)
X-FDA: 85554725088.24.3A8A1F0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7C9EF40002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:13:02 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iI5J4krv;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541982;
	b=XxPzWRXNGJn51546FbT8F450mfTrg9l6lRB1M6yXDOU26s4Yx0HYovpHoC5O7FoNgUf4RQ
	T+7MivLg3iSHNWjedmcs3C/AlLAnl8Yjgq1B5zgUZngK/ksKqPggigMA6tAKewg8JieEFf
	4NCxMQz/T3Tadv2X+plJk+vKIhkQBi8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541982;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7lTvVWiE6IGDjM/XD0zqEOrYLuukonQNr5VeK3rA+kg=;
	b=TZHY9Y2Bmc1DXlTqNE38U5Sertmcu/Ji/pvXDts92nbyGRfVg3xAvbXFDMcPZ4OZIYxUvC
	9grZN45mqB055otFRgXC+JAy88FFrvu6ZIK4c8/WnAQxat1XqOero1LZUDgmD2+KQD1ory
	UQXRQ5cDGoS5MneRevqzvY4zBfQMFUI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iI5J4krv;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9FAD043362;
	Thu, 17 Dec 2026 21:13:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEF971F000DA;
	Thu, 17 Dec 2026 21:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541981;
	bh=7lTvVWiE6IGDjM/XD0zqEOrYLuukonQNr5VeK3rA+kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iI5J4krvpVrw86zqbYC030TWbQKqhp+XIBOBoVHkaF+JK/4GPq4aCLJrOix9kzKbz
	 YbY/MZruNx7Dj0JdZoqMa/CJYzc1osdKPYrPpuPzS+YyPn+vmm5MhD1blr2wqAIhom
	 nnHFOgjmA+u58mg0mkX9EvW2x9dTx5ablwMyul0z9m4UVZ+cC7R0m+oZL29UcSayxs
	 zD3iwI+v5S84ikOCgDRvs2FqAeAQb/EAsnmDF9tvUo0qEDbnsr3F/C3EYtkDs3zHCA
	 LIzqa32/38tXweacyJIVjTdZon0Suorlufd6L65p8S6lxDKWrL8MiQAcDd6m/s3Yen
	 lRwYOTkkQsRxw==
Message-ID: <sashiko-outbox-276227@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 2/6] mm/damon: add hardware-sampled memory access
 reports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-3-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-3-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:13:00 +0000
X-Stat-Signature: iizzyrwhfemfuzf1y38fqkscs8wriigg
X-Rspam-User:
X-Rspamd-Queue-Id: 7C9EF40002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797541982-413400
X-HE-Meta: U2FsdGVkX1/g60V+uSKi+3MUp/LUQmtTixdbnNoBA6bzke3BpQrI/XzjBud9Vr0bTiXl6RqF6Uxpp0Zqd8WZPXXm3qNnB/yCiw1qD0lk1swPJSwbJsc3OYdym9VazfZBUCIF565pAiZ5wrMqcMF18/AcUtXac9J9GXVouVM6iZJsYI3YxdrvZktQVWiQwWsxathtneiDIJ8MCu5G4NXxYTc5yhsyQguzNQzHLW2tkt8b/VwCgMh/r4h+kyFvwE4+rn4X+yoIVDJk9rug5agKFWZJ+HwJ/jm8+60qisv6Ui7MS/PJdmeeZiBJ326U0oAA7eq9UGQlUhiyqJoORcK28NIjB79OcVeFZiGpvtcO56h6FVD/Xz58zx6lr4jj8tolTTxaCG2FJ8UIo9SsY7mof6Qt41v27ErWhCtDp485KmCu8TZA26gjjRynay2nkdpU8O/8SQ/CV67VaQDqJUvQxgWSqAUF37PKvfI1ejcUCSzGK6CgDXWdpFdor2/srCOrAzCViqSqUJo+OTlpTMpfiD4mowrsFjlDI+RxWjLfTCgrdHKMV5sg1R2TcMAuC9MXqjygjixjENwdxSXISzR9Aa39dnKksMj9QR/T6rkmLu+kug/NgeBdc2YYeSEeaUjIJXzSTBcU0lCOObfAmYBtzi3SsyKuHZ6aQzjkPHMVRF53M5+Nu5tz3T8H9sDNGhD+C8NOH6zMi+We8+efZch01eslqEOWcP96BiWxf3QCHLqoJkQxDdaLiex/6r43A8eyIYvs82R12b+QNcYS7tLgdwKilU+eDVCO/Krk6eE7xNoPqU7ZNmKKMniFFDH3NryFxDXvKakULwbuDxd1FoT9PF7arKeyTozBfs/8n0SdluqGZFuH+rffeCGjbn4SqQq3bVvWr6FHbwdWSDERKDlYHOilHAlBgbnrdeK9Pf7AGPMKsCde0wm05eC5oFolZ9OC0oCQ0gm5vhVqDDEUr4j
 P2/Vl7Vm
 z4Vs1QxlcFiHDfbCZ/8EfJohPe9iWQfdSVtjPEOao9phMmF8k+cUNMCn0u0pd8/V+eyzQJM5G1UDtDwSH1NAHWZBUEqwZLDgP9e3VBcn7yeCU4b06C5WWEnVtFJAvrFYWkcc20hK78D+dKk4Ym9PZI6PKaG6xUVXnFSMXHVtfxhizYEZPs3uog2wjknTSruXC1VAXA+Kj1zPVmICt4ERxgt/Y0s+dpl5j+YOw4LHpQ8r641FX80TDEbm/dpxffh6mvCju8Qm3KU4ETArWSOVaZIh03LxQGxNHpST7k6mDd0wAj1tAjftsnfINw0Zj9ozVfnIi/ZtjQgc3AgMPqldgu/mDuTVQZgMhv2orgm8mUkZ/KdMBHmVkxkkH36LUvHbPE28o7eS9tkck0RPm8rBoEFRgQOcMulQYQpwwAdjbfuonqo6Pf7vbzWrqR4VSP3R4BmIIgXEZvA7SMmvDuy955XB2GyT7eXx+2Jrz3NBLbwq/AM1eWoJKJKvOoBEV9mxdF3DUY9Gb3eiTC10ERWp0MaExw9+0aUwHJHy4QElgc5PEPDjgFFZ75fUgfRZJPa0+5fPPIvZ7aPgzwC7PtCNJLAnHhxKc2a/IS+ydm/rf+Aomv8zDP79ySPfMz1tkLjrbE5binSwIrteM3sVpwNkb181P+lXwXifoyK9EvFVK1ezJiOTJ+JE3vwmDfzbcfOXIL+ivM1tzNx+K6DP7wD6t2S0aJqn0UxSjGTuT+ED+RwjzSJnZyVP54I/C3uBCnJcdgR9JZNmvmAg64Iu9boI2uXsZmdW2QAsbJmQJl2dFlYMFrsGhV+9kITxjheHzPXFPETUH8vmf4SbE4PvtGIIbuYsDVFwmpLGoze5t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm/damon: hw_sample truncates physical addresses >=3D 4 GiB on
  32-bit PAE
- [Medium] mm/damon: unpacked struct damon_report doubles boot alloc and
  cachelines
- [Low] mm/damon: struct damon_report adds unused write-only metadata
  fields
- [Low] mm/damon: unchecked multiplication overflow in
  damon_pa_filter_match()
- [Low] mm/damon: leak ctx, probe, filter on KUNIT_ASSERT in paddr KUnit
  test
--

commit b2accb022f8665eae18cfdc93699ae116ba0cf1d
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon: add hardware-sampled memory access reports

This commit adds the DAMON_REPORT_TYPE_HW_SAMPLE report type, optional
producer ID and sample metadata fields on struct damon_report, and
producer-filtered whole-region physical address matching for paddr
probes, along with a paddr KUnit test.

> diff --git a/include/linux/damon.h b/include/linux/damon.h
> index 93adff192b2ab..fd439ef2de92d 100644
> --- a/include/linux/damon.h
> +++ b/include/linux/damon.h

[ ... ]

> @@ -830,10 +832,20 @@ enum damon_report_type {
>   *
>   * @type:	Type of the report.
>   * @addr_range:	The address range of the memory to report for.
> + * @size:	Access byte size when known (0 when unknown).
> + * @producer_id:	Monotonic producer identifier (0 when untagged).
> + * @cpu:	CPU of the sample (0 when unavailable).
> + * @tid:	Thread ID of the sample (0 when unavailable).
> + * @is_write:	True if the sample is known to describe a store.
>   */
>  struct damon_report {
>  	enum damon_report_type type;
>  	struct damon_addr_range addr_range;
> +	unsigned long size;
> +	u64 producer_id;
> +	unsigned int cpu;
> +	pid_t tid;
> +	bool is_write;
>  /* private: */
>  	/* when this report is generated */
>  	unsigned long jiffies;

[Severity: Medium]
Can struct damon_report be packed to avoid doubling the boot-time
allocation and splitting entries across cachelines?

On 64-bit kernels, the new fields leave padding after type, is_write,
and seq, growing struct damon_report from 40 to 72 bytes.  That pushes
the unconditional 1000-entry kmalloc_objs() allocation in damon_init()
from 64 KiB (order-4) to 128 KiB (order-5), and places type and seq on
different 64-byte cachelines so every slot iteration in
damon_report_exist_for_producer() touches two cachelines.

Reordering the fields to remove the padding holes fits struct
damon_report into 64 bytes, keeping the queue within order-4 and one
cacheline per entry (or 40 bytes if the unused metadata fields are
dropped).

[ ... ]

> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 911d7737c7b5b..c458b88c16544 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c

[ ... ]

> @@ -2736,6 +2739,11 @@ int damon_submit_report(struct damon_report *repor=
t)
>  	dst_report->type =3D report->type;
>  	dst_report->addr_range =3D report->addr_range;
>  	dst_report->jiffies =3D report->jiffies;
> +	dst_report->size =3D report->size;
> +	dst_report->producer_id =3D report->producer_id;
> +	dst_report->cpu =3D report->cpu;
> +	dst_report->tid =3D report->tid;
> +	dst_report->is_write =3D report->is_write;
>  	raw_write_seqcount_end(&dst_report->seq);
>  	atomic_set_release(&queue->tail, (int)next_tail);
>  	/* cmpxchg is known to be faster than xchg */

[Severity: Low]
Are size, cpu, tid, and is_write on struct damon_report read anywhere?

damon_report_exist_for_producer() only reads type, addr_range, jiffies,
and producer_id, so copying these four fields inside the seqcount
section of damon_submit_report() is write-only and inflates the
boot-allocated report queue before any consumer uses them.

[ ... ]

> diff --git a/mm/damon/paddr.c b/mm/damon/paddr.c
> index b544665c6cfbf..015f5b0d6f3b2 100644
> --- a/mm/damon/paddr.c
> +++ b/mm/damon/paddr.c

[ ... ]

> @@ -218,11 +219,37 @@ static bool damon_pa_filter_match(struct damon_filt=
er *filter,
>  			matched =3D damon_folio_young(folio) =3D=3D false;
>  		break;
>  	case DAMON_FILTER_TYPE_REPORT_MADE:
> -		addr_range.start =3D damon_pa_core_addr(pa, ctx->addr_unit);
> -		addr_range.end =3D addr_range.start + 1;
> -		matched =3D damon_report_exist(filter->report_type, &addr_range,
> +		if (filter->report_type =3D=3D DAMON_REPORT_TYPE_HW_SAMPLE) {
> +			if (r) {
> +				phys_addr_t r_start, r_end;
> +
> +				r_start =3D damon_phys_addr(r->ar.start,
> +							  ctx->addr_unit);
> +				r_end =3D damon_phys_addr(r->ar.end,
> +							ctx->addr_unit);

[Severity: Low]
Can damon_phys_addr() overflow when computing r_start and r_end here?

When sizeof(phys_addr_t) =3D=3D sizeof(unsigned long), damon_phys_addr()
computes (phys_addr_t)addr * addr_unit without overflow checking or
saturation.  On a 32-bit kernel without CONFIG_PHYS_ADDR_T_64BIT, a
region ending at 4 GiB with addr_unit =3D SZ_4K (r->ar.end =3D 0x100000)
wraps r_end to 0, hitting addr_range.end <=3D addr_range.start and
dropping matches for the region (or matching unconditionally when
filter->matching is false).

Using check_mul_overflow() to reject start overflow and saturate end to
ULONG_MAX avoids the wraparound.

> +				if (r_start >=3D ULONG_MAX)
> +					return !filter->matching;
> +				addr_range.start =3D r_start;
> +				addr_range.end =3D min_t(phys_addr_t, r_end,
> +						       ULONG_MAX);
> +				if (addr_range.end <=3D addr_range.start)
> +					return !filter->matching;

[Severity: Medium]
Does reusing struct damon_addr_range (unsigned long) break hw_sample
matching for physical memory at or above 4 GiB on 32-bit PAE/LPAE
kernels?

On 32-bit kernels with CONFIG_PHYS_ADDR_T_64BIT, struct damon_report
cannot store 64-bit physical byte addresses in addr_range.  Here,
regions with r_start >=3D ULONG_MAX return !filter->matching, so positive
filters miss all matches above 4 GiB and inverted filters (matching =3D=3D
false) match every region above 4 GiB, while regions straddling 4 GiB
are truncated at ULONG_MAX.

[ ... ]

> diff --git a/mm/damon/tests/paddr-kunit.h b/mm/damon/tests/paddr-kunit.h
> index 0f17c819e1410..6617f15ab751f 100644
> --- a/mm/damon/tests/paddr-kunit.h
> +++ b/mm/damon/tests/paddr-kunit.h
> @@ -31,9 +31,114 @@ static void damon_test_pa_addr_over_4g(struct kunit *=
test)
>  #endif
>  }
> =20
> +static void damon_test_pa_hw_sample_filter(struct kunit *test)
> +{
> +	struct damon_ctx *ctx =3D damon_new_ctx();
> +	struct damon_probe *probe;
> +	struct damon_filter *filter;

[ ... ]

> +	KUNIT_ASSERT_NOT_NULL(test, ctx);
> +	ctx->addr_unit =3D SZ_4K;
> +	ctx->attrs.sample_interval =3D 1000000;
> +
> +	probe =3D damon_new_probe();
> +	KUNIT_ASSERT_NOT_NULL(test, probe);
> +	filter =3D damon_new_filter(DAMON_FILTER_TYPE_REPORT_MADE, true, true);
> +	KUNIT_ASSERT_NOT_NULL(test, filter);
> +	filter->report_type =3D DAMON_REPORT_TYPE_HW_SAMPLE;
> +	damon_add_filter(probe, filter);
> +	damon_add_probe(ctx, probe);
> +
> +	KUNIT_ASSERT_EQ(test, damon_submit_report(&report), 0);

[Severity: Low]
Can these KUNIT_ASSERT_* checks leak ctx, probe, and filter?

KUNIT_ASSERT_* aborts the test immediately without reaching
damon_destroy_ctx(ctx) at the end of damon_test_pa_hw_sample_filter().
If probe or filter allocation fails, or if damon_submit_report()
returns -EBUSY under contention, the already-allocated objects are
leaked.  Registering cleanup with kunit_add_action_or_reset() would
free them on assertion failure as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D2

