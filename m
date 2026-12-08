Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B396606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=VnrQ9k75
Received: by kanga.kvack.org (Postfix)
	id 252B86B05B0; Mon,  7 Dec 2026 21:58:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 229D56B05B2; Mon,  7 Dec 2026 21:58:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 16AA56B05B3; Mon,  7 Dec 2026 21:58:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E8F476B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:58:35 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 742C6A058A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:58:35 +0000 (UTC)
X-FDA: 85519307790.14.01EB90C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 96FE920012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:58:33 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=VnrQ9k75;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698713;
	b=GmDITvRZS0oTEdRLmfhBesRgH19j0uysnVZtisHtnkksoqF/W7Sdq1gWRRZbW7CRq8jFW/
	9c/qGd9w+bI0S6VdJA6DWA0A4jcr0IzRHyEa511GH/81EZcghtWlHrsjoDEjVj9L8D2tsU
	6dNvsl1UKIgRZomrE+byCNMDii5ZKLQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698713;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AszqYacMO6SRN1Vl2yxHidp3n+Wn3oW+RIF7eL0a8K4=;
	b=NZqITO5jpTrfgfOq4uSs6eZnNoE67fI06f0Zq1442Vx0DSf8TAfPBWYh1Ms03bBH8Q4pS6
	J7/Aeje8x5ojRVJ3sqDGaFY3IneuGQPauWoO5oTQWiY+GdRE/skXLgM8XMhuL+z/FISHkN
	6W1TUKpN6B5hm2SzCUa96LWtCLx1Yo0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=VnrQ9k75;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB349408BC;
	Tue,  8 Dec 2026 02:58:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCA3A1F0092B;
	Tue,  8 Dec 2026 02:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796698712;
	bh=AszqYacMO6SRN1Vl2yxHidp3n+Wn3oW+RIF7eL0a8K4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VnrQ9k75g9atiM9c8+ArWgdHSYOFxk5hr+4xaFGolu22r4uJZoDCMmxO5qOKY/tk6
	 wW4NlVUpT1fw4OQNwKY7vjU29QLwtpugrT9uGGnpKFC1wSPazy2wzryf0EO3E7Cb2H
	 1htXNVpZUNfuO6WAYqje8ylVFV3tb2mGGB7HJyfo=
Date: Mon, 7 Dec 2026 18:58:31 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: daejun7.park@samsung.com
Cc: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>,
 David Hildenbrand <david@kernel.org>, Matthew Wilcox <willy@infradead.org>,
 Zi Yan <ziy@nvidia.com>, Kiryl Shutsemau <kas@kernel.org>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka
 <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Ryan
 Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
 <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Suren Baghdasaryan <surenb@google.com>, Brendan
 Jackman <brendan.jackman@linux.dev>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko
 <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm: set bit 0 of _nr_pages so that it never reads as an
 objcg
Message-Id: <20261207185831.ec705da03a14188e0c416ced@linux-foundation.org>
In-Reply-To: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
References: <20261208-kpagecgroup-alloc-v1-1-8e17e17687dc@samsung.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: q3d1zgeozi1bxb5aamaoo5sbwkukosho
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 96FE920012
X-Rspamd-Server: rspam07
X-HE-Tag: 1796698713-958308
X-HE-Meta: U2FsdGVkX1/HeUNRRvimpDWKcu6vOgVLGdqjCDX8c+xbO+VOoAOy5kyW6NlbfSrT9GhPydbLthXPAnN2DH2ZOIiVoQK0FRSel8If39ZamCsmdWDx2G5Yx1MmGCJdzML/S2/2+ryPhzvLUY1a5p8kTU5bOQOTIyH/mPBxS5rgLoXmTeIqrzKmnm0V0M2OEYCPbRzhTVuwYHzm1vbBCMBeHkWh4uQGs/2JSfw0BzZnxfCbCYNuRoyEcqgp1FqdX9tdEwKMqRujfEGbtT45yM124mVfv6x6egukUlFU3G50rJP9asO8liVIR9JWOsjOg+pX3yFRO6auMKVzwgcyqvHFGQLrDQo2zkT/+AjI6xvetUS+H+K4l5r356gyrqSbjzIIL2LbG/GAF4K/ODjbRPIBQNX4jxPOYJb5CQ3k9cumtTCwK1zWbbhRn2AH5k4zWWAlrIZh9SGO9wNcsDLVe0Bm5fdzOBcpfStNQLzCy8NiS5L0eDQVYhK6/rhNGGnGp+8gflOBNnfks0ayihLp4wzC0pTc7oS0JXV8dteY34KIR9g3WpwLZPseF3f10ySFTTnmvl9xRXOvB7SsYYK56wYOeToIpi1yvAfRydoRttwS+XEbOuUclFIf3PdZux7+r5XuZEAvg+kvk9JoS8jQt/xx28OXcPt9Tm9qzb0yLFBJV6WFziFz+wUuWyOXsgMINwWbUGmPfr5q+a6cavmcVsnREkLFVgTLeLLI6jlMWyzeW0Js089PI4XqxMgRMur4WIfu0YZpud3t9ToX9FRLslGM/HgYnkrdyxqw8qSxLky5Fp+4NNQQ3uRIjimBha+Kjve9tNnMqI/MS69XOnRoh8kquBHKtKtDALJEbdIkpHy4p8GopA2ur/AHTVVRcmoEZRfulh/ESN7NkdhHhRnoCuuvRg74b/xEbWadq7khird+CchO1iinL1NjUIeEx9O2rx4JzHbIEzv9GMtewrPBKov
 X8jzGznu
 u9y9lt7PmPUcCosoyO3CDgvNd9TY0Vn+I9vSNjk+Mtm5yHAD1u6KN9ChpCr0j/prw/ahZgCLci3P/e97M9Su7TdGYhlB9MjGF/Ziswli3+84qh4wkzciVRcn2ux7sslmJVOoSpb8zz1mxGbHje8bFFZsqqbXn5kl13IwccQ02CboKW0ufRFsQMQxjPRzpwdq0tN5oOzImNG9tbHfIjP2Ssig171xuUaM2Orhu80FRbz4rWEHMJXpQ3l1cMpyMAyYIa2kYmBxZJE/ceCByKMcCDLtZBrY/h00zcsXeL3X87b0TNbIQ62LfEjW8SuqkE1weNSjC4vf+zaIh0pCqv/a4t0VqvP6bifYU0E1U4EuLEztCCI4ubu1FcuFNbYCbHwNQB/S39YYkskedPFGqfreUvc7TOR1MAKttDMbgt8qgHIpXtoO3UTNM8nWzspaz/gZ5PnJKJjiLj0SiWT8wGwHsu4IowkQGCr8Q4G5f+vSIuMYT2ZjiaRanFNHpTkKmGrzi7PABAMA+eMLUZS1jcK6+zqjvTcyUf7lRUugM22iM4R9T8fGek61+frMDeatUP105P3Wq9lq6hvNlqffwOO6BHADMnDNdE2zrrpKIAlI7OlIFVjvlgnqgaQ7MqO4fAyU2SsBwDQy8ZEsgAChr4VSTQr9/SpD17eB2y3HeyCLJz3IDGUUqfaTuRNqM8eSX4lSyVcGV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 10:11:09 +0900 Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org> wrote:

> From: Daejun Park <daejun7.park@samsung.com>
> 
> page_cgroup_ino() can see a free page as a folio and then load its
> memcg_data after prep_compound_page() made it a first tail page. There
> memcg_data holds _nr_pages, which folio_memcg_check() decodes as an
> objcg pointer. Reading /proc/kpagecgroup as root then oopses.
> print_page_owner_memcg() can oops the same way.
> 
> A PageTail() recheck after the load misses a folio that is freed
> again in between. Set bit 0 (MEMCG_DATA_OBJEXTS) in _nr_pages
> instead, so the reader gets no memcg. Make _nr_pages an unsigned long
> to keep the bit in bit 0 of memcg_data on 64-bit big endian.
> page_owner tests the same bit to print "Slab cache page", so also
> check PageSlab() there.

Thanks.

Changelog is a bit painful, sorry.  "mm: fix /proc/kpagecgroup oops
during large folio allocation" would be more typical.

And let's lead with the important info:

: Reading /proc/kpagecgroup can oops when a large folio is allocated at
: the same time.  Reading the page_owner debugfs file can oops in the
: same way.  Both need root.

The mm/huge_memory.c hunk alters a comment which was added by
mm-unstable's "mm/huge_memory: set memcg_data before a split page
leaves the folio".  That's undesirable for a cc:stable patch, but I'm
thinking we don't need cc:stable for this.


