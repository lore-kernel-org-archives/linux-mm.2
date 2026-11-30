Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2CF9606A332
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 07:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AQooZ6Ni
Received: by kanga.kvack.org (Postfix)
	id 0214B6B05B0; Mon, 30 Nov 2026 02:15:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F14396B05B1; Mon, 30 Nov 2026 02:15:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2B756B05B2; Mon, 30 Nov 2026 02:15:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C6BEE6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:15:22 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EB9A9160958
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:15:20 +0000 (UTC)
X-FDA: 85490924400.08.05CF7F3
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	by imf06.hostedemail.com (Postfix) with ESMTP id CEE97180006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:15:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AQooZ6Ni;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796022919;
	b=BZo/KRVBGXE3ty07i50s3V2KJXK7ZK/dhxfLI6Pd9ljf4O8YomHzDLND2q8cLeh9H98czW
	CP4O/YyxvxfH7y8fyJfIxtBC8LCc564/86ddLoNf/UCtmqrKtQZiNhb9QzjaT3kgOxOIEc
	R9bHZxoJ/k075uWiiDfXDcJ8XA2QRSM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796022919;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ka2xC2wpmUTdyXpzuzYzDG8ZQyg0fIvSXgsB5z/xqFA=;
	b=CLL4agGwQeYvvcVde8vS6aVcMlye+tywVjXDwMxsq5sMJKRHKaTWKphULCSZlHs+g/MDtX
	ogKzBXCF6TZyxJe27PBGIj3BQodAceTb2geKAjhZAa0p5qO30mrmSHSnxzNO8AJjVG46XC
	EfK/dnGlYK1sRP8r2qH1p/xqtWz2Pn4=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AQooZ6Ni;
	spf=pass (imf06.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796022913; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=ka2xC2wpmUTdyXpzuzYzDG8ZQyg0fIvSXgsB5z/xqFA=;
	b=AQooZ6NiQB52dvrf+ORN8wIq867hYVTkzPgSuXTifbyJ/SUvN0qcWDJ/emAaOAsB3UHnCiMyfEA+lzVxXOM9jMV00eNolMYHZKVGnUmmBu1fHHtIfphy+OT4Iyj3ii+FKx4IATlAH4JQfGog1GDBjwoG2GEr1WUj1GNr7ED8qZ8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=26;SR=0;TI=SMTPD_---0XFgPhLT_1796022907;
Received: from 30.74.144.138(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFgPhLT_1796022907 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 15:15:09 +0800
Message-ID: <b26a24dd-b118-4aea-92ee-3715275cf110@linux.alibaba.com>
Date: Mon, 30 Nov 2026 15:15:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] mm/memory: allocate the deposit page table with
 NOFS in do_set_pmd()
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-2-azpijr@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261127091344.113688-2-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: CEE97180006
X-Rspam-User:
X-Stat-Signature: c7ke1mh138i78kqwisxy97fodwtambwc
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796022916-730624
X-HE-Meta: U2FsdGVkX18jRQCdlOwlmERzoWoUnE/VuJJA09W7rSJQh2vJstRrBS5rPQ8yuNXpxme4VhP07V0+ZTQhpEssI8fHIqON7WGFoZ98sGkpoMvgg7HdiuxgLVTdwueMbCt1hdewZ6BOrrQ4cGadm+l+A0SV7DKq/M142+oFpVSU3Gcbjx7ydnCbbNpjRt4x+LmKf4ThzuUZBtnrJAJ1WG5ermP/a5Qtogx3gqr3MCzf91bX9RNCHfJOVvpaDp/kx0RmmRgRC4FlWBpqvSoa/RscKKOBkmMhj6DmB9Ebt8Yt4pKdkhVYQsSojEm28v1t5C6ywUnWsH6X6NZ4XIAfikGHS9u3AoELnlCW7zSf5mADm9R2TnoF4u1/elnjbrCl8dACER0rXZ1GUTRfLttLpZkZq74uk3+k+UGXOMibucdd+kgy5rKhFPHec/ODAWlyrURKF7456z8DOgLsRLGjVkEMZId7u2wDUW1JQDbtDSDsTgs2BGJl/XPtUTPvfufCoidjgYWnnxQ/GUsN1kVqT9RQlAPkhlxm2IyCtIHp4W3hcAwD7TS69y9/4j0XMbDkV5Ruyi7vJCO6wIqcbZRYxZnQGlLghGFfG31QU2eLz9UjQ89RhZB80IrKdwfsJzgRFZYJ7sGVTFbvXT91EYDZr3iCV4oRKGqpqqFIJwG53TLXP2mlJku6ZKc7d1pvO9tnIKO9HrpeAkaZLFNwY02DRo4rA5JiW13+bOGcMlitk0KLldUeXm4Fv5vNjzxTmsMyxkWhtqTeM8ENU0AtjenGmpBC9ynK31en5KLbJmAqQ9M7ihVCTmliq5J4r3S/c+mM3vpKE60y2XNLInU2/DhZHmm6frHGn0jdkmXSZ7GRirtvlQYYogFyUwtjOvS1oB6P4C0FECYfYOASFkiFSTE4gOMvHg1OsU+snMkm2VNsvNRJ3NGDMRgvRg7sVx6ZtBDjjlOifdLU859NzP9Ei9lr+oP
 LipqoQWd
 eGiIJMrQVcy7nf9MB0U1JYUQfG4G/9/iUwieWsJSjvUBO6jYVfjH3igdi42rvNt45T2fFx5KYyi2jvrJK5MkiMMFVY3Hzh7v1g3MPuMEG1wQMMMGtZL2X1Ybg8fWpsQly3m6v7YvqC5e7wCeNZZm1sODk9ecsvE4plw38MUFU7/eKuFRfhmSLOycQEqKc8EVrlmTRJlOtFPMHl7io6gP0bbgRf7rUx0MfAWfpizjZmdL8cr92SvMo9pH0MKL+i77hq+73a5r1QFby5MATQbP0ZT1sOjeznY17kwsoF01F99bht/3xooI+Qf9mXFdJLsUYzXeXKpOKn7y/4sElTRbwTMXNscx3AIOgOGQDl8LrNPJTkroB1KeMk2hSEvZeY6N8s2S1u23mYmrwFvkdtbDbOX8ynk0+EGleqL3Pk8Z7UHBdBwIPeUIFB4eQBle76+QeIYLCHjU1TjSFItjO857tJVN1QHjDjgeGdqWRxqjvf2RDS6S7eHK1oQAjJgwjDoIDuzM7BWOtkZul2hCvHlA2UusEDfFp2oI8tQvBYoLjaYbeWN4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/26 5:12 PM, Jose A. Perez de Azpillaga wrote:
> On ppc64 with the hash MMU, do_set_pmd() allocates the page table to
> deposit when the caller did not preallocate one. Both callers that let
> it allocate hold the folio lock: set_huge_pmd() in khugepaged never
> preallocates, and finish_fault() has no preallocated table when the
> page table was removed after __do_fault() checked the PMD.
> 
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
> 
> pte_alloc_one() takes no gfp flags, so allocate the table in a NOFS
> scope.
> 
> Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---

Make sense to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

