Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00856606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 23:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q3KYC5Ul
Received: by kanga.kvack.org (Postfix)
	id DC3976B05B9; Mon,  7 Dec 2026 18:44:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D74FB6B05BA; Mon,  7 Dec 2026 18:44:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3C956B05BB; Mon,  7 Dec 2026 18:44:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8DB0B6B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:44:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E8EC31609D3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:44:38 +0000 (UTC)
X-FDA: 85518819036.12.0335E86
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id D92D7A000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:44:36 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q3KYC5Ul;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796687077;
	b=h5dSOxsf26Ir67tVTvFIzO0XzobifUNka2LtlgqPgB5TJ29XOE1PE9JEjwcI62DlWsDsfh
	t4RkCtkqnb/+869xoHrbFj3oySvONSAuIDvVgi3SvOAdwvnAeKyDRQJ7SZtSeeb6+zmcOX
	PfsASu0bVohFfLbh1s6Vt1zjvfkKLXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796687077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dJS2G0KvEahGTxx1I4WW8+dP9EeK70BfJA+QLkOwzNw=;
	b=tdTph8a4fJgjJnNHssUGTk7mEks1xnjF527P3cb+cbIAB2AzPIQj+MEus5D3dFbDYPXR75
	D6fnKMizfSDW32e6Lanb8szGb0zZXQAui/br6N2t/GTvGrqPJvqpanwfBYxEordWpJqexl
	6EUv5LxETKtaAS7QvSEVl7iEnKZ66yA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Q3KYC5Ul;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of kas@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13D07417C7;
	Mon,  7 Dec 2026 23:44:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F551F00A04;
	Mon,  7 Dec 2026 23:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687076;
	bh=dJS2G0KvEahGTxx1I4WW8+dP9EeK70BfJA+QLkOwzNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q3KYC5UlkpHpLxWjyyz+UOsNzrAaXSjRrKowmd/vdMKL0vnCju184tx54w0wpW/IX
	 YIg+CgeJRucjbQui+x6TLs+8WcAoeDNifMkpeLrzgDjBHJ5i30MAe2BytDcRD6GKGA
	 ON0uD2fgSMLnZvLgNSK8RyBYzLdbW7QoMA2K80D6d8GD21iZpOeg15Ya5MV76bCMb2
	 2kJpw/vMNlMD87ssWJ//lVkQ+/L7yc5J7KAAWMBSr9tKZq/MOXuS33XGiCvS6dagii
	 dmcBqYDyaHM+CZHSpOYXwT4Zen+O2M5cwwIBBHitAA1i8wIYWk7LBOB5OBfvj2qUU0
	 q45sasGQJb+Pw==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7DE06198004A;
	Mon,  7 Dec 2026 18:44:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 18:44:28 -0500
X-ME-Sender: <xms:zkQXa3zps5fDswar0nLSD-0o9Jes-wQUB0NrKB0CZE3bhvrfpgEpzA>
    <xme:zkQXa9tW5gdBnRkz0X3cdQX8WnPsX5PB85VEJqWvyhfPZD9jydHVZpbB0WdSOyKvq
    -5ZTJpLbJeJhWSjNjv-1C9uN-hmlYKgd98Hvoz90lI_Oc5LX-dme2T6>
X-ME-Received: <xmr:zkQXa4DRe6xYmyX8n4jwU7ijVEsy9nFnAw5S3NDQZSC9d-AxniKtAACkwkk>
X-ME-Proxy-Cause: dmFkZTEmPx1IE8Arm8eAWMwP6gD31fOGx9kdZz9oRYrLlL1eDy1A/9JMZXHOpsAVL3q/Ym
    8EWsahI9RuIwG3Wnxkm3us7WQpCHaFy1I0KV42TXvpPRtIegfy1UwrvLXKiVeQ/eM/XU2R
    4+pItGTXqc7sI+LVoCCRddsL8aygqSb5K412mtuotTpzA3/nDRL6v5UyO6xzvUA7mu2plc
    2iQbtxkPUjV/js+B3I374omJN1WfHcVR71q3m6NXrabLOPhsDPNqfkM3AVxsyJfoaOQlt8
    i1l+5r/br0LLHnYc73NKTZYEsur1b4l3lkGtgXZP7mUjlfa+crFK5dAjf33i1ExtSFudna
    vsdF2Gx/5RFjSaZrwnKcshnN5dLclo2LIQ4kny4n62Dg1+oED5WTrLUy5WjeGQ0Syo2x6h
    6019o9gJxiQQI20y25OWbFYN/kw/RWRd+s2uOnRZpeVUCx4U83uF+PEZmIQAOZ2wcsViGX
    cH45vX8vJWBNgBZoFycrfVbUS+C1YUY2MyZ1JKq5V/Oj1F65QJgfYtWo+9HUSDAUfaCgEH
    wtW/A4xwmwjBEwEOsiXuMPau7MYlbWx2OnKn/MraqLNF9QIwpfHgiXvthgD4wG9O3ZpPoe
    1mHsyI5vy/4gkO2g5iW3rbtS5ZVIaDNklQj2ImVCv/KkurdO+8i7pz0Q6Rew
X-ME-Proxy: <xmx:zkQXa38AnoS3UStCznlrIjXURJ_mnEVfTybVD8dGcYjOk7AhhGu-hA>
    <xmx:zkQXa6RYjnPGY3zwZlfm70dZQn0NpfEIN7u346CdOn3gPY_l_v5w5A>
    <xmx:zkQXa54-KJm8oW__W6B8C69JPy1D6rRPZyzgdoJqBtmAqo-EyHrTfA>
    <xmx:zkQXa5ynDgk6TmtJJAL0tbMCBP4Uad-S24PjS99KuKjwe0Icyjw9eA>
    <xmx:z0QXa_FnEubI9sr7NhoFzvkIoMt6lUJY_ZRHJY1tAfNCJNPRZQz7mBCY>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 18:44:11 -0500 (EST)
Date: Mon, 7 Dec 2026 15:44:10 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v2 12/31] mm/khugepaged: check PMD support with the
 folios locked
Message-ID: <axdEuGt_f7MKnayb@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204-fixes_core_3-v2-12-9aad65727632@kernel.org>
X-Stat-Signature: zt71ejdswdmr6xkgn3p3eob3pz3gde9f
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D92D7A000F
X-HE-Tag: 1796687076-33603
X-HE-Meta: U2FsdGVkX19cHjMCYxdsWXjk3WB74xHzSi3nTwbP+nOcAM9YgZhw79W3HjvD5XEHfmFyk8QxNTWcMLM7vNk388CsDMw/4PnCsdbiYeImcU1CN+d3TbTtumTaZhPPDPd4O2vO58EV+MzxJnvQ7EERms1CSb469EGmSpbJJ2F2ORx426oqzPcJlg4AP9ebmpe6t66Ox3wJu97mfIbCFN4NNH87xru8APgJ/l2K7EkfzbgkOV7jtrMjsrDZNRFAYDdfsWNec6NkyL9c+mvJv4omdSu1r90puG77aXrT9pCZ8oTKUz2NBfPyVSTZhBH8ivAqbXu06PtTA0oOUby3+5TVfy0PjqvZtKcBXFoHUB95dsBOupMICdJRvL3qqVRlHjAzYlRP5g0GQf53BiPtrmuZAd3HVjNArLexgXdZ28MplT01xQdarOfDWjk5h2xQcYkfFa+hzgYnVythffVLgd4wQDK0QdMLM+swce6CrSH1LNgfLMzag5EndIvaSMq7SpcRPPZuSTLYwyc+aZ4VW42GgsTuj60fGj7G72/H7WI305Vhzfixx7opnf6ZuR3D94PEPs5j6CD46vdlS5wBqBxWBjma1/UwexfhrcF9FTfGNkxCkUsf1tItX7chg744A7jV1x1rwm+AxeQoJoAGADzph+74KVN51700lI9brtSCEgRlWVCwrjp5nBPu/zeAenE0CpfCNA5cD1N1LLb+V/VSVCRuvMoyKDB2HJctDY+fwGgE9ffZAAbg3z0+1B2ab3Qi+gLUGHwsgS45N8qfZ3UywLMC4zSDZmrWKpq+H0Xa5rGEkynB+vo7D0eJPS1GV5WpbBrD3vVI4sjKsPVaVCladJ5ZMfufA1iQYeP5BmM3SgNVkFuYLM0H1XsB8baEapniicpz0pKuU5sONXedCeSa/wjhoF+IpK3Jrk8mfeT4Zt0WhQMeGaFKS+cnuyMEdXoSggXKZzbpw5Xnwaubx/0
 YJhtOeWs
 LSizHg+CX2mV0cW53Cd9GcN7UQOkLLYvjud9XVfZ4TI/zAsCK+jx64stcHzOHSao+CIRAqtjTTWOjjYXPpnGUvp9f3sOEXL4s8XkBBxbh2RJPDQEiC9gSOAjoMrrbfruSDtg054eRsMNjUQrjuggzz/sM61dQUrC/6l9ZICdMzBHpOujP1b40uiiWXy1ZFJVC59i8bSfthjXRXSseKrfW4XD1YiF/HVUTOxe+2bJ/PyJx4YbivcQ9umlRCySlS4wYavLtW3Lo6lZYYf4ocDlYI+16eNNhxlrWOCqx9JbIUw7Xb3STgxb5Bj8RmDlgopc1QXk8VFEWi/lNjmbNRLOb1xv4yl5jujeq8ohqCVCqDZOeAw0GycQglcnOb8pJhZXl1lubRrFQ95fZu9w14+Z7NczpqMEPjC0cVLSji9k8INUA+7I4cHwl0SKONnnlY3XZaWGqiTMCZIPUml05R1nUvqz5Gyl/15T1u8+JI2DObNUPI2044XH4mwdIJ8vhOfRdtcUL6cZFFUP9RJlYTEgwaZfJjcuakKIowOck2aqgNy9Uqo969I248MHX25Tz5JT7avk9MO7zp4+x9OGfFldSt+F/+EqpXQmtyq2HLoYpv6Xzh7ZIo8dxbGNLRzJDcDAYQhXIm4dAq+eco+HtZbNRKehdJ0FEym0WOuMSGjEOr0iO1rUo1GpXpDfBmqnEbj1GiwK60kG5Z/UTMFcApc4B6Ltv4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 01:50:03PM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A collapse that races with chattr +j on an ext4 file can store a PMD
> folio in a mapping whose maximum folio order no longer allows it, as
> the maximum folio order can change once the page cache is empty.
> 
> ext4_change_inode_journal_flag() empties the page cache and then lowers
> the maximum folio order under the invalidate_lock. But collapsing only
> checks early, in file_thp_enabled() under the mmap_lock, and
> collapse_file() merely has a VM_WARN_ON_ONCE() that the same race
> triggers:
> 
>     madvise_collapse()                ext4_change_inode_journal_flag()
>     ==================                ================================
>     mmap_read_lock()
>     file_thp_enabled()
>     mmap_read_unlock()
>                                       filemap_invalidate_lock()
>                                       truncate_pagecache()
>                                       ext4_set_inode_mapping_order()
>                                       filemap_invalidate_unlock()
>     collapse_file()
>       page_cache_sync_readahead()
>       xas_store(new_folio)
> 
> Consequently, on a nodelalloc mount, a write fault on that PMD folio runs
> out of journal credits, resulting in SIGBUS and an ext4 file system error.
> 
> Let's fix it by checking again once we have the page cache folios locked,
> stabilizing the maximum supported folio order. A MADV_COLLAPSE that loses
> the race now fails with -EINVAL, like one that starts after the chattr.
> 
> While at it, drop the shmem related TODO+comment and just check shmem
> as well, as proposed by [1]. This change was made possible by
> commit eb92d97f7e6a ("Revert "tmpfs: don't enable large folios if not
> supported""), which went into 7.2 along with the commit we are fixing.
> 
> This has low urgency, as chattr +j requires CAP_SYS_RESOURCE.
> 
> Link: https://lore.kernel.org/all/12bac4614aa4b37490e92051d484f4f2cb215076.1789701677.git.baolin.wang@linux.alibaba.com [1]
> Fixes: 8a088263a097 ("mm/huge_memory: remove READ_ONLY_THP_FOR_FS from file_thp_enabled()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; adjust comment and description ]
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov

