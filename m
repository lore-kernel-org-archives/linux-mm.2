Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E5F3606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ekTyRl7I
Received: by kanga.kvack.org (Postfix)
	id 657C06B05CB; Fri,  4 Dec 2026 01:39:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 608D46B05CC; Fri,  4 Dec 2026 01:39:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 51EA16B05CD; Fri,  4 Dec 2026 01:39:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 302376B05CB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:39:48 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B7FB9140272
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:39:47 +0000 (UTC)
X-FDA: 85505350014.22.1F7F480
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf17.hostedemail.com (Postfix) with ESMTP id A4A8340007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:39:42 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ekTyRl7I;
	spf=pass (imf17.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366384;
	b=ukx6nquQR4gEVzKb7sCvWydYCE/zbtQ5RXqyfaEqeVbU3XXKVU5ZEU3vWto0Pb860yAaoV
	CUW01Ldv07g9gSG0lL1MTo3E978cTm6L1eGc8vU1JQcQFNnZj5rS0A7f90LqetGUSRDNOr
	sQOOP0kue2j8SSkh8CMmZ2TnvQrwhKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7T7wPJx2X9qqc2tpu0z7rvJqoOpcFNgqW4HLzxQU7vM=;
	b=GMxV62PLKYb+LH/HZVcoigs/nm5XXglDnkB92rBD73Ttzo3E1eHfqVaA8HiZgshnUocYB1
	qlpbqh1yn0+R0NyMiCWWcIWHwNP3CIq0y2jVDAMaSEXCloeop7c9HBlE/FTNEp5eEP6nO2
	l3HDBAhn93bv30zjllcW4966zSDwrN0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ekTyRl7I;
	spf=pass (imf17.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796366379; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=7T7wPJx2X9qqc2tpu0z7rvJqoOpcFNgqW4HLzxQU7vM=;
	b=ekTyRl7INVWrTiH0VfWwjZrNaAZaon+wz6XsmwoPTOlI3g18j/DmpR4iZbmL3CbfBiinMNBoq38sEF4xiswNksWak9R0Baqz3741U+SyWItWCTUEOEK+08pMqsq4aYQmQ2EAowDzy+ACygaPdJlZKkq73IbfhDj9vjgf+oOBGgM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=22;SR=0;TI=SMTPD_---0XGGKuHV_1796366375;
Received: from 30.74.144.139(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGGKuHV_1796366375 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 04 Dec 2026 14:39:37 +0800
Message-ID: <04ab285a-0fbb-489f-a314-f7ccc63258b8@linux.alibaba.com>
Date: Fri, 4 Dec 2026 14:39:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Usama Arif <usama.arif@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, hughd@google.com,
 david@kernel.org, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
References: <20261203180253.2129141-1-usama.arif@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A4A8340007
X-Stat-Signature: 7xe98xugaydud5uk4popg7efkn5mrwas
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796366382-514759
X-HE-Meta: U2FsdGVkX18wxMEEKsL19O6mrNX7yt3iRYlr9Y9cFtCWToUFTfWzZ9EoYyrZ2h+fqWkAbq/eWhOUuUzUW3KlAoNpc1WY252oL+KAz4lpjqt9ps7jtS2f7of149f59If491zn3Y5p3D3oO+BXNJ3p2hIQQY/GJnMm7k+NVxG/Nexs387+e+nGJoQi9fSZ+BCk7Yi03FBIEgculmRrgX6VaKjTAycG1ZqqsEEoKy1rDLwhV3zLpMX/mQDVNIm9crA5hUoXPnsFoixTWJ/RuafE6w4ym+rg1OWIyuhvWNsIwYUY5FjjGwuIxFDH2Djl4VBSe5BacpJfEmvvQzHJu7rycjtJ7S1gzd/vJid/a7Fcz65fXJYEqGG73MluoV6wmXBIUOaF5y0QRQ2hq5PtGPhD9Q0q47n0ltiiFGmuVQNyvS5eqBFz1tdARTtTjRrB4Zz5GgbunismdGyMIlBlXfj1QpwVOQzo53ArKUyAgO5DSZLeD+WYxCIKQzb/YtWLMvCCAJ0g88+yxwfg3tL23M1dhTd9sB7DAqpLjkpO7fCNe8YfDHVfTLijue3CM0mixJqxqhxKwZ6ut9RCuN1xyZ2gqbWjQfuaQxKOtNmNQ4Ni8YQNpNy6pl/hpCTcXvzjy+VJ5J5eYy1YomXwfkW2f+t0I1utX396TfbKLu9eXV0POc5tDMLl1OeEh6ZzRyL7pkFQyLXlHfFCubVAha3+0G7d2voAw+Hr3S4w/j2GsTDpDO2MoD9Jd/7NrKkIPf5zGMKiPKg1DNg4wfgjqm/XJ86RYn7VDGwL3M7pLS+dXkKtLW6ekD4g/u9BJyaH+d9lsYd2Bxjbt+R9zS62kIFtdDGM1NvMv4Hb2xaRE+tnlYB6jdgFL1Zwf9Wnx+7jaaQ2lxgqllLVo8FP3G3IDHjaWO2qPYASwh+qR/ykY/jLOxe+U6uOp32/42KsQwnT3k9mxhSkRiobZAzplCH0yR7DU84
 f6H/b8aA
 PjedJr8uRzmAOHdxY1dY6HGAXmRkUg9QZO8njXCNMKwDQPMED0Jlm/Cn7+nkXqkq/jDSq2OI6Xd6Y3cBPJqfDOgFSuQEOABKJfiAjLODFqviBvWZzNk9R5dFYqT6E7rCfkgrd6W8pIFhnMdL2Va8idVYUGYbG4Yd+izEtsNuySxzrGHLkWSmaWlZt/dyhfSdOsKo0ne8XjVJoz4q1dmTEweYmnqO80H9bwuuX/Q53Q+nMuhElejkzE+nIhl0Lp3aS82zBgIU+/1y/EQTfgB+J+v707MkKdak2iiLZBArtFf1ME5DmMxMwez5tjk4EYHt0Wo/uqNiEXNG2uTktZPvfc3bC1NS5bZoaa7sg5QaYMmnJbPOiQgljhiC16BNkp7tiEozQ/6WJsV2Xzq3ryzT4Xmb2RUbV2egKbExMq+Q0PyMq8mLt9RSWvsO/82bAUIkzSUnA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 2:02 AM, Usama Arif wrote:
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
> 
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
> 
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
> 
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pages
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> this change and none after. The memcg grew 24 MiB less and the faults took
> 12% less time.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---

As Andrew pointed out, the unstable commit id should be avoided. 
Otherwise LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

