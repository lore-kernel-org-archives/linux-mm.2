Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A80DB606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/Fo6TRo
Received: by kanga.kvack.org (Postfix)
	id BEA1C6B05BB; Fri,  4 Dec 2026 04:39:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B99C66B05BC; Fri,  4 Dec 2026 04:39:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A89176B05C0; Fri,  4 Dec 2026 04:39:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 79A086B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:39:45 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F201B1C36B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:39:44 +0000 (UTC)
X-FDA: 85505803488.14.B66E2FA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 33D044000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:39:43 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F/Fo6TRo";
	spf=pass (imf07.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377183;
	b=fUkkvu2LfB/rjw4OUakAyNoPIm7cPGF2SZrXplcIfNURL/P4FIngVktitdfT5Bmooswbt7
	BJe+cToq3USa+FvQpeLTXz2mS9ytVlnRL5ZakX5x8gLIPPuf/QdQ5aq5YobyP18wkzSEIQ
	Cf49jzlIjiyG1sUey0hRYFBL+Q7Gm1A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377183;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OeAXd/QxvHih74oZagX649pW7HHnDp3TV8ELU34aDh4=;
	b=shz8yqeZcQ/8jppy79yF1VBRBSRdKv7CG1pLW4nbYusg+DMj2jR65FNaNj4bTILDPjAj9z
	Dcfr+nDFkZkefijGwX43S/9Pbzx+qBAM+IOoA0OdmXQFUMx4xiNUqpqd5wfo5s+0e5HzUx
	gTe7RU0B4YJtchjTtC8SSLIwrEccaC4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="F/Fo6TRo";
	spf=pass (imf07.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A8D0060EEF;
	Fri,  4 Dec 2026 09:39:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB88D1F000CE;
	Fri,  4 Dec 2026 09:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377182;
	bh=OeAXd/QxvHih74oZagX649pW7HHnDp3TV8ELU34aDh4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F/Fo6TRo0kfgY05qAGEbulNycGd8IVGpPtesvyEk4FOVYtXQdhwqW6C6yWyExFbKJ
	 JDjyTWOD7uEPqyNhgVxR2+rTLnCWPpeG7x8usQOW/zbvIZnG/6RqR71Tka9mFqG8Zx
	 tg3tA7fiGvvSB24iYO59QroXe1WA/A6WBv9WvTrtTlF7IuDy8nkxJnWfTM/uxZXQyU
	 LhaQ6zgZN4d4dFqzdgzS1WTLjv6KOy9JFxRNExip4XcH3oI98lgkf9CfvmljsTeb1d
	 UranCCSI3/e9cgy5l9JUCte4FS5vVuu47GBXFD6Fw4jYIwD8UEekQF9sInOoPownSx
	 Ukkut9Vj3NRkg==
Message-ID: <61f7fd6c-1799-4bac-9a56-40197bacd376@kernel.org>
Date: Fri, 4 Dec 2026 10:39:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in
 __do_kmalloc_node()
Content-Language: en-US
To: Hao Li <hao.li@linux.dev>, harry@kernel.org, akpm@linux-foundation.org
Cc: cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261204042323.94164-1-hao.li@linux.dev>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261204042323.94164-1-hao.li@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 33D044000E
X-Rspamd-Server: rspam03
X-Stat-Signature: afxbq1breid7pmcqgy3cfpgh6z5htknw
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796377183-772204
X-HE-Meta: U2FsdGVkX1/N0P1wPYbTCCpBw6q2Mn7R1FHxko/wSQf4RpMsKGSK29cjqe4dbaUMI44KIhxlk2358hHpcVBn3t+RVfEf2jDFqWHH4cLt5asHLJLnuAQBQ7Bk/MJbiLWFgtev/ZZSdUbvFm+8KNOJpP7wFwSFktRjnnVhSgJFXhmkWegmRk7axr8PBMOPZo1ay4yMnGk2Yhjb4ryxY+oLN6cYJZ7ygQOXLskfEM7JnJ5PduFlXhjqwVMWi4fjPLLFIksMQlpbskIfna2XjELuU/lqVCQqJ1byuTcO//Eztnp37hEmoZx4Mz7MjHcQXLil3J4X3oDNv21mO581r6wYaAWwhRZNKYS/Zd2tYgcCW9FX7nho7jhofzlwB1qtjzBtnn1PIBtEeSAYsc4GGjHteUCnlsLdtXHaHzh325o7BJJLvNP2QjoDDDvdm7iAy46zD2iP4As+PFg/x6rRm2hPE5IjbioSppzjcr03U1vmKX/GYE2mBOc40GiBvomPdaCRK7WmqgC8jN/KOHQ84qwyC13uF4QT73e+xH6mOuxZMHDTdg9amW8NAae6+pxRZKgqN/mt9H6uKTlo7N+mkGaDZle+IAC69V6P0UGwu4Leo4hY0cgFFtAiU6k+QiQrs+bdYuURBP8emB5xvY8zpi2b5uz4l+LD6sTXQgbUinqj1RXS1ohPQOw1qv9zKW8O6AbzHsSO9ltx3xscLLXeeDx6yXYeSWxoN87cBCemFbBma9kWy7DIgLXrXLWUlRVqk+HInFjtVFDQwLoPW3jvV0Ig2O7DJ3Tmq+nzvJIV6JQqgoPypiJXWBCu/HFcnqgjR4XE+MdkspP6bYGW5WkXArUTvKByEMIiw23S5VNArlMBlfDFMZUW4508m7GvB7QrW1Fyeo4cQEr0Vk9hu7Hvll4pjWpc44nnFZrzTL03aAHg0hlfv5fa0AUpsOVjEJMNleLuKpBiuPz9mp//eZZjo9y
 iRgJswZT
 M8sWJ3eq10DUcBm5nZKWKrsSHMX9zxcShGPhozMnak04cQ2cXujFcat8II5q7318z9O4TlMomnSM5qHCT+j1WGG08F60nXcFHKu9MPsxiUDsmRXmdo6DNK9tKPkXQWwLAFsCtqi4D7US2Vk8zBbaxxbMha6LtJujAlMNMMnkt0Mt9TjZj+zEsajJE2kSBDILoDcLss4njpecyzFaT9e+4mpgYwbQodLdpltKBuatEeNDXKN4eY3JbgC15BkUkCORsgqnI9OM84XHf+f0nBVL7b25cthkzKpW+l8xIo6X5foex5p/zIHfo3sAQSPM0Xfbpy/j+eodIYinEJs2vrU3tXFtdkLV3Z3WlQ32j3VVKMiAhOnL9AwnmQgm2pruGCdQZGxujmHd2/qcI53zh89dxB/skvNw9zCTvsCVOnINUONhZXOvcnK3US/n+iSia8DNBul6H3/Q4si4vai1mLzXOpeY2Dcsctz6C13zlNYpi+MxZO3LV47DMb+YxmHvBtVwhklGm8enAZd4eUlUUPy8TEik9nlRWTaQRQ1/2apOL5XEFPilLSsq09LKCKty4DpqR7FxUJCe+8QF7m4LXErpRkK6xxW7EeZtQFgMIiED+zIhd9wM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 05:18, Hao Li wrote:
> The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> results in duplicate trace_kmalloc() calls.
> 
> Since __kmalloc_large_node_noprof() is a thin wrapper around
> ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> eliminates the duplication.
> 
> Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")

Closes: https://sashiko.dev/#/bug/linux-a862b54f-88e8-4e5f-b187-67f23315c7ca

I know you found the problem independently before that bug was assigned to
us, so just to complete the metadata.

> Signed-off-by: Hao Li <hao.li@linux.dev>

Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

Thanks!

> ---
>  mm/slub.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 5c33d1247060..5399f636be9f 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -5516,7 +5516,7 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
>  	void *ret;
>  
>  	if (unlikely(size > KMALLOC_MAX_CACHE_SIZE)) {
> -		ret = __kmalloc_large_node_noprof(size, flags, node);
> +		ret = ___kmalloc_large_node(size, flags, node);
>  		trace_kmalloc(ac->caller_addr, ret, size,
>  			      PAGE_SIZE << get_order(size), flags, node);
>  		return ret;


