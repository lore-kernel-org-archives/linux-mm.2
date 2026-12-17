Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C6E6606A331
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 18:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mTgo1r2e
Received: by kanga.kvack.org (Postfix)
	id 900566B05F0; Thu, 17 Dec 2026 13:33:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D7596B05F1; Thu, 17 Dec 2026 13:33:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7ECFE6B05F2; Thu, 17 Dec 2026 13:33:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0A92E6B05F0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:33:08 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 99DE014041A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:07 +0000 (UTC)
X-FDA: 85554322014.06.DF6B828
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf28.hostedemail.com (Postfix) with ESMTP id ACB26C0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 18:33:05 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mTgo1r2e;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797532385;
	b=MJBSwxb58CzhP6nnx/hwyXWOHhYi5RpTV1EmXDpfWsMKTeejUzRZIgdm6SJcTogxDb+82o
	KY5dasPwKRUoJYNx7U1xrFz0hn5Lh0Xx6YJN35y3/E2NPVNKB1XQJckXrJx9S/iujkkKN3
	IuJ15Z4Rija2i/54o6Bym8vwY091Vzc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797532385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
	b=pC5ymiMlPtz8uSCU40VaS548g9+kVRq4jBtBd/7VYoAj9BxhcgOWWU8rYftyOH16BdLRn/
	JF1mxZ/rJbaPMgHdzskhQFJy9wtUP90wnJzKFu15ohbSUhykk/qAr9oOJ7CY+MnG1K1wl5
	4Yhg+wKbqk++nbvy1sW2IrSJc9kRI9U=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=mTgo1r2e;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94965745d92so108406685a.2
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:33:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797532385; x=1798137185; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
        b=mTgo1r2ebarG8WN1BuHjQgMJbqRx1dcv9SH6oT/RhTzErNS4de9GmcFWWO87/lYHXL
         68CdfLBL450pBddxEagRuNsgaLzxhDKxzoY7pplyhAzhvXNWz5pvH91t0uP3Vtps7GWV
         zMkJglIV3GPhmDpy3fepriDFg3Vo8aK322rQrUo6nQtbOH/WHV1igDcqSXVdpWXBGFuk
         OIN210kB8ueGCOplGIDBUwjKN+iE0St3Ud2oMkGy2cvoOONa11GEQ7Ii4IaVhpG/5I6G
         j4jkNdeX1DN3bTb7uAr2z3PLiDz2cl1pKL0TM2nrW7GkrKs2rD6KSPJ2//Fg4SiD57F9
         VJrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532385; x=1798137185;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2iVpYVCA9KHZoSolqFfvx6HqwvUWMcjSI5O3GhEkIyE=;
        b=orehdJNj5RShbWNNMzzoFOoW+CAxmDb484L5H9+5RlFNGmyOQlEFYXnT6aWPjEWx7F
         S33k5lg5s8jvQWseGZY6zR5SY4ZsyKCYR+4LydSsKsNgkGaJHdb65pyLT9p639ohl1eW
         N/ugFhJ2heq2R08vjKoJF432UwBOFIuPdlcjR+mhBjGy1mbXf2hPA7ARWXt5HyCDyphA
         b25pmIJxG+l2fTPzL7Tg39w3A4RSL2/vlcWF5su46L1ZZ1hCEElg1o/d5dn8wN8ZQspq
         MPDYNOInlediGxEiNWdSXJH0ZH/J5EQchWv3bh2Y97WvDRFpNxYMMcuBlQGjGlkh0VIv
         3TAA==
X-Forwarded-Encrypted: i=1; AL+hErGFtcYgarELDCUx/NVwQsI6hsctiRBSV9h4tCWIbFV9QX3Ha3jHtm19k38GoRQ/afZT9Pi40AHKEQ==@kvack.org
X-Gm-Message-State: AB4q+uEc5inZGPKO5ZxQaGRgYIPWvIsUI54kNgYgj7mNL6eVryraHRyx
	Tq6jIvFi33ApXNC/4OXbQ+bgsVY21iLgP7dP6NSmvG3p5RY+OqCrCPIJuih6dk2L7QQ=
X-Gm-Gg: AZFdTZeIvB5svlmeVD2LWOIlUHlK2/6WECk7p0oB4b94n0fR1O01SQucW2vlqdcZeRt
	5Do3Ueg2yI4n0+tyKLx8hPP9SvAp0XfF3veqEvSNTp0oT6u7MhgUvR/jdGPKGadWdGfPeNF8w39
	M6mEwCA+cFwWMNSF1lXa2DfWrcBdEN0R95xsibvrHa22cREKSsqxxps//zTeXlbQHn8JsHMaazT
	Eh1X7npLlIbdXbZNPut0UFFW/9iDCwrqP4sUAU8RQ7unU7xuRsUdrI+16cD/wEeeme1yEx2bqLj
	RnzTnpUUCrfc9hINye9lgMrrEVgBon1lhu/maeB5b7H3jE0Fz9t5TTJf7p6ObwYOvY3H634/igL
	TH6KBig0fbYN9rNLYnBKLldek0KRO7y7nD+RfxmwI3otMGi2isvDeaUz3aoSvIosLZgWTuXhd4K
	+HDjb8yTh4ua91HmbSRiPuB9dWP/tlfgxpqKWgmlheJnWuee1AL1g9aDj3q2WBARLAHSV1Q4j3J
	uNyxvZkl8kZ29LGbH1V5BZGXO4fEsCjhgKQXSIHPXwlaDQWQisK0FAQQuUFjzX93esfv/oyRsCA
	GlAdHzEOU/xBPHMssM5tFAfSXhB60BJnhdaEvD1l8cEpYy2kEIiV+WS6WvMI362JkdzcS8SLojP
	sU15svmFRfCE3Mzb/ZgDbI3oRwLI=
X-Received: by 2002:a05:620a:4447:b0:93e:746e:235c with SMTP id af79cd13be357-94f1161e071mr472005485a.15.1797532384707;
        Thu, 17 Dec 2026 10:33:04 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm470623585a.36.2026.12.17.10.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:33:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on
 partial hugetlb page
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
References: <20261217-sashiko-bug-fixups-v2-0-87011d1a841f@kernel.org>
 <20261217-sashiko-bug-fixups-v2-3-87011d1a841f@kernel.org>
Date: Thu, 17 Dec 2026 13:33:03 -0500
Message-Id: <179753238355.2329398.11813575849614586957.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: u6zkhkk571gwxran5bkodwnbbwudqmfo
X-Rspam-User:
X-Rspamd-Queue-Id: ACB26C0017
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797532385-971116
X-HE-Meta: U2FsdGVkX19gzXlfdb0iTSQxvhVaycpg+5j5Tc9uNvoYudu4c2G0frgrTpxOqK9Ef/AXsxPlfMYxYi1wD7Nvd9nPPmXCuny0PvkCfoCzyckZyJWEVPWGpWBdytKfV+Wjim1S4IIm/5/zw8B6JSIRJ3bkbQnwOuBSzOo2pa9Bb5Hse4G3y3QcVCz7EpFZ0I1gtDKCglvSbrPZm2aIm+Obnb1/ZkqAfWmpt69vWegdtJ5mfwbRVny9MI4fDkl8T7y3t57E62dv1l4k7sWClFlFXF2psJe8FXiPoZW+td9ufK5h9knbMM21MyyTLwVaqnrFIxVL+f6pLdRjhjtM/ekIGg1c1dZTTi2pyR7aA6bNWhj9LsYofz7v1BDpGV4XXXduHOHLcmou7uhp1i5FcLOJKTF5gyOBNCeSFIVluKcCXgaogySF2q/XOA9SV8vuT+3m+9D0T8u24wZwxXOCgA2S0a1xwi2xPGHQlIAr23mH/6yHyL43vqJsPlG2hH3NqIKpgNFT9/cT64j3vMe4ejk1+drp/s2CT2lNIC/z4YgyL7/gtGTzEqNyMT+2v9xpX6/Ls95WNRlS68pC/JegCfjqW7NPFt35bMqsTj76PYh24vV4DSZax5bi8HvCyLmjMpFRXlQQVlAipMfkv9IElrsXL02PxJZHpOh4ezuxuercD4nsOYF2eg+Os12C2clCZltvvN6xvCuYAfIETorkQxPcoyaK45/vQ0o7IKvh7AIOt2lrEg7T/roHYCCPuN6eVvUnUwV0CqxpSymlxSewh2Nq0F0ZYpSpmO06GyyD/E8dwPZdJeNR7NdhhBEL3aEuZbizavS2EcvmsLB7UAJmoXkoS2ntROEMZGgm9ridCLwdmVb0x1sACeh79tc6q7qOuAuU/7Cj3PeOl4jisOVu6yFufxFc+ON2KYkd+9HHmNk3ium9ty1uAENWUP8eENBWzEbOwhJK2/Ve1dBNkx7EDk8
 D5eOQugx
 qjhGDMYefDUODpLUiMakx3bbcsVhX/znkKgtw5sdxzhOhJtoytcxMb2LRb7pPCOxsw8JLiO83ZhOF/G9GRYD4JI9b8cQCPU+glG0AZlsaTnkYBB9ozHUEsYaNHwUiFjXaKW+0xr8nWUchEJ2HwIUBVSEmSnyOERc5WMpaccnJ9OymgfimGwp87bqQggk56OLQhRsZGF2zg3hB6MNl7tVxYBumACfbzrPB/6/Sy+UHCnCN/uJupBwiqL3KR7CYtJ3/ds/HcnnVLUqIJUygN/+CJk+gLRiCqAjEm+PsjPVOGdiNB8FeqXy3T0fbQ/obwP2b+vUnM7gO4B7qZwh+IGou+BRzuCyJ88Q+bpDY3p4r2J8yeb9tcj+G4X66nx8Mwdcf6EVIy382eamPiOsaIFKNbJvkUOG1JiOBJzQ5D7c/nhDY1O2Ppp7A8Ldn84FTGvg7rF/hq5F6wTKcGwDvQ48y/jViYa+472J1GMs/eX8fd5fdrlQiouRqWsOkGD9iuJ9y4yd+aY5dQU3NCydNK+h+xTCpXw9QVbEqAZj7OWdS+zsl6BPsZeHxu17rFvCMVGdZI1ifu5jagD9M0B3oWNc7Q0+tkcgOVjxiv7Bc2iFpkX0KSF+KsX3Km3RmLsdyqyikb5+EjofnQmsoCOM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 18:14 +0000, Lorenzo Stoakes (ARM) wrote:
> When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
> pages cause a bit of a headache in do_pagemap_scan().
> 
> This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
> and if a written hugetlb page does not fit within the remaining
> max_pages budget (i.e. a partial hugetlb page), it skips the range by
> resetting walk_end to the start of the page.
> 
> However, when it does this, it still returns 0, so the walk continues.
> 
> Subsequent smaller entries may still fit, meaning that pages beyond
> walk_end are reported and write-protected, and walk_end may then be
> overwritten such that the hugetlb page is skipped altogether.
> 
> Fix this by returning -ENOSPC to stop the walk.
> 
> Since the range was reset, do_pagemap_scan() would then retry from the
> same hugetlb page indefinitely.
> 
> To avoid this, introduce a stop field in struct pagemap_scan_private, set
> it at this point, and terminate the loop there, if set.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

