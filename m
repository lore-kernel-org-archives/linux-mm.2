Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6C42606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xh/FuKRi
Received: by kanga.kvack.org (Postfix)
	id C95336B05B1; Fri,  4 Dec 2026 07:24:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C45E86B05B2; Fri,  4 Dec 2026 07:24:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B82F96B05BC; Fri,  4 Dec 2026 07:24:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 984FB6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:24:22 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 114E11A0390
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:24:22 +0000 (UTC)
X-FDA: 85506218364.28.E5220CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6DBED80013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:24:20 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Xh/FuKRi";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796387060;
	b=S2Ae04zyL5Ji7QU2+UXgE6zqWxq+UXXADT/eBQ82ZkE7egoaGw9HxiTWTK8SqsCRdPGfx+
	YTIHO9nyIB8HkE7v0+FhB9b5+9A64ye8mYAkT4Vq0FGeb/+wzlJuU1oeXwCPuezm9pgivU
	e996tQfvkkqaqcpoBrWoAc6n1fzkux4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796387060;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/4eCX/JkX568xYMyzCW8+SLq0YIZT9FdSjSoi9LX5l8=;
	b=W9sq0jdo9wfvIjevQlQ+EirAj5450AYB8Qd+zRFj8Jjc7OEU4DAHRz1UqFiVsRXbGWRK5W
	DvZiRYpTMi2lErl4XHEYVf5tVt751LcSPQpsGLpV2Knepcgn49I5X93116LTUaFL16XmD2
	svggUhFSDGUf5OtoNyl37XP6wr7/WVo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Xh/FuKRi";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92AE745E01;
	Fri,  4 Dec 2026 12:24:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5CE1F000CE;
	Fri,  4 Dec 2026 12:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387059;
	bh=/4eCX/JkX568xYMyzCW8+SLq0YIZT9FdSjSoi9LX5l8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xh/FuKRi7gH/fZUUIu1B0CG9eS7TEpff8IImTDL1TP1jILIKgnlzZ6KcsGqmE2QEO
	 BBIkg6PPpYvgDZQDHuFI1p4L41Gq8nB4vYUDhXoERZyPUsAcNPCirCdaW3gLVkcapm
	 7r2aMGinbV5vWtNOx3PA7S8YC91gZmZHcnaftdtCerP2/ocoI1IVYBEHiqT1m76xfB
	 vZLeqczbW2/XKjq161ZFYbcOStx1UjcANUtrsbj71xZKsHUZfQUjJiC+Rvn5vChXvZ
	 APb95L/vm7DfSomRZ3JpyQxAngtTozlnyXRWfEpVytYJ3+2gw1ibSBTvwdULDfqjca
	 cx0Ky8ONdMQmg==
Date: Fri, 4 Dec 2026 12:24:17 +0000
From: Harry Yoo <harry@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, 
	david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, 
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, chrisl@kernel.org, 
	kasong@tencent.com, baohua@kernel.org, shikemeng@huaweicloud.com, 
	baoquan.he@linux.dev, youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, 
	riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com, 
	atish.patra@linux.dev, dgreid@meta.com
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-ID: <axKw3FW0Dc-8-5Qa@thinkstation>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6DBED80013
X-Stat-Signature: rkaqopsadiucjzz8d4jwgu1aoieacgdz
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796387060-489624
X-HE-Meta: U2FsdGVkX193i4y85czZoa8l8Ul20HYa/22KcZCSiSJnMLwOIIir9OZ7T38gVYGoZiD/Frvl6uDywlfe/yLdBN1ycoFoCDJVQP3IgBxivRrOQtof03Kp5lphKP/SOOUklKgXUoU4CvJWAmFBjVhObaS4bNd/2+Jo4jVPKtdhYtVMm4PEuRXy7Al1THFW+LndPPcnMK56eOuoQsxLxeUkdtBfaQmxTeppyTEyPVLm6Q/kNVhe1imtjbREv+KfIDv1KP35/+aYLhsUpNyv5kc8lTC3ePvIa9XJMwqJYy6GWP/P9VmXrLvznrZyGxNDXGqEq5eDVr7FxD+8n2EBH9uE4ObKuM1Z798VvvyCNj7q7ChS1mUnUJFATagRI4IifZSgGAaWfvqmSDRGaXP6iNgEpk2quzTg7hKDABeWQfHwppfVJaw+Y3H7RKiUKinlKCDhv3zy47avmZIme2MdlVQEIZ1/E36zJkIWXhjIy4Td4/r8ClHZEgCMr+yXrHL2I8fbGUQC1Q0jUw+FkXNp9ohb9t5Hc0j+75WKtmCaq/9s0ZJ+yutQqQWg8ccGLXL7unNN/M9j+azU92UJP/Ag8N7AlpxJAr8c9Z9W0nqg5U1VjrEjY4llnMjJlK+OBZtq0ALxwqFfdmyRpy9W5ysacmhXjQA9z03IlpYsLGUxyMVXZ9A5YEb5baHKdzjWfMRjOYXpixz+bdeDfXALYYEN3oGOInMHl9VAwTFLKjt22sehz0RHDXHmCSI21QIeeo1kT7L1qMJh5HFwXP4GAlOL+P/oQPh3Us3cmH7nAvjnW9lnFP6cTDft9J9rrZe7SqdAJqgm/mjO8AntKkElO1fMPqAm5/kLIEWyr8wSZAcK9tlxyNuf13ig0/sFHSZ7ixGR08cgn75vFMaGc4aQup4RuBujj5xkagJNDIJsZN8NVwI7wpIe3vJW3q5AYIH9FGlRJAL4uiNnIuY2pAqbb/MKFt+
 DR+No4+Z
 /Xt9+5j+E3BQsaeAxWZE1XxVooFGZBik94FtmATyisxdzzFqCB0A1z+JqrtD6FtE5CLjmr41mDt25bDEaGFU7Kwhd0dzUYtobukIeSyk9MDTDniIVmwAFzq1DIgNvUFbLHEQV5jGDucEES5i18HUsasCNeFJO1u88BIrqAu/OPoVdnigqztks1SySNfr3wpTId77bEV4Stg/BrCVRkc6zyrqi/ussTi4HihXubynfOnKOUTQF8sIUPFFQHEjhzN2K7O74e58Qd+MTlogZLA7a3rLhESah6kvWBVZ465A1rdCUeg36aYSePbCQpYUrlhcq/t0pdrJqJrHvAG6bl8F6vZJxlumlYMPFEE53NzT1jnSYdKyVv4rf9B5LnMkSUflSTTwA2p9u14jf9cVEtclvxWa94QgVaIy8OjUb1YJbeMXMNTchta3wTz58ZbiXGXbz/VYIJtqibXKQWhFiWKfic5pnsNOroNQnih2n4sWWD9UwKEbtTVEBK4gAdW3clgPx2qNx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:02:53AM -0800, Usama Arif wrote:
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
> 
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
> 
> Use swap_entry_synchronous() in shmem_swapin_folio(), like
> do_swap_page(). zswap entries then take the SWP_SYNCHRONOUS_IO path,
> which already uses order-0 folios once zswap has been enabled. Entries
> on the backing device keep cluster readahead.
> 
> On productions hosts that run VM workloads backed by shmem guest memory
> with memfds and swaps only to zswap, about a third of shmem readahead pages
> were never used. In a QEMU guest with a 2 GB memfd in zswap and
> page-cluster=3, faulting in 10% of it left 36 MiB in the swap cache before
> this change and none after. The memcg grew 24 MiB less and the faults took
> 12% less time.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

>  mm/shmem.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/shmem.c b/mm/shmem.c
> index 344f7edf5e15a3..eba2a22af9a052 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -2570,8 +2570,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
>  	/* Look it up and read it in.. */
>  	folio = swap_cache_get_folio(swap);
>  	if (!folio) {
> -		if (data_race(si->flags & SWP_SYNCHRONOUS_IO)) {
> -			/* Direct swapin skipping swap cache & readahead */
> +		if (swap_entry_synchronous(si, swap)) {
> +			/* Skip readahead: synchronous device or zswap */
>  			folio = shmem_swap_alloc_folio(inode, vmf, index,
>  						       swap, order, gfp);
>  		} else {
> -- 
> 2.53.1-Meta

-- 
Cheers,
Harry / Hyeonggon

