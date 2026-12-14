Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80F55606A334
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DV8oPd0v
Received: by kanga.kvack.org (Postfix)
	id 4A9676B05B2; Sun, 13 Dec 2026 21:10:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 459CF6B05B3; Sun, 13 Dec 2026 21:10:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 370636B05B4; Sun, 13 Dec 2026 21:10:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EF3476B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:10:18 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2488B401F6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:10:18 +0000 (UTC)
X-FDA: 85540958916.28.8712CAE
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	by imf04.hostedemail.com (Postfix) with ESMTP id F310A40006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:10:15 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DV8oPd0v;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.185 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214216;
	b=ZDAz8ImpPuo9r5/yx5mUQCWjc5C1k87b4y3+9nDKJgpoFNxlJ8WIV17qfM0oh0sQq646B0
	osBhCnIDpXdd66/u6EFmIM34izVl/ccv55rYiiIZKNf/B24c84y6pw5Leo3pJiAckhiL+D
	TIfyn1PWBWS+rdcR5OBV82haqXqkV6M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pj1HpjpUO+cF2eEoOe2ykST2G59hp6Wt0ILQbQOJhA0=;
	b=YZCYBM5lnWcwMYk4LKaO+lCsReT6m3t0Tc3mmB6AVtZNOpqr/lRQ7Xb9poJbdooPV2cciv
	+iAmNZv1v12jSpEDWSH3fQRn1BG5caiwXo9Xqa+sJVh21boLLeHEWYZERFEDPrmRjOuKvH
	HZCJVIxMv4M/psF4rJx2Lf0Yep06UQI=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DV8oPd0v;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.185 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=McUums+ef6TY2eEnajMlE8bCOozxonoMVrLoQE3Kjn0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797214213; v=1; x=1797819013;
 b=DV8oPd0vaMCbwKclUPR4n4N4+UtrsBZaezO9aKFBLe/Fh4wzfyFT1HZtRbob98EldUoPxxzK
 C6Pu9dhevHvGCFZY/5MwxZjFAehotuzZKapQEjtavpJAWkvMCt/ayjb44Rwn5xy6PoU0PSqJWmz
 nAXpehUxOjQgSCOUTNmnzDxw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id eba28b2f797b279b;
	Mon, 14 Dec 2026 02:10:11 +0000
X-Mizu-Trace-ID: eba28b2f797b279b
X-Migadu-Flow: FLOW_OUT
Message-ID: <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
Date: Mon, 14 Dec 2026 10:09:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>, LKML <linux-kernel@vger.kernel.org>,
 David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261213181635.2596444-1-urezki@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xrxrqjxak4ehx87bzzns65ykc3basn4w
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: F310A40006
X-HE-Tag: 1797214215-867712
X-HE-Meta: U2FsdGVkX19mkxprZVJN9E95jY0rvGsOXbx2DOIP+LUHqAqNF/WqgjXFQyNNWFu8ZB2BiRsvLenk/8+LgNj6A7P/1O5foKCgP2ekfWGL21Gt8fq+IOGWDQfSztqsqDWx71EbDTEXjK9Vgh9/BR19CDgGHgzzZgK0SUatDY1zFLV49Ge0zgKHz4mJOYVfdsnsXeq83ZJwXIF0GP+WL6EuCVcTy3w9hbh1/dP/HikANOgScKotXdiA+0pSq9BuDcDGO9NGMxqaeJ5DTH5W2Hl0RzHNHQ1Hi/kFkb8iil6FUowE1O1HAdfNdXWNXLpFhG4HbpmjSTHplmziSfM4pS85c5UEFDFRhaZRP9EzlcByOn8J+O5hq+qenPWJt+AYy7MqO1uqFEExx8/wkGbBElcsxIzDgNMzQuBEvlQ2oRZLzo9g2LgJDjQLuPZE0kZL1CwP2Y1sm599AmnlIBqqp4cZfROwctGVaF+5gRS+FvIdX6ZTZ1BPDHCVrKFf0/mXxyuW9SoNQi99LysAwYmGmzVCp3uBEBMM0ozmqJrC1Ufk8UqVic5GFW4rrIujxqu3Plbhpn1r7Txt6eR9EHPNPJ6kFEwbrkYdg3NXms7366DHComfcBc3EBKx87mxd0O+sJXNQbwjypPiIl7U9rTVK0GT8LqC7rpJjGrcMDysrpYdiuUZvjPaSa6TG8Ehbc+NGGLOG4Zu5JCXIteL/lbq9OPPu7zkdkjKHF2ryZy8N5MJiIof6ApD/fCwvAU7oRB4/sIc386NeYSbtPtYRM/Djoku0sKeLflxf4NmRh7p5maQRUevIhRDA8elMr47ba5+2LT+QFKEZBvGRnOlyTeIrI1x8oVe3kMwYr9ENDMMWbjGxothPVipnYHkqOWiBwJyoaIjllnwF8GUmRmBCbWQm1wijmhTVU12/yVJJN6xSjITzh81Q3Z2NnpP2+/XLgyTeCntTbgDwvlXOQNK3a58wKA
 rEyR4+kj
 YcB51OQpcYoizPbjWxbUaHjYj//qcznMBUXZKOuAb4Avqm9wuKjER1sawZrxWRae1dRXQOpB7nLdKlr3opNFYFTrw4PruFWlhoIDMNLZ+AzTtlBA0nN5JkIfOj+f74ojsoITKBSS0KbbZUl0Rdc8/7fxUiPRJ81I4Ybn4OXnlkaVDKfUGVG+NEjDsHJQs9rF6f08WiNACKNiGrb+CGK5gOLi4JPjvMI6of6p93N6tVtm6O6JpAsdNw31EEa/+rvDtg4EzN/cgN2OKnXBhSMBLOC6y99oz2NFplcavUWDrwXWQHUT/2fZxYEv6fZlnUO37HQZ3T3SMsL9ULKhQBT7NOehi2179F9A6gHF/gALhP8BkTv2/SbClDPcqW2Z+WA+3HLoXU116dszrRhFHNw2MUX6if/N7YhWewn2agnLRauT0OQkst1w8FstXYuCA4YhXUFoSgETcGj9a3d1yxAGExH/+UQBDGwMTvyabbyKr4PkTNHKs7mIIJQRObWiaxAWtYJcuqgGLJRhT1eLp1PIbOUdoJRIPbk4fbR6fP6avBXXgUO8IQERj6W6ignXhnvky7hNDvl7n/rMovSA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulad

On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> __vmap_pages_range() may fail during installing PTEs. When
> __GFP_NOFAIL is specified, the attempt is retried without
> clearing the PTEs left in the previous attempt.
> 
> The problem is that, next attempt will trigger a kernel splat
> if PTEs have been partially installed within the mapping range,
> the __vmap_pages_range() fails and the retry loop never makes
> progress.
> 
> This can be reproduced with a map fault injection:
> 
> <snip>
> ...
> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> CPU: 33 PID: 2091 Comm: vmalloc_test/36
> ...
> <snip>
> 
> Fix this by calling vunmap_range() to clear the mapping, flush
> the caches and TLB before retrying.
> 
> Cc: David Hildenbrand <david@kernel.org>
> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

We are still discussing whether __vmap_pages_range should perform
its own cleanup on failure, right?

Thanks
Best Regards
Hao

> ---
>  mm/vmalloc.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index aeb1cd4a5385..ff04b4581dc4 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
>  	do {
>  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
>  				page_shift, nested_gfp);
> -		if (nofail && (ret < 0))
> +		if (nofail && (ret < 0)) {
> +			/* Remove PTEs before next repeat. */
> +			vunmap_range(addr, addr + size);
>  			schedule_timeout_uninterruptible(1);
> +		}
>  	} while (nofail && (ret < 0));
>  	memalloc_restore_scope(flags);
>  

