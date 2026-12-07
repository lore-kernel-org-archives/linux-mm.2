Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D750606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdEkkmMO
Received: by kanga.kvack.org (Postfix)
	id 9E91E6B00EF; Mon,  7 Dec 2026 04:25:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C0AC6B05B1; Mon,  7 Dec 2026 04:25:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D7106B05B5; Mon,  7 Dec 2026 04:25:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2A7C36B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:25:25 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AD5C14096B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:25:24 +0000 (UTC)
X-FDA: 85516653768.17.4225067
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id F22122000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:25:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EdEkkmMO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796635523;
	b=Q2e5+1Sv30FS2v8A5t6Ero77yixBQJFNnnrdLYkvSW1RfL9esb8MKEhVXsteYfTE6mKWeb
	WnNgSlpk+2fJWmAFKOfCDAMVGjmtQlQDQkAI8nBTkPDOB9rcMIJZRGj7JVYNT/MeNgli4S
	qOyGcpeugvToSzOOnNb+2BF3t0dC4M4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796635523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+O/7JwWN0WTvtWpv4R5PGnJLBV/Gt5TQyETVaLglMqM=;
	b=62a8uB4+XXhRVICZmwAdypaGF2dVSEdi/7qZzqefB890BdOWk390D0JyAFUkq5kvE31F0T
	kpStbjKR2zShWAD1yg1NPoDQNXGovJILGRULoljcUvW6uM84sMJsWYPb0vnjYt2ICwQ4st
	/8/eKjaWz+Y/njxiWQsg8tcLwTA1hug=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EdEkkmMO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D3F161EE7;
	Mon,  7 Dec 2026 09:25:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E11D1F00A17;
	Mon,  7 Dec 2026 09:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635522;
	bh=+O/7JwWN0WTvtWpv4R5PGnJLBV/Gt5TQyETVaLglMqM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EdEkkmMOzgd6YTh6okMP7yG6q6ikJAqkK0a0Rs/FnrYA0HiNdvAT/Q3/FO6XCi8b1
	 Omh7EXLTX0xu3LpxEFQad7Nmo2e2vidcMqNJGZApKXnQNNteHV9RFeA64ca9oPSW+6
	 AOjBpJxRjxHat/MOcIlfn6QGnq/o1UqQxP5DIk2pGprWel2QjhzTqDh4NxDRGvRlgd
	 1Vz8sYp2mwUQmkFNFnDEcIf4M7HwzXs85HFvdYBAE/dFlGvSk6rtn9gLREyHJLuQ3z
	 EYs+O5iNy8kRU4c5z6ezkg4ZUFb3Mz+VODvFab3uVJiFU6zUSJ3jy7fv6CSKbellhv
	 5cqNj+E5PrnAg==
Message-ID: <58477278-bd76-4251-ae3e-c6b49e786db3@kernel.org>
Date: Mon, 7 Dec 2026 10:25:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed
 <yosry@kernel.org>, Usama Arif <usama.arif@linux.dev>, hughd@google.com,
 baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
References: <axLYJ4jGuzVBHqZK@gremlin>
 <20261204153215.3310837-1-usama.arif@linux.dev>
 <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
 <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
 <CAO9r8zNZUt7-Aaw-xjZiGyZP8CNN2DqoKqMQcVciiinN_rEkFg@mail.gmail.com>
 <20261204102652.df9598f8dbd35ebffcab0937@linux-foundation.org>
 <ab64d1bd-02af-4903-95b8-9c1cd00ee96e@kernel.org> <axZ5bA0h9NEY1TxU@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axZ5bA0h9NEY1TxU@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6rt3sdthmiuh5yds4s1wgb9i495forj7
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F22122000D
X-HE-Tag: 1796635522-842890
X-HE-Meta: U2FsdGVkX19q0oRhXchuQkMeN43C2iU4Ft7upKEgySMyRPX4D6pGLMUbnNhkRDXAP0ghjzfM0FPwEcF+FyWSv+/N3D4aW217Jc0wSOurkHUyjcC/odXTwxIyrDWUbUqrT+KzTgmhSiwLQ2bCtiWiUUIAiwyQAdPArfmzUTkfV8LhQ3LffnoWCgM27i26M4ogAz6VcCrsICKpwfXTVyFS7BLSHoddNtN0WwZ0XA2OSd9Ikyx3ieMQkOsG3S/6QYhvw6NqjQNElW0bsQtjP7mejF/fXF6rYD2e/MvOcFjSVFhjvhdNFlPshoN9wsS1honhFQUGUD59r0UKx8XvcsLx1z1CSrhcpNEXgdNO/S+1tpQW7zVGv90Fx6+rsGwwEczsTy00XuyalNFd5gUTIe/HwvBNu/NR3dnvE9dUBtkLnIgMyLTO1urZHrJPLWUlM0ucRj564Ql59CHIaG2krRUeBtbYhlfoBw5OJpBolbwS72T/9DbhcqiD7x6jFSfiUzi/Wsk7SjG91asHldqTqDl1uKmHMfwpkoFpseXdIrcoodvvZM6V2gliK+emQABUJUzlQqKSc9MXCMvx+S7FLReyfzpPyck7aXzgIeydKr6RVd+AzlYk4Z2HktOMW4LBfXwgCm2cCz7uuYhQ3Mf+knqmZ73tEPQ5gxWSL7J2fJxp8obrv0zAWD2Aie03owr0ATaluVmJ910Kiz03+t37819rpCGxEmn5JRdNGtD53k32qUFgDZcvxiIxh/Xys+BJIKek+OOFZ/z9+JBvbGebT7Q0ShWNqcqCkRyIumbtVMU3TGv9XQujhQM31JVpRsTjgJ1aFXpLq/ePCHJK71QeJruJ6jtbgHgfbQR5IQRsTddx1aYkEW8aSpwyvjHdw68L/gzfy6bcw7PYa1rFif0igld1KQskWdNOA2FX234kgNDl95OsBs1sdWQI9cP5/NhijKJEhGiQi5l9u5Mc1M6tk4j
 nqs9DHsM
 Vy+6ScbXsqL6QDfGU2iX9/lhbNyBOgMLAryJC4s8uKJMIKY7O1GeUweX6PTIaRWwAKSk0/pTwGgOxuRJjFLO3R2JYTckEygteQIhSALZ6FuznOXel9d6LIpr+71bQ4QYjnvxnm7V5nxkbUsR3cqHZ/n+sPr3rGApsIIRvNYsREOZP9AA8EPMZpZfwbo1DygCoGTJcPQIj3fGbGOa9Ixzc3ZG/Lwuvov1kkMptTCz0shW5n5E1Ujn3TWscL6ITeAUy5pLxoxkrgUWmLNBqx2erq9y+WsreiAF2ccLmEpx1Vur+mlAcAWPYd7aus9zjy1AjxXk8CByuYz0NP80Bv1P+7N/mxDM1iM81Q4YuPJZWL7iL46tV5z7xqKYFRPGrP5iQJUm+Mb08tMJU/4MQeSa1+PY00M5SKduhhHs8TIJ30sBy5sLzfzzbW457F3fabCqDNVbUlHd+DHpSAKpey4Vwtwc52KwittPY+XjEtYnP8Ea9NCwRqWebSYJZgMhS8fzLiANSTokME0NAE3ERlz4GcpbB0RmuxuYHyriv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 10:20, Lorenzo Stoakes (ARM) wrote:
> On Sat, Dec 05, 2026 at 06:19:03PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/4/26 19:26, Andrew Morton wrote:
>>>
>>>
>>> As far as I know, yes, until something changes.  Maybe not very
>>> "short".
>>
>> There is a lot of overlap with swap and memory.c, so I can certainly start also
>> picking swap stuff in the next cycle. Until we figure out how to route that
>> stuff in a better way long-term (and how to better separate it out).
> 
> Yeah, we spoke about separating out memory.c before, maybe it's actually worth
> doing something like that as a late-merge window thing for 7.5.
> 
> That way we can get it done without worrying about conflicts as people have to
> rebase for 7.5-rc1 anyway.
> 
> Thoughts?
Late-merge windows thing for 7.5 will likely not be a thing :)

https://lwn.net/Articles/1111668/

-- 
Cheers,

David

