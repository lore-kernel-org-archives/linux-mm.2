Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FBAA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 19:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1vU/V4+
Received: by kanga.kvack.org (Postfix)
	id 508166B05B9; Wed,  9 Dec 2026 14:37:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B8B66B05BA; Wed,  9 Dec 2026 14:37:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CEA26B05C3; Wed,  9 Dec 2026 14:37:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0B3556B05B9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 14:37:38 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7A64CC0558
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:37 +0000 (UTC)
X-FDA: 85525454154.22.DB2EC39
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id AF1741C0013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:37:35 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="k1vU/V4+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796845055;
	b=CxPpcHyQFLXDGNTqVAlxzOUYWIsIUSWAtzeENmzWcxSneuT/JKB6PQCdE4aHLasONxq9GQ
	RG1SqhxfnSD8C6cjbe7jSer9CzC1f6t4ONNK61Bcaebe9fKpjE+JPxn1lapBjAd9tA75x5
	5HpzYIwO2CggSjoxAasKMuNcKT8Qh6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796845055;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dlvxzGuH/y10gZo9FnMFzpt6z2HFuoQrYkhDh1/Ejzs=;
	b=xwOS5TzNyDxc6EvRNXbkuIGjXzAP7vF+sVphWWzktbpuOv4/G9ji5ZsOI7Gi3CFMOAurQA
	sBkbk1soak9Rl4iIDLGELQQfSrHUGjfuPEISW1qy9wRi4PdLFt0UzP2tTBgYNdiYKt+Lm4
	ffIMuKiR8ZbItS4BShxvWTj/OYCmD/k=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="k1vU/V4+";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE92941673;
	Wed,  9 Dec 2026 19:37:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87BDC1F0092B;
	Wed,  9 Dec 2026 19:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845054;
	bh=dlvxzGuH/y10gZo9FnMFzpt6z2HFuoQrYkhDh1/Ejzs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k1vU/V4+9Doytchg+qSVU/6qZHLW9ewkkgGcUUgHAaYya5I5JNcPX3L2xBYeZF3ir
	 eGTq5b3jtzHaECkC0rGCxP2eFtlmQNHds8e14orMYd4rTgAZ94dCLPrXKxnJgntJHX
	 cx+vwzb57dTZbq8G6mK7bxTKBkbqhdAOPX67ZtCyEkTQtmGy7APqnwkSOH1WIKLeZd
	 8rJHeg7fXn/R757PD7er/y/LIkklVKvWcThKlvgArnHADKN6M7zCmXdIIaia/CD3PN
	 HmXd/gU9fuLwspO0vc5bNR0r/6nBqYxZed7b9+46w5NkeASQNLUbBStJ3EqTzFd5yO
	 nzv+QH3EpPMNg==
Message-ID: <sashiko-outbox-259512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always'
 case)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Pinto Barros" <bxrrosbusiness@gmail.com>, "SJ Park" <sj@kernel.org>
Cc: "Krishna Iyer" <kiyer@crusoe.ai>, damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 19:37:34 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qi7camrsdru4bod1g51hi8dxgyh9f3fk
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AF1741C0013
X-HE-Tag: 1796845055-603436
X-HE-Meta: U2FsdGVkX1+7FJRaA6fXkCfzPoNpMERQR1/PPadzdly6Ve1LdtYMZfeDflp772f9DegOLJnSZ9Bcv0UX3zWOg6lbowEZdXNgRDo8E9dofyVkqQDIvpbb3Am9db+clTBInlsed46K3Q4ampcW22UFdJbLxLTl1uXlB29AAQ7NLFFsPWh8M/CKhtwkimKRH/jchxCbVRce/IGLdgd+hJhobaYGxBVruuV1swrxSAp9xjTACcmvpstsvykaL2j1ITl0m5z0AxinPN18GzNZgceUKlkMTvvuG4SdoErKC5InbAjLViSqO8ZYQHVgYuMRjKLPq1Jjkl8AdBqNdDuwj7mNFGyZ6HYRxZMCiwquLNkVe+4s0UHdYAEgY0hHK7P9RcFoYCqJEISe5VYla5q5cJjmmbTR4Ci3gLb/VKvCFqOxDgrsxqm5eDkyRczLdskgqwJSBh8XUg+i0qNKrzW+y1abrYv0ptnZ8TNlm1C8HKAlJ7NBMhS/igO1BIpg94PsXghDX2+UQUXLPPjNQZ9T/5SeOer6J91qXj5Tg+uzbnNtjpAZGg5109HGzEJNb4UNDV9cYXqLxRupz5c28CiGgCOcZiEgxWR23kITeGvCUGCWpTEg89mhGNNL9Q24dKTV/mDk139nDf/ThEt6dumjkN8vHNCYg4KpwtvgtiQBtTokIHc3aLlkHd4IKAWJ+Jre6FhBeH5NhvypJA56+AtpBZIQMI9YJaP6hQ87o6RBeOUFVxpc2MIzG/WJx/RAACo+j2X9psG/OschnMvBs2510GTo2QBx6lPEN8EZLvTNlAmCCAB9lI3/8luePexXbwCZGalkaIhwBaBVuZw5Gct8Xgq/yTY9aDPJg3eBiGYu+f0QHAOMWeIHt5tqu5uMgsBc5nXOwtB1lPtgXZ3K5ARiQ0KMCxHq6TFd7KbLrSjt1cI21jxQTuaobHegmTKPxHGW3i24GqyAkOqFmxUxcY7qQ/s
 R4/Xk7Hp
 zSNWG7GaOE5oJ22SLlVnZ+3KTZEmuyMdXMtOLYOnX4UHHKX2Cga9xdEEsawxNh+MBJ9W8BCMA7ovI2E87VVOUm6LoLKkFwyAduxOwpw0SoB9N45t+uO4YsOAqsple55gomnhV+CN1ptEgHca3RKlGEL8l7wvPXZSLKuTyplJQ3KrbB0nRkGDm2e7vjCmZd3lXiWv6RuEDZLTRfQb3YLIMZOzio9W5VdAa57sudGrLcg8MyHEGFTzH5hW8ck4FFLVPK6ydurAqFHE2GAq58UsB2XAA4EgXwOeFXd1XTqEuOeM7w1onk1JSHWMTj95hZoELQbFp5+N9wULdkNC8zKpegn5sMeMrYgP+AGdCzQi9EOXnp1Xm/nMIgf5FwshRC2EFIGSUSAWOlFVWnl7+Lg7BoPujC1UhCPVY4l8lONSDRYSsKSScg+LoJNGjh3wio1mdNE4gjOB5OAg5eY642thPonvbxheOoQ+fiOzyRIvl+/g23WcDF0kBbjbE5NfEWaj5uoevVZvHfV8dxFL7YDe+hXDH8/Bl+fnQnsQhnIvazVEtW74ZXW1KPpMhNFJ1aRRuM+Ob4G+44FRH8OTmTScmx65W8KkUo+62/AUFA6G3ra1+X9Gl2qzxurDpD2VHOS/+a8E2zs8nCnED6kizY7RkoHVc4q2naVvLpKtejrdzPGAXZsJxOzgERiww7TgJTBz+glukXnQrqbQDVripZ8tq2vZGBvMpI/K7HAfxQKCrrLDsEq0CMXvOYnb9O0jHx1HfOhuHpXfoBXe0BN8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/damon: unbatched full-mm TLB shootdowns in
  damon_pmdp_mkold()
- [High] mm/damon: missing Signed-off-by trailer in non-proposal commit
--

commit dfe562a6da9283361dba8da538754cf84dad5156
Author: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

> mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
>
> Hi SJ,
>
> On the hugetlb series you asked what the real impact of the TLB issue
> is [1], and the 'aging_flush' half was deferred until there is more
> data [2].  You also mentioned that similar reports mostly came from
> small test workloads on large systems.  What I measured on an ordinary
> laptop is such a case too, but with THP "small" means up to ~1 GiB
> here.
>
> TL;DR: the THP 'always' case of damon-tests' masim-record.sh (disabled
> in 93dd611) gets 0 MB where ~10 MB is expected, because the hot
> translations stay in the CPU TLB and the accessed bit is not set
> again.  A one-line change that flushes the CPU TLB for THP brings it
> back to ~12.7 MB, inside the test's range.  On this machine up to
> ~1 GiB of hot THP memory looks idle to DAMON this way (with 4 KiB
> pages, somewhere between 4 and 16 MiB).  aging_flush only flushes
> secondary MMU TLBs [3], so as far as I can read the code it would not
> change this.
>
> Setup: i7-14700HX (8 P-cores + 12 E-cores, no SMT), 31 GiB, distro
> kernel 7.3.6-11-omarchy (Arch based), unless noted.  The P-core STLB
> (CPUID leaf 0x18) has 1024 entries for 4K/2M pages plus 1024 for
> 4K/1G, so it can cover up to 8 MiB of 4 KiB pages or 2 GiB of 2 MiB
> pages.  VM runs: virtme-ng, 4 vCPUs, 4 GiB, damon/for-next
> 1ae6517ac9f7.
>
> damon-tests masim-record.sh
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
>
> Run as in the test, stairs_30secs pattern only (expected WSS ~10 MB),
> damo 3.4.8, perf 7.3.7.  Median WSS in MB:
>
>                                      THP madvise     THP always
>     range accepted by the test       9 - 11          7 - 13
>     bare metal, distro kernel        9.99 / 10.06    0.00 / 0.01
>     VM, damon/for-next               10.02 / 10.06   0.01 / 0.01
>     VM, damon/for-next + change      10.15 / 10.06   12.80 / 12.69
>
> The change (to confirm the cause, not a proposal):

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
kernel patches under the Developer's Certificate of Origin.  The commit
message is also formatted as a mailing-list report rather than a patch
description and notes that the diff is not a mergeable proposal.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index adbdba6dc6da0..41e912b68478f 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -114,7 +114,7 @@ void damon_pmdp_mkold(pmd_t *pmd, struct vm_area_stru=
ct *vma, unsigned long addr
>  		return;
> =20
>  	if (likely(pmd_present(pmdval)))
> -		young |=3D pmdp_test_and_clear_young(vma, addr, pmd);
> +		young |=3D pmdp_clear_flush_young(vma, addr, pmd);
>  	young |=3D mmu_notifier_clear_young(vma->vm_mm, addr, addr + HPAGE_PMD_=
SIZE);
>  	if (young)
>  		folio_set_young(folio);

[Severity: High]
Can calling pmdp_clear_flush_young() here cause unbatched full-mm TLB
shootdowns while holding the PMD page-table spinlock?

On x86, pmdp_clear_flush_young() calls flush_tlb_range() over
HPAGE_PMD_SIZE.  Because THP VMAs do not set VM_HUGETLB,
flush_tlb_range() passes PAGE_SHIFT as the stride and freed_tables =3D true
to flush_tlb_mm_range().

In init_flush_tlb_info(), 512 pages exceeds tlb_single_page_flush_ceiling
(33), so every young THP flush escalates to TLB_FLUSH_ALL.  With
freed_tables =3D true, __flush_tlb_multi() sends synchronous IPIs to all
CPUs in mm_cpumask(mm), including CPUs in lazy-TLB mode.

flush_tlb_mm_range() also invokes
mmu_notifier_arch_invalidate_secondary_tlbs(), invalidating IOMMU/SVA
secondary TLBs on each young THP sample even though damon_pmdp_mkold()
otherwise uses non-flushing mmu_notifier_clear_young().

Callers such as damon_mkold_pmd_entry() (every 5 ms by default) and
damon_pa_pageout() run damon_pmdp_mkold() under the PMD page-table lock.
On multi-threaded THP workloads, this causes IPI and TLB refill storms
while holding the spinlock across remote IPI round-trips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192616.3148=
64-1-bxrrosbusiness@gmail.com?part=3D1

