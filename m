Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADB53606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 13:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZHMeBNvY
Received: by kanga.kvack.org (Postfix)
	id B25466B083F; Thu, 10 Dec 2026 08:34:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFC9B6B0841; Thu, 10 Dec 2026 08:34:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A12646B0842; Thu, 10 Dec 2026 08:34:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7CEC66B083F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 08:34:01 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0AA0A80718
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:34:01 +0000 (UTC)
X-FDA: 85528166682.10.197FC97
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	by imf21.hostedemail.com (Postfix) with ESMTP id D9F181C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:33:58 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZHMeBNvY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796909639;
	b=BKx4a7HRr4Jo2tU0kKBXlTgJHlllLSe+ufhmxcgQfYGqfbA0ZWWX6xw13z7oYvePlPDzq5
	hOde2ORH58IwSFCYeCy8cN/WD8eP0y3bE80SjUbQoVdH+OyqwO1VaEGEle+YafSoaziNmc
	wJJWst4zmVOclQEPu5XPuvkfRL0zi/g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796909639;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MK3DLZU989L2AFUxYo4SH46DwJUaFfzWCx3KSCN4cn4=;
	b=dbwzdW5wemQLvp6xCeckNTgvYFbYjx1ITUzDtZSdbnRBySbjMsb2pXWoMbbuTMd1z+9Qqd
	OMJ5EmtEwaC9oCj3UtojhvfP4kF1S+zOj34cPsfnux7l8AUh7oywRcMLEtNlNiba3cocs/
	v9RRWxEn2NP1rseXNUg+x5cjn5k/Vbo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZHMeBNvY;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.199 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=BuQvoD4uWCEJNofka3i99jSy2PusYkvrhhVxFEF7/fQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796909637; v=1; x=1797514437;
 b=ZHMeBNvYSMdEYu8RQAndcCAZdiqBmPIl0ta8y3s/YrqufVvJ9Je4+J3EXOSc9glSRHj3Lw7b
 NGkc5inwYBeFplYIrV3ECxdxazLwdh4k6rUt7DpdFet4kDhG4utbtNq9UukTlzLSpVcnj6fKAuQ
 bBfAmRN+opuJwPX6xiPbfezU=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ef2991635d60b693;
	Thu, 10 Dec 2026 13:33:57 +0000
X-Mizu-Trace-ID: ef2991635d60b693
X-Migadu-Flow: FLOW_OUT
Message-ID: <7801863b-4d61-4bc8-94ba-3abfdd2b60df@linux.dev>
Date: Thu, 10 Dec 2026 21:33:51 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/7] mm/vmemmap-optimization: make
 vmemmap_shared_tail_page() static
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-7-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261209113010.86993-7-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: nqbri6cwjwfnpf64bknjkyc5g5uas8jn
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D9F181C0004
X-HE-Tag: 1796909638-163395
X-HE-Meta: U2FsdGVkX1/8Ht6A/5j3GnjyzFDkVw7D2jw8CkvF1VwGRPpx5qqSaxV652jDUWY0qzKrBgDFnTsvb5U5AnYeKHaYQKuVjYpVLm5qpbpWDgATmrW0QXtYjsQBfqY2Bi/sZtqK4ZMU/FDhPDBN26a/Nf7v39+98udH9qjaL1IwcgOnu8rXY++VSmBPtkFA3QE0lFKY7a7oiR/F285lBzX4Zbt5psqammmFNUwWWaHnrqL2bZMzhuXJ/HdXaX5mJ5LEcABeng2pkPcWvPG5tnVOHQc8dzW/x1F86ZvAwSBL6ybgkorsd2NNcdFZD0b6hXUVReF1hpB7D0CdDV77fTLHGVccacFUkcbASIQ391oN6uhSQWMMCublbmqgq6rUwQIB4RtYaJnG/WcU80OJU8Ne6m8TBZRKpHu6GyHfmfoKhyvgrVB6Ug9F/EPZ6ZDqvmUDV6tvd1ljxmPPb38EmA62eOhJ1VxDAuN+GV2/ZCHGCDc9SCvVahrmc0mTCNQYj9qQaEAGphO8CNYnGmxggqsj+WH9nRoUvgFqPynk0pOboxPr6HcuE3sGefjjZhID7xT/IYJbj+kg7hRRe15+USPeF9Sly+Hk3oFZFbRe6BdnVncv2mVdhK18qqETzHi4e9Wv2kjl2OW/GDCvm6xBO+8sTrx/bA3wAPnXywk+5P7baGWaewswHWqagtSvISamOi3QywWBOLZZmX5u55VNJ5X1ZcdxCCOrWbyOBPxdvOzM4k3zj2GaIzfZLAcs/EAoyzSktkyCLBqaq1l1MUd9L5BKSBY2Rvq5WTeGvGXwiR/u6qxwXg8X4e1ZAgVfzsk8aUIIgfRNH7WP0WCV/xdSiEvcQwxZVhEsRgdjpP/LnCCV+IWdylxyPod3q0M/VWQz7tl5Gu9S8kPHrkPIFEPbPaP/4mHriKtasGxwcG+EiGA8m0tlwJvijDTInKkIzE1Y2U0UBs1sAMmYoDC9uzgEacF
 d1+VVAmy
 TqNH37AQTN24BG9UpEMhDq3Lqu+zknnUQFE97bmtnlk1Miaq1w7YL8b40u9XoHV7kCinUABP4lJ+h6Q43LWJ1Mh2Rzvl8q3sUsInYkw2L4bnEW2WrcQFV0KRzvRoRwMVo3Amye7yr6nZfBzNkoFE7bW4krsKg2ElrGE1Ah3mExcSJKs5TMs2BmiKVX2hQ5qpy3a9h6j5drdf7k2Y/ylN2OZVZEmvawNy/uXk5WXBkCnDG6nUl2uxcDrith15a7DrMG73wateAJnqO0lpwerqDGl/E9w2NxMfUZtMqYQjvqFaTQFG+yd9yD/+fhnKIq0e18z/i9TvhgJYJ8/zZBhtRW7t7qS5jHxrdNqIM+RKC6in+VlJzxyRPH2edODXOq6HXmTu2YtDCVRDtL4qfYfqJFSxg0Dm2ddfInYdyVv6F/naXpItDRhisebkFa1HsGLd4A7oGGSM71BJo1Jd6b7FG91t3lGhkzjE5WLJcZwfBIxf/ZFuiPpMDXM2wESmKSZR4DZOIp9eftPoXcNqwp9LCpANkewATVOIzDquZOlMJqUp44mM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 7:30 PM, Muchun Song wrote:
> vmemmap_shared_tail_page() is only used within vmemmap-optimization.c.
> Make the helper local and remove the unused header declaration.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>   include/linux/vmemmap-optimization.h | 6 ------
>   mm/vmemmap-optimization.c            | 2 +-
>   2 files changed, 1 insertion(+), 7 deletions(-)
> 

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


