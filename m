Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CD41606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwVVEQgk
Received: by kanga.kvack.org (Postfix)
	id B16A16B05B7; Tue,  8 Dec 2026 06:40:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEF4A6B05B8; Tue,  8 Dec 2026 06:40:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A03916B05B9; Tue,  8 Dec 2026 06:40:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2AA236B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:40:05 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 25DE680BD3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:40:04 +0000 (UTC)
X-FDA: 85520621928.07.A1F7D98
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 526BBC0008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:40:02 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mwVVEQgk;
	spf=pass (imf22.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796730002;
	b=0m1I9kLztkj/HoVQkIj36iaQrR69nWrmpqURApQWJdipUo/t2m37DoFgjYfe1J+6+v3TcJ
	ZLBTIeTIxZNDWMZrrDPT8H2AHyYYBo2bFtm1wtBiTy6oPijYA65jVcUQVgDkKZ0ZioFa6S
	jDa51VsUB1IjD9dQ7ZNchtC8gMx0TVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796730002;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nDbEgdo9dolVlp+7k+dWC8ijDgENMnZX4FmI8Mlq1BQ=;
	b=WATn/UCpq9UfvUJR7iVLe3g1bK6HkN3UZ+NJgbOJcuDeQSTOsxfZF0K9usgEIU/whyehHB
	IlKpcmvr4ROYJsRAtcRV0Ba9VCBJOr2kkQ4sMzLm8CzvPD/1b1XLiOqfBlX0mVstseXis2
	TvUDbgIFdDxVIMHzHApUYz5duEIvpKk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mwVVEQgk;
	spf=pass (imf22.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCBB641700;
	Tue,  8 Dec 2026 11:40:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DF941F0092B;
	Tue,  8 Dec 2026 11:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730000;
	bh=nDbEgdo9dolVlp+7k+dWC8ijDgENMnZX4FmI8Mlq1BQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mwVVEQgkfevQutLZkq7H+MaRwthE1eC9j9J6GiHlQn0qJf19t2XcGYuKzoOjV6raS
	 mNpZnlHmK8+veUuBDZ5HFvNnZDqUU8rWpA2Sg/kBIImvNZWgDG+dzq5LTGnJ9TLD9/
	 Q8pzMiYARLhAWy2LZvH+gZJDNyzy2yUCAQXV0LesKygs1Ax0rpvGZ1vNPCq3QnE4Fd
	 KsNFyq9dgayi9X0YaCfAQGDS3fT6CSjJgMZ9/G9Oxw6H52bdQbt5+1oU5zO70meB7q
	 a0ukDdkDCbKnIq/jNZ/2R4nURp9T+KfP32PBUrS7KEcgng+vLQn8chdU43WdrA++bD
	 Eopfte5p8nc6Q==
Message-ID: <82af9195-8c6b-4839-acfc-956a3d784fd5@kernel.org>
Date: Tue, 8 Dec 2026 12:39:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
To: sashiko-reviews@lists.linux.dev, "Kiryl Shutsemau (Meta)"
 <kas@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>,
 Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>,
 Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-5-kas@kernel.org> <sashiko-outbox-256263@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <sashiko-outbox-256263@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 526BBC0008
X-Rspamd-Server: rspam03
X-Stat-Signature: 5gbmzh31upf95hkbi6kktns8jfiz8rug
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796730002-535187
X-HE-Meta: U2FsdGVkX1855NhFoPW38x30p3fxvdyKoMi+kzmuRTt/+suH4DJEkverYM+1UPAAOI+RUpLjxIstKBQ+a/7aA5bLrZSTcNwFQ60UNQGXLDGZa3Wg+qlLgi4YGcdTdJjT463pwOwIS9PDS/BVOhx4u0PmLM0utO3jUyywbgV4qKSnJIdWOhGeJ1w+BDVfD8D6ntULnnLjIaduuw5ECjjlZ+TcEoz3kRLZrt/zEa/xbHw1Hjg627KCA4GMz+Qx7PQ5p02pJorRccpu0vEZvbDkaKnPqE8WaRkji6TjnBTU3RBf943BidazntOr/RglNgxH2f/2uqwf2Idt/OCNcddKTzje8uxcddlSP+bfydOyT3a4tyagr9yst1WwLgs945jlMCe/H89EzPCwLTXIjG+bNvEN2NAxmOVOm5wM3eiT9lVmrjk4/4hgu/QYuODbqbjuK4GUTshZM3DXVqrKPmlScRP8B5LAkyhG6t7dA9bWuxUGNde7ag2NqjRdkw5bz0K0Xg5AHR13Lpr5hZUtOiAVwPk1rG4HW3OQxErJwA0JZr6/WhjGH+NIa6QpcP0YAi1DPF9f6kAdCze0QXH9FRvH7hHfV7SdRsValbd3LH6M4NfEftep0rPQKVyYjU2CxULDm1Xq6v6fXRQEb3DUUFuBWc5mD4TEH3QQoqprP9yA5TxGssH+F1UTV72Iy2wig+FiOKxboKMGiiBKXZ1MC7INr0r9PeO8XFl3cyQZmeQCyPR9XZrU7m0gnd1JGsFG2enM16sDrAnUhUJ41e28CKWsrNdBgttLotlFEV4mLWoW24Z2qCkm2qx5mRak3+ggffkRtynu1ljhMar7rIbzXLgCQxKIA0pqLs0ULepKL0RsyiBVP39vz/fSuuzTzFBoWIGNnXug5bX3dbehRkwOb+sZq28HTwbgMa52wRYeTnvLfZgXyvjVI1pS1F0h7nWTxJnMIfir0N8OnM+/QcPVlHG
 uMUKJtRc
 fBXpzDcdbhBJya6Ip4aVqBZaMZrFiKZxN0HeK5OQG2O+1nKYM5aWrEc+VpuidJn94pj4T8h43mACVu2WY7xKIsshS2Rzqz37tFMstOoAupY3D87hJXaQyC2cEWasv6D6yXHXY4an4yHVEeX9iL743A/Gz8UtEnHTVlmewz7im30/d8C+vVn+DeV3wWpiyyhr8rLh7M5ITnWQfn4gJaz2kikyQnaSc2S6arLnbri92/qGOMNGjzt8GHVtCciWVMUoPuZ7yHe+sF1DOWiGvOQE1mIWzWyy/W6oj2MPP7D5FdW7kysAFL90+DzNoEf4Vo8DqtOGYbYUe4ZkVpny9kQ0+lJ2IGgA+vbmt+jp/FD/JQQ2xdq8ovKRE9+6ARSR0IHoxepDge4g4S3gpfA8Q3KO+POp3HCBN8GqV+OigaLr22y3wyK3SvsX9KZlEY5Narcp1us8gn+zjHMivcGIYrF6G+KYbTgJB4BcIYhovdp7ZC4p2acTNM5fHK0UfiPQT2Vqtny4yDaLnTi41Hm3lL3Ujyc7ZAwhYbiElYI3/Jxuq8CCJYirzIVU/d2H8Yw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 12:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: compaction_capture() traces extfrag before converting
>   pageblock
> --
> 
> commit 1c3a639e35903a88d2d63420768ecb832d505598
> Author: Kiryl Shutsemau (Meta) <kas@kernel.org>
> 
> mm: page_alloc: convert a whole block taken by compaction_capture()
> 
> This commit updates compaction_capture() to convert the migratetype of a
> whole captured pageblock to capc->migratetype when it differs from the
> freed page's migratetype, matching what try_to_claim_block() does for
> freelist fallbacks.
> 
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index bcd984d4ef700..be4f1c07b5c22 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
>>  		trace_mm_page_alloc_extfrag(page, capc->order, order,
>>  					    capc->migratetype, migratetype);
>>  
>> +	/*
>> +	 * The freelists convert a whole block they hand to another
>> +	 * migratetype, see try_to_claim_block(). Do the same, so that
>> +	 * pages freed from it later go to the right freelist.
>> +	 */
>> +	if (order >= pageblock_order && migratetype != capc->migratetype)
>> +		change_pageblock_range(page, order, capc->migratetype);
> 
> [Severity: Medium]
> Should change_pageblock_range() be called before
> trace_mm_page_alloc_extfrag()?
> 
> The mm_page_alloc_extfrag tracepoint derives change_ownership by reading
> get_pageblock_migratetype(page) at trace time:
> 
> include/trace/events/kmem.h:mm_page_alloc_extfrag {
> 	...
> 		__entry->change_ownership	= (alloc_migratetype ==
> 					get_pageblock_migratetype(page));
> 	...
> }
> 
> Because change_pageblock_range() runs after the tracepoint,
> mm_page_alloc_extfrag always records change_ownership=0 for converted
> whole-block captures, unlike __rmqueue_claim().
> 
> Calling change_pageblock_range() before trace_mm_page_alloc_extfrag()
> inside a single migratetype != capc->migratetype block fixes the
> tracepoint output.
> 

Addressed locally, the resulting patch:

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c3e949053114..cd2c80343778 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -770,9 +770,18 @@ compaction_capture(struct capture_control *capc, struct page *page,
            capc->migratetype != MIGRATE_MOVABLE)
                return false;
 
-       if (migratetype != capc->migratetype)
+       if (migratetype != capc->migratetype) {
+               /*
+                * The freelists convert a whole block they hand to another
+                * migratetype, see try_to_claim_block(). Do the same, so that
+                * pages freed from it later go to the right freelist.
+                */
+               if (order >= pageblock_order)
+                       change_pageblock_range(page, order, capc->migratetype);
+
                trace_mm_page_alloc_extfrag(page, capc->order, order,
                                            capc->migratetype, migratetype);
+       }
 
        capc->page = page;
        return true;


