Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28A5A606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgP4+jPY
Received: by kanga.kvack.org (Postfix)
	id 46EEC6B060B; Wed,  2 Dec 2026 10:10:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4465C6B0644; Wed,  2 Dec 2026 10:10:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3644B6B062C; Wed,  2 Dec 2026 10:10:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EDE5F6B0644
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:10:56 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 836B31A038B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:10:56 +0000 (UTC)
X-FDA: 85499380512.30.895A0C9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 60A2540024
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:10:54 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mgP4+jPY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796224254;
	b=s96NtXByyLxtB/Y4PX/fnrvxhGQF4c1+QKt7jQBB+KBd/T5Otueslf4JKireiyyvQf/mgs
	GhszNnOAenUOm+wcRkMpoqyx0sTWDaVjtSzBysd0ah4ANXsWiht/r9UoOE6b+NQ+dtFyGH
	UEYgstrja4FxSY/WrQesnwgf2OpoNqA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796224254;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UOEyR2VE4+lh5LjQWrSGjdr1bL+Bdm8izKAA9gLsUJg=;
	b=WwUi3Eocwd5weRfJ9rn+0fLGd/FSnGNngEIcZRM+rik6CB2dTOG9HMV9FeqiSv3w+hojMK
	yior47+wpIEGlnowgk98y+bQS+L1eOKdcNmRGlJUsXnbXGg7tr7QjoU1jR03UsRMP108gG
	cA/S9WpOXL0946ce2iSUVt2xHGEKGu8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mgP4+jPY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84A5A435BB;
	Wed,  2 Dec 2026 15:10:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2241F000C1;
	Wed,  2 Dec 2026 15:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224253;
	bh=UOEyR2VE4+lh5LjQWrSGjdr1bL+Bdm8izKAA9gLsUJg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mgP4+jPYd+J4+LwtWH9kW3SjqqPG+gPwKZwJfsWeeoHXGvr4hMJ9zR7sghA/g8iNO
	 YXmvhOIGzX7fXNlbnEGI1zw0vOX3vdpgyuaPUkpdXnSbRRiv4q2do5X26ZhHQimj1r
	 nq/CeUcuS6oWWCLvl413ElTzz191GdaSNxWdPLjtaX32Egwh/jCAmr8I7EAjZOvwol
	 0fArR7Xr/vmy0zGi/bcTpgXy8eoklGJL1GE2i/ho4A+GRksgHXkX0sj4s0iDSO0duB
	 SqqFEYN0Koj6G937htFJwSrKRdzpKvRq+LXpNOXA4be/cu3Z4gRehpVsijWUk3vftT
	 DVSa+mRwJTd1Q==
Message-ID: <38f6a880-b2ff-491a-910a-f003a01ca0e5@kernel.org>
Date: Wed, 2 Dec 2026 16:10:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
To: Mike Rapoport <rppt@kernel.org>,
 Suseendran Bhaskaran <suseendranb@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Dan Williams
 <djbw@kernel.org>, Alexander Graf <graf@amazon.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Changyuan Lyu <changyuanl@google.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang
 <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>,
 Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>,
 Mark Rutland <mark.rutland@arm.com>, Michal Hocko <mhocko@suse.com>,
 Oscar Salvador <osalvador@suse.de>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Peter Zijlstra <peterz@infradead.org>, Pratyush Yadav <pratyush@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan
 <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka
 <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 kexec@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, nvdimm@lists.linux.dev,
 x86@kernel.org
References: <20261202001946.1226273-1-suseendranb@google.com>
 <axAvBGwomUIAwRLo@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axAvBGwomUIAwRLo@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 60A2540024
X-Stat-Signature: shzrsrrgxwysxu4qt8fsek87u6g3k953
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796224254-618234
X-HE-Meta: U2FsdGVkX18lCyUTxJWo89BJbVf70GQGVoMtyfF2aTql1ldU1/doyvPralLXYXKbBLjkNeeouxQGIRoS1wGpP4BXOrmPsNY97a30UHZxRsNq8Gy0T2Dx6eI2cTsJp3szeJQkLSsr+bzm4WL/mQ7aiB+217W/Wj/qlDBWMJu+zfgQCmEAELWrMgBOZ+P0y0q71GWDM7RycbscUfTgvTG/l2C9/ASfljC8Yew0XKnZliayeavtfmiLFdCMVAnHtJLoC4E5VkPC1JHVuTJk2vPJToFmK4hJsk78wZji8iT8RdhbzUHuCALLw/LZOW6dUHFPgPBYQSdpOpJWjDLyeyjsf7fcvc8iWUWyP3XeSN77Cf6Cy1GyTE4bcJW8nvFOKpTOS6N+xU0OdNhQ8QOrq+9Eq1l+lHgzOjC/9CCAjsz23oYPw1pUXF87LSqyu+eXj/oSd81BZCtYkU7zi4+lxMWQ05Mk+gDmtdYToYU3pH69DyMQ4V2yAdL+J+W97LmgHVk5zM5aCFxQIaz+1YCR8S7E4BpYm7m8BmLnp+tpReHUBpfjFYyahIVshBSxhfGINMrBV4+WRtglV4Ey4Cc0fSLxbQPcNrhHdzZl+YAOpV9dddMMok0YaKodBBk+PD1FVEnjJ6zv/Gb1fqbryzVCrR9O1b1VhI+OgiF3REL3DDf3Jmhhzn+9RLZbuTikTea3hbCuiTbUqoBYaNkE96UQyUwMX1rXNWOsR32y4tY9aLf0RVA/0OaxH2Cd5Y0T4NN1xPn+em/wJWtJUOsvEtOih506JbcCiT6HMEn3gMd1HCxfj+C41O+ddXj0QlWHDKz/FbtaiLhx7FpysaqDy/eieG+0wBoo+bvgPjueavKsPWMeIrFqr/Yw55JzT6uNjCfwC4l8MtQk/SIPdF+sA1k+2r+grWxlUuRpuKaLpVHlTpjBZz9OkRcRqtQOaK0OMFa/FdhSzt3J0U8ROGtlg2FNpUm
 zwdMG/rM
 bFwO4Xrg38UBjCSgo7FVP39Op6kbTUlybah/DBSrgCD6ezANFqJUkQP82rZSoTxMWxVnCWnJPqFsWtF5i9AS8x4REtH/qnHKLiBm7eAKzYY9tHHMrSegqbJiw0RiARYZ1iE2tL+i7i9NQf8MjMPoXlkcNymMcrqKcYVoAAVqJusqDZ7QgHTR8X2JJV9H6e8tvbdbUkF5rFA0qJkCQZqsCNY4ZxecvzsxUwFY5SlXyVNL7ijli0VKMsLSoVKJnNByD7H1widlNdTPekJcVxM99FB+4WHaLzEqyV4Ti+R/tP0fKO+HHni/mNCjiQXpclu0qyAhRrTFq4xbsK7S86Wbud617H1nPiKS1hFXF1nJ1S0NECEaoAhVTjXim4XigkO8wMl/LOHMDNE+bIPXU0yHcRufUoEsojiLdWEHb7wjwFU3GJ5/ru6v/pWsFpQTTQLubLuaCseo0YgBLS4YshNtMvmYDRTPBF+QwGt4XRYVdOO55dJk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 15:45, Mike Rapoport wrote:
> Hi Suseendran,
> 
> On Wed, Dec 02, 2026 at 12:19:35AM +0000, Suseendran Bhaskaran wrote:
>> Many server workloads need a portable, NUMA-aware way to carve out large
>> aligned regions of DRAM at boot -- keeping only a modest pool of System
>> RAM per NUMA node for the host kernel while handing the rest off to
>> external memory consumers outside the buddy allocator and boot vmemmap.
>> Common use cases include character DAX (/dev/daxX.Y) backing guest VMs
>> across KHO live updates, /dev/pmemX block devices backing fsdax
>> filesystems, and other driver-managed memory pools.
>>
>> Today there is no portable way to establish that split at boot across
>> x86_64 and arm64:
>>
>>  - EFI_MEMORY_SP ("Soft Reserved") requires per-host firmware setup, is
>>    absent on arm64 DeviceTree, and defaults in dax_hmem to routing via
>>    dax_kmem (where onlining overwrites backed VM memory across KHO kexec).
>>  - memmap=nn!ss is x86-only and ignores NUMA topology and firmware holes.
>>    For example, booting a 2-node x86_64 host (512 GiB total, 256 GiB per
>>    node) with memmap=448G!64G leaves NUMA node 1 with 0 kB of System RAM.
>>  - cma=, hugetlb_cma=, and reserve_mem= keep pages in System RAM, paying
>>    ~16 MiB/GiB of boot struct page arrays upfront and preventing
>>    ZONE_DEVICE or driver-managed attachment.
>>  - Runtime memory offlining cannot guarantee 1 GiB physical contiguity
>>    after early allocations (and boot RAM cannot be offlined on arm64).
>>
>> Design
>> ------
>> This series adds CONFIG_EXTMEM and a single boot parameter:
>>   extmem=[<nid>|all:]<size|max>[:<align>][:keep=<size>][,...]
>>
>>   <nid>|all    target node, every node with RAM, or any node if omitted
>>   <size|max>   bytes to carve (multiple of <align>), or "max" for all
>>                available aligned RAM above 4 GiB and keep=<size>
>>   <align>      power-of-two alignment >= section size (default: 128M on
>>                4K/16K pages, 512M on 64K pages)
>>   keep=<size>  minimum System RAM to leave uncarved on the target node(s)
> 
> I agree that we need a generic way to define memory carve-outs, but I doubt
> that a command line parameter is the way to go.

+1

And I am also not convinced that we want more of special+weird core-mm
infrastructure KHO for ("mm/extmem: preserve carved regions across KHO kexec").

-- 
Cheers,

David

