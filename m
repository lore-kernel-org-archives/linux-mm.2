Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91209606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiW56Hym
Received: by kanga.kvack.org (Postfix)
	id 18A486B05B0; Sun, 20 Dec 2026 14:57:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 138AA6B05B3; Sun, 20 Dec 2026 14:57:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04FDD6B05B5; Sun, 20 Dec 2026 14:57:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C7BD46B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:57:44 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 372CF1211E5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:57:44 +0000 (UTC)
X-FDA: 85565421648.07.2D46FB6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8C43A8000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:57:42 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RiW56Hym;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797796662;
	b=kePSdgGYufcsV8VhDmZ6PiEFHhtAwShY1MAsgZOKqporBzkr2Fu9au1RhE4SrueFhRCfP1
	rOm1vpnjmGaRcMf7Yiv+1M770GIsLPwubZsQXrAMD4l6SGCD0vO2zf5CPMKyQkVnPrB0zr
	QkUTk6IqBT38SoUscq6VnQIOPvzions=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797796662;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZfzBJejpSAeNfA+kCeI2qajvGUbzNPmjGKyCehaI11g=;
	b=EBTXUpkjlnWzVDQWM325XtvXsjpUxA+Hl87eCCp8h3+h8WbbUouHjaKKpOgT/Z4KvWBlYx
	PQphGEQV278kjEg6iDw7W22ze6GCKu28fDpDHVzxof6UezkdAoKHZh/kFklDfQD47Cih4Y
	r5wKuEHEcbwXB2998NKwaRakFUqiqes=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RiW56Hym;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C47EA6123F;
	Sun, 20 Dec 2026 19:57:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF071F000D9;
	Sun, 20 Dec 2026 19:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796661;
	bh=ZfzBJejpSAeNfA+kCeI2qajvGUbzNPmjGKyCehaI11g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RiW56Hym18ZbALaFdR7fZYvGjwEKaqry6KNNf/xaOzpcSRvgYUXQreCrkXAAmulgt
	 QZfaOyhUBjWr28mUYcX7u5uKmaoWph9Z6MH5mEo0cfOUU06/7DHl0nniohDexWrhx4
	 jtIBw6Cj8VJxVGDsoheYhaSZyHUcJXS5yxZh3zCjXgjrUcnKrThfFWNYBZwtZxS3cp
	 8G9VNPKMfy/xWv/58FoJx0XsAt3reQJqoFEcaXEROPpqyTVIxJsLWUk4TYvCKIhFBC
	 /9WykJgu2+bo5zza6vPMbJttosjDdsJL72EFnkScWv/eRsnlQeObinth5sM1LU6Z1r
	 1vL+4i2QNd1UQ==
Message-ID: <sashiko-outbox-280654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/damon/core: apply non-addr/target core filters to
 node eligibility
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261220193706.65209-1-ravis.opensrc@gmail.com>
References: <20261217205833.42732-1-ravis.opensrc@gmail.com>
 <20261220193706.65209-1-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 19:57:40 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8C43A8000F
X-Stat-Signature: kzipcgfoati4wmjoyj4ueqtfre5qznzf
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797796662-353602
X-HE-Meta: U2FsdGVkX19HHZZoMSnmN61aawGF6Tzj10CeTEYY7FLT7uY93iZwqnU0qYeTGCl+MYEf8kxtNj/FECwkPwoEaLFD29eD3tCrqPWpmfIJYm1Cyuwc1yc7aN9oSfxfladdOou43Z7pjotK3QgphnTXGJOygOI2zMzMT10KlZJ+aMTQO61a9dm1R8XTwWyAHAMJayYgVGq4W/CNdcIKNLHBiebw+McZBvXDJiWijyGWp3mzZVniKLgfkunUVNiVCJ0PWAmWf9fZT6noPpnLkNYAnP3egRUEgN1b/YBmvzWEoO9wxyTspTeP+2w9qRJLF0AnQnvluHiCnDjMjDQs+lrhwnXRroHzSw2sY7WTFSSSO3yJjvFbTTWhkFQ4qGkJSIQ5VxUXHgvq0DzLypIV9o3lzabfKLsCmnp2SM3zIOqxEEtOOCdihgedGs8ihyWllc+QZv+JzhzzHoO50B9sJ45mIJYyLLp3KrO/UttoEr2QFCuZJ1+LR+T6THKqkKbmb8e6vHRjzykAtQdKSW1ACowBXs+06LlTBOZ4HrOIQb4mYxUJy5X0uTtyle5spR8XnLzNA+zQy9LJXCuvgnbYW976708o1+XEqrJVqiAhj0XZUjGKYUI19ktYxq1RoS1nwjKVnLEOsOevo2YA1Qxae0kaC02jQlI7gNEHsGn33V06kzBfNvAxEOzguqkRpEeedNYuzirZZ2DZ2IFEB97TfOYHPddoKVG/Oibg9M5dqNQqINBQmse8HggRQBMTJeQVEweUMrPWnpLWqmFK9qhdTUC3yL4xX+uEmTV4V7fkTo9tvRHk9ljOzanU+RdWKEd9/PFMzK9Rmw3CAIbq9Wc/w/OWSQ0SprRUMKVh6+w1pCWrXlkfb4nHMF+HC/EUkcA8M1b8K0g8yVeYAVkEThzVz/aLj0zutr4Abd2MGUPm5pOZCI4HqYyE8wINf/KvPwXrIKXyLpxqihEDo+WSFknrnHv
 GzpVMzmF
 1711u8uN7VSuiVlU95/tE7TOghNYEKcRb9xu4p/MnxaB3hvBNHlMeX8KJXNm3OhdWgrygi1TJnDrK4W4EGv6JL6dDwgpvTxfPViqWU197NQUas9fALzVKxadcFuGN3Kbw2hzWJXT5zQRy2dXL/+YtrO3hZJRv32HUlUVkhA3PboErFXDVnbrTyI/EwqJyxq1SPuYMuUsOotSkEAI/UKB/mADzjlvgHUTOlQoy+KNN/Grn4OFq+KqFfObcOCejtpEnmVSwVruo8hm3MfA0ahy3/vom53lTWwaAgkw8T/9PO2PoxGKYPbGiwnxAybauv53Fog9BDmerdE9DC87LCutn92jQFN6pdYHnDrLXRTzu6Bdg8ncAFa1WoW+NdHW65g9buNDiLzjupuFq4dbPq5YxLZwYSVfaIdOpfz3OW888GmPToLO8FUgrXyAARfjv6/X4IT39PprbtSFAbPKwDsgkgb7zbyjr5CabfBnhmoGeYX3uEE5BW7KJyCVIBwRGYq38X67qfI3Luw0fVDbgmwatk4mzc0T1ITYf7LjV9i2fkMAJqJuuCC1kaVaTE/jEVlFdIXqsy5PJPrRtPEnXimYLgPcPnOsY5A4EA6jFLVrkcOhtGebxrj1zpopDsDkzHk0tnIAHDIlCZkFoBAD0Y2Zdi/Yf7p5+AEZn/1SKDupM5e8wiaQI5QCoQZxxhYEf0DnQ5Q3EvghDkwkRr3MVw31FMUti1M4eE0YOBgmJXzcHrAHeihGvoiuTCSTimMDQJpz3g8G1aIRUThJf/AcIyXKBI+gNMAhll7NFsssbJGWXruApl7jkRwt5jxL8bpZ6v3xk1OoxJQ78Vvnd1ircVDIUO4RTbQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mm/damon: CONFIG_NUMA=3Dy in .kunitconfig breaks UML and x86_64
  KUnit runs
- [Medium] mm/damon: missing linux/memblock.h include for max_pfn in
  core-kunit.h
- [Medium] mm/damon: unbounded PFN scan without cond_resched() in KUnit
  test
- [Low] mm/damon: PG_lru TOCTOU race in
  damos_test_eligible_core_filters()
- [Low] mm/damon: ratio helper KUnit tests gated behind CONFIG_NUMA and
  PADDR
--

commit 875c327b09f0bafabee53cf59ecc8965fe9fbcdf
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/core: apply non-addr/target core filters to node eligibility

This commit updates node_eligible_mem_bp to evaluate non-addr/target core
filters alongside the scheme's access pattern, routes the basis-point ratio
and quota-score calculations through overflow-safe helpers, and adds KUnit
tests for the new behavior.

> diff --git a/mm/damon/tests/.kunitconfig b/mm/damon/tests/.kunitconfig
> index 9279f0c82be7e..fa0cc33f0d8c8 100644
> --- a/mm/damon/tests/.kunitconfig
> +++ b/mm/damon/tests/.kunitconfig
> @@ -20,3 +20,6 @@ CONFIG_DAMON_SYSFS_KUNIT_TEST=3Dy
> =20
>  # enable DAMON_DEBUG_SANITY to catch any bug
>  CONFIG_DAMON_DEBUG_SANITY=3Dy
> +
> +# for node eligibility core filter tests
> +CONFIG_NUMA=3Dy

[Severity: Medium]
Does adding CONFIG_NUMA=3Dy here break standard kunit.py runs for the DAMON
test suite?

kunit.py defaults to --arch=3Dum, which has no NUMA Kconfig symbol, so
validate_config() aborts when CONFIG_NUMA=3Dy is dropped from .config.  Even
with --arch=3Dx86_64, CONFIG_NUMA depends on CONFIG_SMP, which is not enabl=
ed
here or in the x86_64 qemu config.

> diff --git a/mm/damon/tests/core-kunit.h b/mm/damon/tests/core-kunit.h
> index fdc2ac51ccbb4..054b6dcc2338b 100644
> --- a/mm/damon/tests/core-kunit.h
> +++ b/mm/damon/tests/core-kunit.h
> @@ -2000,6 +2000,243 @@ static void damos_test_filter_out(struct kunit *t=
est)
>  	damos_free_filter(f);
>  }
> =20
> +#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
> +static void damos_test_eligible_core_filters(struct kunit *test)
> +{
> +#if defined(CONFIG_NUMA) && defined(CONFIG_DAMON_PADDR)
> +	/* Ratio arithmetic must be exact, including on 32-bit. */
> +	KUNIT_EXPECT_EQ(test, damos_ratio_bp(500000, 1000000),
> +			5000UL);

[Severity: Low]
Should the damos_ratio_bp() and damos_ratio_bp_uncapped() assertions live
in an unconditional test case rather than behind CONFIG_NUMA and
CONFIG_DAMON_PADDR?

Both helpers are compiled unconditionally, and UML as well as 32-bit
PAE/LPAE builds cannot enable CONFIG_NUMA, so the 32-bit exactness checks
never run there.  The inner #if defined(CONFIG_NUMA) &&
defined(CONFIG_DAMON_PADDR) is also redundant with the outer guard.

[ ... ]

> +	/* End to end: 10000 bp when filters pass, else 0. */
> +	{
> +		/* Eligible bytes count only LRU folios. */
> +		struct folio *folio =3D NULL;
> +		unsigned long pfn;
> +
> +		for (pfn =3D 0; pfn < max_pfn && !folio; pfn++)
> +			folio =3D damon_get_folio(pfn);

[Severity: Medium]
Does referencing max_pfn here break builds on NUMA architectures such as
arm64 and riscv?

Neither mm/damon/core.c nor mm/damon/tests/core-kunit.h includes
linux/memblock.h, where max_pfn is declared.  x86_64 and powerpc mask this
via arch headers, but arm64, riscv, s390, and other NUMA architectures fail
to compile with an undeclared max_pfn when CONFIG_DAMON_KUNIT_TEST is
enabled.

[Severity: Medium]
Can this unbounded linear scan from 0 to max_pfn without cond_resched()
trigger softlockups or RCU stalls during boot?

CONFIG_DAMON_KUNIT_TEST is built-in and runs in kernel_init_freeable()
after lockup_detector_init() and before userspace starts, when LRU folios
are often absent.  On large-RAM or high-physical-base NUMA systems with
PREEMPT_NONE or PREEMPT_VOLUNTARY, scanning the full PFN range with
damon_get_folio() and no cond_resched() or scan cap can stall boot or trip
the watchdog.

> +		if (!folio)
> +			kunit_info(test, "e2e ratio check skipped: no LRU folio\n");
> +		else {
> +			phys_addr_t phys =3D PFN_PHYS(folio_pfn(folio));
> +			int nid =3D folio_nid(folio);
> +
> +			scheme.pattern.max_sz_region =3D ULONG_MAX;
> +			scheme.pattern.max_nr_accesses =3D UINT_MAX;
> +			scheme.pattern.max_age_region =3D UINT_MAX;
> +			ctx->ops.id =3D DAMON_OPS_PADDR;
> +			r->ar.start =3D phys;
> +			r->ar.end =3D phys + PAGE_SIZE;
> +			KUNIT_EXPECT_EQ(test, 10000ul,
> +				damos_get_node_eligible_mem_bp(ctx,
> +					&scheme, nid));

[Severity: Low]
Can this KUNIT_EXPECT_EQ() fail spuriously if another CPU isolates the
sampled folio from the LRU before damos_get_node_eligible_mem_bp() runs?

Holding a folio reference from damon_get_folio() does not pin PG_lru:

CPU0                                CPU1
damos_test_eligible_core_filters()
  folio =3D damon_get_folio(pfn)
                                    folio_isolate_lru(folio)
                                      folio_test_clear_lru(folio)
  damos_get_node_eligible_mem_bp()
    ...
      damon_get_folio(PHYS_PFN(addr))
        !damon_folio_acceptable()   <-- returns NULL, ratio becomes 0

Because the test region covers only that single folio, a concurrent
reclaim, compaction, or migration clearing PG_lru makes
damos_get_node_eligible_mem_bp() return 0 instead of 10000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220193706.6520=
9-1-ravis.opensrc@gmail.com?part=3D1

