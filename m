Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80265606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ0H9QPh
Received: by kanga.kvack.org (Postfix)
	id 3DDBE6B05DD; Wed,  9 Dec 2026 04:34:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38E486B05DE; Wed,  9 Dec 2026 04:34:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 27D166B05DF; Wed,  9 Dec 2026 04:34:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B10946B05DD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:34:34 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 511521A036A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:34:34 +0000 (UTC)
X-FDA: 85523934468.17.032CEDD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 8B4B380012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:34:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JJ0H9QPh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808872;
	b=d7wXduFrcDfCfPugVfnsFlz7QqvrOeH6OtRoRWiu/ILIXKO7o6qfka9N/pwa+GK0X05ERA
	5d8FnoSExlfNLcjJ0rcBXeSOdSwbbI3rM68FdC1LM6OJ7Lb6Kkfmp7K9F8eblqift8ARnN
	zH3XFMp+pVQ6ADUCV0sMp6HZ2WDbV9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K/d3WdErmDGH911agBLn4MqaBfQVE211bMzmgZ0UfA8=;
	b=FtP4k3hNvW4/ZykqGsQE56N9RSduYNuK2KSs0GBsUjZ3smm+98T9CQMR460E6YYBJwOGHN
	DptRSFHmwfJIbDlXwQaguJfAcKo3SiiQBnnv8H2eT72bguYMB5bH9VU+7ka42usMhFzqdv
	j+CoLua9VMU6iNSNL7mU1ei1M8NQ1GE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JJ0H9QPh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7B9940729;
	Wed,  9 Dec 2026 09:34:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF3F1F0092B;
	Wed,  9 Dec 2026 09:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808871;
	bh=K/d3WdErmDGH911agBLn4MqaBfQVE211bMzmgZ0UfA8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JJ0H9QPhd0D04QL5/6Sru52+ryLQVjNW9hvPnB1LMlPHyPNNYtVba154/khur1SZC
	 gqJK5qy+zLAxzNsgmXgZDygJxt2m0bmvjVmsf1mpURN90goaboMFO+h475CVOnfeUF
	 usQMMIHIZ5C1RN3ctm9rg+eA8G2mTrykI5qN5M63ZvJI6MaMjgZC9+o9QNz623gvgN
	 reSib7o2eh9gm53ZsoeT8PAll7m7hAZuHW3VOC3abpi9hdbrEVBuN/Ns/4y+7N790k
	 QEuWzeQW9a04m4uQ4T6nzkPV6OMHwfec7qbQUIhsRY2LnmELJoRnyOSsUMprl+CXzr
	 z+5+x+fMbnJPA==
Message-ID: <22db69c4-11f5-4358-b617-04193960de65@kernel.org>
Date: Wed, 9 Dec 2026 10:34:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] mm: shmem: retry swapin when the swap slot
 disappears
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <53059419f90f43fcf1a1a0380f89b53d7a071c13.1796799525.git.baolin.wang@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <53059419f90f43fcf1a1a0380f89b53d7a071c13.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: tfoymk9fmgw1djq3186f7fi78dq44kpa
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8B4B380012
X-HE-Tag: 1796808872-388884
X-HE-Meta: U2FsdGVkX18UFEd/EUb8f55oItBkLGrwQ/V3wcFnVs2cvM+1X59Ci54giqeYsutgJ/Z/tGguUCtarWAsY/uPzQTLhbN4547MuydI1OeIPjXGIVQq/KzFqgqCcM2CqMH7aWOSJcesZR9kScjHgdWSRz2md63L5yBa96P0+iJQ/il69oHAOvnLIA52Mf8GW2jniWNVW7wIL1HapOwebHieQ8C9RQBHKxpt9UG4T8N1UR1QyriGNKhU7oxSXgdDBuuYgDsmWli3TjhpVciFUAgovS8/N5NZ3aP8L/BMtSB6JzDDsFyVTVd0344LTDCMwS8an8NYmzCP5Rj4nqJhLnU8GipbY7RvI/py3s3kdYN3/3yD9OGZRKXX9oNLMvjk1LICH2HBO18NBYmSjEFhVGrX0mizzK3314y/sOOZDhS1D1sb4H3wy2NlTOhL53aNP8yG/GMCjapI4xPHf1nScE0I2TlKVaboZ7VKnkxVsXXblcgX+0uHfW2WPoG+mAx0c+Gu605TKW1UXyNR3Up+IYOvMvyCR9ORInI2swA87JkpMssZlUW15t6TD9VvEhuEvoZfmIKyk0KNjnIv2ftFoS8ZOegondYA6aKYBUKRaHwuJz/eyfsgUn03D/QQKFrHoXLtubTRqYUkAjNYjakj/KurnuUmUuEHwu35rWkdMd5rwK3kAdxel8XIzBzKzi0dmZ05Vk2H8CQjwQ5Pg+2QcP5vZxp0bVqhnDI1iEXiOtDJIqPpASn6eO7fReLHWUWofoyNIeRe3kIKxQhfSU6aWNlSVbkzmecg6cRspE5M10gcpFGr5HSN/Lq9trP4iTLv3IOq06YwfpP8S1plaoFPBQXhnMYWTYlAXsy3LPz6DMbge/BAuomQTsi6PYsQger6B/HhP2ytixa5TM6j2RAmIgY94/p3N9tmMWTQk8sw1Colg6pXnhrVGbRN5zZ1/ZseQkztbmG9UzE5RLnIwRDoEis
 P9hOyy0b
 sDn/SLFiVl4aiBZrB0XpsP7m0zUiqNkqtleCU1N+Dfun6W/EbTG/Lp4Qo1a7SS+CkcYw3K+468p2a88324OLZ5aMnvqtXPPFM/i7qkkfvz+ZHEXEezP8sy502fATkDJaxtFdJP30qrKzNWlLKlxjq6nRUgym7/++fvOO4pQC1IT0BXXzK+7WkJHwHD3mmvHtgh1ZmbHBvWqS3Y/TAOY9RMO0WBctC5ZpjpPGMqQhjAUpW175cEx8HEvybROrewD2L+okaOL6W53d8BqZxS/Z5hmUCvGNx3g3WI7jckQQ+OQ2jpLf3ni+rCXlQ09vmNitjRM2Rl8+pa00QfZ2Nh4uv5l7nMgiErPpAuSijROA11xzWAr2N0ZPS7ua+onjcczztoDozagTyILYNLDS5sWxAoUwFhL+Spiuwj0uU+SJinFld3qF9S0VLw5+A9ozvTFdFpgw20lld8ndph0YCfXy8JBOEEQRkNM/JB+Ez1MpVBA0sHkdMiBwv02NkZ96MzpLlpWJKJPzxWXm9TDYi6Hh3r3jRFMARP/MhCd15zoiCmDfx0p4/2j2ak7UfR98rl9ws9o9EKCR/ogLeDhFDnDZc/xlM4L47lxJbBSjO4d6+EOZT10c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 08:10, Baolin Wang wrote:
> On SWP_SYNCHRONOUS_IO devices, concurrent swapin can free a slot before
> swap-cache allocation checks it, returning -ENOENT. Reclaim can reuse the
> slot at the same shmem index before the final mapping check:
> 
>   CPU0                    CPU1                    CPU2
>   shmem_swapin_folio()
>     shmem_confirm_swap(..., S)
>     shmem_swap_alloc_folio()
>                           shmem_swapin_folio()
>                             ...
>                             folio_put_swap()
>                             swap_cache_del_folio()
>       ...
>       __swap_cache_add_check()
>         -> -ENOENT
>                                                   shmem_writeout()
>                                                     folio_alloc_swap()
>                                                     ... (publish S)
>     failed:
>     shmem_confirm_swap(..., S)  <-- matches; error remains -ENOENT
>     return -ENOENT
> 
> Callers retry only -EEXIST, so this causes spurious SIGBUS or skips
> partial truncate/hole-punch zeroing. Convert -ENOENT to -EEXIST even when
> the swap value matches again, forcing callers to reload the mapping.
> 
> Again, the race is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-e239709d-95e2-4d9b-bd59-263488f32879
> Fixes: 02d733a7ec1d ("mm, swap: unify large folio allocation")
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

