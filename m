Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3F05606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fhDW5SPL
Received: by kanga.kvack.org (Postfix)
	id 0772E6B05BD; Mon, 14 Dec 2026 05:10:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 028C46B05BE; Mon, 14 Dec 2026 05:10:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5F756B05BF; Mon, 14 Dec 2026 05:10:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C79B56B05BD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:10:58 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6F131160311
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:10:56 +0000 (UTC)
X-FDA: 85542170112.22.F300C26
Received: from mta1.migadu.com (out-92.mta1.migadu.com [95.215.58.92])
	by imf26.hostedemail.com (Postfix) with ESMTP id 45A9A14000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:10:52 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fhDW5SPL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.92 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797243054;
	b=IOy2M90AFnpg/Usn8TtYdWhLY209Q5yroxZUHAPCbdhD3bN/v61EKokEAYLYsEum/6xRNs
	a0A3aM4G9x58lKr4nAdBvoDD46DUP1whkqfZnuZ9KJ969ytycEaNSVlzkNh/i6I0VNQbzN
	sorNZkV+GDGn+ypjMIRkabRwBNMiYLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797243054;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l/R6H2+1vEoaCBjhS//wRu0T05dftRK2SQCaKY9tagI=;
	b=gGrZ6JZUk+jrs1Oi2FAHIKraVy5rnAzZKVJBSQJ8nlQHQwci4KlPVeUaidZr/u9Nt3E0Ua
	zcgSkfhLI7lt77QE8DTImFvafW22m/sl6wPyNFaIRFhttvUb5Yd8U0dwDgsxQt2mf0eb+j
	OpjQgWFvm2wOmOLEsRPBQYQPbDaFEHo=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fhDW5SPL;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.92 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=06vGIub/6gCNfSrku0Mf7NvJWjaP/iYVdj2h45iTtBU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797243050; v=1; x=1797847850;
 b=fhDW5SPLLvFszirdI6eeTziyPWPOn8XsuCso4hDL3j7oSVOY+/zieNBPjiC3pgagBcyP62YT
 t7ZarpCvijPcl2DsYaK/SvOD+Q5ZfKUw+aC99OgQ2DXPTV0E8Eik04vO3FrjHU5C/RvVDZf4Jol
 VzP2HDI+wqaRwXP/KAq/SPjA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b7a0fbed67de4187;
	Mon, 14 Dec 2026 10:10:44 +0000
X-Mizu-Trace-ID: b7a0fbed67de4187
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab9061b7-f7d1-468f-9f27-a97754933858@linux.dev>
Date: Mon, 14 Dec 2026 18:10:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm: vmscan: fix overflow in proportional reclaim
 protection
To: Hui Zhu <hui.zhu@linux.dev>, Andrew Morton <akpm@linux-foundation.org>,
 Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Chris Down
 <chris@chrisdown.name>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Steven Barrett <steven@liquorix.net>,
 Oleksandr Natalenko <oleksandr@natalenko.name>,
 Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
References: <cover.1797230276.git.zhuhui@kylinos.cn>
 <8529630fddf962544d9ad857739c293cc91cc85c.1797230276.git.zhuhui@kylinos.cn>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <8529630fddf962544d9ad857739c293cc91cc85c.1797230276.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xzeexxafapeiyt3cb9joxcde4m4kjjy4
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 45A9A14000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797243052-980414
X-HE-Meta: U2FsdGVkX1+Jw4Ab42WFrJBl857SNi5UInwHBrLoZRfg0EjKL+JMofOHAZKEZYvJt8FM4rKUyqG4BqpvzU0IXoPE837erZnRn0jBTMY2DW0BB52QMPX1Wf28FHMCt1MIC8iS2vhlRIxNFho3BcewMNdZjr5ChUUNuoj+o5cAJhXGzwt3nQ+AgAcbMD0HNiWqJFJcwQYcgU+MaE3wQvcP27x68dR5oMhcNYHNx5de2qLKdVidghff+Mz5q0IXPU7VEVTrpEU+xlFjsF3+FFYG5VRC2M9CM7VjJPzqgbHlDAAvIMLpFq03iLwtNvDvEPsIRWvM7sn7dZRFUjaSFe0e/LwvFLHrCb8HKRVVhHiQZa7RDoXUmWNdULRscNg9Zu60AAY8MaXkXMcIB0G42fQJM5JhmFoQae1/2KHNDW/koVn5FJj6ToQTebqi4kZOtVQqnFkQHLeGTBXCvEzsc4CwohPHDCm1k0erMqWjUYQRy0LDkwjRyN6vw853UNmLR3KjfTf6BBxQbIB70guYnm9iml4GarrPXMlINFhSM8s2Lm/9gtIEtFO8xguU/pUshSF4HVLvESfEF+AWrtYRL+LXaWAg+qAlmdtujFDJh01dbFuv+2A6VmHeVXPVikKtHs6bXuxHEzQZXM7IzNv84/fsxadzQ2XHc2DYFy7AnGGkmVwT89FvIZoOHAmwnMN/FZI4+UBnAybpnuBqpLCKUUvanzJH7xNPRbfs8bzP2wp2sPO+l3KcFEv7+qUqa30cvm+lyyVk5yQiqNZKK71gsYI3g9LSApKjopwFJfU3SoL4RRiNKNDnejnLU2Bri4uLHlAH2ZP3/3PSeWU37o/YK8I9GufiXQIsLyUaA8edX/ZYR4p6QGvheEcEPF752Fqi+J9tgd5LuNy7KME79LddfWUvCBO/tjEs3V1lhVKTwBsEW0Pvf48WRuChDVsfvtulj+eL1ZtIIlg6fLHFq6xME37
 tGBRmmMZ
 VPwxCx6RvpfYe4jzIZ7+SFLfKCSRe8+TYmtHAbeYdN0l7JmAIfkIP4CvIKbYdlcR7+0loJ4FWYxxCu87F08wAysuOYcmJjciLFFVKAjX2BT7+1AAeKbZ4e52S/VGY8faXbKQAehCqzEtKy1E5NQwLPd7j51WR+F0yUssA/pr7EREqFgEZAdXq/yMLE+5HYRZNDXMlBGDuJFMjSTNEtyw5ysSkqr/+QDQvxTsJqBEkdEq5COQ687CIZRoGoPMiw6aF146AraTicvXvnRWHGp5b5Tl5FAP91XoqpKe5qitY31YEh9cA6F5CirUExr5tMnuH1gdZeK5Jz18B+YLMeH4xRviQSXGunG7pvojK/dFTkIvZ79GMd6CqxrDmDPxwIP9ClOYLJtvHU4AG/HOJz05Ud6gsnlzC3LeRDLp+ZrxN7btn7E4zuRxkb6NqawsbMHlDkxQJ4hD4W+DSzN+2d4UpPLe2btqCngwrL/KSNr97ot2jByI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 3:58 PM, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> apply_proportional_protection() computes the scan deduction as
> scan * protection / (usage + 1) in unsigned long.  On 32-bit kernels the
> product wraps once it reaches 2^32, so raising protection can increase
> the scan budget instead of lowering it: with scan and usage both 131072
> pages, going from 32767 to 32768 pages of protection jumps the pre-shift
> budget from 98306 to 131072, while the correct value is 98305.
> 
> Use mul_u64_u64_div_u64() to keep the product wide.  Since protection <=
> usage, the deduction never exceeds scan and the result still fits in
> unsigned long.
> 
> Fixes: 9783aa9917f8 ("mm, memcg: proportional memory.{low,min} reclaim")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---
>   mm/vmscan.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index d5dbc4785202..11c430ccc428 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -17,6 +17,7 @@
>   #include <linux/module.h>
>   #include <linux/gfp.h>
>   #include <linux/kernel_stat.h>
> +#include <linux/math64.h>
>   #include <linux/swap.h>
>   #include <linux/pagemap.h>
>   #include <linux/init.h>
> @@ -2650,7 +2651,7 @@ static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
>   		/* Avoid TOCTOU with earlier protection check */
>   		usage = max(usage, protection);
>   
> -		scan -= scan * protection / (usage + 1);
> +		scan -= mul_u64_u64_div_u64(scan, protection, usage + 1);

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

>   
>   		/*
>   		 * Minimally target SWAP_CLUSTER_MAX pages to keep


