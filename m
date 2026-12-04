Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75626606A335
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYUHftuB
Received: by kanga.kvack.org (Postfix)
	id 092F66B05BD; Fri,  4 Dec 2026 08:21:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 043496B05BE; Fri,  4 Dec 2026 08:21:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC2DF6B05BF; Fri,  4 Dec 2026 08:21:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CEC756B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:21:52 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 624E51203D4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:21:52 +0000 (UTC)
X-FDA: 85506363264.19.AFA0E58
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id C2FF040007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:21:50 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IYUHftuB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796390510;
	b=z0fpGP68lq9x8alCAc+hqBI6kx7SPyxWbAxlbZpVbZbZhYtVN5IRV6znO430BHl+oVV1Az
	hs4Zd/hVoKXxiu5WsubRBuHhvr3ZQswDgIVwDFqNwuRskgl/qrAVHqCp7snFomJn6ecZ8Q
	wXXfIOH5M3zLjRt38I3wngmuYJVQpYQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796390510;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jeJ+YSeWLVe81vbmHT5y6L9I9hzbZy01NmVoiLeX6vY=;
	b=caoXIvR3gYgIb2acaFKio/E3+bJZ3cGe0XQD7Myjss4ryVQ0n5iJAJds/AJlI7mjK7nOH2
	eU0ssyHnHZ86ql3QVkSi0WQNz++KcR4HqnROuDYUi1dlEEc0kNURz0EsPaRAqK2XRp+4b1
	7HTh0ZZEel8utNWbZLlQeZNGae6MdWo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IYUHftuB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39E0A600AD;
	Fri,  4 Dec 2026 13:21:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE251F00A1D;
	Fri,  4 Dec 2026 13:21:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390509;
	bh=jeJ+YSeWLVe81vbmHT5y6L9I9hzbZy01NmVoiLeX6vY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IYUHftuBTpcns5hZ2IxwmDBLtEMXFlGU83r1Hqw7PT+ke7RdmEr5H+rXHd81SW+hV
	 h+3ecg3WriSIw5LzClodOrgRZv3CYHAQRmFgtRlIn3GwqINGCyealW/AdLwdam91g4
	 A4jbKoOK82pZUjGIcPWNAH5gnok9fJvnVU3D4lg0vAaOoZr5Ph7KUQa8830LK1r4DE
	 qzoYQkoDI+SgNy0KFfJnXIssfjJkptaL1BbzNlmfqGoziTWI5lOT0qe9jv60mzrKwv
	 TBtEj41zvmZn9+QvL406/gBRoVwETXvCg8oUHMlpto3y7rtsx7IQuY1zmqrM+0IODr
	 U2nTi9TJ41EHA==
Date: Fri, 4 Dec 2026 13:21:47 +0000
From: Harry Yoo <harry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>, Dev Jain <dev.jain@arm.com>, Zi Yan <ziy@nvidia.com>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	stable+noautosel@kernel.org
Subject: Re: [PATCH] mm/compaction: annotate data race for
 zone->free_area[order].nr_free
Message-ID: <axK-B9RDBMVGoJy8@thinkstation>
References: <c2d7ae8fa2bb4eda87566a19f945d11e.1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c2d7ae8fa2bb4eda87566a19f945d11e.1@linux-foundation.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: odywm378hdzb5s319huicyckp8g84rus
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C2FF040007
X-HE-Tag: 1796390510-980232
X-HE-Meta: U2FsdGVkX1+PtMBcS5YyaD5YuARQpkFVIqI2SrtC5SuQUS4SvntM34jblzcfpsC3vBZ6IEK2S60gBphc05csn3pNVfXVNvxXbCJTGiG28m3BPJFlX7f8RbQuiAe623J+xxi5BXoYNpvQhVOPQqWRkUkV/UJUcO6303XJl26ZIHbWX8WuvoSASmSFehE6L3z8IMHH40GVxQloFTdMXas6FPGA50K6k88ZY5sIuhoP5j9vMP5YqsDEJ3+aRt648L5TwRxruha2HjfU2Vw4sk2gTR6CyLmYjsg77bKA9HrnFZzHnI6R892uHlYFaFPVefh+ffdSYgrv8Sx7CvPbyHSzYS5JwOMFvWz0OnlEGcAtrN9oYHCCvStNsM+PXcLD/hUrlSH5IYxLjVsxRd75zknyUdNg99j4BIcvjqjWvsmxFPrbEL5qYqjuVFWTGTpQZ5fHmsxdE/T/f4nobFXilm/I6TFyQN7mg8qvc+q4l4e66FHBpfa5hCb3vzQq2K9Fc77uAQbyi4ScI55rfu2QaiQxfRLsNoBxhNG22dBptr/yovtGj3k98Tr14okGTHBbx1kSYnArG9QTPW/N7gVtAN+AVF2haAAr8aCgKSEcTe1CdcFH/MOK6X5e9/cY6zqc3dhoMS4iyvrE/7DY5R2AXQRC/BhZxGmG6K5NSYpOy5rZa/Va9rj5/aapwKZEL8PWW/C8ba85Q7vrMDbvdCuI6v5qOLdpTlTduJH+aDqHaGKrUYwSp06B//yCAN6z9hiPaEf0fYCiSLw2+5duk0hLZGVgTuE3MRywAPYw4CFjPI9nJB1Hgbjggb1w8eKAZkODn424zbpfj6pOH8ENfcLNApHHL6eDnXELu5Cp2DcmGcD8jnyLmr8PToTLTqtjLNOoLuQD7srcMHWWy+Ry5G0dBPVAUMl/3Sd8YyzWa8FwBfAJMQNxLrpd+H71RAvmzrBhv/pLvriEaqtDv9Jk98937yd
 2EpFvoKk
 1lkyUCarud9RvVuD9Q9rJmAWdaUlN+J1GI3eC5cSpybm9DL7dhsDEQtFDiN+sppIL3m6gE+SUwNXOnckZ7N7g2gGQf832A2JLlnsU4wjZhQZpAdGmay9u14EhdtyL/SRa2LEJowh6M+wHmHurMPofPuhYuTBcieY07WyJizt+//n5YCW/cvchLJH+qYg0iIKppEIO7I2Hdv3KJzgZBPJ/N4ZZ9IVYXFJP3T1OVOBwcK284RofuWpEShwGzZ50gFoQO6XOp0cBlmMNbS9b3/agtIVUsqbhrle2kHZ5DT1iVCiqRDlhLUyYjZW7knSatPmzpzxe6htSfpzEEIN7TYfkBluR5zXKPfRgC0IFTCTQUJX+G1Y3r0aFiBt2NpicfsLOWZUCTwqLxAQQR4yf6cbhRpcKkzElM+oEgSQCqu64qa7s816B3EzSJ7HF3c3PtsSYwdJEPjpRN1MpLElxl7wiK7bZ+gF/NWTVE6QQQwnc7c6kdeECk3Km8m2G/l72Q7nSp6TdaSm99HSF5KgIZdha70TYHj4IrbNUrCBgREizq2ym3xeBVPmkxjKgXfMBc/b3kZaj/wD1PIl6FnklgdJFylb93QeA834ry5CREVMsXcGTc/NTl+Bfm5cefzXoDpwn/AgwnyE4FuJqeC4b0Eu6jnLAohXcLWqJ7hwyFfPJeklBVWZzL5MmIPeSuyQml63yxwkuvgop0ltwY58MaGOzIHuqB/y/t9crSxVMs+AG0gobE8jO3KBSnFv4ZvaLLJw52IWhykbqGwgOilJ9KrvuLtMQNSkIx8j04yqWmuk9Pf4HFA/Zttre9ca9VmGxucx8Fy4prGw++AVs1oBBdxMrxojn8AaGx2KrHsVqPAh94/jOBPmz+GFguk64gmaUKBQj+e0HGrj4WJj2uO64pRC88Wfi9eXu2Wl6QWjLu9Ogks18dyJRg9NwEtQQKMVG5Do0JHpFsge0gRD0au2e6xHtehtvBdHp
 70UidYzh
 D19l5BO/X4YfIBPvnNW08FLjM594Cr39QiIRgo2qKGCKiWFEGWIfuQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:47:11AM -0800, Andrew Morton wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> KCSAN reports a data-race on nr_free which also exists on mainline:
> 
>   BUG: KCSAN: data-race in fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
> 
>   race at unknown origin, with read to 0xffff9894ff3dcb60 of 8 bytes by task 179078 on cpu 12:
>    fast_isolate_freepages+0x284/0x1550 mm/compaction.c:1589
>    isolate_freepages+0x52/0x650 mm/compaction.c:1722
>    compaction_alloc_noprof+0x36e/0x3e0 mm/compaction.c:1850
>    compaction_alloc+0x21/0x30 mm/compaction.c:1880
>    migrate_folio_unmap+0x7f/0x820 mm/migrate.c:1177
>    migrate_pages_batch+0x37e/0x1200 mm/migrate.c:1762
>    migrate_pages_sync+0xce/0x560 mm/migrate.c:1928
>    migrate_pages+0x8c6/0xc20 mm/migrate.c:2037
>    compact_zone+0x539/0x10b0 mm/compaction.c:2660
>    compact_zone_order+0x1b8/0x230 mm/compaction.c:2795
>    try_to_compact_pages+0x20b/0x630 mm/compaction.c:2851
>    __alloc_pages_direct_compact+0x98/0x2b0 mm/page_alloc.c:3722
>    __alloc_pages_slowpath.constprop.0+0x452/0xdf0 mm/page_alloc.c:4401
>    __alloc_pages_noprof+0x28a/0x2d0 mm/page_alloc.c:4794
>    alloc_pages_mpol_noprof+0x1b1/0x470 mm/mempolicy.c:2270
>    alloc_pages_noprof+0x7a/0xe0 mm/mempolicy.c:2347
>    io_mem_alloc_compound io_uring/io_uring.c:2848 [inline]
>    io_pages_map+0xb9/0x330 io_uring/io_uring.c:2892
>    io_allocate_scq_urings+0x231/0x300 io_uring/io_uring.c:3933
>    io_uring_create+0x29c/0x9c0 io_uring/io_uring.c:4091
>    io_uring_setup+0xb6/0x100 io_uring/io_uring.c:4203
>    __do_sys_io_uring_setup io_uring/io_uring.c:4230 [inline]
>    __se_sys_io_uring_setup io_uring/io_uring.c:4224 [inline]
>    __x64_sys_io_uring_setup+0x66/0xe0 io_uring/io_uring.c:4224
>    x64_sys_call+0x1816/0x1d90 arch/x86/include/generated/asm/syscalls_64.h:426
>    do_syscall_x64 arch/x86/entry/common.c:51 [inline]
>    do_syscall_64+0x70/0x2a0 arch/x86/entry/common.c:81
>    entry_SYSCALL_64_after_hwframe+0x76/0xe0
> 
>   value changed: 0x00000000000002f4 -> 0x00000000000002f5
> 
> nr_free is only updated with zone->lock held, but fast_isolate_freepages()
> and fast_find_migrateblock() read it locklessly to skip an order that has
> no free pages.  page_alloc.o is excluded from KCSAN, so the writer is not
> instrumented and the report is of unknown origin.
> 
> The race is benign: a stale zero only skips the order for this round, and
> a stale non-zero just finds an empty MIGRATE_MOVABLE freelist under the
> lock.  Annotate both reads with data_race(), following commit af1c31acc853
> ("mm/vmstat: annotate data race for zone->free_area[order].nr_free"), and
> say at each site why both stale directions are harmless.
> 
> No functional change intended.
> 
> Link: https://patch.msgid.link/20261102081919.80625-1-hui.zhu@linux.dev
> Fixes: 70b44595eafe ("mm, compaction: use free lists to quickly locate a migration source")
> Fixes: 5a811889de10 ("mm, compaction: use free lists to quickly locate a migration target")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Acked-by: Zi Yan <ziy@nvidia.com>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Brendan Jackman <brendan.jackman@linux.dev>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: <stable+noautosel@kernel.org> # KCSAN annotation only, no functional change

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

