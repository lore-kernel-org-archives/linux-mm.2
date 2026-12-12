Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BDAB606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OnqsC623
Received: by kanga.kvack.org (Postfix)
	id 1D41D6B05B7; Sat, 12 Dec 2026 11:43:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 185036B05B8; Sat, 12 Dec 2026 11:43:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 072F46B05B9; Sat, 12 Dec 2026 11:43:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CB4056B05B7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:43:04 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A20181C47A6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:43:03 +0000 (UTC)
X-FDA: 85535900646.14.198685A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id C35EC140008
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:43:01 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OnqsC623;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797093782;
	b=gktPLr+HQj6hLFT5pPKyPcPvRuTP7XaiAxITdx/lY70fI4Fa1itwEvetHslHuUqqFAl8KX
	FnA+0R3zir1Ao0rcUyipAymgaKSBbLp8vBePBsFVPH4jl9IzdkU25bv88TvvCrgjpWjbRU
	hGXQpKRiKKWLDoInq3B+e1JrC/aQb/s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797093782;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0n1dOhmSuSpd3HyitDdBtGsqM00LKpJ+eJBfG+kEN/E=;
	b=Gi9YiEZ4lV154I0Td41lcYgr9qRm4F42A31qhyyvsPr6PvuiRVgtO/rG/eOoxm8xsDDR2d
	kurkov1Xjp2xBIlmoq4d+uvUwS5LtxjY+PiqGkOoX7Z4TdPAYXRkaSMEFaPxt4NfQYegA2
	IsCkYQI7gwKo8lrvhiQzt+k4WZjyglU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OnqsC623;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E77FC42EAE;
	Sat, 12 Dec 2026 16:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24ECD1F00936;
	Sat, 12 Dec 2026 16:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093780;
	bh=0n1dOhmSuSpd3HyitDdBtGsqM00LKpJ+eJBfG+kEN/E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OnqsC623Vtc2q7LvmtKdqmlgtSMihqG+8y9acLkxkjvbjKYIHSPMBzxw1NenndpzA
	 K+2PGpn5BZUmDrBpHv8G/+/Fs/9cbqpKiQF7vC6cBWKmhx25UdanPOEBv3f/qS4d7p
	 WooObHWVaE+9/zSJG+zfRGndYCG+ZtWuMHsIIgZiZG6uO2PY6dJ52Xgn6kizNJ6HTS
	 xUfpGuXtq5j9aWRfJu3wH1YoTCdE1lmONtQwPzk4jfrKr4MuAcZHQoipLeHq1CZcVo
	 CP6n6nntMO3hIO4FoCurWsKxUrljpo8/f6GNAzFsd9lCaNDOKa3ToxeDeFbPxqSkrO
	 Q2zTA5O9Xgzfw==
Message-ID: <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org>
Date: Sat, 12 Dec 2026 17:42:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap
 writeback
To: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
 Chengming Zhou <chengming.zhou@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261211141555.1093608-1-alex@ghiti.fr>
 <20261211141555.1093608-4-alex@ghiti.fr>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211141555.1093608-4-alex@ghiti.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: q8u6dx6i5g3cwzc4ukks1z8xmfdosxjp
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C35EC140008
X-HE-Tag: 1797093781-942544
X-HE-Meta: U2FsdGVkX1/F8wJaz300PwyKMtb7sa2i0BViKfCyjxUA9/1M0uPr5GHAsYwh08mhKLeLY9y7if0zDNpD10eQ8eeC8TReCGN5wzjVKP2M359Cb+pwpJ6xwU7rJNYWSSMuEmSsAsNs/SOHdw5B7VX8IiPKLlHdD1SYICbog9OWzgY/ZWBT7wnXx2aDcYkDGBJ7O0gGBHAuk8uzmzMaC2WznL5Hm8ADgHaQqr7csKzsRgN20l2zSg5qDsG4gO8Q8cl9pitiY6kmVAlHh91hgIchwqgaG7eP84MOQrIOMEyoeYoPuuzXz7MzmhnDXB5lyCA8Q/tSG9ZFphxbp06zI0qF+Q+b2Bi644oYauqWrrToM5w3R71mxvZ2uapKcgbNCH/3Bv9rxHjDnMA2Y4e812K1QVq0tNl+Q6buvLMAZY28Ov1np+g8OT0879AJPfD0auWfSeq264M6yM99ebdlAmsVpNXNDxBeiGr1pPw0wEW5xkKMgJLHwBaXb6MLJvkWY/Ra7y/KSgreXj4O24i0rhqCGpCwDZbyCN+c49MgDBxy2XrWWuEY4Vg2d/iMS3DpgpuocvPlqmG1HKCTOUAt+GqyXw2PlQD67KKoNUr++XzUJHExW9c/InBtK3oSXkfmj/ueU8gVdE5ha4i7tO3Bf8QAoBJysWvVjcM4TbPSWrUR6aa1/TdIK5Nw7F44sg9lurFjvhUUqUrrKoULaWm4gWI7KuY6nKUNGg8CxxofwpJy2vUn248eGBqXyk8GscTRDPLn+uMd/KYpZu8V7pveW8WDeO3zunFiGkkS4lAjPF7V4nQbH8SPJ8LA8nQVP2OcuFrKvTaRrBJ2PT4RNxcWHlAmdPT7BRjfJ4UZKRVbaavM7En69GEbC/lLMt7mCqPRH29zVkqtpMj5uc6+ALvuvSYRXJz3hmjBA52bNibMYL+HhCa5QGcrdViX9oTqaBPWGoAeN0ESpqZFTDOFst+U+lT
 n24TLk9J
 gKdHcZr/7BFmCjffHFSqwCdEOqzEAF1d/ewyaIiPbkdjUbmefVI8SIqVED2818lmxjPLWvBJyfUyWEpP33v9kjbZ8f2iRyHlhnz8MLPtIKxYSI1NuaUIqql2gPMK4MlNAuMG2gXkt8ZfJl2KN4uI+r/TyyVI3TCrTKT4WcBsWDCOtBpoFFdMkxc7UWeliVTTmreqtQZN5pco9NJxg6z6r6T3YooteWsLjoTPRYJnstVc/p5lOqjBhwFUjtcf8PYx6cBSWthayh7/WvbfrIh7kXO9DGmN1mvSmWS0F6qj4EGtXDNwwYcgGQGuGIS6M8q4dLLEgCAK4cZwegZiMGmwQY/5Y14AwGasGpTp7FLQPYXwnv2DLJOSTv9BPSfKa0p6ARJ+IkN7MiF9mbNcWfWKxtNDuTmeLYuR7DqgwTxA8AvSdYdU3Q6dGo1XTinGgM+vgQnHXIF733uifdFSbbtQh5etOpSz88f1Hj9kVbDP9FQsq75nQ/qI1BLNAwCHQFi0Yj8j6E2RUdrvjMJzttv7YRWnzskS9k2AG9OlKLcMiaG002lNCx/cJ4hdjOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:15, Alexandre Ghiti wrote:
> A zswap writeback buffer displaces the swap slot's workingset shadow, and
> a new shadow is minted when the buffer is freed, at writeback completion,
> or by reclaim if the completion could not free it. The slot then looks
> recently evicted while it holds cold data, which is why it was written
> back.
> 
> Keep the displaced shadow in the buffer's folio->index field, which
> nothing uses while the folio sits in the swap cache unmapped: it has no
> ->mapping, and its swap entry lives in ->swap. When the folio leaves the
> swap cache, give that shadow back to the slot instead of minting a new
> one.
> 
> But folio->index of an unmapped swap cache folio is not always free: a
> folio shmem swapped out keeps its file offset there. So use a tag on
> bit 63 of folio->index, which a shmem file offset cannot reach on
> 64-bit. To make room for the tag without reserving a bit of the shadow,
> i.e. without requiring that its bit 63 is never set, store the shadow
> shifted right by one: as an xarray value, its bit 0 is always set, so
> dropping it loses nothing.

Yuck, abusing ->index this way is really disgusting.

-- 
Cheers,

David

