Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AA4B606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntJYD/Hx
Received: by kanga.kvack.org (Postfix)
	id 8D13A6B05BD; Thu, 10 Dec 2026 22:26:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8823C6B05BE; Thu, 10 Dec 2026 22:26:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BF8A6B05BF; Thu, 10 Dec 2026 22:26:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 368466B05BD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:26:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45AEAC0909
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:35 +0000 (UTC)
X-FDA: 85530264750.14.2A15594
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 79386180009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:26:33 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ntJYD/Hx";
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796959593;
	b=hx/Z+iyaktueO0dBpoDkQJN6QZXNXkvP/zUD68/ELbHMB/VtgwTMiJyQZsuGqBPQbnaB0J
	0PUNDdnOZzDt7N2I+rat47+xXDLX00mQSlYH0OE6xkB8MQ3Xa5lxBCy7tByuQ5xGD8qQCN
	03DUKHKydjM8RuxUc7gKJ9Sud+QlgL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796959593;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8pTeILoVNazovbCzjy/0201oC1BX+efApzxuP1LzaVM=;
	b=gAGKDIbE32LlWW5XPaTDo9W6UjeHHkFUUlf8L0kktL9bVlVIQLxJF3dTnVIQfZU/lBCrxU
	BHLohYFV6YUDxxvv69yuoalsobhzWCJx1ufq3mUDtyh8Dpr+dmQHjDfL0cZWyp/rnefiW6
	QYQbGQ6LimZIUXiHKt3osWtfZVlcy2A=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ntJYD/Hx";
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB44D45358;
	Fri, 11 Dec 2026 03:26:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC6F1F0092B;
	Fri, 11 Dec 2026 03:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959592;
	bh=8pTeILoVNazovbCzjy/0201oC1BX+efApzxuP1LzaVM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ntJYD/HxM3H651nxr66RCZXVbjqz4A0PlBBmQye8/zbgcO3t0ABWs8bcbPdOQ0ld5
	 2RroagNhMQwq1QVItNhTW8IwfClh4V48jOMc2SVnOUvzSXeNmfxnmiCRmtONeXWTES
	 gXFirdxt7tiv+ghpYeJ9aPYmsDO9JpaQR8h39Oz9CK/NakTO4oXplp6I9FUq/z9iGs
	 23q5e0Elz37XUcZJH6ebLPERKKZ38Z1L5qrUi5mVexqJUuCNAjPlCN676gAedUhz+e
	 wxk5nTof3fop74YqLuI9S4hdTW8+6NPRGfXLMNPT5vcMeC3rM1HBW+iHrKpnZAHSTN
	 jCbf3z+hbxefg==
Message-ID: <sashiko-outbox-262500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 16/18] arm64: Drop BBML3 requirement for HVO
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Will Deacon" <will@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Kefeng Wang" <wangkefeng.wang@huawei.com>, "Nikos Nikoleris" <nikos.nikoleris@arm.com>, "Linu
 Cherian" <linu.cherian@arm.com>, "Mark Rutland" <mark.rutland@arm.com>, "David
 Hildenbrand" <david@kernel.org>, "Ryan Roberts" <ryan.roberts@arm.com>, "Nanyong
 Sun" <sunnanyong@huawei.com>, "Yu Zhao" <yuzhao@google.com>, "Frank van der
 Linden" <fvdl@google.com>, "David Rientjes" <rientjes@google.com>, linux-mm@kvack.org
In-Reply-To: <20261210032427.1373164-17-jthoughton@google.com>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <20261210032427.1373164-17-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:26:31 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 79386180009
X-Rspamd-Server: rspam03
X-Stat-Signature: 89tkai68ipaf7g1e3sr5sohb3eqeeqti
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796959593-9369
X-HE-Meta: U2FsdGVkX19BhwDHrJoDlcNcz4xPccSnZL9yuSYL/NzZ35hfv2MKkmXCraxaI6SeFXfKVdlrPs92X+Nxj6xw+ihbo8ETWXGnr9CANwxoxk4gjsnEFGzvtH2cGKRM1Gt/SE2icvJyeJUeTJq3uIpeteGWxbowF9kNgtvT+L55q3dytcSwjgfxayTM795/fGIaM2MKVtIzN53Q5ncuwvLuKI/a0V5z9OIn6Jj3riRBs/45UA7L+FWi/ZC73EjO9dLYoB/ua6bA7Qwu5iXuZnpCSN5rzlEF5mL61ovAs9Ku+y35Tnzp1RL2zcP84AY8NFRj4XRFIpyv5aOIGa0rVIKz5dg/Q9AfbecuiRkaZIeJngjbSiATPae6kcjtONwfvPo58dwBK42GVN3G00tqssvTtc4mtU0+Vaj/gus2w0a5QgvrkX/nvFExc8Z/YBAX9fyLuDii5M3Fu5CEMq5SZ27HJ65F2Uvjdq9EwgtmPaOl1qRv2HjuF0WcFRk9eg3YjJVPN7p7soTkqvzA295WgF1I7o8d6pOyPkiqMOwp4CjolsVa24Mg2xNwm6h8ExNlw5GSitkZnhZSIRNdBB3CuvHjOUlsuD4++emaxEyYqkMtjM0P6e3LTYuVP6PPOgzY/Kh4oH44vPaNfIXGGrjCcLPRrA7NxtRFaDY2FEHmhrG4o/2ahHcPYUhPE4DvQ/qCnD74O/0jb7xcsT1YZm9ZQYMhsNW0FyIKB73qMILOsVdsQlJiNKIn2NsJsSbOwjYtwCghmhHX9wqqAuVWynznbbBOBJgcFptVok4oZpIljOaWbniKFXtzwMdkqp5dcXeuYEPfWdeBodcavKb51DdNFwNpZdXG91r8jognt1Zx8yiLP76sdnZ45isnEJ1UX42cvmBWqjYgcxO/ePVhCz+jpzz2VTX5esZ//EZiNnue5EMV3JCdB+QVMy2P0zI3X8vmVFJE82+6hv+qVCYCWW6yuoC
 Kx8GgTIr
 1lQQZD0IS2Yr8hQIUcCnQIGpC8rny65IirtZNjk23xgf+JifMK1B20xXGgSfKjpAdqdB2OkGceFAxFfUSXKvqCY0FPbIl/rlwWgrDQPnw8UVxF4SLvTZUhBRSfNpCfMpJ8tjGRaGKmZaMtpSaxHQ3+C/PS1JCjU4c8TXT0GrSiOs8TY3ryS8gdIea95pdADu4o0+6Gg7l4Kk89LtHg3A1lRF9vMURPifVRUKXKgU/huc9Snz6r/Jz8oBF5H+zfcCCvIcFPveWc3l7CxNnt+uSfMQPKNWB1gJ7Sahm8d5YufG3AASNzRaG+UNp8GLE/JrTPOrhf7wL0++XxViiQfDaVtH+EaUXjMSZeGYo2FhQZ/iudQqs9/KVlf5eKMg4tuAyr0iNa39JHWvKU9MnETjeKHxbGhe9DlmlqEMqmIRxFf/u/L3zJ5lzOp6bLAKG05QMxPP0i8nRK8sSCEIwut8pz35QR8zNJMn4tHJa1QdT0ZkC8zDoSG2GINBRiLWX83cu5hnkCIljCIkS9kJi7YehkLaMe8yX/NQBoBuj14r0Kb3dxhIPahXtpiyTy2/Uz35UF6mFLREj2J/Byer9orUp+U5zppx4tqr7okTfD246anGJ26MVsH4Qr/c2Ide3Ql66hqKmjHbl0intNz34PAmp1Yyr0LsFNjdmyC8Ur7cD88ahqYUBie4M9jmwuOpQwc6aGGd4KqqV61HgtiidZsUbJvN/oPiLnbBwfWlPzbGMcgvV3fl3IfvNEVM/3RQDUr3Pab5uwe/be7Iw0IU6LEsFNFvUtA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: vmemmap_update_pmd() broadcasts TLBIs under
  init_mm.page_table_lock
- [Medium] arm64: ARM64_HAS_BBM_THROUGH_AF retains early local scope
  without BBML3
- [Low] arm64: unconfirmed BBM-less Block(AF=3D0) to Table(AF=3D1) PMD
  transition
--

commit fe29ffd02685ede669e793508864d6f4b7a1a55e
Author: James Houghton <jthoughton@google.com>

arm64: Drop BBML3 requirement for HVO

This commit removes the cpu_supports_bbml3() check from
has_bbm_through_af() so ARM64_HAS_BBM_THROUGH_AF only requires hardware
Access Flag support for HugeTLB vmemmap optimization (HVO).

> diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeatur=
e.c
> index 5259c620c0ac8..73b5f0130b38c 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -2076,12 +2076,10 @@ static bool has_bbm_through_af(const struct arm64=
_cpu_capabilities *caps, int sc
>  	}
> =20
>  	/*
> -	 * We need BBML3 to support Block -> Table transitions without taking
> -	 * faults, and we need HW AF support to support changing the OA without
> -	 * taking faults. Both are properties of the local CPU (BBML3 support
> -	 * may only be known from its MIDR), so this is checked on every CPU.
> +	 * We need HW AF support to support changing the vmemmap mapping level
> +	 * and OA without taking faults. This is checked on every CPU.
>  	 */
> -	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
> +	return has_cpuid_feature(caps, scope);

[Severity: Medium]
Should ARM64_HAS_BBM_THROUGH_AF switch from
ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE to ARM64_CPUCAP_SYSTEM_FEATURE now
that cpu_supports_bbml3() is gone?

has_bbm_through_af() now only checks ID_AA64MMFR1_EL1.HAFDBS and boot flags,
with no per-CPU MIDR check.  With ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE,
early secondary CPUs probe it via __read_sysreg_by_encoding(), which applies
id_aa64mmfr1 overrides to the local register value without clamping.

On a heterogeneous system where CPU0 has HAFDBS >=3D 2 and an early seconda=
ry
CPU has HAFDBS =3D=3D 0 (leaving TCR_EL1.HA clear), booting with HVO and
arm64.nohaft makes has_bbm_through_af() return true on the secondary CPU
even though check_update_ftr_reg() sanitises HAFDBS to 0.

ARM64_HAS_BBM_THROUGH_AF then stays enabled, so HVO clears PTE_AF on live
vmemmap entries in vmemmap_update_pte() and vmemmap_update_pmd().  Any
access to those struct pages on that secondary CPU takes a fatal EL1 Access
Flag fault.

Using ARM64_CPUCAP_SYSTEM_FEATURE evaluates the sanitised ID_AA64MMFR1_EL1
once in setup_system_capabilities() while keeping late-CPU verification.

[Severity: Medium]
Does enabling the non-BBML3 path in vmemmap_update_pmd() create a severe
init_mm.page_table_lock contention and TLBI retry storm under load?

vmemmap_split_pmd() holds init_mm.page_table_lock across
vmemmap_update_pmd(), which on non-BBML3 CPUs loops up to 16 times clearing
PMD_SECT_AF and issuing a synchronous broadcast TLBI via
flush_tlb_kernel_range().

Because a 2MB vmemmap PMD covers 128MB of RAM, any CPU touching a struct
page in that section during the TLBI window re-sets PMD_SECT_AF and forces
retries while init_mm.page_table_lock stays held, stalling concurrent
kernel page-table allocations such as __pte_alloc_kernel().

When all 16 attempts fail and vmemmap_update_pmd() returns -EAGAIN,
hugetlb_vmemmap_optimize_folios() only breaks on -ENOMEM, so it repeats
vmemmap_split_pmd() for every remaining folio in that contended PMD across
both vmemmap_pteify_folio() and __hugetlb_vmemmap_optimize_folio().

[Severity: Low]
This question rests on an ARM64 architectural detail that could not be
confirmed from the kernel source.  On a non-BBML3 CPU with TCR_EL1.HA =3D=
=3D 1,
vmemmap_update_pmd() clears PMD_SECT_AF on a live block descriptor, flushes
a single page, and atomically replaces it with a valid table descriptor.

Since the replacement sets PMD_TABLE_AF in bit 10 via try_cmpxchg_relaxed()
without writing an invalid entry, can this Block-to-Table transition still
violate Break-Before-Make rules or race with a concurrent hardware
page-table walk and AF update on another CPU?

If so, dropping cpu_supports_bbml3() activates this path on non-BBML3
HAFDBS-capable systems and exposes them to stale 2MB block translations
alongside 4KB PTEs, TLB conflict aborts, or unpredictable translations
during HVO PMD splits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032427.1373=
164-1-jthoughton@google.com?part=3D16

