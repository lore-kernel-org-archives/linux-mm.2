Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A38AF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmFOHQ4B
Received: by kanga.kvack.org (Postfix)
	id AC4356B05B3; Tue, 15 Dec 2026 14:02:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A4D926B05B4; Tue, 15 Dec 2026 14:02:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93CED6B05B5; Tue, 15 Dec 2026 14:02:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 669716B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:02:32 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C4BF6A0A32
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:02:31 +0000 (UTC)
X-FDA: 85547138502.09.6F8EED3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id D328F40011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:02:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jmFOHQ4B;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797361350;
	b=x1jyQOo947U8i4qBEF4n4gslDcwWpCVRQMZuPTw9NBdYlV7oiS5Pphy8bLnn+5mTyD5jTX
	j4bnm8YnVKHX+v95hY/j/VyqI/bhi2fQwgN/WvwNRVlcbNnJjEyLjC+L+RXqEtEwRdBF7j
	WLDao04vIgT/EHfDGZpcTuMUjA2i49c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797361350;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mBa/UmdN/UKkC1rMT8zSZpqYycca7qOEUmeiAMhyfwU=;
	b=UJNdouVfhF+Hzf2Ypx9AeXfBBs1uAKr/jwBVIzPviFWBuG+szFkMo/k6QSmZCE8x3ultJL
	iOnILr8XtlIKehB0Ey+EruLhPcoDTAGTEFuumpraqzlpqB4d4Vlc/I5ENbxabFldgkzv2K
	oMioSxzuqKXCtn/A2D5IvVou6vvySN8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jmFOHQ4B;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F085240020;
	Tue, 15 Dec 2026 19:02:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67CD01F00936;
	Tue, 15 Dec 2026 19:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361348;
	bh=mBa/UmdN/UKkC1rMT8zSZpqYycca7qOEUmeiAMhyfwU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jmFOHQ4BANNwjEsn3ZvypQ2PBo9BvK76ThedzLg6CUq1F+UokG3fZFqpk9jH/b8ns
	 0tLsCLr/7M3YOQZnapi2crTPUnTOzVRz/9ipQ5g0OFu+R4AYIpx1JFF0+Qk42iGv8F
	 Otx7rC4m0yp0sd8t7Bx37L/uqiW8gx+ACPRxxk0d5fW1puUGzdiuMp9gwkKq1epT4+
	 vglZmAEEaBHcsA55QX4vvX5DD8YzGQ/+f6IfDEOWtT2KdqpfYUnVn5ayrJkq0s+Uj0
	 t8I9WR+XnsUhl71T0JJV5mZcTaKj8sSWo5AS8xtPOURHGQ54bDx3oWhUUnMbvJrxnv
	 PTgLIpK6JYcEg==
Message-ID: <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
Date: Tue, 15 Dec 2026 20:02:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: Chris Mason <mason@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org, Linus Torvalds <torvalds@linux-foundation.org>
References: <20261215141331.35341-1-mason@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215141331.35341-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D328F40011
X-Rspam-User:
X-Stat-Signature: zha3ouq34gqqggphr8a8uxf6xhk8bmua
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797361349-362928
X-HE-Meta: U2FsdGVkX197PQwmNf20CNkESVmi8U53Uymg3kQfQCqJyQpv2w1F01blapsBAT7Xr0m2VuOQYLHwuzTNlv/eelLoW0nTuDqFsMXucPqN3Tm1WiQMqotSzvv4s6H2DaZmBqrE0XAgVPfk33hO+rXs2URN6jRdGikaRhdvIKxbfaPxx3lDDiXyTke/Mk/l5faOZjqYWu9mbUz7irUlz+WknlNmtJy34l7WFfhmHjLN8f41l4whcQFd10nUg+yqSezGH+Qqm6EjuK2xWSqYFzGi2nFzswYmr+HzqEGScClbMNGQM4HsT+ZqZwtDPlz4gs8kPD5a57XVrDnOuLF6X4QvT+cfZ1Tj80TnUmb1qtgDLb+tPHubseDUWzEDTQbsdLam5RaEixLUdpArvYFqFeihm1ucb4toV8W23dPpMS0Z7+6iepXXv86naBabxvFasiAYDmfVETH94BO+zi6kZ8D3NuPHJkuTrCa0wEK5kDNwEmwBK3t1Ijk8ZnW8T7r2XeddbxGbbYMC7r4PQlh1cRD71XNBjRtF8MXx0GbD2khrc9l0VyyDdrgBMiHMuU55AMoLpypJqEqf1VH3CcYnnHwqQjZb5C4ciMEAat7nn5UF1oCJyySXNhyh2CE/vA0rosw4AtpeMdmA0eBc7YdCl4E4VRkGFJIEXXNYcgKHKGKtnJf/tVAd4Q+nt8J2EGRFMNAbvh15d9LzEcH9Ec9LXI3FktcPcj33u6+JSpoRC9mFNXIY8YwY4CotXKKFvwXO8G+9zL//LTVrPXK6RE/XaQ9GvfdeMVGGLcwEYYJhf7Hzt7mZyY+8eCgSTlcAyondp6R1kcl/EL2w2yAhILkPhgmKD47jxRbWkpBe5xzzqQ3983VwXgDlRJxSLtLZOQYBo0ybPUViIPvb+GmHPClIVTQ3jlAUwH6P5m2mpY8kQMy9vzZ0U8u408em4SjfLe807VCeFz/tvKcqWJMdSF35u1S
 vu1Twzf+
 uteQHJIDFV/8/1j+6UdZhAAkqxLE7aNXOc1Zpg0AbNV9Qs+XUCVJOIRvs3FRp5dsHE7acp5LPJDQyHVh83oPe/BdcM3Lwelaj5CckidG+1mDUBJwsZW/KOcnBvZgbax8t/1K9Ny5wjPK+quDdp7td2aepZ/Wc9Mf7DB1jJ1cL6HMjfIegRWrKsnIbvKL2JnsMYSBv+cpSgpH0oEbuN25YijmzJ8/oAi63ZraZSs/lRvXAA1yhOZytHUepn6eyzqNfg3LpkHMLVTA74JBWw/cUqHmLMeKkQRMEHMbTxvSdlfa/1mIJQ17aWGrueWfsMqu5qe5nnXOBXx0RVerwLo0H4GKh0+ugNbZ9pw8oCdWxpiy7FHU8uu07D22UJJj7ggeUVlE5KULhF5V+xOj2o8lcSrc9zeKKv830dooPD7KHr9QB/kuLGRdcUHz3ocGlEsqCZPDCLgNiAX5swf3vs4YRq9b67etwwb8tIlYZeRpHWBGRtpVXG3sl8VaueIvkCozZlbg35vPOm1Eu0TeAQNrUFnJPN/rdnMnMGHwKejab6J2g9MOgVKaxiTgihw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:50, Chris Mason wrote:
> The deferred split shrinker oopses if it races with the migration of an
> unmapped anonymous THP.
> 
> A THP stays on the deferred split queue when it's isolated, unless
> migration manages to split it. If the process races in with an unmap,
> migration sees a refcount of 1, and drops the THP without putting it
> back on the LRU. A shrinker that grabs the THP in between is left
> with the last reference, and splits the THP as if it were on the LRU:
> 
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() == 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
> 
> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper") allowed splitting an
> unmapped anonymous THP.
> 
> The fix used here is to test a large folio's refcount by freezing it,
> and to take the folio off the deferred split queue while it is frozen.
> 
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")

Okay, that's would be a 7.4 fix .... we're quite late and the fix need a proper
thought.


I'll CC Linus, but likely we want to fix this cleanly and likely after 7.4, to
then backport to the fix to stable.

-- 
Cheers,

David

