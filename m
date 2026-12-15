Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B84CE606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hbUYHu+H
Received: by kanga.kvack.org (Postfix)
	id A2C446B05B2; Tue, 15 Dec 2026 01:17:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DE2E6B05B3; Tue, 15 Dec 2026 01:17:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A5306B05B4; Tue, 15 Dec 2026 01:17:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5A77B6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:17:09 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ACA14C0E27
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:17:08 +0000 (UTC)
X-FDA: 85545209736.26.7D2DA8D
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7B40820005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:17:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hbUYHu+H;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.215 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797315427;
	b=C8Iy9NTCkULxdy3eBaehfoEKTol8O+W9RXf7h+qw49CcgzcmWpW6BB1ARTCv2KfIHo7RYv
	mQ5weIBEnJpGFxLiMGng2QxRaSSqInX4aXz29kOWzDNJU/f3v8REZAuh5hDx8dANe3+o7o
	YxNscIGjacY8SiQWVHyKsn5+WIXJW44=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797315427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=43nBZIsN1ZTHRfLcyZd8JuQ67AyfJ78p0hblBGGjsN0=;
	b=IvpTEOZ+ChnOrqFzx4dkS1n+BWba1K0ETTzi/042k6jClgqZWnDqgyMbGaumlvYw9RXj14
	NQDBLKgn6NotIyul4FopYeg7ix3qx95Eeyo7/Hg7E48s/+09xW1gTQpgB9uQN08v48FBEP
	Y1Oi/yioerj04P7pTEnWdq3W+J3duXw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hbUYHu+H;
	spf=pass (imf03.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.215 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=43nBZIsN1ZTHRfLcyZd8JuQ67AyfJ78p0hblBGGjsN0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797315422; v=1; x=1797920222;
 b=hbUYHu+H9FQ+6ereg0vvVVqCILjbpPBr/orzlR3jykGNMdkijq3JgA4RL+7TfmdMYbEeF80K
 gRvhXwiLFbt6vb3x0klkSZEOl9c3pQLz/6DR6hUDdUzYxmNyEbMpbWXNQ75ZWZdJH/z6m2suqD+
 AQD4ZY0frJGpT43PXLCzORVo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 760f51d0004b8bf3;
	Tue, 15 Dec 2026 06:17:01 +0000
X-Mizu-Trace-ID: 760f51d0004b8bf3
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v5 00/18] Another attempt at HVO support on arm64
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
Date: Tue, 15 Dec 2026 14:16:47 +0800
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
Message-Id: <80ECD6C5-1B8F-4E4D-B83B-4118444A80D5@linux.dev>
References: <20261210032427.1373164-1-jthoughton@google.com>
 <92036D1B-FCE1-4DDC-A775-50CFD9831899@linux.dev>
 <1EA16D12-B744-401A-9DEF-20FD36B8CF53@linux.dev>
 <CADrL8HWK=tHZqZb034eOYas4DEV+PRczeW0bZN2thgg262GcUQ@mail.gmail.com>
 <AD346DF6-403E-42EB-A4ED-1AB11DD5C182@linux.dev>
 <CADrL8HWV5TnZEa8BDNKS5eU-Frx8Wm+dO6iHCp2+LRTA=K+KpQ@mail.gmail.com>
To: James Houghton <jthoughton@google.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7B40820005
X-Rspam-User:
X-Stat-Signature: x8dngssjphgg47qb59omq4kxq4ikur6m
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797315426-214465
X-HE-Meta: U2FsdGVkX1+ViBssMUG/akxeu44ekG7cdm4O19bk9TK/dXX7wEbh23h2dfLhOV/6L4r5o5Et99W02/qrSOcd4invux+gVuGkQimKgFxS7cW+vyqxJ1PhYXZYgvuLKWbuvRLm0TBm4gBzuARGjf2GeJVPzJTodiN8mKszco9/p2jFQcSiifGELJpfHMplcfA6j3QTLi4wjvNH+qL67cXqOjMA4fhU3EQGYS/9xtip4yYpCa8aftvXTiAr0iPn5zq8ThuNzSmyxgoxRKDgoW1iIx0y6RGlu3pZCcMpbRRUVfDKBOcbSux7TPGJ7aopcBXqP50qVfgDodOafggEFzRn0i2UyRX5ye9rXWRvBvU4I96lJebtmCvElO6btVyU/LjZEZntf2Ywwo3LBvS+iOIoYzo/vTWbkEcOszomFXV7pu4+IQa9u5BqxXOj1tu/fUah2WKJKpX6Kzd7zeO3nrIHImufxMueJiIl2hJ0Hahc+cLlU0MEIX5N7+ziHkBQwf2+dQ+CHmIZMQrTK0zG/8RqtCvsnPX57hyyQ1grNy/vtxvvetI8F7WAtWaRxLwujuUV6oHRcz3mdP5drEawA6ghtAbchc9NLfzplYWch0lUlYYRpj0bN5XtvgTsDi4HAWvplh6dsQ9ueDmXhtdV2AoBl+XiN1yYKcQChdVheqZsRBNQ5Eo98I+0RI0wNlHDYnZTAe7t+xe2X0Cdp/2yhdkFGsENnIe1Y46rdqpXQ2WgaC4FIArFgj/99q+S1cANEWqDAMlFyALwXCz736Rl8ulZLHeRlhhtUYWzjYoLtIPhLa3zSWJvDmINO26Z2zwb88rlOiauN7fjffiBBru8lQ6l+BiNem6/73nP2cH9gHvFYU3DBGVLeHtBhaJGNzRLN35EWsmDHIKhd6RHU5l470sLOax+yS41EQjCYEm434vwHj6TNb5C+2LQxPVoMd8uWl4EzmsQWFtYx/m20LSxe9k
 F0pt1OK+
 WNnWzdyxyniIfeFpcQACewjzbuB9lZVu1+bqrGn53jrYZ0udHsS5FVr1sCFnuj0v5T7E5QaomMHOZ5Evxgi0HogQsIN1PSGMKbIaE+72tLTcbW8XHvL+QbwHxM+erbtL7IKjx5mUTcm8z8jfED3AYQEunrCtRgbnmJCqNzwhUHySlo5HQ/ynmbn9m33qfm/bOZybXHWqUEiUQF5gwum24JW4c1R8HLB/IRu89PAejcshsLmzoE8EzB/piLQRN5jN4ON7A2waXybP443JfZBkOsz985RuMlBIAiwnrw6v3gFLQ/PiS+H6GpC7lS872JnRn7YrxEOzGWX2cqHLqMwDZgrZA2ez1UP4BsNst4GARrbLvNwgpj7/H5xQiqXsdCvbKbuw3A8yLIIqMQFwzmNyh8+H8X9TpZ+ahnxkKQ/ez9vSnWIeeJnu9yBkbaxm+ZRg5UEBMUdELLJtpF3QsPZ9i2xKPR+7akGRsc9JZ6H2LZZ7mPMN9K8n8PyrsnQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 14, 2026, at 22:26, James Houghton <jthoughton@google.com> =
wrote:
>=20
> On Sat, Dec 12, 2026 at 4:45=E2=80=AFAM Muchun Song =
<muchun.song@linux.dev> wrote:
>>> On Dec 12, 2026, at 00:16, James Houghton <jthoughton@google.com> =
wrote:
>>>=20
>>> On Fri, Dec 11, 2026 at 7:02=E2=80=AFAM Muchun Song =
<muchun.song@linux.dev> wrote:
>>>>> On Dec 11, 2026, at 17:08, Muchun Song <muchun.song@linux.dev> =
wrote:
>>>>> Hi James,
>>>>>=20
>>>>> I've been going through the v5 series and would like to propose a =
different
>>>>> alternative for the boot-time decision on arm64. The idea is to =
decide
>>>>> once, from the boot CPU, whether HVO can be used, and to let the =
existing
>>>>> section-based vmemmap optimization optimize bootmem gigantic pages =
instead
>>>>> of optimizing them later with the per-folio path.
>>>>>=20
>>>>> Current structure:
>>>>>=20
>>>>> v5 disables the section-based optimization in arm64's
>>>>> vmemmap_populate() because arch_supports_vmemmap_remap() is only =
known
>>>>> after the cpufeature framework is initialized, which is after the =
vmemmap
>>>>> has been populated. Bootmem gigantic pages are then optimized in
>>>>> gather_bootmem_prealloc() with the per-folio path, which requires =
the
>>>>> dynamic "false early, true later" hook contract and the
>>>>> skip-already-optimized logic in hugetlb_vmemmap_optimize_folios().
>>>>>=20
>>>>> The BBM-through-AF capability is =
ARM64_CPUCAP_EARLY_LOCAL_CPU_FEATURE, so
>>>>> a boot-time secondary CPU that lacks the feature clears the =
capability and
>>>>> HVO is disabled; only CPUs onlined after the capabilities are =
finalized are
>>>>> rejected.
>>>>>=20
>>>>> Proposed alternative
>>>>>=20
>>>>> - In setup_arch(), after parse_early_param() and before
>>>>> mm_core_init_early(), check the boot CPU's raw feature registers:
>>>>> ID_AA64MMFR1_EL1.HAFDBS >=3D AF, BBML3, CONFIG_ARM64_HW_AFDBM, and
>>>>> whether HVO was requested with hugetlb_free_vmemmap=3D.
>>>>>=20
>>>>> - Store the result in a stable vmemmap_remap_supported flag;
>>>>> arch_supports_vmemmap_remap() returns it.
>>>>>=20
>>>>> - If true, hugetlb_vmemmap_optimize_bootmem_page() records the =
section
>>>>> compound order and the generic section-based path maps bootmem =
gigantic
>>>>> pages to the shared tail page while the vmemmap is being =
populated.
>>>>> There is no late per-folio optimization for bootmem, so the =
"Optimize
>>>>> bootmem folios that were not pre-HVOed" patch and the skip logic =
in
>>>>> hugetlb_vmemmap_optimize_folios() go away.
>>>>>=20
>>>>> - Model BBM-through-AF as ARM64_CPUCAP_BOOT_CPU_FEATURE: the boot =
CPU
>>>>> decides, and any secondary CPU that lacks HW AF/BBML3 is rejected. =
If
>>>>> HVO is off, or the boot CPU lacks the feature, the capability is =
not
>>>>> enabled and no CPU is penalized.
>>>>>=20
>>>>> - arm64's vmemmap_populate() no longer calls
>>>>> section_vmemmap_optimization_disable(); it is identical to the =
base.
>>>>> Altmap-backed vmemmap is still disabled by the generic
>>>>> __populate_section_memmap().
>>>>>=20
>>>>> - Device DAX does not need in-place remapping, so the hook is
>>>>> HVO-specific and does not gate DAX's section-based optimization.
>>>>> arm64's vmemmap_free() already drops the per-PTE references to the
>>>>> shared tail page with __free_pages(), so the teardown works.
>>>>>=20
>>>>> Open questions
>>>>>=20
>>>>> - Is rejecting a secondary CPU that lacks HW AF/BBML3 acceptable =
when
>>>>> HVO is enabled at boot?
>>>>>=20
>>>>> This is the main policy question. I think rejecting the CPU is =
acceptable
>>>>> because HVO is a boot-time opt-in, and the sysctl is read-only; =
the user
>>>>> can boot with removing hugetlb_free_vmemmap to keep all CPUs. The =
kernel
>>>>> should log the conflict clearly. The trade-off is explicit: =
current keeps
>>>>> the CPU and gives up pre-HVO; this proposal keeps pre-HVO and =
rejects the
>>>>> CPU. The benefit is that the section-based path never allocates =
the tail
>>>>> vmemmap pages of bootmem gigantic pages (the late path allocates =
them and
>>>>> frees them at gather time), which lowers the boot-time memory peak =
and
>>>>> leaves more memory available for gigantic huge page reservations; =
it also
>>>>> drops the late per-folio path and the dynamic hook.
>>>>>=20
>>>>> What is your thoughts?
>>>=20
>>> Muchun, thank you!! I really like this suggestion. I've applied your
>>> diff (with a few tweaks).
>>>=20
>>>> If we also make CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON =
unavailable
>>>> on architectures that select =
ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, the
>>>> policy handling becomes simpler: HVO can then only be enabled =
explicitly with
>>>> hugetlb_free_vmemmap=3Don, so the arm64 early_param handler can set =
the vmemmap-remap
>>>> support flag directly from the parsed value and the boot CPU's raw =
feature
>>>> registers, without a separate init step after parse_early_param(). =
That also
>>>> makes the CPU-rejection policy an explicit opt-in: it only applies =
when the
>>>> user has asked for HVO.
>>>>=20
>>>> This seems like a natural fit for the boot-time-only model; I'd be =
interested in
>>>> whether you think it's worth folding into the series.
>>>=20
>>> Selfishly, I'd rather keep DEFAULT_ON available. It's easier for
>>> me/Google to enable this in our production fleet (where we know =
there
>>> won't be mismatched HW AF support) this way.
>>=20
>> We still need to configure the number of hugepages via the command =
line, right?
>> Why can't we just add hugetlb_free_vmemmap=3Don to enable HVO while =
we're at it?
>> DEFAULT_ON only saves that one token.
>=20
> Right, but it means I'll have to go and change the command line
> configurations we have in the fleet (or carry a downstream patch). A
> minor inconvenience, heh.
>=20
>>=20
>> Moreover, regarding DEFAULT_ON: I don't think most distributions will =
enable it.
>> Since it only makes sense when the user already knows the hardware =
supports HW AF,
>> DEFAULT_ON seems tailored for customized/private kernels rather than =
general-purpose
>> distribution kernels.
>>=20
>>>=20
>>> How about this: I'll make DEFAULT_ON `depends on
>>> !ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO || EXPERT` (with a =
small
>>> comment). Does that sound reasonable to you?
>>=20
>> Therefore, I'm not convinced this change is beneficial.
>=20
> I'll just get rid of DEFAULT_ON for
> ARCH_HUGETLB_VMEMMAP_OPTIMIZATION_SYSCTL_RO, that's fine.

Sounds good to me. Happy holidays.

>=20
> Thanks Muchun! I'll most likely post v6 in early January, and I'll be
> a little slow responding to your feedback if you have some more.
>=20
> James



