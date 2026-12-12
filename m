Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DF93606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 04:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J6i5HgLm
Received: by kanga.kvack.org (Postfix)
	id 173D16B05B2; Fri, 11 Dec 2026 23:45:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14B006B05B3; Fri, 11 Dec 2026 23:45:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 039A96B05B4; Fri, 11 Dec 2026 23:45:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C16896B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 23:45:42 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 284D8A89DE
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:45:42 +0000 (UTC)
X-FDA: 85534092924.16.8FFE3BA
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	by imf11.hostedemail.com (Postfix) with ESMTP id 0350F40002
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:45:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=J6i5HgLm;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797050740;
	b=thphJuRSSqdX/8NSwoov1nCipcAv4NxgVJbDdcxalbwV4WgsYok6G3QHAu6uXIRELTr1vk
	gcR2eAgdUjE07BkTN+q3qiFgw47rX4Z+LKi30yEK2Xgq6fq1OMQZkaXZC2gjWzIAxR//Y+
	jsAMmXppvMVPsMngJEMtqNaXnNN3cKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797050740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cmlTYDv5RLRev9xocffA16sQIg362+tMIZdiBOA13y0=;
	b=o+2eHWAcpKOM1Jgo+Ha8HXC6RA9P+98mKZGifT72LPF4Ysxv365gQlVUTn9kSemcLWwJ2B
	Id0oFhGUrVISK2M5+B7LgtkWAIXQk8KY9zoNTU8OKYmTUuY0DQgU+LG3cGgNkY7mQSHGmi
	BwouVSYv2L5dW29Vy8Vb+f1+bjkvaLc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=J6i5HgLm;
	spf=pass (imf11.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.151 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cmlTYDv5RLRev9xocffA16sQIg362+tMIZdiBOA13y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797050737; v=1; x=1797655537;
 b=J6i5HgLmLBVOQMqTGnXgtqTcAnpH7fPz9pLzOWQOtxWcOr151NfssfsbbIM/pQQvpWYXXcmR
 Ym6mXiEGhh6R1cA7hpWNnf2NVKSzz+c5VX564xzyZoh2CA1I92RV8ypsejhTJN67UYWAre9zUDw
 8Jg07+ROg5emZeCnKWNjwRtQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 778cb816d2e515f7;
	Sat, 12 Dec 2026 04:45:32 +0000
X-Mizu-Trace-ID: 778cb816d2e515f7
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
Date: Sat, 12 Dec 2026 12:45:15 +0800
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
Message-Id: <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev>
 <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
 <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
To: James Houghton <jthoughton@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0350F40002
X-Rspam-User:
X-Stat-Signature: p6y491mbd9tugbs1ms3bc3ifg783xup9
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797050739-564222
X-HE-Meta: U2FsdGVkX1/4X0XHxkmaJe8uw2n9Gzjj222CtQrH3UzsPQ36JLKImToyGCIEn0y/jToFltx32OKOfqAEBDtod/OBHlORuRDnMPiNEuiF4Jn/u+4tzYT7zdFnSjLjjAIKQRrTS7Iir93GS5DME+TyKeV0MKyBwZMIiyVQQNnwsWipgOGZTdliP7PYAZzBwc3vnajAtI8iRmSCGf2BTwMk7zYZgkz8CD/MXzkPscJ/LXMev3nNqRoKIR9H9mCkXg6JwZfbkMkfaMm3kyswqcqZhxHQx8lafTIU9j3DmjI8IbOh1HmoDLPSXpxetM4Je8ZvxWTnUnLKhU1Wx7CkjkVVMWtC7amZEdK6P21XGnAPNdkwNgfoo5S1aAdVamC0L9NRVELU3rLlLNb/WfUB/xgDX069c8caZqMuuL9GGYCMdu2NVB1YKnd7SoXPt3ghWa+Y8Z5LkThsvvrYnKZh75sZz4aT+TgdpaiV+4rU5osu74uoyqbP7jLmcFOgr/FdaSA9aIZxSESgOYV2L6PEHtchqgiD1JuFopoFDW+KasV8xJoIKb3OzRlYChXbJZ3pQrCfVH3JR4JekGvBl5WOM7lLo8v2mIdNwIFBzbbRXigwAPr0xNol5Y0slNs/N3uVmHrDpcyNI9+gvGTBzQfwZh/zsWVQ8gKZZz/tmsctzvTwKYwbWa+PA8XVfn3jQqDV8DOzJKVWM/BkonWw9njOrQs/nvWRc2h9oPHUx7Fv5DGo4Q2dhh6fl1+YIpGeLBdmBE2o22drMrz0fmVdCvQGs9EURWtmXefoTnucpHDZv3jTVh+7o1yhNEm832oezYXPAedy65rDS4BUnn5EBjC1D215UY9JIgZHS8hrdo1NTnmLhcvp280AQwBj2tH46TZkrFGxeWXIiCzvcg3jo9f4Hgg8CkNXbJXhr8LYluOHUM9UwaDJB6E3gcqvIOGio31dSgKIYwbWDVojjUrUwPs0hnE
 DTzPD+yA
 WDsdQT3s2+5DukyKkK/wFHrCEzyNCGz4GwV/xmXqBbBemglhin9C8NAVxOZzJkH5KIaj4zvOO2NH6Ak62LHCUJ2v5w8hASJQtBVTkFiRGAR4mAM5K++gu9GPVbrjbUlX1gjqmDPvXivSSHwCAGbmw3lDGiSkAUhwUA6q2pRsJJ65ZhaM4ltOMP9wOGdul4gS9iWBVDRitxR9jXC0+OhG3UYnYbEJFDpxaYA4q+e5N9keb0vmM58M+4Kmi07SrCKumx8DhIQbBaiM99rGMnAT5xwh0G1ePV2gsndnLVOMq0nkLhf97a0xqLJcjqjGV2AIzFv+hVmVUvHmLk/14cCeMpzuuiX7ehQHNEM+7PbGTdW/ZdD+rIEJjyDqPq7tup0pEDsl31qMr+iMMCd7rPRt7oLVeDQBOv97//McgPa/+OCuuGQHaSvf7F1Y453BCbsmXvmoxeBJ7K6YanmRkUWI28gQWKCxO7KAyG2g17hgBa56yHnvcXSWgRVRdBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 12, 2026, at 00:16, James Houghton <jthoughton@google.com> =
wrote:
>=20
> On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song =
<muchun.song@linux.dev> wrote:
>>> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> =
wrote:
>>> Hi James,
>>>=20
>>> I've been going through the v5 series and would like to propose a =
different
>>> alternative for the boot-time decision on arm64. The idea is to =
decide
>>> once, from the boot CPU, whether HVO can be used, and to let the =
existing
>>> section-based vmemmap optimization optimize bootmem gigantic pages =
instead
>>> of optimizing them later with the per-folio path.
>>>=20
>>> Current structure:
>>>=20
>>> v5 disables the section-based optimization in arm64's
>>> vmemmap_populate() because arch_supports_vmemmap_remap() is only =
known
>>> after the cpufeature framework is initialized, which is after the =
vmemmap
>>> has been populated. Bootmem gigantic pages are then optimized in
>>> gather_bootmem_prealloc() with the per-folio path, which requires =
the
>>> dynamic "false early, true later" hook contract and the
>>> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
>>>=20
>>> The BBM-through-AF capability is =
ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, so
>>> a boot-time secondary CPU that lacks the feature clears the =
capability and
>>> HVO is disabled; only CPUs onlined after the capabilities are =
finalized are
>>> rejected.
>>>=20
>>> Proposed alternative
>>>=20
>>> - In setup_arch(), after parse_early_param() and before
>>> mm_core_init_early(), check the boot CPU's raw feature registers:
>>> ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
>>> whether HVO was requested with hugetlb_free_vmemmap=3D.
>>>=20
>>> - Store the result in a stable vmemmap_remap_supported flag;
>>> arch_supports_vmemmap_remap() returns it.
>>>=20
>>> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the =
section
>>> compound order and the generic section-based path maps bootmem =
gigantic
>>> pages to the shared tail page while the vmemmap is being populated.
>>> There is no late per-folio optimization for bootmem, so the =
"Optimize
>>> bootmem folios that were not pre-HVOed" patch and the skip logic in
>>> hugetlb_vmemmap_optimize_folios() go away.
>>>=20
>>> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot =
CPU
>>> decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. =
If
>>> HVO is off, or the boot CPU lacks the feature, the capability is not
>>> enabled and no CPU is penalized.
>>>=20
>>> - arm64's vmemmap_populate() no longer calls
>>> section_vmemmap_optimization_disable(); it is identical to the base.
>>> Altmap-backed vmemmap is still disabled by the generic
>>> __populate_section_memmap().
>>>=20
>>> - Device DAX does not need in-place remapping, so the hook is
>>> HVO-specific and does not gate DAX's section-based optimization.
>>> arm64's vmemmap_free() already drops the per-PTE references to the
>>> shared tail page with __free_pages(), so the teardown works.
>>>=20
>>> Open questions
>>>=20
>>> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable =
when
>>> HVO is enabled at boot?
>>>=20
>>> This is the main policy question. I think rejecting the CPU is =
acceptable
>>> because HVO is a boot-time opt-in, and the sysctl is read-only; the =
user
>>> can boot with removing hugetlb_free_vmemmap to keep all CPUs. The =
kernel
>>> should log the conflict clearly. The trade-off is explicit: current =
keeps
>>> the CPU and gives up pre-HVO; this proposal keeps pre-HVO and =
rejects the
>>> CPU. The benefit is that the section-based path never allocates the =
tail
>>> vmemmap pages of bootmem gigantic pages (the late path allocates =
them and
>>> frees them at gather time), which lowers the boot-time memory peak =
and
>>> leaves more memory available for gigantic huge page reservations; it =
also
>>> drops the late per-folio path and the dynamic hook.
>>>=20
>>> What is your thoughts?
>=20
> Muchun, thank you!! I really like this suggestion. I've applied your
> diff (with a few tweaks).
>=20
>> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON =
unavailable
>> on architectures that select =
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, the
>> policy handling becomes simpler: HVO can then only be enabled =
explicitly with
>> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set =
the vmemmap-remap
>> support flag directly from the parsed value and the boot CPU's raw =
feature
>> registers, without a separate init step after parse_early_param(). =
That also
>> makes the CPU-rejection policy an explicit opt-in: it only applies =
when the
>> user has asked for HVO.
>>=20
>> This seems like a natural fit for the boot-time-only model; I'd be =
interested in
>> whether you think it's worth folding into the series.
>=20
> Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
> me/Google to enable this in our production fleet (where we know there
> won't be mismatched HW AF support) this way.

We still need to configure the number of hugepages via the command line, =
right?
Why can't we just add hugetlb_free_vmemmap=3Don to enable HVO while =
we're at it?
DEFAULT_ON only saves that one token.

Moreover, regarding DEFAULT_ON: I don't think most distributions will =
enable it.
Since it only makes sense when the user already knows the hardware =
supports HW AF,
DEFAULT_ON seems tailored for customized/private kernels rather than =
general-purpose
distribution kernels.

>=20
> How about this: I'll make DEFAULT_ON `depends on
> !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a small
> comment). Does that sound reasonable to you?

Therefore, I'm not convinced this change is beneficial.

Thanks,
Muchun

>=20
> James


