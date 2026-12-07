Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57CA9606A33F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7ZWUWbw
Received: by kanga.kvack.org (Postfix)
	id 7516E6B05B4; Mon,  7 Dec 2026 13:05:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7283C6B05B5; Mon,  7 Dec 2026 13:05:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63DBC6B05B9; Mon,  7 Dec 2026 13:05:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3ADB96B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:05:53 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C128AA0A59
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:05:52 +0000 (UTC)
X-FDA: 85517965344.02.308DB6B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id DFB78C000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:05:50 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y7ZWUWbw;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796666751;
	b=gl0SOSAxPgss5z//K9D3FQJQH1Z+pSx/5bK1lfre6cTj8qRVz8PhWgajB7P4F7QQiafLwq
	tFoHqJ0mCQsNaVY8ZxmddXB7XHASPnRfkmd0nXN0PxHi6/wib6gYlLzN6nPL6FNTKtpgvf
	gEc7R/Ot92EjxBw9TNhtK2KOs8OhZpg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796666751;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tWvMO56nNokxDOUYa7uav/AnFhp7RXCEYqQwE0B5NNc=;
	b=ThuKdMZUCCLKO7vMB5gfMvbB7ty9f+Zx596yMuDZU2QRNw6bFmK+TU3TMJ+oKcMZdQSH4G
	kHcJXk0aRIO+pzPpjSRtjgbpTTmWTgnIwmfrGJXReND256lNpn7wnk19Wu5igRJIzM72Zs
	y4DZjVa+C+g1MVk7no54WiU+OTR0aP0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y7ZWUWbw;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2249B43AD3;
	Mon,  7 Dec 2026 18:05:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD761F00A1C;
	Mon,  7 Dec 2026 18:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666750;
	bh=tWvMO56nNokxDOUYa7uav/AnFhp7RXCEYqQwE0B5NNc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Y7ZWUWbwEEfUFgPQCzCYtlB8/fYXKgsMPHWEs3Q/F64wjaKzq9DMN3fcbcwGGLvg2
	 xJQ6kru3Tyx/D/Sk2PgkmZi4lJkuCnoNKZdR9Tq0ONrnr2AvKPwc9mDeaGv+xMUa1q
	 k5nKnfw8YHunnxpJkU272w9nke/og3UpoHPaIhZb+MEAUd4s4qReunOdisSGTiXwNi
	 5CroFoCrV5f9+jXJlqrn0Jgclh03UQgC5yCtyITopzZ+XQnfD3MgaEhQTKa9vnH7dv
	 /eO6G+FHDoN8A5jdjuGAE1CmbI5nSdvK0n0xpOsTfykxhxDNtEdzkSElux0AWbBl94
	 1Xp/mXmisocpA==
Message-ID: <9dfb81c6-530e-43b2-b42f-08106cb8c293@kernel.org>
Date: Mon, 7 Dec 2026 19:05:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/util: make get_cmdline() and /proc/pid/cmdline
 share one reader
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chris Mason <mason@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Kees Cook <kees@kernel.org>, Willy Tarreau <w@1wt.eu>,
 audit@vger.kernel.org, sashiko-bot@kernel.org, kernel-team@meta.com
References: <cover.1796349991.git.chris@chrisdown.name>
 <4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <4e25716adf168f4c59dc0ef1d2caa889f1b4e1a2.1796349991.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: DFB78C000F
X-Stat-Signature: my6surojbqi55abxtwkbpk4szaiuzx54
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796666750-355573
X-HE-Meta: U2FsdGVkX1+XwIoGaH5Y0uW+MFi0ErpjPYtKpAFbiShSHJloXZzSrh2B8XWztTmJY80c4BySJuRapI9bynBtr/T7PRAsWDpOlML7gm+9BLggAEGu0cvwnhB/XswoWwdbtAMWTGNjA3nRQNa2BrcJqfXhtM5GPPKfOoIOCABJNrRKNi6g1BqmhylF6DjrulFriytLMFsLJtoVtkx+9IWwoVUKoiQc9BogKKmzlhuVoVXkr2MYgUKNNLOcem2ssYP6TF6bDmbQZeYBx2c7OBSOJsw4FRjJ7E9Wis6Y55mB0JbVyfqWj7PfhRPcSCTO99lwy9fTW4WtgdVnW1DiomI8SBxMrBLhj5kfrIK9vsB8eh7kUqgVu4iHRd28GDZtr7qiubQbUTd7wziealYOiiP4ZOKwy6e6fYlsn7dWczCjlrYkSUTJqanJyiDRFibh4StlXhzzeB5QwMK6i65FMJuEeNpkP/kN9agqpTbwN5rFCV3QffasCoHshMss3oETgm7hMfolL68sdaU4JN1YsPJAQnKLwLVN3PXgWEKAcBqUa2P8qiOnUrnFbHA+vlYLlgegmJn2lI0cTb8MQ4K3Jul9nZHfK8uP1FWNeOMtDIeWss/rkxg484J7HmTWj7VOfnPqfH7gGD07ri29VdTavbozmB41rVY/WRi/dCqYAJSMZOIVOwKHFTE8gUp04Noj4A0bVF13X4R69GIGPLvuI3nBQH8qSg3Ktc1kzLSMh6BTJ110e0K6JahYbyFXk4l9uoUF2Tf1mIZ2A8HC04RCmza4xCU009m+ASQLcsydsNkHVyBVG+QDyJ9JyWbBvgvPukZg+ZTtJYMoR8i4mQMmQ6wWt7J2u6My+G4HZW1+8sngWOVE6zVUv6dlcP7OeHLPxU6j+7dq1yi8//fezTVipQGBWlk1gWr4DwcN0Jv60h9+tJGz30cq2bQqbQJP8dikj5Vy829jyOcq36No2pBCr0S
 BH6W3DQe
 uCxbyWwdMvgS4v27qW/gxlrp/I6mVhkGDnkSbpu/SuOUhQ8l3hwZM6P49NK+W7NSjYMZElln3GRmTzmT1nPCReUzeEAaVvkluU70Sv2AeNVR/mEUA//3GWEq8M+bPknRESgVyBdMLknYeAd2QyYpK1qjVN5diD5C8dLIGhIjcmnh+mKY6rhgpqjplNNzLxXPM1d1G+p5qNUIgmai2LqMldejgCnK/VC6f4mjLwbCTopGf/t2CEZOzf3H0RrkmlU2Dr6NpxFgMhOvZLTat+tBx2OZ/wC6WvgxsYzCRvcYKmLZD/Q+h/tyivTZXNJrR86dHQxHrviPGOC9R5r+Fll1qYxd14gUT2+QaSwTfsPIK4nVDEvCYV7RinUGC+4NAawIfGLN/lYT7EDPNSdS6IASalCArs8aZvdsT/UMhNmgC7dMXrq4RsXrqckiBrX4Xv5YkccyCKj4AGzFcjbQ6dIIFnbXtFPI+3RZpswm0e+YSOnfS7w3+hEKhVClf4qHMhnAgFpqHatSALubMjhZqw1Aoukrj3HsSlr5ElNe5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 03:18, Chris Down wrote:
> get_cmdline() and /proc/pid/cmdline each have their own code to read a
> task's command line. In terms of archaeology, commit 21a6457a79a0
> ("proc: Update get proc_pid_cmdline() to use mm.h helpers") made /proc
> call get_cmdline(), but get_cmdline() can only fill one buffer from the
> start of the arguments, so commit c2c0bb44620d ("proc: fix PAGE_SIZE
> limit of /proc/$PID/cmdline") gave /proc a reader of its own.
> 
> Unfortunately this has caused some divergences over the years. For
> example, /proc dropped FOLL_FORCE in 2016 and started passing FOLL_ANON
> in 2018, but get_cmdline() didn't catch up to that until now. The two
> have also come to disagree about tasks that overwrite their arguments,
> as setproctitle() does.
> 
> Let's move /proc's get_mm_cmdline() to mm/util.c and have it copy to an
> iov_iter instead of a user buffer.
> 
> Here is a (I hope complete?) list of get_cmdline() changes made to match
> it up with /proc:
> 
> - Before it would treat a task as having used setproctitle() when the
>   last byte it read wasn't NUL, and only if the arguments were shorter
>   than the buffer. Now it looks at the last byte of the arguments, as
>   /proc does, so audit, which asks for 128 bytes, cuts a title in longer
>   arguments at NUL instead of logging the old bytes behind it. A
>   read that stops early at a file mapping is also no longer taken for a
>   title.
> - Before it would append the environment to a title wherever the
>   environment was. Now it only reads on if the environment starts where
>   the arguments end.
> - Before it would leave the NUL out of the length it returned for a
>   title. Now it counts the NUL, as it always has for ordinary arguments.
>   Both of its callers trim trailing NULs.

There are a bunch of other changes here, and before applying I'd want more review.

I'll apply 1+2 for now.

-- 
Cheers,

David

