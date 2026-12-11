Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DC3D606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 22:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=KPpJ3P1f
Received: by kanga.kvack.org (Postfix)
	id 3C0DD6B00EF; Fri, 11 Dec 2026 17:41:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 371146B05B1; Fri, 11 Dec 2026 17:41:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 286CC6B05B2; Fri, 11 Dec 2026 17:41:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 09B146B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:41:22 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F27661C4604
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:41:19 +0000 (UTC)
X-FDA: 85533174678.11.62643F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 25CF0A0017
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 22:41:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=KPpJ3P1f;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797028878;
	b=gNl3bLXjH/OLepffnfS30C/swYkXjPMPOeh49eOQfjD59WQx7q+VWIBd0y6i78hJJ65kvD
	etco2ch3OTSz1eI2wXj1wv6/F49lwX2nphPTUKK6BVo72llr2sowhXv/t1elxY8WFxDcBo
	/hgx0UljEHDLziIZcd7t5j+ALv3BrTY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797028878;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2ecarH0GEq9ogzqBTBndNKaMjuptJDmvc4Gf50mqeR0=;
	b=lpQUe9l+AWai9F/JDGZghqMHCls/ZHMJXg42LRut9CjCCBj7RsfSJFFTUQafROmw0vZ3Ro
	3hZC/ZH348CSY4Xx35rMPUrYDKvmOb6v2xBiPE0HvCvQJeVsqWlqE9f9QNWPX/lxExPOqd
	mD6sjgg7C6614MPdqouzvBP46qZqSZY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=KPpJ3P1f;
	spf=pass (imf25.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29DE543B16;
	Fri, 11 Dec 2026 22:41:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59B51F01562;
	Fri, 11 Dec 2026 22:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797028877;
	bh=2ecarH0GEq9ogzqBTBndNKaMjuptJDmvc4Gf50mqeR0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=KPpJ3P1fxcrpi5Sv1KRUM5XLCq18yyMfazuP+fn2f4b7fvXDUAms0gHs825+k0n/q
	 3XPG+++hGp2x+LRndP8MLLMgArZHwI/9USEMFquWoM3mobFkhDN+qNt5n5E7QM3rOT
	 zFuuz16Pz4uUP2IZ4MuMahO+NlpvyWrgfGYAzayE=
Date: Fri, 11 Dec 2026 14:41:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Muchun Song <muchun.song@linux.dev>,
 Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org
Subject: Re: [PATCH v2 0/7] mm: Centralize vmemmap optimization code
Message-Id: <20261211144116.13a516f87b026440fd0c08a0@linux-foundation.org>
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8bqsdx85kicobm1r8xb4nshax58mp6jk
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 25CF0A0017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797028878-811792
X-HE-Meta: U2FsdGVkX18Zi5HfmSxJSORIoikxPwVCuCmrgTzXjlNd8i/X9Uh6lMK1p36YR2+1Kvmk5jXjfwKIOSJmHDe//oStAOOfuUTbtjJqBFTJ5z4/c0ATMtsqnnJNVh6mcuVOANyRSr7CvvozzKdb7zU08/2AbveJvnf4z9Z248SCeGlS0OyLwnPQ2TaV32dumbsKPb2Ow71sY+YacNzPgOSM4iGTFWN+jT5Hl64F03nAd+jujZyZjp0nys6Qo8QbMtz9vXeaLnw2eU5aYJcbR/HA1YfzusOJE7iMENnDlqU8AxUElk1fhdjrbaj6b6DFotWlfuDagFTCWF9ma9WYq4JjqjkCPXX5AGMEHlmqe+BERp4EoIxPR8rp7k5kO/mbNsuZhmkdhHSwQhE+pPCUfdlfjbeEYw2r+J37xx9QJVDedb8IFE+MFE3+cCuqIFU9ibzsO3xG9ySNkP6Gq/IYhkIrRi3I0xSXuFFaHdzp+X0SbXJqwwUC++y1ykazXkppgjxXp9LJ09oMUhSlmef5LqVznuHgCwxssWg/cRthWjecvyDvR58msFtmiLOLNO3OYKQ/GS0kIpezw5+dQbHHaQNmhwKedTgsQxjKc/DtVfNoXnvlMNfqlithBNqYBTfr2CQoleDtKorDoV/oa+GCnVdKvVvLEnV08+gMI1oU7YkRafx30cTUXz4pW7tx1u4vHYbE6RNtxowdoG0kZJyRaa7ufnmV7JXRuE9su/QBOLe9JB2t4SqjuOslnJHe6i3TWysld09meLF4/YkzRUlCxVh35kYegQIxxiN4W9IHnQjQQvcvpf3Dce5mRrNNzkJLdQfRznUV8NtrsNzZn5cHCPjaZuTtOhchu6TDgtMdS8bSmd183qZbHafLFIMH4LjVwZLUhTBqjH4t2OPdqKVieRaX22gmRbTNb3VK6uFN9o6zoS+nwZSZeM9lOSZ91xpgbyH9Av5iSEcMVHbv4hYRznW
 mUK9I460
 0i3Ddaz+9FImmPjsXyftRx/+u20j0Iz6OvDx95I2syFdq7uK84CEPsgQZ9DMc5IGt69YsiYgTHBJOAsV9FafY7kZUZopcdpGpGTm+Zq88yy5cxjAxUfFdVfYiGnyU8qYWE0rCnDHv5jDrcWrco0xYApkk0ZWwuIqk98OGuKZT7a1QESiN4OEg//ZlHtEbxhx+ep/OLBoAzulOMivVrPH7WkW5zlJNHXPzzcMonpusWtpytetNcvfTMiWdag/WUNtQoPkka+AvCfhWMiCfWf4bZMBoI2dgspc6g49R89kPNQDBvEGto9dA6zDEDzuPgCVPBBnaO2SozXhnc6MWz92+xVr+wS+wRySf8jmOb73scXk872bHZCWpRFSe1nP401Z+XEwsF1pGy23jziteVN3JvmaJpvVmRvvy2gVWByTi6ceHXnbUkaly37Au7fi8auZ71pFaXBhMAp36LBo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 17:43:13 +0800 Muchun Song <songmuchun@bytedance.com> wrote:

> Vmemmap optimization code is currently split between hugetlb_vmemmap.c
> and sparse-vmemmap.c. The remapping, shared-tail allocation and optimized
> PTE population mechanisms belong to the common vmemmap optimization layer
> rather than to HugeTLB policy or sparse vmemmap population.
> 
> Centralize these mechanics in a new mm/vmemmap-optimization.c. The first
> three patches prepare the move by making comments and helper names generic.
> The next three move the common HugeTLB and sparse-vmemmap implementations,
> then localize the shared-tail helper. The final patch records the reviewers
> who have agreed to help maintain the vmemmap optimization code.
> 
> No functional change is intended.

I had Claude check the "no functional change" (it's getting very late
in -rc!).  It claimed to find one thing:

: The vmemmap_remap guard is now controlled by
: CONFIG_VMEMMAP_OPTIMIZATION rather than
: CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP.
:
: So on kernels which support DAX vmemmap optimization but not HVO, the
: two guard(vmemmap_remap)() sites in mm/memory-failure.c will now
: actually take the rwsem.


