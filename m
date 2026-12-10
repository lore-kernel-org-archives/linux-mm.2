Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2281606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIZyWSyH
Received: by kanga.kvack.org (Postfix)
	id E64406B0799; Thu, 10 Dec 2026 06:38:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E14476B079B; Thu, 10 Dec 2026 06:38:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D03AF6B079C; Thu, 10 Dec 2026 06:38:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A334B6B0799
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:38:19 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 38F3E1C3E4F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:38:19 +0000 (UTC)
X-FDA: 85527875118.05.C7E9287
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 4F69240009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:38:17 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LIZyWSyH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902697;
	b=uDoDzEzH9Lm4O35uKcyqwO0pTle+hw+JtEB2QQEfOfJnYbVxxuUNty9kzVgHiynNIDO9Bf
	zaJH86ir25gc86QxxBCfaFxVGjh+BWMMHYS0cz5IkpS1aOYTo616nQowhCbPAhrMyzUXht
	+mkm7tCQqfyiAxwDckuOnWo5XlQZwFY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902697;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X8IRFew6C/OsHQutvGNUpkqRDFk7J/Khw8gnVMUrdsk=;
	b=ozshIFz2Dgb6OPRkGo84J3AO7s+6VEuI9h6xoOa1EHgEJZ8S7+U85ncv3z6tE+j2xR5x+w
	JFMvCjqW3VJX43ThbcrLBiBhcxRZENfyfTV9Y5tGRISmB9zZRi5JoPv+UwjOTBKIgjYX0x
	mJycWFpfBaM/nLXEgDEnyYeU7AwuNIE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LIZyWSyH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 621DB42A2C;
	Thu, 10 Dec 2026 11:38:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D45A1F00A04;
	Thu, 10 Dec 2026 11:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902696;
	bh=X8IRFew6C/OsHQutvGNUpkqRDFk7J/Khw8gnVMUrdsk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LIZyWSyHZyueIr0vQu32Ce1iNz3f2EbZpjkbFiPtooPi7DNI57UTaUnCtdFNOSMEL
	 4dzwquiwEZJLLVE5yFqR+2lN7KKwugVnOvANVJdAivwTqsOjuIC4sPNCh1ktxOBh3b
	 RcFm+dQMn05YK7nCGcxcT2OO43Xq4d89blr4IMe9m4nbjA0gFaTADIujX9MmE88QFz
	 h6M+Wa1uGJc5JH5T05XYvGUWMxP0KdVeKSDVCiQvyhxReWtf3YP7CWzANXrjU8c/uJ
	 mWgVnSzmyOgXUWcLZpQqSD18WmKdVmmR117rtxoXq9UM8Zee8VTZWlKWtOB5l19EwJ
	 pOL4HgtScS+hg==
Message-ID: <54000e66-c318-4f9e-a4e0-c148d53ebff8@kernel.org>
Date: Thu, 10 Dec 2026 12:38:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] mm: always clear kswapd hopeless when above wmark
To: David Stevens <stevensd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Michal Hocko <mhocko@kernel.org>, Harry Yoo <harry@kernel.org>,
 Gregory Price <gourry@gourry.net>, Jiayuan Chen <jiayuan.chen@linux.dev>
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
 <20261208-fix-kswapd-v1-3-21028518d649@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261208-fix-kswapd-v1-3-21028518d649@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wwfpes4rmy1eqjyrj4hpgowxm64z7kq8
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4F69240009
X-HE-Tag: 1796902697-814009
X-HE-Meta: U2FsdGVkX18x1Ctx5M9OGZQKVH/OLMY8wDX5n4WCc0LD1koleilVfie90Yh7VMNSeVyew7yYS3fuVg4ycH9LSr0KrRgZbwfCuzyWfB874zmnNLodDXE1vG+yxWm2nTdqcFvgpl5Igm/pmnjoXWLipcCXLyqJGTrdcZUBFAT8rqRZfZkwDQXuK5lT66LNxJ1d0iRebXNmWYCwGeQLte8IT7BHwk/UyXqVeRsQVg+KEgK2qmeIeR6aYs817vzJp4V+jdKg/j8cp6QyVIbDw+pIWwh/+ZWlJPt3xUoT8b3C67HqH2CLquhUDGkMzn0u7d2zut+iII9hAcLQT8G5Vh4hLDF1LnaORYSQCZpzyllPzXFiwuzGuEufJqDxnKPA/wUYdhDXCzANpn/RaCymPbjXy7dtU0OGoLc4lGum4mueDlvjark+9qvEoLitlgGybWNvPBoCFk46Re/GTk5FgWrLS2hEWL3jq09rfkSbosACDy3G2VoCZ+iz5MNrvKFVIVfE/KMcWxrY6m35L8ueJA8+tvuGlp4wTNMoZwC65LUDm3vsXcOysM3uTqgSmuu/WctbeLdvmvY28mPZL9S4g5eYMvBZlIz7+av99xfJwogJWr47H4UXm8oYwRP4Yq+XdYrCcG/dK/2MytqGhoeG/jZPSZngv9oDKIoDBSnLEvcVtxEwlMyFeNCQV6b9OjVkRXyRf4rFZ7UVBnTDevAHonRyDaBQPKVt14OyhbquuoqcDcW7aYA1sgpytiXfEe+JxXBHkfWcUUp/EOZ1phUoBKIifRaw/kTI4vksSZBMMkQroLGDYD7Cp42eMyvUv6bXKeEtb+llxBTlDf5u5JmMcUZKBpDcGq42LlehPK0AZywy+w0LhtJNtW9b8ePurToIlRNJqkiI2NJtDZrwQJQ6UQFM4lEmmfh7AtI5kslacFl+yKqtkupi9wbQO/BvJrd57SkhHcA5399M+b0i31gTgHy
 xAP3462A
 GDBI9sXc7auUR/L7og+HyWflNTh+2I+2cdmo+rqtXUAf5quica6tSz/Jd+bpPXGDYhNiUB8Iogmo/nNnxoNM4HRu7N4rjqCY/u6qxx6HegDgjTS9LSIFwZYo83IVQhkKdFhp8GGIidVvKsSDo5xh6QpkCDSArK2QcfeqnqZ/9jSzyuM5td1vq8jSHVtMeoAgDlRU4B4LQ1BZIDL9TVc1rmDfzR7ixdBPW7dViqMxUoui5SsQaEB7OXcKa4O9F1e1YO6t1s/cR6aICgUiT188iMtEtHhN1cv4Pk73ehxDUDqXjkYLg6UO6sgvAZd2wF7LJxFhUXDVFdFTdV1eEyFsAX6mz8c3aY6UMDggiMBEnbnFU1Ioy3jpGYJJQ1d2K3ONjRmcLh6aV7ijH+Qz5qB2Rjpd+Ss+tYGv9yx+30mLmq3NlsCdyfZcWz9/ck28OrrxqoSP2gWzR/yTvk0T+a1yqsuC+rIAGnz+0PGg9ppqxz/+kOwQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 05:45, David Stevens wrote:
> When freeing memory pushes a zone above the high watermark, always
> clear kswapd hopeless state (instead of only doing the clear on
> multi-node systems). This allows kswapd to wake up immediately the next
> time the low wmark is breached, instead of needing to wait until the min
> wmark is hit.
> 

The subject should have been

	"mm/page_alloc:"

So it's clear that this is page_alloc stuff :)

-- 
Cheers,

David

