Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F1A9606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fBvaCuXg
Received: by kanga.kvack.org (Postfix)
	id 08FC66B0867; Thu, 10 Dec 2026 09:36:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 040B66B0869; Thu, 10 Dec 2026 09:36:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E99096B086A; Thu, 10 Dec 2026 09:36:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CD7A46B0867
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:36:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2A43CC076F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:36:43 +0000 (UTC)
X-FDA: 85528324686.30.85DA480
Received: from mta1.migadu.com (out-59.mta1.migadu.com [95.215.58.59])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1D3A520011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:36:40 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fBvaCuXg;
	spf=pass (imf13.hostedemail.com: domain of luiz.capitulino@linux.dev designates 95.215.58.59 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913401;
	b=NNEqEgUWLS1W/exutQK+OmdOEwxg+/eilR1aWS/HPUTvTB932aiXKFYCu+F5kTRx/rGf0Q
	eXuKODo1+GXD4WH4olY8ACN+8apVeAXoaPo487DCeNXylA5Uj90cAvxmwcmzqRqt7iDsvT
	I6pW8q9Co39tR/1oqOaz6Q7QfOLaJEI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913401;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e/TmKGdgXzyIwWLNnIhYkDQ/zlQ0akUWM0uqpBU0pmg=;
	b=8sA049Pb4BR6Ja+qAwPolG/o5VzWAXqdAJLlY+yx5o3pv51XHdJ7J1JiIAkqPLYDtzV409
	Cl+EwQ1inItTQk7025NxXg1YweERqaw9u41jMz/sCQ+SV87t0Kd3BvYuVU/KFSULi23Mma
	eLd9+d+zfB7mStaythltQPBLq2CZBzs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=fBvaCuXg;
	spf=pass (imf13.hostedemail.com: domain of luiz.capitulino@linux.dev designates 95.215.58.59 as permitted sender) smtp.mailfrom=luiz.capitulino@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=+CPZlOvAo9BdN3zOuoYAbRtZSemo9SWz4xQRHJ38vNU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796913399; v=1; x=1797518199;
 b=fBvaCuXg5nYF4vKIiX6svMOHBS/Cgd9rFTlEHNuvm/70RFcg89sD8EXyFrB7uYnTz4oiXrKD
 rn18gxqoTs5lvnhgClbLk8tOodYxGhmbRHVlpqb2hiNJ0lpUQ7qPjo2VRmxeTh5+z9oubRrPBsy
 0fNlfSve2lH0vf7lYRGthiAY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 20f6ac2c8e458857;
	Thu, 10 Dec 2026 14:36:39 +0000
X-Mizu-Trace-ID: 20f6ac2c8e458857
X-Migadu-Flow: FLOW_OUT
Message-ID: <e8e7a7a9-a42d-4d3f-9ff0-bb6977f6e52b@linux.dev>
Date: Thu, 10 Dec 2026 09:36:36 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
Content-Language: en-US
From: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1D3A520011
X-Rspamd-Server: rspam03
X-Stat-Signature: 61rahke3auzx9e98ed7wknczisgray4r
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796913400-448942
X-HE-Meta: U2FsdGVkX19odXFHlSXaG2gZqJ+EDCkM84giYJwUoRSoX3XMWp1hTfhoSkFLtQasJp064Muw2UaEJR7jvLtN1PCtaIiRDpvlMD3DKwdwCnHQA7tf/FgimqVM0lFCglxgiHHLMeTFBrz+T6zEA+HJ6CYn4NRTDsbFw9ySj9Yr1tABM0rD0/U4r/yezoiPxl9DIe5W35L050Fyfa3tvQbs7JqakYkMhRdl7EkOpBx7/pIJzHUNL9FyyKabXGTTREYDcaAflfWH6E3f636BuUTFa5V8H0pVlwFTPMaYW7W56Z4fnXo+lvBBCPR+qjSrke08xVoF6plNM0Hj3+n8QWREG4jgGFbsfKI5rHa63yZjuPqKGChkTJf2jUtWwTV4xYxHG91eNl0sKFyfS9obucTRfbUl+Pv0l4dAVWoBC7lQ6FqQv9mQ8kIzaLXIxIQRTS3ShdTlHfWsBEaPmfx5pCxBSxMyHL7UQ+ZQAvg6oiS3LxOMsg98IY0Fo7Ft3WrBpstcGLU8DDURlRwaxJ1rzsLcagjZDHjdLtj4A565u8FS9j1xugjL6DbsNfGQO1wbcRzYymdEMTpjnqH1F9yUE4Ohag1+rHnt5fozBiesQJqnjvCkYmSUB7tKD2aOMHsOFuqZVbRKr+u9Pqnc+MRbtTpF6u1lEECONeH+xWxDJl++hQvfcWMmRBqTcdonjkEof8TYYK6wr/08CgI+VSv4VjDA3lRwvM9E7iZHcclzEcOAmmDrVv/MNKjCgCX1zSGpMQShlxYKto67jK/EpR/oHE24V7Bah6nItEAfNfEGRkmAzbX6U2+RXIiEY/V/Z8zA1esaGXeNsQh3eBwqwCGCxFCWVJaxxL8tCyt8FJ5m+MHQ7GF2K9Cvsd7Felsr9hDLAsJHomIBT/ZNEx1p2Ig1eux7RDtDbl12PjPwGLgv3JS6Ey3snpSSVxH9J88aHMnPqSkb6RUt2XN+fCYW386HIfH
 fVlgKnf0
 wsx/lxf9vMqDZEAxmpCMJELn/Huh9Xshax9j3hXE/VP12aBzeL2BOis1ZwFybpu+RBPqWsztL8Rkxj2S64o21pkrY50UZyuG2/XmWWq/GSSsbsztj1yUb+/sxofR8xYpfPFm2P/3c2S0TH5DmRDTdrqAKiUwnyFp8Z9sMzQQCp8fBPBDaGuzgLvl9zflAg80bNnRfpE13u1qEBrNQdBIuWigvdURr5WYNsfavZ9fu7QWDj73kK9AxX+l1y4mEfWpm0V/3zZZxH2vbimpHFoCijtwyAVIVc0/9ztVY+hJtgcCJslSWTiq/rEotKAvrU4ibbgjjlbDXu8c3EdXczxJJy4z0ft42eXLtg+ymQH0km0gxgN5qXUN87UJjtU93pO42jl22IYMSIkPBAlsK5EY5ALNJOQ1aDdmjlSomxB3GPhseVVVz9xdOp8cESmvcSVQacZVr/fiLYx0Q5BjgbOaw3D0lXdIAgfq2BgG+STfCmae5s17SHETh/cuU1Z6CvkLOkD05lEcxRnrVjLstaCvj2QJmyqtLvR9JDK0m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 12:54 AM, Muchun Song wrote:
> Hi,
> 
> Patches 1-3 make the generic early page-table paths honor
> architecture-specific allocation orders and initialization. Patch 4
> then converts s390 to the generic vmemmap population path.
> 
> This series is based on mm/mm-new at 74c1390e0574, which includes its
> prerequisite, "mm: Generalize HVO vmemmap population" [1].
> 
> Heiko's HVO series needs to be rebased onto this series before testing.
> Luiz, could you then retest the boot-time case with:
> 
> 	hugetlb_free_vmemmap=on hugepagesz=2G hugepages=1
> 
> [1] https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com/

I can test it, but I'm busy right now so it may take some days.

> 
> Thanks,
> Muchun
> 
> Muchun Song (4):
>    mm: make page-table allocation orders generally available
>    mm/sparse-vmemmap: honor page-table allocation orders
>    mm/kasan: honor page-table allocation orders
>    s390/vmemmap: use the generic vmemmap population
> 
>   arch/s390/include/asm/pgalloc.h |   7 --
>   arch/s390/include/asm/pgtable.h |  40 +++++++++++
>   arch/s390/mm/vmem.c             | 113 ++++++++++++++------------------
>   include/asm-generic/pgalloc.h   |  11 +---
>   include/linux/pgtable.h         |  24 +++++++
>   mm/kasan/init.c                 |  13 ++--
>   mm/sparse-vmemmap.c             |  18 ++---
>   7 files changed, 134 insertions(+), 92 deletions(-)
> 
> 
> base-commit: 74c1390e0574681adae307a67dbdb867a5ebda47

