Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AF4E606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 15:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4J0Ykf8
Received: by kanga.kvack.org (Postfix)
	id B4AA16B05BA; Sun, 13 Dec 2026 10:00:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD3FF6B05BB; Sun, 13 Dec 2026 10:00:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99BEF6B05BC; Sun, 13 Dec 2026 10:00:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 73A7A6B05BA
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:00:19 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 044FF160DD5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:00:18 +0000 (UTC)
X-FDA: 85539270558.23.519AD4C
Received: from mta0.migadu.com (out-172.mta0.migadu.com [91.218.175.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id 069A540017
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 15:00:16 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X4J0Ykf8;
	spf=pass (imf12.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.172 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797174017;
	b=kLw55OA4OWopWvUVyuCvuNSss12pcLQE+8xZ+G/9hO/e+3Q/823YBqnByBM2eXEZgq+An4
	JwU09WpHjBch2JhEym7XZuFt1zwAspawlagaP6utJHuZMPTZEHND82fMmDQaRKJ7ulLlsO
	HDejmApLqVvCz64CUrVn0fdYIuZcZKg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797174017;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qg41BVBhdNaXVapxJgQ9sf2Ml6pSjNl7rS5ndnIAtWw=;
	b=bCsrI34rzkLUzjZ4GQWeXXTb9tNZKRZjEoOsYB3nZ/pZxPWrQSEE2RbUmW8pIFoRR8ogfQ
	IQYSULrcXoX8yNb8Jb3BgqC2A0uZCNAoU/mNxpfPTf2t4mY4TLCVcW/bCdcfsbWPc3LL6n
	/9q0N8E3xWczrRz7KmMtSgQn/tqFvoA=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=X4J0Ykf8;
	spf=pass (imf12.hostedemail.com: domain of qi.zheng@linux.dev designates 91.218.175.172 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Ovr0oiozxl3l6IRLVitw/+/CzqhubImYL6J71paB1WE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797174007; v=1; x=1797778807;
 b=X4J0Ykf8wLZqdyCawMYbfxAxW+5BdHP9WqHdMTzbxPkzqO9vowGTzBlGE6jFyKO/n3CNKP/P
 iqTvfqfcPDNk/8Ks+mFSSWwxmH9FCOR6huVos4ekvv9O56NTD7aZ9c0NhtUjamcm7yGQltnWTXY
 jXMKdZly19VdHrYmN4LdbSmY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7c9e3788e316e98e;
	Sun, 13 Dec 2026 15:00:07 +0000
X-Mizu-Trace-ID: 7c9e3788e316e98e
X-Migadu-Flow: FLOW_OUT
Message-ID: <d99ebaef-2ff8-4e7d-b8b5-e0d2c1b9c8a4@linux.dev>
Date: Sun, 13 Dec 2026 23:00:00 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] Documentation/mm: generalize vmemmap optimization
 documentation
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, David Hildenbrand <david@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
References: <20261213085404.18807-1-songmuchun@bytedance.com>
 <20261213085404.18807-4-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261213085404.18807-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 7bdkaeauyiu7q1giyf9ktzgtxfcsy5fg
X-Rspam-User:
X-Rspamd-Queue-Id: 069A540017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797174016-584548
X-HE-Meta: U2FsdGVkX18hyE9B0xnpKRLvLUsaqFnDQmc4i8oneIGzJ0AHM+2whoG+/oZ57gNFrZ6psheS+R5JHa3YuXIVN9ATuWioqU6U8QSwc4+KtrR34cD5Vu+al3hxcEiQGZs1p3YMkMVnZBDbKoiotSqN/2HRFrypMN9J2UIV2ri+EXHZ6lcaFP7fc+z7ovcmbMVuN7OLZxx75tNuFfL4pje7tHCDDwIUGbAwNQfLB43m+SEd50RZUZk3xn63gF7j3fGATBpXOKugHBppqQ0355QD8dYDRT+hNudeuUAAt55IM2ScgnIBw1sLgHnkab93cVlGpNcc5n6aUrOib0pHkrUqOg8pPgUkbm6gWh27Wz6U+C2cr1kkPsYWEuqH3kREH0xk30fRT+ElbohkI3IJ+nVdQD6zq5uYdw1fbrLuzsUd9/OGsUcZzZnf0fX1PZ8NNHIaUc5afPshvtTXGmEnqHzWOC5dx/b4XBIzzRpDnULI0hx76sOmBT+cx3k0hsxekf59fIZvRqhStNYbVASse9G16sQR3bW/hOmNzDLClGiZll20YaL7fZpPf4PvyrRbxjc/AqC43S9OdVZtkG6tBBfuDPeSP2oS3UBqcRj0Cvt/RCnMco/KWAq5EJzqHdRrylKWCCk2tqz79lZ+Y5LlWMuXy5U7dxoXYar9vKnyOvceeoav2hfQ66CvL3yoTECHUgBKTFyVi6S9qmR8HblsbR+wd+f4oj3J4i9oMJieLOSw0je0YX9jC7nbJ39KYZ0SDOrtm5xnhKkJ8C7zh+hO5rhwrBgOHz9OMlxwRsTTIffk36djtZUtE+wWaaVV2XJf053hhiaakjiyNu3GQcc7DDrXrm/ESsaXgWUuA1CEs3KpWAtxoy10gAiOQD/Rf5S1pEoaRwN0fLlj5HOfZinqsCDwHYLw6sFNzHy6ZVLg3hJT5kPudA7Yc/QvSJWaGVzcqO5/FmL8F8n3StsBklkzlMR
 m1YvIQWG
 JNJC7/vIk6iFumZG/oZsReUaMQp+hQPtpVz+iu4ut98vmKp9bSq/yJiLgrEfhOzKW/55N55y9UGxDX8tlckJIxZv1z7CM1jPm6Xu4a6lTTQogdW0L56ZhA+HW+K1jgIxTXBz7ncM2ee42jAzX17bqfhDB4RwOwAut7lxhTLqzVI8ZhZldiyQxRsM/PdBlx8Qjx+rhk7PPTjwH/xlP/ic3Yub6L0qsjoAGKyQcAGmXOdeUBpgMY/yXU/NWEeDxUJDvZrsUpqbzu6CIr36QZmJMGEUmglGH2ksY064tEVYfqNhoJOvIBpb6PsYCIFX4YxX7Kk9nq3LWwJ3C+MJoE1uLH7OU1UItFLHvyA2KLAR37MQwAF5sb45B/WAi2jNlthas998WmcRdSMO8zWSPdelF8bROHQjm0VsRDgnLNpA+vKNcW8IPzDmDflYEGFiRABflGv3u8Yr9hCNd3x9XAz4pSNeC6bgcKppnmicUSdVFOsRMG0LjCvmnMYPRuJ8dOlA3WM5e
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/26 4:54 PM, Muchun Song wrote:
> Hugepage Vmemmap Optimization (HVO) is no longer specific to HugeTLB. The
> same shared-vmemmap scheme is also used by device DAX for ZONE_DEVICE
> memory, and the implementation now provides two interfaces: section-based
> and folio-based. Documentation/mm/vmemmap_dedup.rst still describes the
> optimization from the HugeTLB point of view and does not cover this common
> framework.
> 
> Replace it with Documentation/mm/vmemmap-optimization.rst. The new
> document covers the shared vmemmap layout, the optimization threshold,
> the restore path, both interfaces and their locking and TLB-flush rules,
> and the architecture and hardware requirements for enabling HVO. The
> interfaces and helpers are also documented with kernel-doc comments
> included through a reference section.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
> v2:
> - Rewrite the locking and deferred TLB flush rules for pteify,
>    optimize, and restore separately (suggested by Sashiko)
> - Drop the stale vm/vmemmap_dedup entry from Documentation/.renames.txt
> - Introduce the vmemmap concept in the introduction, add a reference to
>    memory-model.rst, and state that the optimization only applies to the
>    sparse vmemmap
> - Add kernel-doc comments and a reference section for the vmemmap
>    optimization interfaces
> ---
>   Documentation/.renames.txt                |   1 -
>   Documentation/mm/index.rst                |   2 +-
>   Documentation/mm/vmemmap-optimization.rst | 268 ++++++++++++++++++++++
>   Documentation/mm/vmemmap_dedup.rst        | 207 -----------------
>   MAINTAINERS                               |   2 +-
>   include/linux/vmemmap-optimization.h      |  33 ++-
>   mm/hugetlb_vmemmap.c                      |   2 +-
>   mm/vmemmap-optimization.c                 |  22 +-
>   8 files changed, 322 insertions(+), 215 deletions(-)
>   create mode 100644 Documentation/mm/vmemmap-optimization.rst
>   delete mode 100644 Documentation/mm/vmemmap_dedup.rst
> 

LGTM.

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi



