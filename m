Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82289606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMxul6nZ
Received: by kanga.kvack.org (Postfix)
	id 929F06B05B4; Wed, 23 Dec 2026 01:14:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 900D56B05B5; Wed, 23 Dec 2026 01:14:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 817316B05B6; Wed, 23 Dec 2026 01:14:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3B2326B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:14:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3FCC41C46BE
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:14:21 +0000 (UTC)
X-FDA: 85574233122.13.D2C3C2A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7B62E16000B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:14:19 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LMxul6nZ;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006459;
	b=KqIsz7zSjjPX9fEbIcYL9DhgRDD36EDyZVH6s1GxiIPNp8nL+DIBXSZKVWtTKNLJ3xd/I9
	O62YDg15sz3WNxLw2b5dPtxEbqAC2Cy9JPDRvm5wNoPKdAIaP0MDXyhlh3IIUpDG7QNOsD
	+aMOWb15AYtAhBYCGf4rAgKzdHaHdBw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E9TyUC1I/JjIupjHa+Lt5n73BIwktii6FcKWl0RmQ04=;
	b=7NtyZKMXbej/8YXchrYtP0zF7hV4EApAKmZNCbbgmKOjMOKFXCp2kxNIBNhN59M8D7r//S
	Rf9uP+HyHftcxC1NN4vH729VgWidWwokSDr8/cVecUVY5Zrff+NV013MT6PBPMemXnps2+
	pg/o584+LN9oPbut1MIj4+SWDE5+k2Y=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LMxul6nZ;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F1C9613FF;
	Wed, 23 Dec 2026 06:14:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2891F000D9;
	Wed, 23 Dec 2026 06:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006458;
	bh=E9TyUC1I/JjIupjHa+Lt5n73BIwktii6FcKWl0RmQ04=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LMxul6nZJTj8ixEOChHQ/CFDkSPkW6brrlp9GEBT34VyZ/z3dXwb03IwSTmkaG8fR
	 N8utz1MA1GuCPjK6C6b5OkRkqCGnfhHOerefBMfswfgVApcZNjNkBdqJF5mr9o4DN7
	 iyTEKGiq3zPrF+3eT1+YOfGAWXQoWZfTIA2aynpcEBQIpeJm4nhW6VRyYqOExSuQP5
	 sdWnEEvghuj8CFv9f7403Z31XAAGJcl1rX/OWkC8eks6wkSJQeEh8vE/g9fzTsKgZH
	 g//4QS2GeLiMTvbgtjjfu2zOZ5IAQKUaM6w89MHbjBxxZnVk3KcdpFfgiq0YcEzg//
	 3DDg/1ysq69lg==
Message-ID: <1e3c8d10-c84d-4409-ba04-773104df7b2e@kernel.org>
Date: Wed, 23 Dec 2026 07:14:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hugetlb: mark boot-time gigantic folios as not tagged
To: Zhenwen Liang <zhenwenliang@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
References: <20261223053956.168184-1-zhenwenliang@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223053956.168184-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7B62E16000B
X-Rspam-User:
X-Stat-Signature: t9jynjbxhhjg6doygmcyfc61r7nky7xo
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798006459-816735
X-HE-Meta: U2FsdGVkX18JdGTXAwpV0zrkeLtm8CY4XewS4lbUxqBYdUbK+84RbTDYfBY2Jo+w+k9IyrN0jey25Z42Bq8hnq8cWxiMHtNETqwpItWXsX8QR/TdeXgHmk1iQsY6Bnwm44U411Jrzk95ALUTHcvrNgbBppy0M4RVa0RBa8lrAxPxeZEZxbrhI+YnZY5K4IjDnnhAngT0NN4y4QnKOVO6qkAQSsgI81ySgYzQ+dCEKOjo+qUXA75vibbHE9/rFL4KFH3LnN41dX0LZsKXPo1dBa5oaOPw05pY0AccNG6XZZPeUDr8r0NvD5XGMxMCKmQCAmM6rIe5erZZDE4N+bm6mIXVxMnmMRt0T0XB/M+7HqTNgbi+lA2VkBvUml6PP529Im5mOWJFFjBUmdi1ekP9itmi2iYuvHvmiY3aibU1g9Ba20mOINdKTRZVdwjyaVeeIcj9fBoMg55nFDB5OWx3Fubz2r89U4DJbI9O3raMwq5Udx6rmcCzPWYSBXrxfyVLlGHSBzNyDEAbXzOeaOxvGyLJ8ZE8tkmeeAX/TfF+iDET6jpAU+zsrTqRUbalpnsv6cMFh0qsvZ2Alz5elRtT1uTM7vpwL4K1w8M54CKLGDvxPe3IYjSvLOBalMagBcS/Z4z6Vl7fNUkrtL28naXWdjsuGnk3iDor/5Nl5CXzAIF4Tyk3GLKg4vaKjlVSZva3rTAl3DTWrNLhBjE0PHvdYS2v5iPT/tMLeEGcqxGqnCa+nVygd+1BMyNKC+HFWIm0Ea3UosyUIQURR4khH62lojwEQkbn6ho45CVYO9hTC/F54vhDlIdYNX7oRmOjO/dhDvnXJnaLkhCT0Fs56pc0rUqZFGDUCTj0KDUTgtbkDoLKC5ablYiXgoKN9cr4haRBpewi+JP2tx8c3r0PZqNiHLXAf0UAWaSCh1trG3KB22B4GfuvUl7rKzhpzjiMBzYwBCJl4CXLjm4s3+HXcAi
 o0B++t+3
 V4g8rCjwO9EsZ3ylNHfblNZLUHsM9T6jUrl/axOti9j/yLUCp6jjXYVMX9QzT9kWS5fWejCYMf0uJjz402Xz/YF3ZWRnKnH4bjWdVHcGJvphmsj6DuipqHKq8qdxcw196ilvgeXXug6E3ZBwc0auZb7plJMQ4P9VzecqDsAxIwRWelBLCGRbZjE4j6g3QwU9Y3e8EIpuyncIZ8CZkw4KR5vyujiXDKAlNmWfpCgle7b9gXgWI2Nfny7xP2tlqgP+ESd8aWT5xyMnm3Tm5RT9mRv9jxV9HURNI5YtHXNAYhWIh+5g62PeHLc1sIuCzuxJ0tpgn+HpCV7ZpR+tRXZAWRAVTsI44NI8ejpI3Eynf6sV7Bp8kw8uLWtP5GXgyUk6tRQ0ZMXniNghB2G4+IY6NhroJiTAUXL+MYsjBC2qejTndX14GblzQBPgRz+Y2yPLMiGoMelq9HkR8AycWLTKCR+JkthwB4mI46p4oRXjPcybTnurZokhPSQnKuUB7641gefDy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 06:39, Zhenwen Liang wrote:
> Gigantic folios reserved from memblock at boot never come from the page
> allocator, so their allocation tag references are never set. With
> CONFIG_MEM_ALLOC_PROFILING_DEBUG, freeing such a folio warns "alloc_tag
> was not set" in pgalloc_tag_sub(), and demoting it warns in
> pgalloc_tag_split() and again when the smaller folios are freed.
> 
> Clear the tag reference of boot-time gigantic folios, as
> __free_pages_core() and init_cma_reserved_pageblock() do for other
> never-allocated pages, and clear it on each new folio when demote
> splits an untagged folio. CONFIG_MEM_ALLOC_PROFILING_DEBUG enables
> early page_ext, so the clear takes effect.
> 
> Reproduced on next-20261217 with hugepagesz=1G hugepages=2: shrinking
> the 1G pool, and demoting a 1G folio and freeing the 2M pool, warn;
> with this patch neither does.
> 
> This problem was found with AI-assisted search for siblings of recent
> fixes; I have reviewed the analysis and the patch.

There is an alternative fix on the list.

... and this is not urgent material [1], so it will be ignored during the
holiday season.

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

