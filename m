Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C949A606A31F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 17:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKK2DILH
Received: by kanga.kvack.org (Postfix)
	id DA7A36B05B1; Sat,  5 Dec 2026 12:19:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7F566B05B2; Sat,  5 Dec 2026 12:19:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C95AB6B05B8; Sat,  5 Dec 2026 12:19:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C9D36B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 12:19:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 272371C40A3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:19:19 +0000 (UTC)
X-FDA: 85510590438.24.761CCBE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 52E6A4000C
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 17:19:17 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKK2DILH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796491157;
	b=5JB8B1c5HkEfjDqIUztD9GLHDTcK9gyL/AezCsbFCCcxuV3YdSHppTvj0GTmOlMkv8XrHf
	lm+4MlCQDKaxf10yobFh2OX5stRDq6sSljpU2G8aTGhNDwMPijWY/ZDHwdymleCLQEbwnP
	NjPZE1t8M49niJzoki2mvaRWtMhPoZc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796491157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tRdYOA0RX6AZvkMZKp93Bg3wIjLM+PXz+iYeyb8AS80=;
	b=ai5GQxj3RqAU6L2m9OgVI7p2aiJ6KHtylbdGzKxIuzOyrv3bmEvWzS13hFeS2Ddv8nxCEK
	BRY1z0lJyuvX59N5bjGKik2dL3Gp5KV9hBNK1zKQJz+wR/dmtf1HnU6+hWYSyF1FeEk6ku
	RH3GzZBA4ns3t1+pfdCRsLADj90TLck=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UKK2DILH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3A2B445266;
	Sat,  5 Dec 2026 17:19:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDACB1F0092B;
	Sat,  5 Dec 2026 17:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491156;
	bh=tRdYOA0RX6AZvkMZKp93Bg3wIjLM+PXz+iYeyb8AS80=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=UKK2DILHDuWYnhLC9X8wD/HkstbFxQ1aMy9eSAOOcXlMHMst3tf1KWgzrsxjrmeYN
	 poHdhtHvhpDZO4xq5BCnzc2p6k7uBTVySyQDFOStvEC/ahBjiswmkxaUfdlUKaXAZY
	 4E27ExAAQj+w5J9zFbaPuHkF07E6yGajQ6OdVVRUXpBpGMKo5S9ok/26qEhSu4uSzu
	 vIni74TRDndFVHGJUPArgkuOc2A4SMvWO5UZOze1BI5WcxrkcnixTJaknJIMNUgDur
	 YYmOhIeZtC+GCGD0ZpuEv12I68960BxBINV6tkM3sHj5beI+uWqtKCIXy2dCnRVjR2
	 iV5myCvMyV9yw==
Message-ID: <ab64d1bd-02af-4903-95b8-9c1cd00ee96e@kernel.org>
Date: Sat, 5 Dec 2026 18:19:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>, "Lorenzo Stoakes (ARM)"
 <ljs@kernel.org>, hughd@google.com, baolin.wang@linux.alibaba.com,
 hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
 chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org,
 shikemeng@huaweicloud.com, baoquan.he@linux.dev, youngjun.park@lge.com,
 alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev,
 kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev,
 dgreid@meta.com
References: <axLYJ4jGuzVBHqZK@gremlin>
 <20261204153215.3310837-1-usama.arif@linux.dev>
 <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
 <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
 <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
 <20261204102652.df9598f8dbd35ebffcab0937@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204102652.df9598f8dbd35ebffcab0937@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: uybszeixq18mmsphhnjbp7qgthr5y7wu
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 52E6A4000C
X-HE-Tag: 1796491157-520477
X-HE-Meta: U2FsdGVkX181OF7ZJ0MOgpMfYajfPl1uNk0mabyrDY2S3AgpmWkvyBYdWR7z3KpDMOj1KAFlMGaZOgQuBAh+s4bIVjCazqtVA7u6Pv9SRyvDfLTeQlwDz6aWrsChZn0hEhaHTNznqcUFE5bTpJe3Co44ZHeUSpgWnMieC/es81CqFSNP7eseRdMuWJYkWhJZgmIpuV/nlapCuXDitvQKtXlP5ug194p4IQeRUenoLV2+SqAqHdqhQqF/2uxbCWcGtINFBh91w8vPccWVHG4wKsjVyZkZpOVRxeALs2CwKxt/AKo4JZihCBO0HdgS3asvzzpowfYXTkoc6wnRQJScsdw5jg5OY98E+9wsOdQFuk57fW+GgO0dDUidgFG7R0BURnK7f1/1CBkjLq13pgbVnvXVCMnfmW4AG1kB4DaJpFntzgJYZSGUkppEr3Ja+5/0AZFDv+odohdcECnUxtMpi7ZciCtcWFzLmONn3BVR20UgFqtAKDz/HuRCsT6IlE8TAdW7t7s5R/QOv1efGSIeQocKDbNJjbNOmZ5Gb3CuLs9ooXrbh8vWqxH2mq1rIrO7ltxIqOJitNs/V44sSxxbIqEyzpDyuxkTtk5IJaOyfxphfmKjxXAdXbLs/+Bd1so4ZkHwTVBsHQNpAx+0OkwG0zYGaF/kYCWt6qeaQ5Hb4C6k9CmxO6czoWjkXJscK0uSNC0SJMeS3rlxxTpewKIuAo95KltImqlnH/dRL3C9XWAalORZJqAlUjEMNFzf2lLG4N58QzZ83u7g6M89ElY0HRsKD7JbGoOzB1w16XbPze3NGB1G5taHZoqVkB1m44TwUuw+vjGhKCohyQbbgGuqr9M7JdQS4/fn8s/w9hkAvwzhgyo3sv4IQoCrB0oxQeHrUPQDUK/pljw2O71c1Lo2mMm5KI8J3/Vz6RykUCwQXTzJuGRkhJm94mTqXTJRTaWNoQI9ep8L7xw1djjAxMZ
 5H+BCE9q
 tN1ihGwb83Tdw/w16l0fqLkl54PaaNshNQ72mrFHwFVT9yTsn/Bqp/znGhUMzvenyZWoj1v1yh6Q0nksP5RVv6yZxEiZ02L6H5IivZD30M35lCfyy5yzwlibbaeXKPQkfgd1XMmiJAxmV6SViPbfJ2etJDA7WONr1CiVzwiL04geGCbCEZfcqXKSnZZm+n++xEQ1fVq6rxNgG7xNrCoKi1JSnBD+S0drnPPQlJM/ZjbL0RaEVRnc6NLZc+em3P41JE/TY1xljkD+q6dq6aTbt6cDzIz24oaBFQocAz2BJFZUIMBOpR7yXzUWcty2lfsZEhE2huTHmATwPOjfveip+t52orxHFI5SA6xKF8AtvMeE9YhRrSEBYmeORmxXLJiDNaZucqnZYIT1SWDlW54D3xc3Yocra8s0JyEND/ecsTquwaRmAnFiJk92qe3TV8/9q7WuLfgr33NvHSsGJPX6yZQfjMZrILGTTwhzG7fXJ1cMAQiiQsH8ijWT82rNN4MizoyhLZ52GhTMmYapPzpyaKRphvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 19:26, Andrew Morton wrote:
> On Fri, 4 Dec 2026 09:28:05 -0800 Yosry Ahmed <yosry@kernel.org> wrote:
> 
>> On Fri, Dec 4, 2026 at 9:23 AM David Hildenbrand (Arm) <david@kernel.org> wrote:
>>>
>>>
>>> Yeah, I'm dropping it again, I didn't realize the dependency.
>>>
>>> I only compiled the integration branch that goes into -next, not core/for-next.
>>>
>>> So Andrew should just take it.
>>
>> Thank you. Is the plan that Andrew will keep taking zswap/zsmalloc
>> changes in the short-term?
> 
> As far as I know, yes, until something changes.  Maybe not very
> "short".

There is a lot of overlap with swap and memory.c, so I can certainly start also
picking swap stuff in the next cycle. Until we figure out how to route that
stuff in a better way long-term (and how to better separate it out).

-- 
Cheers,

David

