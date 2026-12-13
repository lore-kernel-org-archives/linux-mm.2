Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 354F5606A32E
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 05:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZdsZzniG
Received: by kanga.kvack.org (Postfix)
	id 3CCAA6B00EF; Sun, 13 Dec 2026 00:01:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 38BF36B05B1; Sun, 13 Dec 2026 00:01:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C9F26B05B2; Sun, 13 Dec 2026 00:01:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F2A826B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:01:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 774D0A8B50
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:01:41 +0000 (UTC)
X-FDA: 85537762002.05.5201E1A
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	by imf18.hostedemail.com (Postfix) with ESMTP id 15A761C0009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:01:38 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZdsZzniG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.81 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797138099;
	b=xdrT5RD2a4mecq73epRSBGsl5doVr//coXSSIGcXVesdZ4PfZWaybh4fxwjcz4ontzdvq8
	uFhFlbFTxTFtI9e5s79NlOQT1eeqlCpgb2nB0c+Ic5WlaDFgdrkLGpUaCsx66/g6/j5CHf
	MI/rGq9rNaEjveOuXxqL3VwljNFg4Xo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797138099;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TEr4Q2xubAOM/gsjIIGr31P4vAefEmFlXn98Qyq2X4A=;
	b=tceF2IzRDtor/6q/M4PtyuY9GvYy9z2mCSEjRaLoqSMD8ZSiRf60jg+GalpYNy8m2MGTpL
	C34pYJ1l0mOpmg0vyus6CvwXfkasX0KC+U1l2PWlq+9QiVsa9hQ2Juk2FhwI7HUKiaDTJX
	3RXe13emW+SSA7uwdABvt8X95HSEG9M=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZdsZzniG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf18.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.81 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=82GZO50Xd98RnNUfaCMR5aVZtZXNlvvCsKJM8Pv9iLE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797138097; v=1; x=1797742897;
 b=ZdsZzniGTuZSzjm6fOMc7t3iDiyQEtn2G9oiUx6LndKkoY/3C32PZtVI8MeQPunsg/K24z93
 7ZjV+gc7/GfRGsKmXTYUTzUC6KOvRSmk+CtnAJIJeOUfiIpWW8eX/nDUg5M+FeYhODeJVa+mxRq
 NTogVlACIWuzfd5DjLXsxoUk=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 1d385c1f7167704c;
	Sun, 13 Dec 2026 05:01:37 +0000
X-Mizu-Trace-ID: 1d385c1f7167704c
X-Migadu-Flow: FLOW_OUT
Message-ID: <d3c30bfe-8b67-40dd-8cc6-e87af1557552@linux.dev>
Date: Sun, 13 Dec 2026 13:01:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/7] mm: make page-table allocation orders generally
 available
To: Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-2-hca@linux.ibm.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261210115613.2684136-2-hca@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 15A761C0009
X-Stat-Signature: k1j9u51wt9u13mo7dx9jnuwn7m4dzf6n
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797138098-787376
X-HE-Meta: U2FsdGVkX1/ehqUbQNno/gp6A1eOcSQvqZ/hsNpwLlV0dLPGTJA43YyH28QXHkRg9QFxTafGsw/LqHrI3vYqjL73J0vDYZF8LVKClIqkp8KioJR8sc68/JB2XG01NaJoWd9MyTOD+9mDHd0745/stJGwy+P7dbzjFFabWTFwBFNLjG4IgX997F+fY+8ShIugGE1kM0yZAYJQ3/L9/CbIJ7cmi13h+JEbtT5OxLpCh16uoTl3s7gaChF8LptSXlmHcFOGZnealte7th71HG40wooShPr2X5ZZqg1SnNTfdRZ1QXmPKk2zbTbJ4MMy8MYSUU9S/3MMhu76H8I2C1c2gMqnLqD+b9RpZh3Zc3NDa7OW2Pc3XbSE1z5Ljz32SU9VqJABFREZ+E8FdoX2ePTnlU3WtC4RIpMNwdoPS4CgnSLIjD+271kY59n/ygGLvuImmr+sgTn2nS/k/3Gi/FXle+lBbBwy9tyBdMqrzzq8KbywiMl43pVcjHXt0qaki02bIqe2BUsn3Knj+R2N4Tb2cFYXMRLTxaaVb/9t+Qeb16Y0JPHD5s91XBd/Ok0O9VAwL9W5G3sjQEf1onUXu69v0+eQV7ilL+RjJ4X7gsGoM1oTm3dzrfPVUrLVFq8CKWXRM6SakuygdEf+dyl+7+QaixpqsXhomyYsxnsgaUTviW7XxmTroWcMwACLIgXu7XNOl5WGbgEHlaEm4Mg0RYxnPvbp+N8LLMLJJY6AUjVpP+f5euyDy1FMsbjQhT8h3L3A67y0AW/MlgbHbsPH1tis70XpW2yaP2xpWHM196MWgyPuZMv9wwpgYxSDf0vjFYyXAenvuljYnGtmacll4VfL9LlkR1TaMRdK9xOM/LDy+rdCMdfw65SdQ5N3cglxZrRaDpSK9aLjJ8dR2s/gmnRORcEryWLWWPLUzyIgXbA1sQXwUNtVs0tNWOcgRqi+Skn8K54n3lrv9S3/bPtLSqm
 yTztBbzr
 68UWUBZvHXzgA7KbKkOWhPz4qapxbYA2UR2+TWXVj45/B9zBkt7IIhLVAtSkSplFkzEIepjTUX3492dosnxZiRKqKWzqblEnQsQlj6nsuKRDwbZ/9dAsk8IB2yqx2+e0KcEZuMDeqr2FzC9fzYw2DZJmCL6DFwoA4UjH7QT/fpxZVvlG4m4DMqR6Pxd44iOl4/8Zm3hfxMKToQhkiWyX1ttKvpniEDXg9IJ2NKgRr3Lc2AU81XZ50r/mO6AzFMT71pbmK5YssdUyok5Twxbn8cCct7EJbuJfiiAI9bPFIfd6dJhTP6v3fVwudK7YrSRpl+eWECu+y1DVacoOxYtXkt2ttyNjvqWbiJplfSySi6pX9TkHyytzLMP0KerIJCJylK1arEnZAm1f6gxm8iU94uF1tGJ7wmRpVNvbgNbpsKKBLR8dsVc0byUUIO4Zf6SbnkR9JNH0rEZsv66m3MHSOs6zkWQJl++AX7V9RKaJjtdhxBYLfAPCTOGvFnT8v8JYWpPDOL3vxsFzmlu6vKCHXUbmRgY5w2HWvD69a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 7:56 PM, Heiko Carstens wrote:
> From: Muchun Song <songmuchun@bytedance.com>
> 
> PMD_TABLE_ORDER and PUD_TABLE_ORDER describe the allocation that
> backs a page-table level, but their defaults live in
> asm-generic/pgalloc.h. Generic page-table users outside that header
> therefore cannot rely on them.
> 
> Move the defaults to linux/pgtable.h, add the corresponding P4D order
> and initialization hook, and make the generic P4D allocator honor both.
> Architectures that need multi-page tables can now override the orders
> and initialize the complete allocation, while the default remains
> order zero.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Tested-by: Heiko Carstens <hca@linux.ibm.com>
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>   include/asm-generic/pgalloc.h | 11 ++---------
>   include/linux/pgtable.h       | 24 ++++++++++++++++++++++++
>   2 files changed, 26 insertions(+), 9 deletions(-)
> 

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


