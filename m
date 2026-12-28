Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FC56606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 01:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V8PFfl3D
Received: by kanga.kvack.org (Postfix)
	id E07436B00EF; Sun, 27 Dec 2026 20:51:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB7946B05B0; Sun, 27 Dec 2026 20:51:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA6576B05B2; Sun, 27 Dec 2026 20:51:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 996466B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 20:51:53 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0478F1A051E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:51:52 +0000 (UTC)
X-FDA: 85591715706.24.54B766A
Received: from out-44.mta1.migadu.com (out-44.mta1.migadu.com [95.215.58.44])
	by imf22.hostedemail.com (Postfix) with ESMTP id E0C86C0004
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 01:51:49 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=V8PFfl3D;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.44 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798422710;
	b=1eTLig2L2T8VAOd10wzw0F9pn2XBYX6LoNIyawPJbaAqWnOu5/M/6whB91W5OIsx7+TOZ8
	w7e3rYR9ycQ+MU/5RA2vo9EjOI1Pn2YQeMObFZjPq5t9xXhfvdwkX/uYm1CWX/Rxa/IcEU
	q+2DSph5opRRijChA8H7nDXbxeAVlMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798422710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lWu1thxVAQe+xqdyS/C92z/AYXIZRKMM0bS7nZlaRxk=;
	b=73e33NLlnmS4MzTFF2F0jfUIM/TocpUDMrf/IZ50pyvcrozBuFZF09/JNo3d07D603cY/g
	hPH4+g2S7btaB96M5uJEdG2Upfr87v5SFhzEJP3jdl2+/KWP8R4g8SJ0ZZkg08kQeGj3BD
	NKODtepkj2NXR4FbB4H0dvvlny5vp2Q=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=V8PFfl3D;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.44 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=EPa0utWkfHNVY+zMAHHY2sSMR9MS9O+TzzOKPOGgRQA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798422708; v=1; x=1799027508;
 b=V8PFfl3DfTQGPWJX+efcGz8dQ007ENujN48uivjG/zBSThJ69vkU579C4kHK/v55GtMolf9Q
 f0zWbttSbeKl3u1q/bOOHR+7sTsjeGYu1UuODbloLuAgVqmKWtOKjuPcDL7fQG+NrogvLYoOCLT
 r9Obi58D3HMGuKWELMXRxlOs=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id a93467964fa0b12e;
	Mon, 28 Dec 2026 01:51:47 +0000
X-Mizu-Trace-ID: a93467964fa0b12e
X-Migadu-Flow: FLOW_OUT
Message-ID: <9d5e55ea-2595-42b9-922d-a2450e84067a@linux.dev>
Date: Mon, 28 Dec 2026 09:51:42 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E0C86C0004
X-Stat-Signature: 96rs9rs7mytxo3c64wd7tu1i9yzto644
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798422709-830731
X-HE-Meta: U2FsdGVkX1+UMqiEmQvQ/sNGIG//Sd0JxtFWmzDZh2+Yx6hjPlFZbpgQLpxgNdlVUGiwXNdpQFFjSfBc19xBXrjQSUuERzlUaA9bYor5fJOdFlWjBUpFNTiDx13uS99je4I52x5X2whaxSoHf/FTfkECYY+SNShA6/qPa0HMenrn/7GL+DUrsbNoUC7VM4oRADjA8O7niUhjvOVV5zcYhMtFbS/5XtJRJuHkA9+3cTTYHjxr7HCD/LcXx4bb7DjP/02ue5MApRKte3fb8Gre+yy5xhCUYQJPDp6SRwnUz7bJAyxS1OwlEc4IxMDnAAGRx/YKD7OPgo9T4LR7Nk53+udLV0YbZqyIreflvoyioYFPM4sCzY/yzkhh8tGR77RgKr/0Y/ncV8Qk6QnlxwP7zA7VQpzNUYPr6KAPkU+v+bo/bGIJxToLWoW6eGaLWkCkY8RC2/9ASzrYm72Awl/q6/tb5xlfg+tzxPW6T3Bndp0jhAgsOstxAtdUh4534CS1fbljyIYeIVTv3wjsXF4/bd2TG9GN+lSquh9qOIwxqIaaGD/AU//o5GlfqG172pmpE7i75rwVhzR/Qhx6CiMfFjG7och1ZXUNA7W1g+Y0NUyHCEgbjp755Tu8y067haL4W3pTvtc3mqD1uf8viAHuY4vr7hueQccGRrw95+tLqCQ09kp17yaa9Pdlo0dojw2udD5CiuDH4mKBtoLTk4ynYBhxzhjntTdzQwUQniQEegtu5IMW+hUnuLGmDqkgVg2rNNyi7W4HvV/Jv6lz4mUHOi86dgtzu9wGLHVJqF2NMhynmBMKjGlWuvrnpt9hOBa/C0t9mcChAONArHfUsVMFqcbqQ/yU85QNJ0oOnr7XPNE9XR7KP7q7k0KvZ6byQqzru6X79FihTaVxiwXo+dS+WPyR4WksGFNFH/z3OfMTWOekdNH+qFAY+Td2TNFBDXLNovSCNwdVNKq+iK++jow
 9HhvzFQi
 rZ19P0kQht8y9Sk3Xg1PTL56wCYoXoDjmPl44sTWHNU331vZGIcEKAhNIcieIbD8ftN61rnSQYx+Z0Ng6rQ1e7FkF0TGRQ/XeONoSAgzye5RfvjlW273XLJvB5rnAruCyBDIaUtnof+gQAWkRu7bBoScZCpQl9httuhnEOq5W1itbory9A5VuKAfAQlBdsUiLz1odrKPggYBXZdkN03xg5QcMYlRQi6eqDTK6NtB/1iQZLjqCHa6uUUJNSkfmjYvmyKEO7OtKiEw9wQDDvQx7Fis8TUooOApZAo9grfoZX30kzGrq0giclT/MEhWEOQcCY6yxp18uidaON5P78x7A2BxXyJE9Xn9INPrxCZmxQNvr3nkNEsEsZvIaVtRccPBy4JgAPpF5GAskeaYMNsU6KdT7pAYaAA7lTRdoGrIzWQZoVJ+WP8lOF0i++wPA5BQjwxjj/YJTRJ9WMgY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/27/2026 6:13 PM, Xiang Liu wrote:
> Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> tail") restores tail placement for folios that may have missed
> folio_rotate_reclaimable() while isolated: when do_rotate is set,
> move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> unmapped, clean, not under writeback, unreferenced, and has no
> unexpected extra references.
> 
> However, move_folios_to_lru() does not check folio_test_locked(folio),
> unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> This was noticed while testing that commit under asynchronous I/O
> workloads (concurrent async swap and file reads), where
> move_folios_to_lru() placed orders of magnitude more folios at the LRU
> tail than had actually missed folio_rotate_reclaimable().
> 
> Specifically, both file readahead (readahead_folio()) and swap-in
> readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> their temporary folio reference after queuing asynchronous read I/O
> while keeping the folio locked until I/O completes.  Such an in-flight
> folio is inactive, unmapped, clean, not under writeback, unreferenced,
> and satisfies folio_ref_count(folio) == folio_expected_ref_count(folio).
> 
> When shrink_folio_list() encounters such a folio, folio_trylock() fails
> and leaves it on the put-back list.  move_folios_to_lru() then puts the
> still-locked folio back at the tail of the inactive LRU list instead of
> the head, so subsequent reclaim scans immediately re-isolate the same
> locked folio and repeatedly fail folio_trylock() until the read I/O
> completes.  Just like a folio with an unexpected reference, a locked
> folio cannot be reclaimed yet anyway.
> 
> Skip tail rotation when folio_test_locked(folio) is true in
> move_folios_to_lru(), matching folio_rotate_reclaimable().
> 
> Verified in an 8-vCPU / 12 GiB KVM guest (traditional LRU, MGLRU
> disabled) under cgroup v2 memory pressure:
> 
> 1. Root-cause instrumentation (sampling PG_locked and PG_uptodate right
>     before lruvec_add_folio_tail() in move_folios_to_lru()):
> 
>     - Mixed anonymous swap + concurrent ext4 file reads (128 MiB memcg,
>       NVMe via virtio-blk): locked tail placements dropped from
>       7,162,589 to 0 (100% were !uptodate file cache folios).
>     - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>       null_blk 20us): locked tail placements dropped from 548,649 to 0
>       (100% were !uptodate file cache folios).
>     - Pure swap-in readahead (256 MiB memcg, null_blk 200us, no file
>       reads): locked tail placements dropped from 108 to 0 (100% were
>       !uptodate swapcache folios).
> 
> 2. Uninstrumented 5-round alternating runs (before vs after):
> 
>     - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>       NVMe): median pgrotate_file dropped by 21.7% (5,407,206 ->
>       4,233,755).
>     - Pure anonymous streaming swap-out (512 MiB memcg, NVMe, regression
>       check for the original fix): median pgscan_anon (-0.002%),
>       pswpout (+0.002%), and steady-state SwapUsed (-0.004%) were
>       unchanged, with SwapCached staying low (~500 KiB), confirming
>       that the original writeback tail rotation is preserved.
> 
> Compiled with W=1 for both CONFIG_LRU_GEN=y and CONFIG_LRU_GEN=n, and
> tested under CONFIG_DEBUG_VM with zero warnings.
> 
> Fixes: 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU tail")
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---
>   mm/vmscan.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b862..63f5506d575b 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -2223,13 +2223,13 @@ static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq
>   		}
>   
>   		/*
> -		 * Put clean, unreferenced and unpinned folios that may have
> -		 * missed folio_rotate_reclaimable() at the tail to avoid
> -		 * cold/hot inversion.
> +		 * Put clean, unlocked, unreferenced and unpinned folios that
> +		 * may have missed folio_rotate_reclaimable() at the tail to
> +		 * avoid cold/hot inversion.
>   		 */
>   		if (do_rotate && !folio_test_active(folio) && !folio_mapped(folio) &&
>   		    !folio_test_dirty(folio) && !folio_test_writeback(folio) &&
> -		    !folio_test_referenced(folio) &&
> +		    !folio_test_locked(folio) && !folio_test_referenced(folio) &&
>   		    folio_ref_count(folio) == folio_expected_ref_count(folio))
>   			lruvec_add_folio_tail(lruvec, folio);
>   		else if (seq == -1UL ||
> 
> base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3

Thank you for fix.

Looks good to me.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

-- 
Best regards
Ridong


