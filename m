Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C94CE606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iyc2FKqW
Received: by kanga.kvack.org (Postfix)
	id E0FD56B00EF; Sat, 12 Dec 2026 11:29:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D71EE6B05B1; Sat, 12 Dec 2026 11:29:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C13806B05B2; Sat, 12 Dec 2026 11:29:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 56A046B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:29:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CD2D740D4C
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:28:59 +0000 (UTC)
X-FDA: 85535865198.01.825D6A8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id E2AA3140010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:28:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Iyc2FKqW;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797092938;
	b=jspQvdd+GEBzKhWZbSS+HN1nkWPvKw3RiMZ8T4FafUC/CVuHgSBgdL3U7qiZXxDtELBans
	zmsu1nWok/X6pHkJGCCmoZIDTw18qoBf0yPpvUzCLvxfOGlkG3izLi4J7mSOCZhAgXmr+I
	ry6GwY4VBCQ57LzKFT0aTr7y/601p4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797092938;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kRuhIcVYQXgjJXa308oWqko3ZDwLhb3K6qEboiPXdM4=;
	b=eAdOsrY2+U1iI1U0pYGaPmt5TE0fdHlF4xBmhCkErvo6Io0TS2xXzwDg9cYK+GnPsPlahx
	V90ZqO5zNM7fNTHwFuvQakXK0MrfS8ZDj6Hd7l0GrsEGQKll3CmR8IztThTOJYQFMx2v3s
	9YXlhZrwyMOLzR9yP8OWs1iOZaDRry0=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Iyc2FKqW;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BFFD451B4;
	Sat, 12 Dec 2026 16:28:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6B51F00936;
	Sat, 12 Dec 2026 16:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092936;
	bh=kRuhIcVYQXgjJXa308oWqko3ZDwLhb3K6qEboiPXdM4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Iyc2FKqWBFAALVFQ+WVfEFAwAkVSxc8b+sdzpSkNQ+Dicte8Cn5XuIjyICalSDbe9
	 z+0ucK77vboes9C0ApKEUnJHiDwIuBAMaLys6o1ZtvOHKXRD611vnlRmG3kqRnhuBf
	 ibz6cil76PRRrPe1dvNlV524+BhT4jgsqICUxIeA1Ievi2iRWrAKY8nIq6MMDjeiA2
	 SLDjtlo8V1ggqQKjaZ7bqr3wLLx2TqnlEG53Vx2EASqLkP62le/YkxYu0x7BxKckL1
	 Q/9bTlSPOuCA+X7D0ZQ8XTM10e7yFK5a1u6aphpuaAxP/HPfp4FtsUYKQigYyQ2czR
	 9woX/+HjW91zQ==
Message-ID: <6a28dd13-ec66-4e9b-af6d-971f3328391a@kernel.org>
Date: Sat, 12 Dec 2026 17:28:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] mm: Pass gfp to user_alloc_needs_zeroing()
To: =?UTF-8?Q?Pierre-Cl=C3=A9ment_Tosi?= <ptosi@google.com>,
 Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Matthew Wilcox <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Samridh <samridh@modal.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
 <20261211-mm-zero-thp-tags-with-data-v1-1-7503207c0d31@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-1-7503207c0d31@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E2AA3140010
X-Stat-Signature: 5fgzz6go3kxc3zkcsh366rps1j6xy8i8
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797092937-246210
X-HE-Meta: U2FsdGVkX1+fUNFPII4VVcf2sj34K2iEi4VYuhSuDRn5qDL6NEYVWeFLsP5ycWtkQW9/5Inorg5vhvOabXV3iL1Ls7Y4tWEVZ8WVT3wZQFtx7qQrNqdQ+wH9TphZ8RHDXDrSS+bNwDKjsKkOD3JeWomylBDRFVlPqVIFBx5Zoab6FdzkNdEs+n7NOb1CePhazAIzMFjvuLnG7q9jY9fB7C0VwJPa6SJXtQe4nx1NN7fJ9OHCClTl2n8irZxeWDWvfaWY1UMKf4MTtmKG2t348ZD9LubSRIcgaWXOAq5IwHxCmIiZBCNbtUxp5lo5640KsHGjwz/fgxpGyv/l9Ao3mNGVzuKJh59TV+WOkK1rcBwCQQ6Ok0jVHfRssXnflPBTNpmA0HKdFt1uMuoaCl3irFtHitlUcpnZpU6HXajSdl7xo66QTvSihmg5BvjxejRKEUUDHcRV9PQgudFAeKOEEom7a1yZY0zfUqtZ7qjmJ/BaPwUmRahnEQ/TB+HRv7KVUqV/cUgd1+mRNVu8VqE3aanb9OBsnpAEHZ633Zx92JgR+UXs0dm06OCYzTggfB4W5hOqUPwZGETjfkDERNysf21vXnRb4eXDiK48IQAY5ooyaerBnNsMSN+2I6zadrJe5db/Ptnp2RgkQI+OeyT/BkRWxJDjeK4A47JWAsD1is9ZbEpV0qdKU/+1MdnVk84ARBUsB5whaOj+YxtszWVYDBfMmQ+szFxjN+DiiOQGIU13/6vgBsxKRMJfMLMPGpCLpf6px+12m7CLybknF/xCGTRurPU6srumNqIRisZOLryuUBUZH1obQPrBBxI9A2w4jcY4JN/48zfBUPz79nOZKAz/tuZszA+PcE4puJVSC/FLIXB2RCVZ6DGtny2z97hXQXXZFhrkl3W6y1zXzwTXtQ2yyQV+h5DXKOMwIrzWzJPfDw8ynecvu98pdVXOru8+ajIfzcbp4yMpZhEmSwR
 uzErim+n
 1Jwg13oOH9PUzaUnCC58GM5gb1jJR7EAOLW6mcBpEXAhqr/C+mw9kHiHvWLdwDDjxWWFV8vdbusJnZbLhXbo6vPBut/FwLzmfElJ/KtnYADIxli4c809jEQe1TNPEKt8RfZL7TBFjYejhd8eNtr1NA+PjchL05p9szRKVsybwUciX8pUIzbKhHoad8OXLSwI5bcHlAttvszvpZUVAOvw0IC5d2QfP5WQ/B309VP2A6a3PQiR/Ls+rec6dWsnKUXCpmGZ0qXrxEPcOCXs6v+FO/bvJb/RQvdhIkKcIgIkQR+bppWPZ/njewbiWwZydBHO4Mh51L/qeV6NJOv/l4aWUIwx/THF8LknrQA9OcXuqnM4voy390vsOihGJsQ5MZpK2ExlO9uwwFBBWBK+HPBOexqOR/7pLwKgsXPBjK4F7XJADIaRMq/CvfAYC7sYh0c3k6dMPkyfo19H9rLb8+MIFa5hk2KLLKfZ2ntWDW9YPk7+iFGf76dXHr0VStWVlu3sjv07BOfuGgZPZGKjv9mlkK0X5KVFW0hJcclcoQzy3MHcon0cNlZ6jEalXrQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 20:45, Pierre-Clément Tosi wrote:
> user_alloc_needs_zeroing() controls whether user pages get zeroed and is
> commonly called on pages that were just allocated. The allocator can
> zero pages itself, in which case there is no need to zero them again.
> 
> Therefore, pass to it the GFP flags for the allocation it is being
> called to evaluate, such that it can detect whenever the allocator
> already zeroed the page and return false accordingly.
> 
> Note that it already covered the special case init_on_alloc=1, so this
> only further extends this pattern. Architectures with aliasing caches
> are not affected. It's also worth pointing out that the comments above
> the calls to this helper from vma_alloc_anon_folio_pmd() and
> alloc_anon_folio() were already describing what this change implements.

Yuck. No need to look any futher into this :)

> 
> Update the callers, none of which currently allocates with __GFP_ZERO.

Yeah, for obvious reasons.

Sorry, but please don't touch code you don't understand.

-- 
Cheers,

David

