Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D8A9606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 22:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=R1kCUDTq
Received: by kanga.kvack.org (Postfix)
	id F0AD76B05B4; Sun, 13 Dec 2026 17:23:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBC656B05B5; Sun, 13 Dec 2026 17:23:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD1906B05B6; Sun, 13 Dec 2026 17:23:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BE2C96B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 17:23:01 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 30DBA140148
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:23:01 +0000 (UTC)
X-FDA: 85540386162.22.9E04A4C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7DD7140005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:22:59 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=R1kCUDTq;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797200579;
	b=q0t7Y9opdJeN+V1XDpVFz3Oh31LP6Rh/FW+wxPwFg/loZMqQ45bcU+QR9uIiYsDY1elasv
	9sd5Xu1bYIOsNARyGJY9DGOK3xpjSxQAkDABcyte1qPRvcvsoSwdHEAfy6t5sp/G4O4G/y
	mV5vUp6w9SvieWbpas43N1NpAmGS1bA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797200579;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=idmXXWt6vH7E9GQ7CdoqKV8rg7TMAET1pj2CTkjiiio=;
	b=Oi7aUObm5JeZMwTRpClkGy5blL9s1QORtizwZ4oue8bwJ6MW5H2jFGZauZjkI8S3M0Cd27
	tlfdBNtmrQQqwACDbXN41uHHU85q97hym3KXxyGH5Lzt6xEkiBg0oJKdcPQoM3DCey8hEm
	z5DGAsnt0zt+xXAf4A5vN50l97BQOQY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=R1kCUDTq;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D362C60CB1;
	Sun, 13 Dec 2026 22:22:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E041F00936;
	Sun, 13 Dec 2026 22:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797200578;
	bh=idmXXWt6vH7E9GQ7CdoqKV8rg7TMAET1pj2CTkjiiio=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=R1kCUDTqe4FjSB8dwY/0I8yTszNUwA8weuFrR5a/ROcT4IBsq9inLKJgZL6H0o50y
	 tAlsZITBb9nUDZasq3dqJ04SYzzTvJmxk+9uNPkRqF+B5qddTBf3bo0xfLocs7mNw9
	 GZi47FTw4q1JqePeqwYXJ5c67if82eNua49Aba+Q=
Date: Sun, 13 Dec 2026 14:22:57 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Lance Yang <lance.yang@linux.dev>, Qi
 Zheng <qi.zheng@linux.dev>, Alexander Potapenko <glider@google.com>, Marco
 Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Chris Down
 <chris@chrisdown.name>, linux-mm@kvack.org, kasan-dev@googlegroups.com,
 muchun.song@linux.dev
Subject: Re: [PATCH] mm/hugetlb_vmemmap: disable HVO with KMSAN
Message-Id: <20261213142257.17e0906cc1eadeda2ca3edcf@linux-foundation.org>
In-Reply-To: <20261213104508.883929-1-songmuchun@bytedance.com>
References: <20261213104508.883929-1-songmuchun@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7DD7140005
X-Stat-Signature: 8txknwk531pj5mksgcnqy5wztnyf17zy
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797200579-522909
X-HE-Meta: U2FsdGVkX1+tUNckD/6Y+ADs8qtLsW3sj5CFOGU/dDq5XKUoe3gUjhbqyimyZBSk/0vVNtphEXYH2fWo0kO2sFydqv4uH4ZwpBO6TNlfIOycCt+v2neVi5sxtzvDI94joRVXiMeWSoddDCaUJiXYFf+APyliSXz0sUWUZNp4COHanlB5/QaFSByAW6kr0cl/uwfdCzc//8fsNk0FMcmKJAZFqHnUAp/+LJBIagu8mkgDYPHN33mHfjIr1v57BVfeWuSF3y2VFVmUu+PfuELZe8ZxNOzy8FCgHjXUmdrg56M3KR8IDW2eqZQJFK+BOc9OowYTDGCFOTL+JF/cucStrZDK6EbF9H6uLEOYgaXKq9JljkFHq1JauKbLVngBaMScYR3c3DPIUOfvBPmweBB91g5j3efPFTRJ5dlsOO5wW9lsIi+tMS1MiXO3gonXTDoL4IGZ+QvNKnyyDGASGyPi1kS76uFcd+IhcgkstBSjR4blB7N9evSKfnC+udNDcovAOXN/H8AY7TTa5jZnjHiauwGVaA1/5NdH/5vyqmy/snlBPTvSgenpfTT8g8lv4L529Qy1X//o7XbX6MLET26h0eu3TNlMcc2XOWThhKjm4K1rYAwPGkRcVasscGrMVNuB+X1J/Daz1ie7odP9BTAAoFgsDL3bjinxmXeHxb80qJW7CVhfndY4XmWUVoHGT94/oxAXRzMiCKpt1oh7WzDzdOnWpgJP80Q3ECRaPprNHF561xmtMr6RSzD6WFSq9d1q5DkBsso6avyf/EjN8aCmbC5jaab+Cg4v1fizs3bkRaJkG01l2h9sN1D1dRY5BilBeiGlxlbYMeVX5BDBDUxRdaI16OUDnFBmkgL6zBKFC4sL09p5s9dfGSUXyZWvrsJu1M+9uRikp6h6vVDagJJdkGbJI3L3n/P+TtOFwcUS/e85IB5U0b05djSCU331Hes3WigyHCNQt7HE41kEyLo
 2Qxop3JT
 wMjgfaZKRyY0DfreC0tpLzZ4keloOfDVzvxRMYee0Y/EZAyR/2VUPijsVJ9TSp8gIcAWmxjmmcM0Ui9GSa+c7zL0PuToaDIxjFCRxEAXnU7sJq+FPu/M51G0UYZRBII4GdhxqLtpiCIMHep8cxUemAYuxQiA2alYOM6DGMGmxZDOFq+e3BLZ/2GaGHd8JOWJ2n7F9b0XJlvOEtNDxgc2HXJfzSmaGPxj8E6Q8hSiCZFkbqXvjHwXaKFf3LCKN1NhJdrPc0U57ZncLV9lbrwyh66AVVl/D95PMp9tqaIBywqwiQ2Ca5l7MotZtq5j5vh2C3nRmPOyGxc1v2iyMk1dTDi2TB+CyC/lPrDI6T9OFxZNzuRvYx6hLQ1Hr5BSOSWuAK8Pj1SjJkmPfkyXg1T8sRdRXP5LlJ9mVjPDVge6w3oLZJQk+IgsdMnkGwE+sahwbzcG8EiFTUDfRqIpdvaHDyqDUf2LOrgBXzRoYnFk2cPRl2Tj/6+W6CGd+hw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 18:45:07 +0800 Muchun Song <songmuchun@bytedance.com> wrote:

> KMSAN assumes that every allocation returned by alloc_pages() has
> contiguous shadow and origin metadata: kmsan_alloc_page() looks up the
> metadata of the first page only and then initializes PAGE_SIZE << order
> bytes from it.
> 
> HVO frees vmemmap pages backing the tail struct pages of optimized
> HugeTLB folios back to the buddy allocator.  The metadata of vmemmap
> pages allocated from memblock comes from
> kmsan_init_alloc_meta_for_range() and is not contiguous with the
> metadata of neighboring free pages.  If such pages merge with adjacent
> free pages into a higher-order block, a later high-order allocation can
> overwrite memory beyond the shadow and origin of the allocated block.
> 
> Keep HVO disabled when KMSAN is enabled.

This seems regrettable.  HUGETLB_PAGE_OPTIMIZE_VMEMMAP is used a lot
and I think the effect will be loss of KMSAN coverage for a significant
proportion of testers?

Seems that fixing HVO is messy and it's a bit of a workaround - a better fix
would be to alter KMSAN and that's non-trivial.

Can we at least permit KMSAN if the kernel was booted with
hugetlb_free_vmemmap=off and it has never been enabled?


