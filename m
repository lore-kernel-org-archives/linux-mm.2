Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1C38606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUzv3j2A
Received: by kanga.kvack.org (Postfix)
	id 3EF466B00EF; Thu,  3 Dec 2026 03:06:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3790C6B05B1; Thu,  3 Dec 2026 03:06:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2199F6B05B2; Thu,  3 Dec 2026 03:06:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E53316B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:06:55 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6829E1205F7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:06:55 +0000 (UTC)
X-FDA: 85501940790.22.0E0E9E1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9713140008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:06:53 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CUzv3j2A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796285213;
	b=77pZ98+sncpXRaNA1CvPUP4I0ixCs351pYdi60u18ScBqPG8GV5Mup9Jpbv3CFtB4FhimA
	/Ad/EfLj/niSkOY8uII8JT+zt+Cf+DEPj8BJyv83ZArNIpDZ2zM1uEmSocceYIURwLa7Xt
	BJSvxWlsGJ3XvSYbVM+Fow6pBW2qzy0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796285213;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Se5pR4Fd60/8Bc9055PkNllCg9Vfc06dp7h2v+EGb+E=;
	b=t6/o0CAttzL9SZV4XDz6qWSVY8xWQUL4Cbi24mzXS2AoT9Q5V6/eqsIt7rSxA0ujiHOtiq
	Hkb7cZkWunsu2W/yGE8ziWTHLNze3AlcNXlbft7ulYA6IklMnuOaiRroFob7FBOzOxV/cJ
	ilUUU4WfE4kDAUxCaF69+z4vHOjNmKY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CUzv3j2A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 114E94495B;
	Thu,  3 Dec 2026 08:06:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3451F00893;
	Thu,  3 Dec 2026 08:06:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285211;
	bh=Se5pR4Fd60/8Bc9055PkNllCg9Vfc06dp7h2v+EGb+E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CUzv3j2AK3j6w9Tiu60Qur/ZRISPUz21Kg5Mos29XI/+xypAbvjbRQzCY3F1ueoTl
	 e6xb0ZuCJBaHQt9PAyrHcQB6dAbEKW1OgIydgg9c8TkY7y6m7WhDUuT21Rmri5kDnz
	 xYiHRQLi0pJiEoC7KWJ2Sue50DfPSzJevpR1ahUKGtQuGBHHMBXgMkAifwXbiyud6P
	 swkWIC35riVlcV9yQcQLZ4tUUy/mdTldNyA8MTYPCv4H6J4Zmf2/YbgN9CF6ndIM9H
	 HgF9JGFkVytj6WA31rPpRBRkmIUSchlETJGvy+5I5xgWlT2CqQQ7swkQCdXJoNUgTf
	 FDQLkRNRTGOow==
Message-ID: <982c7102-5e54-4768-8ad6-d442bc9fb8a3@kernel.org>
Date: Thu, 3 Dec 2026 09:06:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/11] mm/mempolicy: preserve full-width userspace
 nodemasks
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-5-ynorov@nvidia.com>
 <9492e5f2-13d2-4392-8d28-8bcf4fd4a411@kernel.org> <aw82iHAqF-0Ys0Gu@yury>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw82iHAqF-0Ys0Gu@yury>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9cp6igunri8skqxgc9qinprk9sk8ykji
X-Rspamd-Queue-Id: 9713140008
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796285213-762579
X-HE-Meta: U2FsdGVkX1/FFjnixWJu6MZHWgSkZUzGyoOkBOpETL4vixT8fllKaoZeu3DROOpASWsOHNF+Zd1fn9v0pGnnwY2QjJ54rhC4HngjYa/80P8k7u5UOl2FbUyC8fFzys7iNfmV4x08p8Y5kFvXXYDgz99uHNk7EXKMDfGIYnVJIawpY7ETCYIkAk+K0ivni97qFemEZ3apSZr3jPz4C8x0oK6vL56nWaCb/lOTeqRhgP88S+7pHEWR72rUrfsAKSaFWWZ+CGwUF91kI6GSfWaEfRxpUYkKiT1MAhnXf3T8eXva4b4LT2fuhQW/x/An72W4n+ZzV85pxprDgXUQ9EuaJKlyA5g4eiw76SDLEk9l7pi6QreCGy+TUjeWo47TkNrWgtgwrFf3ezixYkdlx9sE7imf72a24Mp8ydke8rewbx1qVJeVOeYyR3OxGrAcPUTEVQEorwFveM02LVmT1ODMXrDvpR+X7QAre8cI4ZijbcapWXr7pIvvteLr9FKkufJXFBQwgOUC8IOMw7dLcFE/i/5/o9Me079Jkqs5URlAi2E9M+DSAJ7FYNvF9a7nj5zv1VRfmQ+rhIk3I4UHJnTCCr5cgkW8UJ4aHD5hxYXONvzOsufSdJOZsv0211BNf+MK+e/020caAViLOmcSpeWFpyKfMTHk6aEHEO1OO1oPq9FlqSGcQ1Ngrk+Z0rqYPSKo+pCrso+uHIc9poC3Da/qa7P1+JH5dHVdL87DrSWcaxIdu8wQ9P168pTUcytDFCQbDEi9d0zS0SDM1D73VWScxFHAQ+BUsUKETja8lcyejCqSigv4mqvDIcM+n8JIs0b+Y9fprA5jBTmHm2rIgGxBXLrAYBy/6yX/nog8MQ2adUGUqnp/FD/1t5ufFniNlFRe6pwjtTcHlFD1EmMS2+efv2JEcSq3pWFF/uJn92CJsLF03gzdSBEHPug+fkCO3qOt1ldd8kQRR37tfxU+Nyt
 ZANIXhzB
 eh4TdwT+uqbxgGN/hWpdhQw9HVp0QH6zJp6Seq2qn+UrtjayKMDjxr49kLTy/yDCCTezjJ1f4FKK06spadLUBx1pXhyfyKnlnAG7ttOo3ciVcQgPXCNTNxxPGOpGnVcLMEJiCG6673wnnIsBDtGH1byAKVL+WcgezBtsHCOp2cZveiM85ERl8CzC3pbRkwTULYEDrJoWPvuSFclnbpF5p/NOYiPE/P2AcgvsJpmFdtFSFk5uReNLFLJbkyVKpiSr+AxcA+QZS64a74UszK8mgj3S9DsaBYcaPkWizVc8MqDX3i8+c5XJLI+LMRYlgFRjZimXDSS6vbt0PqjrzKqxEJVTndQXakJHDYsTZ6aTJ1QIjasq8wre75DZ8I2ioEw7XbrRJbDXufRBL6Cy/6w5i04buUXYGtPEEUkuZs99dpEhIZVwMzNuQzx8h8Iy1Tgy5jZxikTPsBjE80po765xLk8UswyJWQkISPzL+DNFcMxYobQ+My6ts1dYLRHPqWu0/m0Sw0KShoGXWkM4MENXoT/cRFFb6krbZaIqk71V3knHws6jqbA/vqZf92Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[...]
>>> +	/* Relative indices can exceed the runtime node ID limit. */
>>> +	__nodes_fold(&tmp, orig, nodes_weight(*rel), MAX_NUMNODES);
>>
>> This is a bit shaky. It means that we can silently introduce new issues by using
>> the "obvious" helper.
>  
> That's why the comment is there. Using double-underscored alternative
> for some helper is never obvious IMO.

Yes, and comments work around the underlying issue IMHO that we have valid use
cases that must do something different for correctness.

>  
>> Maybe we should just have a set of helpers for these cases
>>
>> 	__nodes_fold(&tmp, orig, nodes_weight(*rel), MAX_NUMNODES);
>> 	__nodes_empty(nodes, MAX_NUMNODES
>> 	__nodes_clear(nodes, MAX_NUMNODES)
>> 	...
>>
>> that embed in their name what they should be used for (I assume, whenever we are
>> interacting with user-space)?
> 
> There's 6 direct users of the underscored API in the kernel, all in
> mm/mempolicy.c. Let's maybe introduce something like
> 
>         mm_usernodes_fold()
> 
> in mempolicy.h? If there's more users, we can always move the helpers
> to the system-wide header. LMK what do you think?

Something like that sounds much better to me. If it avoids the comments then
it's self documenting. But let's do that consistently for all helpers we need
here. Should be trivial to add.

But let's also hear what others think.

-- 
Cheers,

David

