Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFD03606A337
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqoFTdxc
Received: by kanga.kvack.org (Postfix)
	id 077046B05B4; Mon,  7 Dec 2026 04:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04D3E6B05B5; Mon,  7 Dec 2026 04:43:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E81AC6B05B7; Mon,  7 Dec 2026 04:43:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7D4296B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:43:38 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0D1F4120939
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:38 +0000 (UTC)
X-FDA: 85516699716.03.1E2D5D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 3CF051C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:43:36 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QqoFTdxc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636616;
	b=Bel1BRUq4E53AH8mNeT9FVr3XUwStG6kZIFMo51Klo6j3Z8s0ilYWb6t6z3zxwVdkOzZel
	x/jn3CKLnlVAZtcOLa/M0rB+aRNWYz/cQqiHEuuEYsYiH3eu/heMvhnVFgxjGsaRcqPS2X
	3KxliHgPzBFMOh7XOQIN+YpZSy9crYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636616;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YPI9D38VIGtzsIFOVzzZESH5PsE5hRbWbRQ6bLI3QAo=;
	b=XTO4CjjvXCEtlmCSQsgiYU7tcvlx+EfQiHHmrCPmH/NvKa96x98yw18nJ6RgOGY5rBAgqe
	YoAuLeQK1d75/CbF0KvGXEQiTvAdZZIyCg8b+oA1tLyYC7pGOsX2P1GT5riCxHvPc66Xqc
	+5q/Ov3xTZ8q/X0zA45tpaK2EG3bfIg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QqoFTdxc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7690643A43;
	Mon,  7 Dec 2026 09:43:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AEE1F00936;
	Mon,  7 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636615;
	bh=YPI9D38VIGtzsIFOVzzZESH5PsE5hRbWbRQ6bLI3QAo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QqoFTdxcNiCWgpu/FiK9kjP1eWHcL0poKuF+VbvVY60uXJysOUgk7HXcyCerIggcZ
	 OwNFxTj0D/dIQiTeaUWH1h3ST66fYbiITP+kdNMhRPG46rSFg/ZcKGzsxbz+5m7qyK
	 lUIhbRjDn0NvasY2QbBf3Y/94ChcwgaTaLmH6Vov2o+4+sXTwkg7OApL2dkKEXBgYF
	 K+P3QDa5v1D2LkPVwGXBaTuELr9lioM5tvBjqNlml3vUrNym1OUGY/4Am9xociNY3W
	 +srPUGFAv8F4gqCrOC4VZjuosfZGaH3Nyq0BgSiHn0ywxJNdESBXSqqzXWZFhBbdZm
	 aiY84gK6UpLgg==
Message-ID: <fb398f5a-713c-46c5-ad45-3500d5c925e0@kernel.org>
Date: Mon, 7 Dec 2026 10:43:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>,
 "Lorenzo Stoakes (Arm)" <ljs@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Oleg Nesterov <oleg@redhat.com>, Andrii Nakryiko <andrii@kernel.org>,
 Nicolas Pitre <nico@fluxnic.net>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
 <CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xc4rtpaqy8g6hh8ip775myprebofrhtx
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3CF051C0008
X-HE-Tag: 1796636616-259209
X-HE-Meta: U2FsdGVkX1+5eY5FqfUj3GSGpIf4qU7yCQd9+HiBDLAiWpGKcyVy986gjvHVUg3XZaULknPrz/elSjht/99WkHlz+wYswJteFv3oYYvg2XEo26e8yu3icG9B3oEOVd1nIw30Ac52NrSXoJt+jjeda8nJ9FTKggBFfLV6RwFzP5y0V3LflVn5YiYK2QXAvZHsI6llAeuSsp+nD+YvSxHFQ9elUYbdA7B9HdQwiiBlXNlNDo5I5qc+QZq84qMUv/FvF/7dN3jtHH4zLGGIorr/TJc3CgWKdwNT+Z72uFf/o5vUTyRlNiMbUurgXKcBpHjvci8wIG7WElgfJLtZiA56fCl5NqXT2GvxDlABVxV4a0aVH+uhKYPJgy5frl12YBF2XoWZeTA4wUeBk413fJDeCoEqAXoQSvisErDYJ6wO5SXaWr2jNBQQaWQvVpAV8d4s4UM1aW7hu98ZahUKjWc+PoC+TeCLe8QDjjou+SA9p+xxpE405+WoLceIJeQmEgPgdc2b0+amyqHYM4Zi5bit03wU+TpPKCcauhcfVlDQWZ959yBVl+76A1t3gsOHkRIiRaFJWurl+Uhb8+q4Nvqbz39j36XA2IkuPOe1Bl/2sWZk8O61v3CYL/o35DwYp2Pi8JaK1oYfzpWKIoGJ/NejnZdkl3pjfR5YC3Cm48zVp5qOJvY8uach3/KnOa7+zxeN3xM1TirGfXGgv+YaP0AkgF5oCbf0iEf/dVh3I0hOm8GQhMnub+T7RN+4XIqtuxSGVZ9aFK+1DmkoZxh78sWyfUl0BCZlDIqck9diWDs1hOOFLd2MuhGLwXM50k00MiRZ8va3mfUimP0J+q14XC3tg+KKecY3bbYkZVzTu11ffbbuA3z2WY90BqjRbN5Pxo9cawt/OvyEEkCrnMUqr9guxDTCnNwqwMNEFhpYfUuLNnsMyIwPv9jr+eWiDP31xSgPfVgivf8OGh6Um12f5D7
 TmbU3ZPV
 DiEVRi+bX/+wrtyFLSU2sJj3rpGwfvCixiN1DfPmongojcKktDYGFKQZ7I1JTZH83o+g069Z4Mz1hgSFcbRdftHGa6rTpS3SlXUk6cbrHFhX2RxIp2j20S0zxORslbcnOUvqFF+MZGAgQFO4n5wZDB8gSzUE61WpZXXpfuHvfF0S6QHAsrGDBMjr1lFenGSWU9vL5DGFSPhIJW9HP3Q9rYf9hYBIGI//f7nbDwBpN+GUZ+qfPlJ5cjMDrXhWfVPg5Hc+xnm+4Ycgmnt6ilJuqpE/VobVWkGsT/hSzxAt371z3pCh5c9+p81NnmjdyJZw9fgmIaMQb5dhw4fFSSKUNDdT8YEn2++O493ZXzXGABoJSxpPK7dt3M6uT5jevz2i0uOrY2XHBhXQsPG0B/m6dvlvKfBIT+8VaNT5acKHnI0Ey9HnSp+Ktmcq3j9+n0PoWrLgIuGlmEYz8mwtoMQ5Zw9hnXIWvn3h8yzL44GIiUq/NZUMDNGcVxcboNK3SozT8dbIcBmlYkGXI7BDv4owOaVPeiTl7dNrOTapGsmvkOeIqDjNb+HMWNGy2xClk36ljarRjxaDkyfYCuOgKANj3ljM+YbmcZO3i5Mf+D4qC+xO0AwG/5TheNQzsbvCw+Bk1kmbQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 22:30, Andrii Nakryiko wrote:
> On Thu, Dec 3, 2026 at 4:33 AM David Hildenbrand (Arm) <david@kernel.org> wrote:
>>
>> Uprobe writes breakpoints and updates the reference counters of SDT
>> markers through GUP, which refuses VM_IO and VM_PFNMAP mappings, and which
>> cannot access the parts of VM_MIXEDMAP mappings that are not backed by
>> "struct page".
>>
>> However, valid_vma() and valid_ref_ctr_vma() never excluded such
>> mappings. For example, cramfs XIP file mappings use either
>> remap_pfn_range() or VM_MIXEDMAP mappings. For such file mappings,
>> enabling a uprobe fails with -EFAULT, and disabling a uprobe that was
>> enabled before such a mapping appeared fails with -EFAULT as well,
>> leaking the uprobe.
>>
>> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
>> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
>> the VMA flags, assuming that a trap instruction in a VMA implies that we
>> installed a breakpoint there. But we never install breakpoints into
>> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
>> trap instruction at the offset of a uprobe, executing it in such a VMA
>> will find the uprobe, and instead of delivering SIGTRAP, we let the task
>> loop on that trap instruction forever.
>>
>> Let's fix it by only considering VMAs managed by core mm, using
>> vma_is_mm_managed().
>>
>> Move the existing VMA flag checks in valid_vma() into a new helper
>> valid_vma_flags(), and call vma_is_mm_managed() from there.
>>
>> Then, check valid_vma() also in find_active_uprobe_rcu(), and
>> valid_vma_flags() in find_active_uprobe_speculative(), essentially
>> reverting 83e3dc9a5d4d.
>>
>> In valid_ref_ctr_vma(), only call vma_is_mm_managed(): using
>> valid_vma_flags() would be wrong as we don't need exec permissions.
>>
>> vma_is_mm_managed() refuses VM_PFNMAP and VM_MIXEDMAP mappings, which
>> covers VM_IO mappings as well for anything we would probe. For example,
>> remap_pfn_range() sets VM_IO together with VM_PFNMAP.
>>
>> This has low urgency and is likely not stable-worthy.
>>
>> Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
>> Fixes: 83e3dc9a5d4d ("uprobes: simplify find_active_uprobe_rcu() VMA checks")
>> Cc: Andrii Nakryiko <andrii@kernel.org>
>> Cc: Oleg Nesterov <oleg@redhat.com>
>> Reported-by: Chris Mason <mason@kernel.org>
>> Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
>>  kernel/events/uprobes.c | 30 ++++++++++++++++++++----------
>>  1 file changed, 20 insertions(+), 10 deletions(-)
>>
>> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
>> index 6015289fd92c6..a6c178f99ea11 100644
>> --- a/kernel/events/uprobes.c
>> +++ b/kernel/events/uprobes.c
>> @@ -124,6 +124,22 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
>>         pr_warn("uprobe: %s:%d failed to %s\n", t->comm, t->pid, msg);
>>  }
>>
>> +static bool valid_vma_flags(struct vm_area_struct *vma, bool is_register)
>> +{
>> +       vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
>> +                                            VMA_MAYSHARE_BIT);
> 
> so my AI asked me to point out that on GCC mk_vma_flags() is not
> inlined nicely unlike with Clang, and that mm folks might want to look
> into making this GCC-friendly.

Ack, that's something for Lorenzo.

> 
> just FYI. But also because modern AI is notorious overachiever, here's
> what it proposed and "validated" (I loled at "one-word request for
> David's v3"):

Sorry, no time for unfiltered AI schlop ;)

-- 
Cheers,

David

