Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0DEC606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIvakCaq
Received: by kanga.kvack.org (Postfix)
	id DFA3A6B05BB; Wed,  2 Dec 2026 16:40:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD16E6B05BF; Wed,  2 Dec 2026 16:40:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC05F6B05C0; Wed,  2 Dec 2026 16:40:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A37C6B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:40:49 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 324CB804C3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:40:49 +0000 (UTC)
X-FDA: 85500363018.09.595ED37
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 6751CC0002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:40:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bIvakCaq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247647;
	b=FL3DBj2gdSzl183+ubi1imwodb2kYg5QpPRApGjW0ofmFnxCi0T0d30uSAlQqQO/xJ1bdq
	0z+Ixq4zWSghYJ3d/svAw6OXVHRKtXaV4PfQjrVdNxTveoqskFhC+pfF4n8FOxdeWJ7ixK
	xoMhonwYjImhtgRYUpz7Z6cdOWHh7lg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247647;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oUyg4GI+sfTc3YE7ZI0wL1iMEcNb6xkpkZMAEkaTvZ8=;
	b=i25AwEWumRcOw71J/fou2ym274qd5ysCSqT/OO+ozzxDsOqPYfNMW0Ym33PXb7ZOeGfay8
	F5XcwiTu/hfUvoNH/cWGwp8NtGXJr7n8WoLy08GEwCCHEYppwd1RaK2xighyuHKUeFWXqq
	mh14QfGKcmsJpU8sCGtJQVaDXl8XLZg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bIvakCaq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68EB340A9B;
	Wed,  2 Dec 2026 21:40:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1A761F000C1;
	Wed,  2 Dec 2026 21:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247646;
	bh=oUyg4GI+sfTc3YE7ZI0wL1iMEcNb6xkpkZMAEkaTvZ8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=bIvakCaq1vCfcykiDi3Xc4d9drDiqRRLe2h67BOSIPPM1RrfsgJLTAtqfYkzIiBfI
	 nfo9NV2m6gW7XrTJH+1Lj5NdxRM4Y2D0pFPT2vTuIIQ7OtU5hyakDZxoCd046HpE+X
	 I3poWdkvZ0emDW2JXqHFQ6oG/8DFJgJ5NY5++bV7U30sq6oIK3tpqs08MJmCSOJeGO
	 KfANhJ0PGAAlLeVX4RuB3CSpQHGjZ0pg/a/svfxERmsMpTpKG54lBUtk2yZ6ECzYlN
	 ElGOkLjE2qgBFmQjvd+OSYo61r0nTgKHWsZxeg08CJntWgZ8q/fVrwpMVcyFdncHud
	 Jz+53CYTc56qg==
Message-ID: <8b68fa6b-cc3f-44d9-8920-c79252bf4c6e@kernel.org>
Date: Wed, 2 Dec 2026 22:40:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/memory: store the PFN of CoW PFNMAP mappings in
 the anon page offset
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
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
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
 <20261128-cow_pfnmap_pgoff-v1-2-ad3733299f24@kernel.org>
 <aw77YIEHrFcxsS7Z@gremlin> <51d348b4-fa35-404a-842e-4e1c34e63a2f@kernel.org>
 <axCFJKIR6Ff-AvFw@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axCFJKIR6Ff-AvFw@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: u61r4s6fieykj4pbeetp3ns6fbxgrsf8
X-Rspamd-Queue-Id: 6751CC0002
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796247647-906579
X-HE-Meta: U2FsdGVkX1/5iJgfU4n0ye3tJ0aZpTp4A/8fwpZgCjO4aK4r6j+M0dpa9/dp+wVUV2g3kfQbisiojXCGClWyPXy3NVmd1NDWqg6kqHLyXBjNWfskAPK/zpCPpkS76yOkcAFmgmWThofea7Wdn+65eyw5hBqs1jrKhoM3alcAIQoK10BTZ8s8s96wk8TZVp477Q+Xtw4OuPOv8aJLb67WKZUebYBFC0O0eQhFHyto1CS/eNYQiM+men3sSqR1ASPhYHJHvXhoojXM1KcCULcn6RlHvYNsD29ePJ0xuxuIQ+cip3JILfRICRdmCohSybhefWm+xFEue9a5lOwTcBtkzEg1/2rLPuJa5hmZ+6TK4t0EHZkKk1PoRnAvacLEIycHHfphRdM4etVJgTlWl1dWtimquTzH7yJKN6Da474Fhy4Ik5p7UgZPIkNpijXEqntcEM3RrqLxX4bWJjvvu2tXpJpsZ9dinDpqtArWnnq8RI9YVmpLaUdUMVg/qFTOAx35L8Zpb7Rd1RdVlahz30Hl26mkiu+d7JWQ4eXg9sy8usPmVfxHT435lT/Lqag9e1um+oqaaAbXggXgLZhaA2ljbnqQOBJiDeJdLW+yJHFmr4GAPcrS9hVQ3yjH6Zmb5LNpGFFmX2ct67ZDJONmzLloYfvOVuPFCRswmj4TpuFMZL0qnHww4tEqew35xpVLfhnN1d7g2S956jgELszJtt9Sike5g1H4Ot4fZrmWruJ3kCM+jWllA/X8ZnCFqxQFqIFRxxxUvMuVVXxW6LGjHrtq2cwdDS/LeGBDlPqm2GTPclzfcK3cfZzpz7TNF80BMNibuY5HwtNdbS/Zv+UuYyUtRP1DjDmD5aCtIOvkoIjbpYg+YZQybX2eYIw3dFMXKV/pTMHdvIirCCe5Uqwt/DG6JT0qujGcHWuF8WvmGUPaG4XI2SAi03DutTqn5Og1aNw06KZXBtsHI8dwwy0pHfW
 3FgIqas3
 McrisoC6oVFrWdDIBFi9cTRfzWdeerBmtQ7S8efctcpR92MPno83VtbCxXVhEGbQ61fObMHE/oJS/tEbKGQRsAZeuxCvSGkdurirBm2/OHPpe5PgKCqMXs+nGVBBW28Ya7Ekz/hhez44KEDhUjgIC1P1tSLoxbKu9m20zVpqNFD/KTnoumOEHk3DnX0hJd4YbwmsXK1dwLmCGYsvcgjuUoHMoR0ZSZiY1BcAW1MAI+865vmrDfJqZwqUKBkeDdXXC7pSKfTz3VJ+bjLuRXysPAKS6YIscw/QpKJS2Jx2eOG6i1EmR0JMB1JpN3WLjSZpxZSvzlF5/B8m3AVKLV4w3KvlDw1tTQxi04+B4QE0jFgxi4Cr78rP7K/bjhxYHzLx84SlbI2VCkM2XSH8OMpI3hnSfZodg4NFw2zAX4sGi5dXaYVZSNbQnDfGxwtrUm8sbYFiQnxoWOPVYVx51irxAGkeD/Y0KDQWdnTfvSKfWvQS3yDDfWq7O1YItcORHAdognRCfVttIbIRtWVjCCeMoMTxizr1OSZHXW0a8k1cNltNW0kCNHVGrJB4Rew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>> And we are setting the first pfn. Hm ...
>>
>> vma_set_cow_pfnmap_pfn ? (vma_set_remap_pfn is too generic IMHO)
> 
> And there we are, much better thanks :)
> 
>>
>> Thanks for the review!
> 
> NP. Now I should rest probably, lol.

Appreciated :) I'll send v2 tomorrow!

-- 
Cheers,

David

