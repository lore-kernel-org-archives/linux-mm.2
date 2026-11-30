Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B375C606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9Yr9+Qs
Received: by kanga.kvack.org (Postfix)
	id 6A78A6B05BB; Mon, 30 Nov 2026 03:38:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 657796B05BC; Mon, 30 Nov 2026 03:38:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 547566B05BD; Mon, 30 Nov 2026 03:38:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23BD06B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:38:11 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9D912A8683
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:38:10 +0000 (UTC)
X-FDA: 85491133140.05.187BC29
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id D6AD18000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:38:08 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R9Yr9+Qs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796027889;
	b=qXpndFT45FOICDvPHlEh/nv75XlC+MRRwN82gZCEPqexseFX13GCJ0LJP0QWi+Jirgx7hc
	r5hsQqiwVtIOPzZPxCD7KC/4E3vSAbhTTpnUkp0EXS8LvEqSdhNHJnBBVzoCI0yhSO0mdT
	P/Z+R+oR0vvkQAPIKL4yq0ZDZtCngPM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796027889;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rY3lRM1or6BFKx8HwbtuBejPa3MpMuDAYlzBwaquICA=;
	b=MbC2JaHKiT4l40xyUxkJkbXLa5YfZlX5NV9PZpdmEADCKFU3N1uCPYKKBi2Z7VwOLxr0B1
	CrWgd8F5LpoUCU1cb+4MZXwJw/XJt3cg2sVCh+tXQUgwV135XLIKH4Y/SlAqLzuW10It5S
	13zmw+zFGAgahBpM/8DSbZD6r2w8Kg8=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R9Yr9+Qs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD41640C4E;
	Mon, 30 Nov 2026 08:38:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3051F0089C;
	Mon, 30 Nov 2026 08:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027887;
	bh=rY3lRM1or6BFKx8HwbtuBejPa3MpMuDAYlzBwaquICA=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=R9Yr9+QsVq3U9YiPf8RzT3oeJ6nAmZXgnuC+KY8Z/x88LvLRgnW3XBx3TLLKEShhk
	 bjkPzYMYnxpmwjGKMaMs1VeoTJ9zemV67+UT7HEOKLzO2IVRGZ2zH4MRynlM1E/hXW
	 c+0aTKvNGLhz9GEmQctcbMgaJgPSMzLTOlEvEmZLLhiskrqOynHdO+73LwvPTe4Cds
	 F5W/1O+qjipTKX6NpqTy+69o/6HzR0TSbjttFUdUPHEKObG2xrQr/4f9rqyTFirOU7
	 v8nQHQVa/MZ+Zd+3D4+f0Vjos/O6sqobRUjqD9CpPPWgYlb8TLwbtSMnvtnc7b2AoH
	 AToDc250Uf7ZQ==
Message-ID: <6f13cfd3-29a5-473e-af36-8f7b8ea635f3@kernel.org>
Date: Mon, 30 Nov 2026 09:38:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Content-Language: en-US
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>,
 Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
 <awzs9-yvJGGPHQwO@fedora> <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: D6AD18000C
X-Stat-Signature: 8ggaiicwwjnkhi11ytf5ga1dmh9zf8wo
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796027888-8232
X-HE-Meta: U2FsdGVkX1+Z3cadS7Xs64kPJODoPX4t9CtcebQg90KLroiobypCThGIM1H1f40SPW1dWeHMryBB2EMmwy2vGQj2gV/xy0ynbchl8eR/x/BebyVz3C53S/1U+xq4Aqa7196MgI5xem5OtgKgKGmhy5fn/HjyTyjzw5wYv33Yz8m/RkbmBYlsC1IvIvUj25qxi4twQpkDjrqWol4VK7nQh1DIAWS1w0ezd0RC8smTr3uh8Oa9aaDgopqCnyFvh60tS87MEcOPcyEaKOHPjAF+v5jwDmxTDD5OS9HHT88LSNUgycSQSGHV+RWNrDXvu0kfAWoFNY21y4Yvde3kiRbaADBiLTZQjvgtkIZOHRkapJ97eITENOa9u7JFH4CYVB5Hzy9jH2BXZXIBZ643YXSmoSJL/IP+AuqUbHl4iuhKQTjl/2TMrHCdKWxl8OYfjWnnTQnSctZx5gjPqEZmXSm8Bv7CWse4iIBlSJP1Nap0dp465QByfsKbp8Fw2JC0anN7LZmDDdzIhW8RCXJ+bHrZegOGXC6B+u4UUT12n5sbGSDbLsKiABeIBGpnDN/PgqM5llQuyFD85yWgKdLCTiYmhIsCe/XQy+ok95AnvNn1NRP07SnJrPn9PdrI7dcU3rmHULbsWlklyxs3O9b/0rXnDb2Nv1qDrt/tD4eOgtSxP2itLLxOogYWueESJ44TmXRLIm/F6pur7xo/7B7TbqczFiVi3rNfnxpNaPYrmjk/0HBxCTEbFNuwSFhOfGbSMaL0xPqFE2yzZYEyUDQlNkraD+eXSZ+MUQIFfXgwBfmMJpw6zIljniv7m/UBm6XpfFkpK3umteZkQ10fklPOe61HA5sH3WCJHqYZsFQKGD+kjYMuZC4u6pKzKm6V+jQYpTTJ20r2OCTri2dH9B0DWdbI37LeE58LzZ9bpoCGVe5NqW/ag4fAy5tzYus5YN5e9accHfU+E9byR+8vshK1P6r
 PKKo/jiJ
 oO02LXC6+Rs5xIayXZlBcg8HAiiVF8IintbIK0SEy0tl75GqiD5ABOWEMsvqIr267RdjXkIk06lurlWICeMmPssCLNbQEVEFIWJmNHVGkA5rdXMbUaeH4nklhsHxG7SAc5HB2J9+uBWjMk1ZpEhq1jxJHc7EMPNpRKa3yLnbkdDP8QSZBNoCMmiPwmK2WhEWuEZPwYIFy6j4DyFOiFcaF55nLw+9dG2NL3LFJclJFL61ZDU1pIA4TxoJ2JCQmJ8j/iZL/xmA/eiZjf+mZ2p4NYnwQjonXAORMZDoD9dCkJSFfz/fKOXRgZ507M4Q4srWM22HVJ1Dabjk9wqQFVVwub33He/zd+w55vqlMaa9ln3dAQ3MZMEmJzwGVUqBFpGcmRAVMv1Qe9LrNERyNraeMn3+crOBSOyfmpy9LCHqu8A5bizi7gI5l6xREXNMxLgEJ8vZA4lzPZc9b23iYxQvdfSPID8cYp7ldPV5B8Znz5HT+WGjyzFNP0LuJgEU4M7HzeVHT3HCyEV7usou/upAAq2IggQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 09:31, Vlastimil Babka (SUSE) wrote:
> On 11/30/26 04:34, Hao Li wrote:
>> On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
>>>  
>>> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
>>> +		unsigned long align, gfp_t flags, int node)
>>> +{
>>> +	void *ret;
>>> +	const struct slab_alloc_context ac = {
>>> +		.caller_addr = _RET_IP_,
>>> +		.orig_size = size,
>>> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
>>> +	};
>>> +
>>> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
>>> +		b = NULL;
>>> +
>>> +	/*
>>> +	 * It doesn't really make sense to fallback to vmalloc for sub page
>>> +	 * requests
>>> +	 */
>>> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
>>> +				node, (kmalloc_token_t){}, &ac);
>>> +	if (ret || size <= PAGE_SIZE)
>>> +		return ret;
>>> +
>>> +	return __kvmalloc_fallback(size, align, flags, node,
>>> +				__builtin_return_address(0));
>>> +}
>> 
>> It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
>> __kvmalloc_node_noprof are exported without any module users.
>> 
>> Could we unexport them, or do we need to export their counterparts as well for
>> consistency?
> 
> We must unexport them before hch notices.

But seriously, also we should be careful. How confident are you e.g. in the
case of __kmalloc_node_noprof? It can end up called by anything doing
kmalloc_node() if the size isn't constant, or the compiler fails to
recognize it as such. But I think there are actually many callers that are
not constant?




