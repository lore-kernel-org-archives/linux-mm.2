Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FF4C606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ff9SxxeQ
Received: by kanga.kvack.org (Postfix)
	id 118DD6B05B1; Sun,  6 Dec 2026 22:39:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0EF8D6B05B2; Sun,  6 Dec 2026 22:39:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 006806B05B3; Sun,  6 Dec 2026 22:39:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C81506B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:39:36 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B0ECD808AD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:39:34 +0000 (UTC)
X-FDA: 85515782268.18.38E32E4
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3F35040008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:39:30 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Ff9SxxeQ;
	spf=pass (imf17.hostedemail.com: domain of qinyuntan@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=qinyuntan@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796614773;
	b=NMLpyhrEi1kdok2fzebJnqw76BZGj814lVa3HFrBgRDZeg6I2IHSOE6y1uZVb7qqorgJyl
	4E+3WJIbHVNU0wofHPMUZU1FOUWWH6bwWWZP36KfKHh6zFNs9sWVKR+V50fVQNzRqbXdlA
	I43xaKEi2+ySsuH/DXLDza03P4t3mLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796614773;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MLtT0pX0lK9Irlo8m+lE8C347e66ruq0x5EQ7tk4qMA=;
	b=f+1W6SvK0utabY7SBt/t/RRQshogb/XylNAmLlRgw30ubr3ln+jaq4oG7N4IuzERoklRCL
	FdankiDkJEZ8H0Fh0V86ASdBR4ZeXb2gPe7Ne+pgHVPG/dSJF7pfTKpaxxtcH+ORWNlIAM
	yUfvKCt8btVupsYJ/uihlqz/4TFrUBU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=Ff9SxxeQ;
	spf=pass (imf17.hostedemail.com: domain of qinyuntan@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=qinyuntan@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796614768; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=MLtT0pX0lK9Irlo8m+lE8C347e66ruq0x5EQ7tk4qMA=;
	b=Ff9SxxeQz062TLLODV5Yjo/D775sia41AyWE090jA3UWQv1rdTuVqDF/Ck/S6TJkrG+W2UgBobdssEJU7JEdy2ggpAqOIiAZrJOoG4xCACfihN3D9byf1rAUOvPvQwjyQ1np6DxDu4aZw+yGyaorl7iUjzIZt0Co39SGaHfmQnU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=qinyuntan@linux.alibaba.com;NM=1;PH=DS;RN=22;SR=0;TI=SMTPD_---0XGN7VvU_1796614761;
Received: from 30.178.69.127(mailfrom:qinyuntan@linux.alibaba.com fp:SMTPD_---0XGN7VvU_1796614761 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 11:39:24 +0800
Message-ID: <4125a439-a89d-422d-8579-be33333bfa42@linux.alibaba.com>
Date: Mon, 7 Dec 2026 11:39:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: akpm@linux-foundation.org, mhocko@kernel.org, roman.gushchin@linux.dev,
 shakeel.butt@linux.dev, muchun.song@linux.dev, mkoutny@suse.com,
 david@kernel.org, ziy@nvidia.com, baolin.wang@linux.alibaba.com,
 usama.arif@linux.dev, david@fromorbit.com, qi.zheng@linux.dev,
 yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
 xlpang@linux.alibaba.com, ryncsn@gmail.com, gourry@gourry.net,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
 <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
 <axLPxM7DUjURvh1T@cmpxchg.org>
From: Qinyun Tan <qinyuntan@linux.alibaba.com>
In-Reply-To: <axLPxM7DUjURvh1T@cmpxchg.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3F35040008
X-Rspam-User:
X-Stat-Signature: dg64ysdru7nusza8pp7xejgkieqr757n
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796614770-623854
X-HE-Meta: U2FsdGVkX182Sj9ijijDj7GsuUIynLSo/PozI6oTejwT9uWSQOFlqHw+LeLdeq3eTecRhzZL7rHCDjQAFXHMhiCXsyFXU+MScq4ffA200+0qUKAQnbDEJVtVEsYU4KlbNwke8J28Sy00LRXt0XOcZ2elwgaCcrOGL2FdeG6l1kLbqLqf96DyZV77hoOY23Zn+Ht+oEO59bNtv41NqH4wajGA6AzNbvMzIH8HUi1TkjQyGwTwcoLFSh+X253mixkQrOnsOTLL/EMYoE3HLSoXXlG/I0rgtFUnK+BUl8/75F0dJ1ySlSPSb501m90BQ+3RHQAGbmwaldyUdS1ebnzypcP8Xl2Zx3tFj3/8pYN/vDnNty0dNlQPeN8TDHrhLV/bALwSP93g9T/JpA7+MoaJXOrWQ4J4xY5YF3J044sdUucYeFx72PRLKzfzf8ERJ4OOoBQg523sSSxtBWmhuNsucPZmnEE9Ge6DC5yBrpK9a4SmiUGciZP2fu5DM0bOZQUFjY0P1YreyatL0WkJf6O7BunMjvt84Wb+owlbtVSd1eXlx8IoF7/G83IihLl/laPp0/8+fRnlRUWEqRgZnJiCSs7zEnk5hh18RWdUmPKt9sekA2ZbcCak34gKYMn+JAOsdKjZ7xul/HP6jsKqYtZOgjUiHQCkC1fTIsugmW3XtfgAerAcW7W+ofi7KaV69u9wZVJzPyndQwbYK7ACdREWXjI5xLfU7Tv5NdiQwg1/HeggpuH/bTVml7XgFeWhNcbTKgZw2kzPFNXlL/cJbVQxXFXQo3coYcDa2CIaKYTqMGLI6r3Bd6RILP3pauX7G0rTlVoxOzmfIL0nHE6hUO70y+riYKzzKrmS5PPyWLLTWdNFlnbumdteMWSHePgAvq744qwk/DSu7RJMKq7k0YZDLg4QjkCz/Zz9Is38FIABZEsXeGj5JuamHVMChg8jNA3hxQXJkWfsv9ZujAG1cZO
 uOL9QQIr
 mhmxxCiu1EMmsU+CI4y63vC0bdIYBnxwAHYmGlvGWZWJl0VRqkjayf/I3jRG2rvNu4XnQ2NSi8qu5PQQy2rsgQlCK/ay5tG2Wz7Ut5PhGiwGnsP05Xtow7C4GJDMt+RJUMKBKhiu47UnPEk3m69TCAUxQ0tfPdq0hkX4Kho8r8g1JssvUzzHwROjA1pP95mfCRgBgzYmKqE9+lUIE0ogyKXqwsnGA8vwFhwt4XhDJT0NbaQShLdgZ4bNUWLmsogFGP8xFz8Gtni0VO/cCXOCcAsWGGKf++gDo7Jc2FEuzbuVakgu3Vx1E2I9F1v40e9Arf1jk0hVX5jpMNXKD6ejiK9fVf7YrlBNaQVfMjX+qgwmJqRMYYvzgu/CdRSpNl7ibF9mzedyek9kAbK3cHqKngPUQE1RD1uDHIgKfxRFQ2io/t0mWoAV18NoINnlbcVHKGuW2hl9g4cNQn+blxIJxFG6gdwkiKmqArJQCn+27ZNh7n5AF7/u+4lqVBsUxnfq4YaG4Rz+XZYixbubJ65zJdIoZiGX+MkcFBuV4/D+4RDjGHGtXhoRc0Dfy7GpTFJsbqihuq0ubJ0ZB3VziTHLSck6dBf1S1fXzmbuT4d/vyvMGwyn63frHLyMQaoxeR9HUEppBVd/i+E0JIYgWERRk9/GLwxPrIrzHTC1CWh0QWJCo5CJKHeWvlumnKVoRPPLrnwFbPH4IejdQy6lwZQ+hu6PBJM1QOJrrYXBHx4iSbIaHx3oBLzbjwgjiiJkv8oLidHRNCnBn5omt2EaEQWH2MCGcv1EsoAxzTEDiI85JAMLiPipHQZrsuYvhnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 10:35 PM, Johannes Weiner wrote:
> On Mon, Nov 23, 2026 at 06:53:34PM +0800, Qinyun Tan wrote:
>> With kmem accounting disabled (cgroup.memory=nokmem), memcg reclaim
>> never invokes the zswap shrinker: a cgroup under memory pressure does
>> not write back its own zswapped pages to make room; they are only
>> written back by global reclaim or once the global pool limit kicks in.
>>
>> The zswap shrinker is registered memcg-aware but without
>> SHRINKER_NONSLAB, so under nokmem it is treated as a slab shrinker:
>> before commit 03375203e1da ("mm: do not allocate shrinker info with
>> cgroup.memory=nokmem") it was skipped by the !memcg_kmem_online()
>> check in shrink_slab_memcg(); since that commit it is demoted to
>> non-memcg-aware at registration.  But the zswap shrinker is not a slab
>> shrinker: it tracks zswap entries and resolves the owning memcg from
>> the folio's objcg, independent of kmem accounting.
>>
>> This was noticed by Michal during review of the patch "mm/list_lru:
>> don't copy stale shrinker id from non-memcg-aware shrinkers".
>>
>> Mark it SHRINKER_NONSLAB so it keeps its memcg awareness and runs
>> under memcg reclaim with nokmem.
>>
>> Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
>> Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
>> Suggested-by: Michal Koutný <mkoutny@suse.com>
>> Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
>> Acked-by: Usama Arif <usama.arif@linux.dev>
>> Acked-by: Nhat Pham <nphamcs@gmail.com>
>> Acked-by: Yosry Ahmed <yosry@kernel.org>
>> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> 
> This also fixes
> 
> https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
> 
> Would you mind adding this to the changelog as well as
> 
> Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")
> 
> please?

Thanks for pointing out the debugfs issue, Johannes. Happy to add that.

Andrew, since this patch is already in mm-new, could you please add the
following to its changelog?

This also fixes a NULL pointer dereference in zswap_shrinker_count()
when the mm-zswap debugfs count file is read with cgroup.memory=nokmem.

Closes: https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

If I send a v6, I'll include these changes there as well.

Best regards,

Qinyun Tan


