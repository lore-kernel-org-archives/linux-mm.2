Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42244606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3YCW638
Received: by kanga.kvack.org (Postfix)
	id F15096B0812; Thu, 10 Dec 2026 07:39:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC5A26B0813; Thu, 10 Dec 2026 07:39:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB4976B0814; Thu, 10 Dec 2026 07:39:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AE64E6B0812
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:39:48 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D9802A0724
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:39:47 +0000 (UTC)
X-FDA: 85528030014.17.A22452E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0A83E140011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:39:45 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V3YCW638;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796906386;
	b=rMZYmNg/mg4g8WsjNN0OCfNRIEn03c4wONTpNAcP3UxKkcyzitraPXNso1RporSiyGQXDB
	6LkTvh9ELTseGoC5sQ/EKm2d5gDvEEEEd4Udz+2h0EtxNxM1jXsmtgJF3jm1c8igh1AqVd
	QZYeM9DxnShAS7gPGwxdYz4JEqH58wQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796906386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CqauBJdZRkHJ0FsGbVhnrCBPtFsr1ZjO0gGYjwTSv88=;
	b=XVJIX0Tt6p2828UxbAa6IZD/eejZ4PIDdLRtT4vnPrxRyTLrHGeDgwfTRivdAQpc+Cv4Lh
	ku1gJHfbyQ6LdQ7KRfRkF92Bli+WPkq34wWnR3XXOa2y8J6xZ6nkeaeb61/jiHoukfroZr
	u9Af1qZea/x3Gf/8HRvPn6clw6D9X8w=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=V3YCW638;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4702B439AA;
	Thu, 10 Dec 2026 12:39:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147941F00A11;
	Thu, 10 Dec 2026 12:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906385;
	bh=CqauBJdZRkHJ0FsGbVhnrCBPtFsr1ZjO0gGYjwTSv88=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=V3YCW638oWGw545aOkrNMhB1qT49vT9gnxlKENjP7OQJHL1wyfcxIQMO+MAyUVbdY
	 nt+EQB8mJmLZW+zY5KTPFsAokrvZaF2M/PPGayFDeS+krITTCeZoyOID4NMn327Eyq
	 rhCMyMiwqZvmrl/tAQDwNuczGRguFNrscMNprePHBqutPdsW+BMBo29s52CWzQgJZn
	 lCYtmF71vI0mg7xbxfTNv2DNB1hE9ERrHGL8kedP8P//SeGj+cPw2xrEXarXulaDJj
	 N/rv8sED5CbJXF5fB13sxyekLi7npI0LZlLEfGRaYGDN2M/NFajdib2FCDlEYQ0RDf
	 05BWdXN5RVYqw==
Message-ID: <8b6e4570-edf4-4915-a6f6-147e68855ac2@kernel.org>
Date: Thu, 10 Dec 2026 13:39:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] mm: don't leak PFNs of CoW PFNMAP mappings to user
 space
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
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
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Paul Moore <paul@paul-moore.com>
Cc: Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-mm@kvack.org, selinux@vger.kernel.org
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0A83E140011
X-Stat-Signature: 5ufz3o8879jz7ed6dgr1ggyk5fhhcfr9
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796906385-13593
X-HE-Meta: U2FsdGVkX19F91QJb00gDphEgrBPZAB6z6lFBQVVXg1NKl/JC3gAQvhiqUoPup/vbjLDh5cQiJ/Z5VE7+kzj18ZlhmlfHUucxQQEccRguRIYO3lTs/MbZ3uXo9YKYZB+PPCt1CUa9OptkMMUVb0A4dFAVDNw+PQfMrUEXZ4UGTuzPVXLDRCcv86MslnI7Q384ChKck5SXO4bbebjvlPDgYLaYiPu9QPs94tI6Khe/mJQSIsBJGz0AfxI4zvnjDlZiGzMYmXBu3Qe5WDH9zTzL0zSyn3srj9zeY4eldDrvf+zyM04/28FwQds7+vTpPCYmOVc+IuKjt4Xg7n+tiBI/yDms3Q8OhUEyWt8ryW7/ZyLrFeu0fw2UACZ64MPfcjd3YdAI6wzVFvqcwvE6HGjVI0p+fyqJcZwTMgP84STVbp3MLv3ykHA13pv8NC61JiYG5EaVsSSzyR9DIzm5QBdtWmx9d1E4O/Sm4juK7cT0SuL8T5ygWy91wqRyW7UEXwW8NMCj/LTjInDqS473sWNN49N1ZH5fhME8bH7k4DVR4DO/f3u+9/1/+5Anwhdgn2GmwUi6EfBJkxvPo+Xtd9ULV5F+J1aR1Pyl79m8K70ubcagU8tVw8HkiHLnldiwgbMKUNqfovFNe4i0bZRHqDlq1Swj1RaaXFcFqjaE0MuErdlS1yJ9ja66cjPHyNKbP0yp4ahIcGlm8SKZ5Hv3ejBV3LWsMGKoLIGUlVVSmngEPa8krNSCQ0Ow8m9kyhhgG6Mk3TK9I6epXvy8eEftwEzq6ylbBqjS1NX0o62S9y7ZdtVs8wTEVPlnuCEsAzY5CRu/rquKnWp7mMnYAZf6P1GDjTzanUhvMGJ/igB5jDUoI//WVPDYBMRbyjVxguubMMjoK2JkBfIWjybd3TtySiL9nGTc6IoSA1tCA3xTd4lQpU4ZXHYf+y0abOboQMr99nSI3oD4b9Ua+RunqV91bV
 RgYGDSFr
 rO9fIPaB6/GBFHaScmsYxAoP1hI5R7FvFOH3FvyTqDSciZZgRmig1L5rdsJAQzUreF3Zbf7H0lGQDesCd+Xlb9fiNGtoyAFLAhNbYOpDqF8DDp1WgZ9AagRtV+ysRGGxP9GHP30E58W30gdMzAnT7BG5NPlEAEc3iRee9OfOzkjXPv72OffkCsIgOfCHAXVEcRj2GBjO2ucG0j+fXiogxHQYYkpaiCzKVNUnyPDmpnr1aggpcSNJMWmQOKOShbfUjf1Ownz9NV/r8+KAdHgBHfQyt8Bg14v7w0qK4OszS5661dbT97rkL5SK+xj05x4YjNYuK39PxNsN3pTA/67CaFvas+853Yzpu+ORBRejzKOgyoGhI7v48hmBUVPoBIHgSoaStLD1W3kKo0sDw7tmzJQJvYKeaPn06lv0C4AfVptBsWtOEYC4jBIvVEvKBq7YvCCGYsK73rUqRwGukGLWLLt4dbKp82wPyBut7INdIoBT8nJWaAt392ucskg2xBslhb6hgr+0teJ2Sh8EqICHDGL1r30O6aVyHbZZGXpNQNUHpbRZf4HisAlrmLQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 13:33, David Hildenbrand (Arm) wrote:
> remap_pfn_range() stores the first PFN of CoW mappings in vm_pgoff, which
> is exposed to user space as the file offset, for example through
> /proc/pid/maps. Ever since commit 8be71e1ba093 ("selinux: mark status and
> policy inodes as immutable, drop status mmap write checks"), this exposes
> the PFN of the selinux status page to any process. Let's store it in the
> anon page offset instead.
> 
> In patch #1, we teach uprobes to skip any mappings not managed by core
> mm. So far, uprobes only skipped CoW PFNMAP mappings by accident,
> because the lookup by file offset did not find them. This also fixes
> existing issues with VM_MIXEDMAP mappings, such as cramfs XIP files.
> 
> In patch #2, we then stop storing the PFN of CoW PFNMAP mappings in
> vm_pgoff and instead store it in the anon page offset that Lorenzo
> introduced recently. In contrast to vm_pgoff, the anon page offset is
> never exposed to user space.
> 
> As a side effect, such mappings are now found in the i_mmap tree by
> their file offset, and cramfs direct mappings no longer report the
> physical address in /proc/pid/maps.
> 
> I ran targeted tests (PFN leak, CoW behavior, fork, mremap) on x86-64 and
> 32bit arm (without LPAE -> no pte_special() support) and selftests on
> x86-64.
> 
> I'll route this through my tree, likely after the next merge window.

I'll send a v3 after the merge window.

-- 
Cheers,

David

