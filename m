Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0ED35606A68D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HW7FJa7V
Received: by kanga.kvack.org (Postfix)
	id 306316B06E5; Fri, 11 Dec 2026 07:02:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DDC16B06E7; Fri, 11 Dec 2026 07:02:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CC596B06E8; Fri, 11 Dec 2026 07:02:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E64E16B06E5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:02:31 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 757381C4440
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:02:31 +0000 (UTC)
X-FDA: 85531564902.16.DCFBC93
Received: from mta0.migadu.com (out-32.mta0.migadu.com [91.218.175.32])
	by imf26.hostedemail.com (Postfix) with ESMTP id A39DF140010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:02:26 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HW7FJa7V;
	spf=pass (imf26.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.32 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796990549;
	b=OwMNyYL2uK8wPH63p/Vkhzx0nree6sf48mGXcLNg0LySkJlllVbnP2JRgN1Mt2HPaGuBSh
	Dzce6fdd16w1hTng0+h+JE4LNW76OTejhIAojMwo8KJFhIFE8taOFA9szrQbobjbfK9CRD
	kByyCSdJ8gZ6oSqIzZGSRm0SaGu0nBk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796990549;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kCR+ZGwy6d5rxtGqjMhtarW6K6ESlHuPWUGx/R0kd8w=;
	b=n5KvwshTAHA004r7BetDUfjE6pIyPQ603/XspAHhphttEd9wl3R52iwf9noaQKsGGxZrz0
	8A5ff3PKUi3S4qDyq62k229fycXy+e2A/SVFCuhnc8sNLf4QkyI6ZC6lalmcMGInPX4RtF
	5lsgjbxI9wAH6+etoHbzNn6kYg3MXTU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HW7FJa7V;
	spf=pass (imf26.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.32 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=MMGolodmxtygmfPXgmdd2a3/4FOgXzZQYZy+ZAf3+kQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796990545; v=1; x=1797595345;
 b=HW7FJa7V7nb55SiVFj8uPd7hkIZ6HnxzT35jWlAw6FIEVQ4fq+l4ub5yJFTwh6/DHEBIWYWJ
 hd/ukHltPVcENPfFndhgtJMzCdNXeFuFMomo9mPE6Phc2ABRGMHwHasI6HWNxhpEIPFO/nPi+cn
 wGUQOhXNIkRPa56nMI6ANcpg=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 59f286dfda8919e0;
	Fri, 11 Dec 2026 12:02:24 +0000
X-Mizu-Trace-ID: 59f286dfda8919e0
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev>
Date: Fri, 11 Dec 2026 20:02:01 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Will Deacon <will@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>,
 Nikos Nikoleris <nikos.nikoleris@arm.com>,
 Linu Cherian <linu.cherian@arm.com>,
 Mark Rutland <mark.rutland@arm.com>,
 David Hildenbrand <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Nanyong Sun <sunnanyong@huawei.com>,
 Yu Zhao <yuzhao@google.com>,
 Frank van der Linden <fvdl@google.com>,
 David Rientjes <rientjes@google.com>,
 linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev>
To: James Houghton <jthoughton@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A39DF140010
X-Rspam-User:
X-Stat-Signature: zitm7h7d718zx7sbz7357zsxrb6kurok
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796990546-765753
X-HE-Meta: U2FsdGVkX19AGVFufkf3gUC/18Y27aWgfO5HhIMyP3/oR3MXGJAspI3znVTDZwyvPXUvN9V+585B9VcbRSeLV4HcgoWlNH8VFmgUepOKSfLLLDOQbrRnuJKRL5Ge7vCq777vP3+XC0HlS/LCnBC/btPJlawe9CWu+PRLmro18JX7xw4cKHQ90PNQUdjypFZcrjwDzEsoWMoE8E+c0T7HzzK9HTypM7x/wb/VtCgpkre4ceLyAakOziD/Rb0hk8fV1WrBij9AA5cUJbkKusKr4b4hBH0ZiPwCUz2VIRTy3tdWMmvE5GoX2IbHCAogIW20RgnnY1pufZMZ+Wrac1U6xy4A4WVJ0gHO71+Xu3IZ4Fd5763f31hAeA2B3n9C/40PstEQdkU+P4IBAFLuJAoHZddoUzLITjeqvcY07uhOs9ZfgeMY/CdUlSOFLmQLr183MmLsX0ib6nvZNgPojwx5g5ieBt1Lgo1YRxvKadW0XbQOsm3VQrkeBe5oXL7F2EytgqoA/o2ooFMZN5XE/e2O6fAVfjWVMaAfwD5X403cihj6Cegn7VvTkVfOlkOoxydKbrSug9TL+TaVFFtLp1GQ1IFh/H/bSuuVlksZjFi1eTcCRU7IKHdBxScW8fjmFgeD7nQN5sD54nnx452E6xZdmjMKFXc9WGmXnijjqLC/BNK6DZYQRIoZSyl0xImvM8LzIDCfLs28eAI1qiHrmEtacmlvKMl2Z0XvaYvzGyzxoKtCSUlowVvrB9A5i/Sti9KnEU+VPcVhljlxgHZspnblVgmG60aToLpoRgM0ZonNt4ErzCaJ7YI9gwGQh4pNUggkXlFNnTBoAzZU14L7IqpYjXbau/2NyPnOHusdNBW5H/mMavsGhtDZ5e8ns3LtuNm5Hs2LE60YvN2h2BeBwcb21FZAsle6bMlLrvGJb8M54u4jhrCELMBd5j/JCvujRz46eatKb4vanTOg9orj1oA
 xyMSj85L
 qu0jbdVQWUTYgKZBgFK1O29uxVIsQn+ZqKh4klEUl5ptK6aExWLiM8TGwJG33gT1p4xV/SBdSGTXKofmZVnGGzuGs2oNhC8W7r1mw3jvUjR8tsbgAsc14a9EpnE6D1sM4iobWBaBn6QQhzG0OjSa+L7sVaodII+wlPT8QT03Qg8I+g4iSYUHYQBCOFBtMwShdOdG9UDw6+yfNDW3oXwqbxOpyjdG9Bih0tjNoXGCYWLRlkpP86H3nr1JwvLA9Jrs4RpxBPmGIwYh7sIin9P2XZpQILbrxrw5MSRdzPrf9Yh4yJN34fY9fyWOP6uidvjP//vRhj9t7wWy6iqQR1oA4n75c2RyGbd8BKjpqF9uRB+3qlhrZ7xFHRRQ2y5AC6DiWfMVvbp9fGFJGmBEZJSpdvdmgEf68k9/KvM+fd+9mZ4DYONcfMNhtyfGFqRvZrvlRkpQKGbYKDacCuq9RQEyUL6lZ2sWcmOuOHpZCiX9DoBi87yeTDLe0a6pFMjRVSpZABhKcOim7ytNoolKZjuGMWwOcwc/jJ8fuo1ra0K4+N9XsnWoK3vrgetHzt+ctlrFvnHTGPVU4OpkatfeAEayfC5n8zAVI20KLH4QxC93O66fWw3fu/jzsvccY8g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> wrote:
>=20
>=20
>=20
>> On Dec 10, 2026, at 11:24, James Houghton <jthoughton@google.com> =
wrote:
>>=20
>> Hi everyone,
>>=20
>> This is v5 of the series to enable HVO on arm64.
>>=20
>> This version of the series is based on mm-new (fb7215802075), which =
now
>> includes Muchun's "mm: Simplify HugeTLB vmemmap optimization code" =
v2.
>>=20
>> I've uploaded the series here as well:
>> http://github.com/48ca/linux hvo-v5
>>=20
>> As with last time, the last 5 patches are optional, and I've tagged
>> them as RFC, as it's unclear if using the AF trick to do BBM-less =
block
>> -> table transitions is architecturally sound without BBML3. The =
patches
>> should be mergeable if it is in fact sound.
>>=20
>> Changes since v4:
>>=20
>> - Rebased onto Muchun's "mm: Simplify HugeTLB vmemmap optimization
>> code" v2:
>>=20
>> - Patch 5: hugetlb_vmemmap_optimizable_size() is gone, so
>>   arch_supports_vmemmap_remap() is now checked in
>>   hugetlb_vmemmap_optimizable(), and also in
>>   hugetlb_vmemmap_optimize_folio(), which no longer checks the =
hstate.
>>=20
>> - Patch 6: hugetlb_vmemmap_optimize_folios() no longer skips
>>   already-optimized folios, so this patch now skips pre-HVOed bootmem
>>   folios in both passes itself. It also checks for an empty list
>>   before checking the hstate, which is NULL for nodes without bootmem
>>   folios. (Thanks Kefeng!) The checks before taking
>>   vmemmap_remap_rwsem that Sashiko asked for on v4 are now part of
>>   mm-new.
>>=20
>> - Patches 2 and 4: flush the remapped range on error in
>> vmemmap_remap_range() even when VMEMMAP_DEFER_TLB_FLUSH is set,
>> instead of flushing in hugetlb_vmemmap_restore_folios() on any error.
>> This avoids spurious flush_tlb_all() broadcasts when restore fails
>> with -ENOMEM before modifying any PTEs. (internal Sashiko review)
>>=20
>> - Patch 3: restoring a partially optimized folio no longer splits
>> vmemmap PMDs that are still block mappings, as they cannot map the
>> shared tail page. (internal Sashiko review)
>>=20
>> - Patches 4 and 14: documented the return value and calling context =
of
>> vmemmap_update_pte() and vmemmap_update_pmd(). (internal Sashiko
>> review)
>>=20
>> - Patch 11: HVO is not supported with 36-bit VAs, where the 16G
>> memstart alignment needed for vmemmap optimization would waste half
>> of the linear region. (internal Sashiko review)
>>=20
>> - Patch 13 (selftest): enable HVO through the sysctl if it is =
disabled
>> and writable instead of skipping, don't start workers whose /proc
>> files are missing, avoid spinning in the hotplug worker when there
>> are no removable memory blocks, fall back to full dmesg if the marker
>> is missing, and add the fault injection and HVO default-on options to
>> the mm selftest config. (internal Sashiko review)
>>=20
>> - Patch 14 [RFC]: the generic vmemmap_update_pmd() is now only =
defined
>> with CONFIG_MMU, fixing the build for CONFIG_MMU=3Dn. (Sashiko)
>>=20
>> I have not changed vmemmap_update_pte() to return void, as Muchun
>> suggested; please see my reply from v2[2]. I'd appreciate any =
thoughts
>> from the arm64 folks on this.
>>=20
>> v4: =
https://lore.kernel.org/linux-mm/20261201150801.2239894-1-jthoughton@googl=
e.com/
>> v3: =
https://lore.kernel.org/linux-mm/20261122184453.2668189-1-jthoughton@googl=
e.com/
>> v2: =
https://lore.kernel.org/linux-mm/20261003002123.505555-1-jthoughton@google=
.com/
>> v1: =
https://lore.kernel.org/linux-mm/20260708031129.3503195-1-jthoughton@googl=
e.com/
>>=20
>> Claude Opus 5.5 was used while drafting this version of the series.
>> Like the last versions, it was used to draft the selftests, and in =
this
>> version, it helped address review feedback.
>>=20
>> Thanks!
>>=20
>> And now for the rest of the background of these patches, updated from
>> v4's cover letter:
>>=20
>> -- Background and Structure --
>>=20
>> This patch series uses a trick with the Access Flag on CPUs that =
support
>> hardware update of the AF to update vmemmap page table entries =
without
>> introducing a time window where CPUs accessing the vmemmap might =
fault.
>>=20
>> By avoiding faults, the HugeTLB vmemmap optimization (HVO) can be
>> implemented correctly on arm64 in a much more straightforward way =
than
>> previously attempted, most recently here[1] (please see [1] for a
>> breakdown of the other approaches attempted before).
>>=20
>> For large-memory systems that allocate most of their available memory =
to
>> HugeTLB, HVO saves a huge amount of memory (1.5% of system memory).
>>=20
>> This series has a few parts:
>> 1. Use LDCLR to clear the AF for PTEs (patch 1).
>> 2. Some preliminary HVO changes to support HVO on Arm (patches 2-7).
>> 3. arm64 changes to enable HVO (patches 8-11).
>> 4. Fault injection and a stress test (patches 12-13).
>> 5. Drop the BBML3 requirement for HVO (patches 14-18).
>>=20
>> Part 5 is optional, and whether or not the claims it makes about the =
Arm
>> memory model are accurate is not 100% clear.
>>=20
>> -- The AF trick --
>>=20
>> The trick is that translations with the AF unset cannot be cached in =
the
>> TLB (see Rule R_DWZCQ in the Arm ARM), so they can be atomically =
updated
>> without needing a full break-before-make sequence.
>>=20
>> So the PTE update sequence becomes:
>> 1. Atomically clear the AF on the existing PTE.
>> 2. Invalidate the TLB.
>> 3. cmpxchg the AF=3D0 PTE with the new PTE. If this fails, goto 1.
>>=20
>> If there is a CPU on the system that does not support hardware access
>> flag updates, clearing the AF is problematic, as those CPUs might =
fault
>> on the vmemmap usage. Therefore, HVO compatibility checks all CPUs =
for
>> HW AF updates.
>>=20
>> -- Application to HVO --
>>=20
>> HVO relies on the following page table transitions:
>> - When enabling HVO for a page, PMD block entries in the vmemmap are
>>   shattered into PMD table entries. The first vmemmap page of the
>>   folio is copied to a newly allocated page and remapped to it, and
>>   the remaining PTEs are remapped to a shared page of tail struct
>>   pages (that is, there is an OA change for every PTE).
>> - When disabling HVO for a page, the PTEs that map the shared tail
>>   page are remapped to newly reallocated pages of struct pages. The
>>   PMD block -> table transition is not undone.
>>=20
>> In part 3 of this series, I use the Access Flag trick to do the PTE
>> updates. We rely on BBML3 for the PMD block -> table transition.
>>=20
>> In part 5, I re-use the Access Flag trick to do the PMD block -> =
table
>> transition without needing BBML3. For systems that support BBML3, the
>> logic is unchanged.
>>=20
>> Because the in-place updates can fail (if the cmpxchg keeps losing =
the
>> race with hardware AF updates), HVO now handles failures at any =
point:
>> a failed optimization is rolled back, and if the rollback or a later
>> restore fails, the folio is left partially optimized (and remains =
marked
>> as such) rather than being freed with a broken vmemmap.
>>=20
>> -- Late-onlining of CPUs that do not support HW AF --
>>=20
>> HVO support is modeled as an early local CPU feature (called "BBM
>> through AF"). It is checked on every early CPU. If not all early CPUs
>> support the feature, attempts to HVO pages will fail, and the HVO =
sysctl
>> will be hidden. If it is enabled, late CPUs that do not support it =
are
>> rejected.
>>=20
>> To avoid penalizing systems that have asymmetric support for
>> BBM-through-AF (i.e., HW AF, as BBML3 cannot be mismatched),
>> BBM-through-AF will check that HVO is in fact enabled.
>>=20
>> Because BBM-through-AF needs to know if HVO will be enabled when CPU
>> features are detected, HVO cannot be dynamically enabled, hence the
>> patches that do this. (There are other ways to solve this, please see
>> v1).
>=20
> Hi James,
>=20
> I've been going through the v5 series and would like to propose a =
different
> alternative for the boot-time decision on arm64. The idea is to decide
> once, from the boot CPU, whether HVO can be used, and to let the =
existing
> section-based vmemmap optimization optimize bootmem gigantic pages =
instead
> of optimizing them later with the per-folio path.
>=20
> Current structure:
>=20
> v5 disables the section-based optimization in arm64's
> vmemmap_populate() because arch_supports_vmemmap_remap() is only known
> after the cpufeature framework is initialized, which is after the =
vmemmap
> has been populated. Bootmem gigantic pages are then optimized in
> gather_bootmem_prealloc() with the per-folio path, which requires the
> dynamic "false early, true later" hook contract and the
> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
>=20
> The BBM-through-AF capability is ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, =
so
> a boot-time secondary CPU that lacks the feature clears the capability =
and
> HVO is disabled; only CPUs onlined after the capabilities are =
finalized are
> rejected.
>=20
> Proposed alternative
>=20
> - In setup_arch(), after parse_early_param() and before
>  mm_core_init_early(), check the boot CPU's raw feature registers:
>  ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
>  whether HVO was requested with hugetlb_free_vmemmap=3D.
>=20
> - Store the result in a stable vmemmap_remap_supported flag;
>  arch_supports_vmemmap_remap() returns it.
>=20
> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the section
>  compound order and the generic section-based path maps bootmem =
gigantic
>  pages to the shared tail page while the vmemmap is being populated.
>  There is no late per-folio optimization for bootmem, so the "Optimize
>  bootmem folios that were not pre-HVOed" patch and the skip logic in
>  hugetlb_vmemmap_optimize_folios() go away.
>=20
> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot CPU
>  decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. If
>  HVO is off, or the boot CPU lacks the feature, the capability is not
>  enabled and no CPU is penalized.
>=20
> - arm64's vmemmap_populate() no longer calls
>  section_vmemmap_optimization_disable(); it is identical to the base.
>  Altmap-backed vmemmap is still disabled by the generic
>  __populate_section_memmap().
>=20
> - Device DAX does not need in-place remapping, so the hook is
>  HVO-specific and does not gate DAX's section-based optimization.
>  arm64's vmemmap_free() already drops the per-PTE references to the
>  shared tail page with __free_pages(), so the teardown works.
>=20
> Open questions
>=20
> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable when
>  HVO is enabled at boot?
>=20
>  This is the main policy question. I think rejecting the CPU is =
acceptable
>  because HVO is a boot-time opt-in, and the sysctl is read-only; the =
user
>  can boot with removing hugetlb_free_vmemmap to keep all CPUs. The =
kernel
>  should log the conflict clearly. The trade-off is explicit: current =
keeps
>  the CPU and gives up pre-HVO; this proposal keeps pre-HVO and rejects =
the
>  CPU. The benefit is that the section-based path never allocates the =
tail
>  vmemmap pages of bootmem gigantic pages (the late path allocates them =
and
>  frees them at gather time), which lowers the boot-time memory peak =
and
>  leaves more memory available for gigantic huge page reservations; it =
also
>  drops the late per-folio path and the dynamic hook.
>=20
> What is your thoughts?
>=20
> I've implemented this based on yours (LLM is really powerful :)) for =
your
> reference.
>=20
> diff --git a/arch/arm64/include/asm/cpufeature.h =
b/arch/arm64/include/asm/cpufeature.h
> index 4434bec2cbd5..9579352b6a53 100644
> --- a/arch/arm64/include/asm/cpufeature.h
> +++ b/arch/arm64/include/asm/cpufeature.h
> @@ -908,6 +908,7 @@ static inline bool system_supports_pmuv3(void)
> }
>=20
> bool cpu_supports_bbml3(void);
> +void __init vmemmap_remap_support_init(void);
>=20
> static inline bool system_supports_bbml3(void)
> {
> diff --git a/arch/arm64/include/asm/pgtable.h =
b/arch/arm64/include/asm/pgtable.h
> index b7bf3d5c0855..977ce8789244 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -1931,12 +1931,6 @@ static inline void =
clear_young_dirty_ptes(struct vm_area_struct *vma,
>=20
> #endif /* CONFIG_ARM64_CONTPTE */
>=20
> -#define arch_supports_vmemmap_remap arch_supports_vmemmap_remap
> -static inline bool arch_supports_vmemmap_remap(void)
> -{
> -       return system_supports_bbm_through_af();
> -}
> -
> #define vmemmap_update_pte vmemmap_update_pte
> static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
>                                     const pte_t pte)
> @@ -1985,6 +1979,9 @@ void vmap_pte_set_huge(pte_t *ptep, unsigned =
long addr, phys_addr_t phys,
> #define __HAVE_ARCH_VMAP_PTE_CLEAR_HUGE
> pte_t vmap_pte_clear_huge(pte_t *ptep, unsigned long addr, unsigned =
long size);
>=20
> +#define arch_supports_vmemmap_remap arch_supports_vmemmap_remap
> +bool arch_supports_vmemmap_remap(void);
> +
> #endif /* !__ASSEMBLER__ */
>=20
> #endif /* __ASM_PGTABLE_H */
> diff --git a/arch/arm64/kernel/cpufeature.c =
b/arch/arm64/kernel/cpufeature.c
> index 5259c620c0ac..11d86c9cbe82 100644
> --- a/arch/arm64/kernel/cpufeature.c
> +++ b/arch/arm64/kernel/cpufeature.c
> @@ -2041,47 +2041,54 @@ static bool has_bbml3(const struct =
arm64_cpu_capabilities *caps, int scope)
>        return cpu_supports_bbml3();
> }
>=20
> -/*
> - * Whether HVO has been requested with hugetlb_free_vmemmap=3D. This =
duplicates
> - * the parsing in mm/hugetlb_vmemmap.c, and the two must be kept in =
sync.
> - * Early parameters are parsed before the boot CPU's features are =
detected,
> - * and the HVO sysctl is read-only on arm64, so this reflects whether =
HVO is
> - * enabled for the lifetime of the system.
> - */
> +static bool cpu_supports_bbm_through_af(void)
> +{
> +       static const struct arm64_cpu_capabilities caps =3D {
> +               ARM64_CPUID_FIELDS(ID_AA64MMFR1_EL1, HAFDBS, AF)
> +       };
> +
> +       /* The kernel only enables HW AF updates with =
CONFIG_ARM64_HW_AFDBM. */
> +       if (!IS_ENABLED(CONFIG_ARM64_HW_AFDBM))
> +               return false;
> +
> +       return cpu_supports_bbml3() && has_cpuid_feature(&caps, =
SCOPE_BOOT_CPU);
> +}
> +
> +static bool vmemmap_remap_supported __ro_after_init;
> +
> +bool arch_supports_vmemmap_remap(void)
> +{
> +       return vmemmap_remap_supported;
> +}
> +
> +#ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
> static bool hvo_requested __ro_after_init =3D
>        IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
>=20
> -#ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
> static int __init hvo_requested_param(char *buf)
> {
>        return kstrtobool(buf, &hvo_requested);
> }
> early_param("hugetlb_free_vmemmap", hvo_requested_param);
> +
> +void __init vmemmap_remap_support_init(void)
> +{
> +       /* Only valid if HVO cannot be enabled later via the sysctl. =
*/
> +       =
BUILD_BUG_ON(!IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_R=
O));
> +
> +       vmemmap_remap_supported =3D hvo_requested && =
cpu_supports_bbm_through_af();
> +}
> +#else
> +void __init vmemmap_remap_support_init(void) {}
> #endif
>=20
> static bool has_bbm_through_af(const struct arm64_cpu_capabilities =
*caps, int scope)
> {
> -       /* The kernel only enables HW AF updates with =
CONFIG_ARM64_HW_AFDBM. */
> -       if (!IS_ENABLED(CONFIG_ARM64_HW_AFDBM))
> -               return false;
> -
>        /*
>         * BBM-through-AF is only needed for HVO. If HVO is not in use, =
don't
>         * penalize systems with mismatched support.
>         */
> -       if (!hvo_requested) {
> -               /* Only valid if HVO cannot be enabled later via the =
sysctl. */
> -               =
BUILD_BUG_ON(!IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_R=
O));
> -               return false;
> -       }
> -
> -       /*
> -        * We need BBML3 to support Block -> Table transitions without =
taking
> -        * faults, and we need HW AF support to support changing the =
OA without
> -        * taking faults. Both are properties of the local CPU (BBML3 =
support
> -        * may only be known from its MIDR), so this is checked on =
every CPU.
> -        */
> -       return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
> +       return arch_supports_vmemmap_remap() && =
cpu_supports_bbm_through_af();
> }
>=20
> static void cpu_enable_pan(const struct arm64_cpu_capabilities =
*__unused)
> @@ -3008,7 +3015,7 @@ static const struct arm64_cpu_capabilities =
arm64_features[] =3D {
>        {
>                .desc =3D "BBM-less TTD updates via Access Flag",
>                .capability =3D ARM64_HAS_BBM_THROUGH_AF,
> -               .type =3D ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE,
> +               .type =3D ARM64_CPUCAP_BOOT_CPU_FEATURE,
>                .matches =3D has_bbm_through_af,
>                ARM64_CPUID_FIELDS(ID_AA64MMFR1_EL1, HAFDBS, AF)
>        },
> diff --git a/arch/arm64/kernel/setup.c b/arch/arm64/kernel/setup.c
> index a707deba6ae7..0470443cb12e 100644
> --- a/arch/arm64/kernel/setup.c
> +++ b/arch/arm64/kernel/setup.c
> @@ -298,6 +298,8 @@ void __init __no_sanitize_address setup_arch(char =
**cmdline_p)
>        jump_label_init();
>        parse_early_param();
>=20
> +       vmemmap_remap_support_init();
> +
>        dynamic_scs_init();
>=20
>        /*
> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index ac89c8438df7..a61464cf7367 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -30,7 +30,6 @@
> #include <linux/mm_inline.h>
> #include <linux/pagewalk.h>
> #include <linux/stop_machine.h>
> -#include <linux/vmemmap-optimization.h>
>=20
> #include <asm/barrier.h>
> #include <asm/cputype.h>
> @@ -1844,14 +1843,6 @@ int __meminit vmemmap_populate(unsigned long =
start, unsigned long end, int node,
>        /* [start, end] should be within one section */
>        WARN_ON_ONCE(end - start > PAGES_PER_SECTION * sizeof(struct =
page));
>=20
> -       /*
> -        * Whether HVO is supported is only known once the system-wide =
CPU
> -        * features have been finalized, which is after the vmemmap =
has been
> -        * populated, so the section-based vmemmap optimization is not
> -        * supported. Boot-time HugeTLB folios are optimized later =
instead.
> -        */
> -       section_vmemmap_optimization_disable(start, end);
> -
>        if (!IS_ENABLED(CONFIG_ARM64_4K_PAGES) ||
>            (end - start < PAGES_PER_SECTION * sizeof(struct page)))
>                return vmemmap_populate_basepages(start, end, node, =
altmap);
> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
> index 4ecb3c358c98..2174554aa2b6 100644
> --- a/include/linux/pgtable.h
> +++ b/include/linux/pgtable.h
> @@ -491,9 +491,9 @@ static inline int vmemmap_update_pte(unsigned long =
addr, pte_t *ptep,
>  *
>  * Vmemmap optimizations, such as the HugeTLB vmemmap optimization =
(HVO),
>  * remap vmemmap page table entries while they are in use. =
Architectures that
> - * can only do this under certain runtime conditions may override
> - * this hook. It may return false early during boot and true later. =
Once
> - * it becomes true, it must not start returning false.
> + * can only do this under certain runtime conditions may override =
this hook.
> + * The result must be stable once the architecture has decided =
whether HVO can
> + * be used at boot.
>  */
> static inline bool arch_supports_vmemmap_remap(void)
> {
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 27e22a7fdde5..a0f25fbb1a74 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -3442,13 +3442,6 @@ static void __init =
prep_and_add_bootmem_folios(struct hstate *h,
>        unsigned long flags;
>        struct folio *folio, *tmp_f;
>=20
> -       /*
> -        * Some architectures do not support section-based vmemmap =
optimization,
> -        * so their bootmem folios should be optimized here with =
folio-based
> -        * optimization.
> -        */
> -       hugetlb_vmemmap_optimize_folios(h, folio_list);
> -
>        list_for_each_entry_safe(folio, tmp_f, folio_list, lru) {
>                /* Subdivide locks to achieve better parallel =
performance */
>                spin_lock_irqsave(&hugetlb_lock, flags);
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 7c43af7d1ec5..caed0611098b 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -587,31 +587,21 @@ void hugetlb_vmemmap_optimize_folio(struct folio =
*folio)
> void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct =
list_head *folio_list)
> {
>        struct folio *folio;
> -       unsigned long nr_to_optimize =3D 0;
>        LIST_HEAD(vmemmap_pages);
>        unsigned long flags =3D VMEMMAP_DEFER_TLB_FLUSH;
>=20
>        if (!READ_ONCE(vmemmap_optimize_enabled))
>                return;
>=20
> -       /* @h is NULL if there are no bootmem folios on a node. */
> -       if (list_empty(folio_list))
> +       if (!hugetlb_vmemmap_optimizable(h))
>                return;
>=20
> -       if (!hugetlb_vmemmap_optimizable(h))
> +       if (list_empty(folio_list))
>                return;
>=20
>        down_write(&vmemmap_remap_rwsem);
>        list_for_each_entry(folio, folio_list, lru) {
> -               int ret;
> -
> -               /* Bootmem folios may already be optimized. */
> -               if (folio_test_hugetlb_vmemmap_optimized(folio))
> -                       continue;
> -
> -               nr_to_optimize++;
> -
> -               ret =3D vmemmap_pteify_folio(folio, flags);
> +               int ret =3D vmemmap_pteify_folio(folio, flags);
>=20
>                /*
>                 * Splitting the PMD requires allocating a page, thus =
let's fail
> @@ -623,20 +613,12 @@ void hugetlb_vmemmap_optimize_folios(struct =
hstate *h, struct list_head *folio_l
>                        break;
>        }
>=20
> -       if (!nr_to_optimize) {
> -               up_write(&vmemmap_remap_rwsem);
> -               return;
> -       }
> -
>        flush_tlb_all();
>        downgrade_write(&vmemmap_remap_rwsem);
>=20
>        list_for_each_entry(folio, folio_list, lru) {
>                int ret;
>=20
> -               if (folio_test_hugetlb_vmemmap_optimized(folio))
> -                       continue;
> -
>                ret =3D __hugetlb_vmemmap_optimize_folio(folio, =
&vmemmap_pages, flags);
>=20
>                /*
> @@ -665,6 +647,9 @@ void __init =
hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned in
>        if (!READ_ONCE(vmemmap_optimize_enabled))
>                return;
>=20
> +       if (!arch_supports_vmemmap_remap())
> +               return;
> +
>        section_set_compound_order_range(pfn, 1UL << order, order);
> }

If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON =
unavailable
on architectures that select =
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, the
policy handling becomes simpler: HVO can then only be enabled explicitly =
with
hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set the =
vmemmap-remap
support flag directly from the parsed value and the boot CPU's raw =
feature
registers, without a separate init step after parse_early_param(). That =
also
makes the CPU-rejection policy an explicit opt-in: it only applies when =
the
user has asked for HVO.

This seems like a natural fit for the boot-time-only model; I'd be =
interested in
whether you think it's worth folding into the series.

The following code snippet is modified based on the code snippet above =
(Note
here: vmemmap_remap_supported_init() always returns 0. That way, you can
eliminate the double warning issue when the user passes invalid =
parameters).

diff --git a/arch/arm64/include/asm/cpufeature.h =
b/arch/arm64/include/asm/cpufeature.h
index 9579352b6a53..4434bec2cbd5 100644
--- a/arch/arm64/include/asm/cpufeature.h
+++ b/arch/arm64/include/asm/cpufeature.h
@@ -908,7 +908,6 @@ static inline bool system_supports_pmuv3(void)
 }

 bool cpu_supports_bbml3(void);
-void __init vmemmap_remap_support_init(void);

 static inline bool system_supports_bbml3(void)
 {
diff --git a/arch/arm64/kernel/cpufeature.c =
b/arch/arm64/kernel/cpufeature.c
index 11d86c9cbe82..f0f4c4e01f31 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2062,24 +2062,17 @@ bool arch_supports_vmemmap_remap(void)
 }

 #ifdef CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP
-static bool hvo_requested __ro_after_init =3D
-       IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
-
-static int __init hvo_requested_param(char *buf)
-{
-       return kstrtobool(buf, &hvo_requested);
-}
-early_param("hugetlb_free_vmemmap", hvo_requested_param);
-
-void __init vmemmap_remap_support_init(void)
+static int __init vmemmap_remap_supported_init(char *buf)
 {
-       /* Only valid if HVO cannot be enabled later via the sysctl. */
+       /* HVO enablement must not change after boot. */
        =
BUILD_BUG_ON(!IS_ENABLED(CONFIG_ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_R=
O));

-       vmemmap_remap_supported =3D hvo_requested && =
cpu_supports_bbm_through_af();
+       if (!kstrtobool(buf, &vmemmap_remap_supported) && =
vmemmap_remap_supported)
+               vmemmap_remap_supported =3D =
cpu_supports_bbm_through_af();
+
+       return 0;
 }
-#else
-void __init vmemmap_remap_support_init(void) {}
+early_param("hugetlb_free_vmemmap", vmemmap_remap_supported_init);
 #endif

 static bool has_bbm_through_af(const struct arm64_cpu_capabilities =
*caps, int scope)
diff --git a/arch/arm64/kernel/setup.c b/arch/arm64/kernel/setup.c
index 0470443cb12e..a707deba6ae7 100644
--- a/arch/arm64/kernel/setup.c
+++ b/arch/arm64/kernel/setup.c
@@ -298,8 +298,6 @@ void __init __no_sanitize_address setup_arch(char =
**cmdline_p)
        jump_label_init();
        parse_early_param();

-       vmemmap_remap_support_init();
-
        dynamic_scs_init();

        /*
diff --git a/fs/Kconfig b/fs/Kconfig
index 0c1a436280f8..9023f1cd5414 100644
--- a/fs/Kconfig
+++ b/fs/Kconfig
@@ -264,6 +264,7 @@ config HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON
        bool "HugeTLB Vmemmap Optimization (HVO) defaults to on"
        default n
        depends on HUGETLB_PAGE_OPTIMIZE_VMEMMAP
+       depends on !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO
        help
          The HugeTLB Vmemmap Optimization (HVO) defaults to off. Say Y =
here to
          enable HVO by default. It can be disabled via =
hugetlb_free_vmemmap=3Doff

>=20
>=20
> Thanks,
> Muchun
>=20
>>=20
>> -- Litmus test --
>>=20
>> The following Herd litmus test demonstrates the PTE update routine:
>>=20
>> AArch64 TTDFaultlessUpdate
>> Variant=3Dvmsa
>> TTHM=3DHA
>> {
>>  uint64_t x=3D1;
>>  uint64_t y=3D2;
>>  [PTE(x)]=3D(oa:PA(x), af:1);
>>  0:X0=3DPTE(x); 1:X0=3DPTE(x);
>>  0:X1=3Dx; 1:X1=3Dx;
>>  pteval_t 0:X2=3D(oa:PA(x), af:0);
>>  pteval_t 0:X3=3D(oa:PA(y), af:1);
>> }
>>  P0                | P1             ;
>>  LDR X4,[X0]       | L0:            ;
>>  MOV X5,X4         | LDR X2,[X1]    ;
>>  CAS X4,X2,[X0]    |                ;
>>  DSB ISHST         |                ;
>>  LSR X9,X1,#12     |                ;
>>  TLBI VAALE1IS,X9  |                ;
>>  DSB ISH           |                ;
>>  ISB               |                ;
>>  CAS X2,X3,[X0]    |                ;
>> exists
>>   0:X5=3D0:X4 /\ (* First CAS must succeed *)
>>   (fault(P1:L0) \/ ~(1:X2=3D2 \/ 1:X2=3D1))
>>=20
>> (* This test should not contain "Warning-BBM-expected". *)
>>=20
>> -- Testing --
>>=20
>> I've tested this series with the included selftest, which stresses
>> the optimization, unoptimizing, and failure cases.
>>=20
>> [1] =
https://lore.kernel.org/linux-arm-kernel/20241107202033.2721681-1-yuzhao@g=
oogle.com/
>> [2] =
https://lore.kernel.org/linux-mm/CADrL8HWNaurYHGnpvC9qwr6bVU74YhhucCuhoVYc=
vqmSX+R6+Q@mail.gmail.com/
>>=20
>> James Houghton (18):
>> arm64/pgtable: Clear AF with LDCLR on supported systems
>> hugetlb_vmemmap: Always flush TLB if needed upon PTE remapping
>> hugetlb_vmemmap: Leave pages partially HVOed upon restore failure
>> hugetlb_vmemmap: Use vmemmap_update_pte to update in-use PTEs
>> hugetlb_vmemmap: Allow architectures to dynamically disallow HVO
>> hugetlb: Optimize bootmem folios that were not pre-HVOed
>> hugetlb_vmemmap: Allow architectures to make HVO enablement boot-time
>>   only
>> arm64: Add bbm_through_af capability
>> arm64: Implement vmemmap_update_pte using the AF trick
>> arm64/mm: Align vmemmap to maximal folio size
>> arm64: Support hugetlb vmemmap optimization
>> hugetlb_vmemmap: Add fault injection for in-place vmemmap PTE updates
>> selftests/mm: Add HugeTLB vmemmap optimization stress test
>> hugetlb_vmemmap: Use vmemmap_update_pmd for replacing in-use PMDs
>> arm64: Implement vmemmap_update_pmd using AF trick
>> arm64: Drop BBML3 requirement for HVO
>> hugetlb_vmemmap: Add fault injection for in-place vmemmap PMD splits
>> selftests/mm: Add HVO pmd-split fault injection tests
>>=20
>> .../admin-guide/kernel-parameters.txt         |   2 +
>> Documentation/admin-guide/sysctl/vm.rst       |   3 +
>> .../fault-injection/fault-injection.rst       |   8 +
>> arch/arm64/Kconfig                            |   2 +
>> arch/arm64/include/asm/cpufeature.h           |   5 +
>> arch/arm64/include/asm/pgalloc.h              |  61 +++
>> arch/arm64/include/asm/pgtable.h              |  74 +++-
>> arch/arm64/kernel/cpufeature.c                |  48 ++
>> arch/arm64/mm/init.c                          |  18 +-
>> arch/arm64/mm/mmu.c                           |   9 +
>> arch/arm64/tools/cpucaps                      |   1 +
>> fs/Kconfig                                    |   3 +-
>> include/linux/pgalloc.h                       |  27 ++
>> include/linux/pgtable.h                       |  43 ++
>> lib/Kconfig.debug                             |   9 +
>> mm/Kconfig                                    |   7 +
>> mm/hugetlb.c                                  |   7 +
>> mm/hugetlb_vmemmap.c                          | 191 ++++++--
>> mm/hugetlb_vmemmap.h                          |   3 +
>> tools/testing/selftests/mm/Makefile           |   2 +
>> tools/testing/selftests/mm/config             |   4 +
>> .../selftests/mm/hugetlb_vmemmap_stress.sh    | 412 =
++++++++++++++++++
>> .../selftests/mm/ksft_hugetlb_vmemmap.sh      |   4 +
>> tools/testing/selftests/mm/run_vmtests.sh     |   4 +
>> 24 files changed, 906 insertions(+), 41 deletions(-)
>> create mode 100755 =
tools/testing/selftests/mm/hugetlb_vmemmap_stress.sh
>> create mode 100755 tools/testing/selftests/mm/ksft_hugetlb_vmemmap.sh
>>=20
>>=20
>> base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
>> --=20
>> 2.56.1.987.g2ec0ab4260-goog
>>=20
>=20


