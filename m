Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C6AD606A686
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 02:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=awgf/Abz
Received: by kanga.kvack.org (Postfix)
	id 499346B00EF; Sun, 27 Dec 2026 21:30:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4700E6B05B0; Sun, 27 Dec 2026 21:30:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3ADAB6B05B2; Sun, 27 Dec 2026 21:30:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 080CB6B00EF
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 21:30:58 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 663BEA03DE
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:30:58 +0000 (UTC)
X-FDA: 85591814196.27.F7A456A
Received: from out-3.mta1.migadu.com (out-3.mta1.migadu.com [95.215.58.3])
	by imf29.hostedemail.com (Postfix) with ESMTP id E108B120005
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 02:30:54 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="awgf/Abz";
	spf=pass (imf29.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.3 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798425055;
	b=USOIC5hVBI5jmuUqrh5YcM+kEUsM0NCROvwuMPPW8rrMgW/71diAXhgON+qQ5pKSd1kiL/
	vsYKK7fkDQjQ0zA+qUZOnGftb3wt1bcerblczI2XB0sKuw/yjGujvelOu8got+tCoT/Fk3
	k3v7rlyzWIp0d64H/m9UovxK+8ggGss=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798425055;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oZ6Owb4mclR9OllzdOzy+UGUU3dFTQdTYjT1RgEAVI4=;
	b=n8NBLGJQOhF5w5XNFcX19yZsdmLvY93zfbdJ05ZadQhVPdz9WR3mfoybCzA0cqz+L6eBR+
	5ykml8mNVrxniy2BfFs4vly80RaOTztGcK4RclleZFmTvomorQY5nM8qjS59eDger95DuJ
	TImUgHPCHoN+ogai67p79wFYV5h9jAI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="awgf/Abz";
	spf=pass (imf29.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.3 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=aHgu0P2gsAOTADPWEQ0Rk1u5XmQfuR/D87fyJos4aD4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425053; v=1; x=1799029853;
 b=awgf/Abzc0doA8IINByejWQLJSQUgVOuta+HnZBrFxbqHJ39KIm0nG0fdZ8fIxLBbrzrsyzS
 Anhc93b5OoIHG7YY3B33uKUJPLaKlePBXgE2CizcwekxTJKhoQIyVL1Einy7oHMps56EQiMHJ/c
 f+8W088CTV9rnF0b9lzX/86s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9656ad7eb9976598;
	Mon, 28 Dec 2026 02:30:53 +0000
X-Mizu-Trace-ID: 9656ad7eb9976598
X-Migadu-Flow: FLOW_OUT
Message-ID: <19bdc258-790c-424c-a591-18d4f7956038@linux.dev>
Date: Mon, 28 Dec 2026 10:30:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ridong Chen <ridong.chen@linux.dev>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E108B120005
X-Rspamd-Server: rspam03
X-Stat-Signature: ty359pgkm19dhj7of9yeukeba6zipkya
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798425054-991757
X-HE-Meta: U2FsdGVkX1+kL4RoyvV0K7MRfdfoW7zEbVY9CKMK/KNWlZ2tn19vnOZJMIw9OKfkgTbPpeu4BdB7jpmu641zCXyiC69XVKaa/5/Std4wOI0MCEi/oPGyGlVNCwznl0sjPMotPff61TPmTWPYw3+B9osz8mUFLvlj/qa4Teqs9Q5h+G7jZsCBjh5AWxQ73Vzp5oRWhsi6bQCfGT/MYQW/VgcFJvM7XgLWKaosS72nt3hTs13V0mDv9UAeLXU6+Z9Vfkf/fj32c9Rmd6+iW4ZjwQhe8HVA2guOt1DrBi0ibW0XX3l04Z4eERlpmW8lcK12+ELK9oMnpv6GF6olbTh0c1IZlMzl1J66oKUMvig5iCwA7w5yOFxCrWpVs/9gVVCahfi8+TWV9ZPtQNtspNPhlG/o04Zj9jxIT4PU24HRnsIj4DwbRRoyF9P/y9VaMxa0lP97PR3jp4vjer4Jn3wwIvvQ1bxvSOwJMGpT2BYmGXIbcABlQUD3vnSoqu8GEfPUNKWtB7Q6a2pc6d3uFMxoOZzMJmnqJqynLbyBBUJs9CBPlyVKBI69HmdTP2ajw3d6ObqwNV7wkfF0ayRTimQ/+mTJqJHYWCMYhzdG54IZQ9ItN9TjWDAdhyL+IRT8/O8ZpSfJHb1/HOF/Stumkj4UvdiD8xkOzOFt4IZd4prOX84zqfBgfBD0li3u2l9sKJNyBnzFxrhay7dGBQHNNGFD0UuFC8LC8DNWXo0Iv9JfrHlNkNgJoMNctX3wnc1a3GMURZmwGqrI5GTjp+S38Sd7z+Y1BE5HxB3Bk7kVzmsJuHVXxl9UbfIX2kZwIke+8QyiI/i2xBx6a6rmk7nJmKuZJQzCGWYi4vD3hGHbgA/6EHiQYen7guGqO0NA5HaOfnj71hFwXNGm5OhFNtzj0D/DisBEgixKkXjrTfmqj4lreR5fEehqHc1bGSt0r6gQj696itWUuUtFqzJJQPjsmeT
 IO7FO+zc
 mUfXwLGYD2ZsLWFAhHG3sgjj9SoJtiNgxAaDWTvhyCmF36bWpk/LHrW7kx5nc7aAiTHp/g/D32/n4cgpar8LlrhK0B+DHCf94MwfdE8mbLF1FQJ/Yf1hM7jqH0oPXentK1bgeb2V0FAZzyYyNhjXyFvLAsofvDiFgcPdbiRN4ZMb5pSFNmHmQr3FDiepHMPy4n9UNJHrvhSZXa8qHVczH+dV+P+D1N6GLDpybHVWUafonvojzf08rVRJjQR6GP6lX7BQhGXKmgBLqfzvWvpxbSEZWchW8wseWEAPb2gx7XTA0lWrHgxNt1EksN7v4QzMJz0yyDWydtuZlNKlS3s6wWGfvQeBxZg4VdGl00q41J4RNlej3VpcmxULBwaFy+FNyrcj64PaHBoXmpcX9C+GtadFsw/u48+kZZlEwaXv2AhIkLaIhpT1Z25fbztuAABS6rM7HFjO7AKVCQ4c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/27/26 6:13 PM, Xiang Liu wrote:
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

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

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


