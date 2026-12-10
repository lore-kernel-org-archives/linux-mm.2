Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E1195606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=uGceZTQZ
Received: by kanga.kvack.org (Postfix)
	id EE17C6B05CC; Thu, 10 Dec 2026 00:36:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB87E6B05CE; Thu, 10 Dec 2026 00:36:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCEDF6B05D3; Thu, 10 Dec 2026 00:36:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B28306B05CC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:36:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 069818056A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:36:50 +0000 (UTC)
X-FDA: 85526964180.08.A25C6A2
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	by imf29.hostedemail.com (Postfix) with ESMTP id 1BFBE120011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:36:46 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=uGceZTQZ;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf29.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796881008;
	b=rF9muq6SO3jHhM6aeT2RMZeQOwUeGtLnOWt4ncCAQJSxhmkSiYszO3NQ+ly5WOGBTArmlD
	21nkXi23iQmogfPTdEIJ7Zj7GUV9WpuMHGEibI+BzZQ6El2uatqMm2NUPGr1JR7L+j18Hv
	PZJSJrc1AGWFVCjZfmf0LuHLOBywQkQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796881008;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9l6gGkAanyuERfxyPep1/RpZN7kB9yiNgXlPfxi1/NU=;
	b=bs8usllAbNizrjktRL1IFk9G+bEC5fgSwybk6tFLrOQi3YU8L2B7HoojmdPdcnB2+qrjjc
	1KlDWQpkw+HUa+pU09nfqF+xKd1LPo4kAtWrGZYQvBdQm3BO+gpuO5rf4ynvPLdaBwAfo5
	11/7U9xQH15ruqKUnA2hjQVbBG3p8iA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=uGceZTQZ;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf29.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.124 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796881002; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=9l6gGkAanyuERfxyPep1/RpZN7kB9yiNgXlPfxi1/NU=;
	b=uGceZTQZp/fgjyDuyTKyzBcyI/EvbwD5H3+7bpnsVhc2dWq2KWJFRmvwef6hfzAULOUxwGtHczf/0nTTdWR46kWh1IGYBmyKXSj3lOYkg1hhOZ6gKyc3XEpoOMGsAu9P+vjmbEWHdfygeXclvavrU9VZOctAyA35yTdAi2gPorM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=15;SR=0;TI=SMTPD_---0XGveRSo_1796880999;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGveRSo_1796880999 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 13:36:41 +0800
Message-ID: <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
Date: Thu, 10 Dec 2026 13:36:39 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <axmNiIUpdt0W8bao@gremlin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ge5n7jqjej61pfo63un8nngnorz8ejix
X-Rspamd-Queue-Id: 1BFBE120011
X-HE-Tag: 1796881006-560268
X-HE-Meta: U2FsdGVkX18CLnKlmyzZ2ORwRoWS6pADa+5EkQNuafEXmrgSzyoHUakvoeOFCLAMZ/lx6vesMHkp+lqhSlyL728Dpk39LiN8x+Qp0tMaCvjax0z4yf+audsqB41Q+L3PulSO28VKppSojqm7OXRN3354Zn3mju9B9+g8KezFWJyoKqjMn6DSJ1AQBkw5LAxs6+wjSfbn35nyimBRzYvwrxwV51Faz5CV9Il10W1BnxmbBxISmV4H+pGXUkDEHssZ7oVOMPyx4Sx8cLOxmRymWgnbQ+PRjxxoXkbD1VJ3RUhmRTik6XeWSfXJ/KUzv39sWA0OE8Qpa8bbUWU0kZ73BcsRkPBITNAMdP5mrW8nv7eziZjmwiNoy2T07EpRIr8eM5Lt22IfFADkz5lqKOs/P+EVeANGjl7BfqV7EBhQzll6ubyoC7/yuBliacj+bfvBb5Bi2nYIvAKK9Hvwi52zJSTxfIWayuAFe5qkLAUZc+ZTkCONW9f5xOLaGLeUSelyfavzsnfaVK1Namv5dI9LCdnDUtlpS+qjYYHIf/gfYMl0d5OjCLts7pbEokle5JpCGgDVkqPht8+2Xi1uyXYbZr8cWOuYrxmAZgapFiDEpdBB9Pmx+LFdQXbmWeo4UNsqGXeUlMTgsM2Ah8y3LTcsBE8t4OdxoSt4dMqyzY+31EyKcnW/G8vW0Gp/+Gnpd2O/9dmMecvkUoxKlDTgPrGhxu2xe4vw/IDTtxc0MFoGhfDwrDvKgNLlKfba9o2TIjTXxmUxpKvwnIXglMw7BGf+fOjLt0YtguPFKk9gbdq33UUcg/ZBBZa4DzakYx85W7DKHTOGPYpx3Jfo8KLrJAB1IlmgofyPSF0Xlfq46LQ9s3HUG//5egzM5WkeBg6BXe0m4pxATzRtSJEQqdDJ1BR5Btv56JsEjNdiJNlMPLRak1Bu/Ryvip78E3q+2Aup45P/hdVr2fh57D1zUSjgIx1
 4khS+db5
 o8lMbHNc5Y3fBmRXwJ++TQSr6RnDQLpdNSS1wb8vX9OfTSPhHcX5+iN3kEwaEYf4+cYvjLR8Lm28/Gl/icESnx4SmIAs+kuf+zAYu1cXVRW2CHxSOcMOnW23chhIsYCX/abNmy908k1mmk+KmVhLfRq8w+AQcoYuc33IQdZF5PI2V58XrrxSWxjfgMlIwRW8+l30F7gY9A5+eVwv2RM5USZl3d++XG8ozJcXrD2bAVRl0JwhyAGDjtFKFpdCOUqXa8ZQsm6Ap9U88cyVdtiTebOwBSWjhPy0kq5UNgwve4PnapqyzQF/XdB92YhJFeyHQK9Ct9z1+i9fip24qWGR783HRdoUf3Hea9Owe2BkUHYzUBORaQe4QYce1Aj6yEBi/adGfkFXYaMI0Hre0wVj1s8vNedkDH9hpCZtlbbf/mdrCvPlBIoTuiuInFxBp52NA84FO22FrKkj1tiaFdJrbXPcZ5HdTZYYGFstB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 05:42:41PM +0800, Baolin Wang wrote:
>> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
>> options are testing-only configurations and shouldn't be exposed via the
>> shmem kernel command line. Instead, they can only be configured through
>> the top-level 'shmem_enabled' interface now.
>>
>> So drop these debug options from the shmem kernel command line and update
>> the documentation to make this clear.
>>
>> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
>> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> 
> Thanks :)
> 
> The clanker points out that this was already all totally broken anyway. So if
> somebody sets transparent_hugepage_shmem=deny that's parsed in:
> 
> start_kernel()
>    -> parse_args()
>      -> __setup()
> 
> Which happens before:
> 
> vfs_caches_init()
>    -> mnt_init()
>      -> shmem_init()
> 
> Which does:
> 
> 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
> 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
> 	else
> 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
> 
> So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
> 
> For force shmem_parse_huge() does:
> 
> 	if (huge == SHMEM_HUGE_FORCE &&
> 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
> 		return -EINVAL;
> 
> And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
> somewhere previously.

Yes, before my patch, 'transparent_hugepage_shmem=force' could not be 
parsed either.
> I think probably worth mentioning that this was already totally broken here?

Good point. Will metion this.

> But now we have an issue in that transparent_hugepage_shmem=deny previously
> would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
> be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
> 
> I wonder in general whether it's worth having a shmem_parse_huge() failure
> fallback to 'never' rather than to the default?

Sigh, there is always some contradiction here. Before my patch, parsing 
'transparent_hugepage_shmem=force' failed and it will fallback to the 
default.

Moreover, as you said, both 'force' and 'deny' were broken before, so I 
think the semantics of falling back to the default on a parse failure 
sound reasonable.

