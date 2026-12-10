Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6243E606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S6TIcqBz
Received: by kanga.kvack.org (Postfix)
	id 166726B0726; Thu, 10 Dec 2026 02:29:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13E576B0727; Thu, 10 Dec 2026 02:29:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07B816B0728; Thu, 10 Dec 2026 02:29:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id DE8276B0726
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:29:43 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5D3AEA0687
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:29:43 +0000 (UTC)
X-FDA: 85527248646.10.1823DE2
Received: from mta1.migadu.com (out-103.mta1.migadu.com [95.215.58.103])
	by imf18.hostedemail.com (Postfix) with ESMTP id 08FEA1C000E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:29:40 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=S6TIcqBz;
	spf=pass (imf18.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.103 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796887781;
	b=UgwodqamR6O5Z92LTu6bE40vbeX+jG3/0UKTcscCa3ZFkkPLIZ/t/4Bh+2xOScnLpHSjzy
	b8W5V4CtGWQ77IVmnUxlLPTbraDdJ3pUcCC8qMz7NlyOFyVvoM/AKsZYDegTE38Rjhk3HT
	X3qNxt6qBdgmukVP6XVYdebleeitI64=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796887781;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wc/1yQyX+r8ZT8P9oFNfWeNo1M5hFharG4OEkAAisgU=;
	b=lHq/8pafw2HF1ZgT6xPwYHQengbgbXLgpfjHATPPjEGLMkOGX2SfNfFb367yB3YdJRWOhW
	mwWNNGbe+RhL2iL7ofQAbJ46q/vwPcB7d0kf+TwZBk/uSEez3hhthzeNQYYMhQGyYEj2J0
	IZDpTakrHeCNbG2BplflKB6enAa7EzY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=S6TIcqBz;
	spf=pass (imf18.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.103 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=K4aUmkvRTTlGzdBh+LdQG9qS/6z4NduN1YNS7byF/2k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796887779; v=1; x=1797492579;
 b=S6TIcqBzEAv9ejnQP5E94Su/dNuvUlgGpacfSjOc1x1ymKRNEoDXTSsOlSY5c2O+6FdpWNZ6
 I2mGxlxvoo8XajpKvj/QmLdS62fCEJxWBZnR8JJ32iiSx8rqJHFCcdyB3+RXHxaIgFxIxTchMAF
 7JcQ25uUp1b3SaQ5xswLdyq8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 153c47c507de59c8;
	Thu, 10 Dec 2026 07:29:39 +0000
X-Mizu-Trace-ID: 153c47c507de59c8
X-Migadu-Flow: FLOW_OUT
Message-ID: <528c3082-192f-4074-9f93-89caee2c9b01@linux.dev>
Date: Thu, 10 Dec 2026 15:29:34 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 08/10] mm/vmalloc: undo what a failed
 __vmap_pages_range_noflush() installed
To: Alexander Potapenko <glider@google.com>
Cc: Suren Baghdasaryan <surenb@google.com>,
 Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Marco Elver <elver@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>,
 Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 linuxppc-dev@lists.ozlabs.org, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-9-hao.ge@linux.dev>
 <CAG_fn=WO1dwYeK64y3Y+w+4h_PaVBpnaJXARvmiyi7_u_ZunUA@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAG_fn=WO1dwYeK64y3Y+w+4h_PaVBpnaJXARvmiyi7_u_ZunUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cgf5mchxpdmhdi8bi65kdobdb6c3q4g9
X-Rspam-User:
X-Rspamd-Queue-Id: 08FEA1C000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796887780-467523
X-HE-Meta: U2FsdGVkX1/5CploQvzwqBXO04O8NK6fycStoeXlqCbhYPsM6YuoJNkxBkvTMMETlrzJ58qt/6ulkN5JiOU8o6okMzMRDYwvdv0LQWL3VA7UVLJT1G8kVITM6Ir+P9j2TrHVX8O1ZoyOEHLXh3LxSUXA4r0YNo2gfNnWebISPv1j6+i1ikvNiuW/KZ49m28izXmTNF4ECtj4jpM97am1/sELYlKyutq4jFsKqa7Ys8eUWmfQtrloQ3UIV4BtCu+TRjMFWe3IpJAP0PCDldhSlY+4sjPMtlVJ1hABHYyCDgUmw+yUl0Y8CC0AQslHtzCdDw3zbqvClcbB/V9D7C430luPiWqwnXfcHC7VktxZzZ3x9H1vi+urNlfPLWIrUmKy80V/86zB6KUr9wW0K0vLPWduPd7GMr+OimmVY6aT6nNEckU6EblLN99oI1yqa/QdeLyE6eRvO5SurH2vMLRyLQCtwgfLJglBMsiIXgxjE6dwxkxtuL7qKI+wqDSQ6Drvgb50ToXf0kdkhAtarq8DoJDpS4ZWM6sZ2DRbmItzSJp9S6HGt3iGLvaSuaQ1j1zdIn8+hpPhCcbZMKQdaLBHr/YJw3cGTwl5F22fnp3tc67vGtT9MK2ZBuMTwAg8BwQVPhvUuaToXF+2zgDVPcv9Po64VVtzN22DPtRdm+llaT/f2+wn0xwmnVbw+5cy01lRlpphcELeyk4Tw2sAbgDiyYmYRnZdD2lOS8tz93P3Qpi9EKeUcTfxyCDtBCg3sqMcakJj3q7d92HPMhMeHZKIEbGY8X0hod1VEW1Rug/vyWYUSzXn8wyktrwXbng6rVWTQxSs4g5erw91reOy9mHFb2mo+OO0UpFGojdjYDpcyQGwW+HZqGWWpiTP8eInZvXU1AbgsVdl9jREa4mH84uLxEi/SLAo9dlU7n45tKvBTIYv/TwPk+nXTfsy2eJBcpTuzWnOxe1SeUlUq3IoMCO
 LcoqQB0q
 fGr56mfoGNo2MJwicK9Cp94zD3F4E9luxhz4vUrvsIZzZukIgPwP1z5uz3FVo2SCEuC0/TpMemIgyY/QFwkhnJyx7HFFXEcr/+xuzGEfJiSe0xAOIoIaOg1C0vyEamg5oPKhSMEoIAv+Aoj7NLx39evITuvR3SpAv/DBsm4lULiNWmO5kmiz0vaTr1EDCvpjInkuxdWI2UPZJVs4w7CAMrOc/J7dLT9uxXz+Uo9DmchCD2lgzFdQBeovYqUbqJ+Hf8YSwsK9wcj3qCmkJRSB/2E+lOywxSbdc/rGefS4EScVUGAfeTi6WdoDb0gmWqaYAVf2wEzpWyD8rLmpqwEcqwUhdpwtB1mpvQa2AHPgJyuIQKTzMl41U3CzMrJqT+CGi24EaG1rePKw0khAAsBNNJq3/ykcme26lfKmfp6foG4zWz6UY3Yu89CdNbQ/6JVBHS+m7F7ruc5YfpRrfqmDB84wHuIla1FAtFGWAWt7gikBJocstjSlWyRjGIdcucTQ1XHdcLCb5HD+kwTVZ/fYIkKun5Va3WyPhClBkUPTfkjKP0Jib5fOLd0w1RgKjPXmxY8gPtzwyatupGR3l/9f1UFpMIF8hy3JbIV1mWMkvQn4L5jNo3ohui30YLTtGSJ3V81ak
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexander

On 2026/12/10 01:25, Alexander Potapenko wrote:
> On Thu, Dec 3, 2026 at 10:28 AM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> A page array is mapped into a contiguous virtual range by
>> __vmap_pages_range_noflush(), which serves vmap_pages_range() and
>> the vmalloc paths, and by vmap_pages_range_batched(), which serves
>> vmap(). The walk may fail halfway, and the PTEs installed so far
>> stay behind.
>>
>> The callers do not agree on who cleans it up. pcpu_map_pages() and
>> kmsan_ioremap_page_range() roll back what they mapped, while
>> vm_module_tags_populate() and the __GFP_NOFAIL retry loop in
>> __vmalloc_area_node() expect a clean range from the mapping function.
>> For them the leftovers stay mapped, and the next attempt to map the
>> same range trips the WARN_ON(!pte_none()) in vmap_pages_pte_range().
>>
>> Both __vmap_pages_range_noflush() and vmap_pages_range_batched()
>> now undo what they installed, up to the point where the walk
>> failed. vmap_pages_range_noflush_walk() reports how many pages it
>> mapped through its index into the pages array, and the batched path
>> uses the end of the last installed batch.
>>
>> Going further would clear PTEs that are not ours.
>> vmap_pages_pte_range() fails with -EBUSY instead of installing over
>> a PTE that is already set, so a PTE below the failure point can
>> only be ours, and a PTE above it belongs to somebody else, for
>> example when the caller's range overlaps an existing mapping.
>>
>> The flush_cache_vmap() now only runs when the mapping succeeded,
>> as flushing a half-installed mapping is pointless. The undo flushes
>> the cache and the TLB itself with vunmap_range_nokmsan(), which
>> leaves the KMSAN metadata alone.
>>
>> The KMSAN metadata is set up for the whole range before the mapping
>> starts, so the undo tears it down as a whole and flushes its TLB
>> right away, since the undo paths do not go through the lazy purge
>> and vmap() may retry the range right after. The undo may run with
>> a non-blocking gfp mask, so it passes gfpflags_allow_blocking() as
>> can_resched.
>>
>> The undo calls a new kmsan_vunmap_range(), which tears the
>> metadata down and flushes its TLB in one go.
> 
> Can we call kmsan_vunmap_range_noflush() directly in
> vmap_pages_range_noflush() and vmap_pages_range_batched()?
> Nobody will touch the shadow/origin metadata after a failed mapping
> until the VA is vmapped again, and the next call to
> kmsan_vmap_pages_range_noflush() flushes both metadata TLBs normally
> (despite the _noflush suffix).
> Using kmsan_vunmap_range_noflush() also matches normal
> vunmap_range_noflush() and avoids issuing two TLB flush IPIs from the
> non-blocking error path.

Yes, we can. I came to the same conclusion after walking through the KMSAN
logic in patch 02.

Thanks
Best Regards
Hao



