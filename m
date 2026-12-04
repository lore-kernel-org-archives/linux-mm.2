Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A660606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/fTZdYt
Received: by kanga.kvack.org (Postfix)
	id 164796B05C2; Fri,  4 Dec 2026 07:52:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 13BC46B05C3; Fri,  4 Dec 2026 07:52:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 052866B05C4; Fri,  4 Dec 2026 07:52:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DDAED6B05C2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:42 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6A813C03C5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:42 +0000 (UTC)
X-FDA: 85506289764.20.EEFE891
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id D030DC0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="V/fTZdYt";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388760;
	b=XZD1beOcv/4Wj14/iU55s2Bdga/8e5DrwisiTB9Q4o2PjqAn3uz2aZk8HZ7umvYdaAQOVD
	sYkc6+TuNqgLxsNS1pzXa+xwBswGW+ivnApg7hPKp7PIJ/Qf6dS/iUrIakukQElzwVDkRc
	djx1rmgIYZrhnBWfBI5leKuY8MeyJlE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388760;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SzLeZsMdFKsKNBEnrpFMJsH4znUk4HMiE9+V2XZzhLA=;
	b=zK42wqMThtrBnRM+LREZed8TjwgSDH6ry8h7yHk8GVlcnDb1KT9PdZT2IX7gB9RPNIgfRF
	n1Hw9SViU7jorpN2KTEc/joFJWqXZ46HRXQ44MoCwQN1pt8/oNC7MGsGAxERmqiRHC2ses
	c3BZJ/MQ++uvPhGH/0wgJUBAPZP8cvM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="V/fTZdYt";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65C776337D;
	Fri,  4 Dec 2026 12:52:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1401F00A10;
	Fri,  4 Dec 2026 12:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388760;
	bh=SzLeZsMdFKsKNBEnrpFMJsH4znUk4HMiE9+V2XZzhLA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V/fTZdYt//yD9rq+kVjeQcBkx2Vmf+/h6wV0zbkzVIT+ujRUi6UYE4wPiaGdFxwzN
	 F0qGxTYpUaT8croCOslbn9hoBA3Ol1hoC8bXBjepa/NkHmDzrQwKoVgCLhZ9hhC7B/
	 82djfmy2JbXzUgZsxZTXyymMNUIMbicZUZuYlDF8+Y9vmaI/koOMJHYIWf7+ryHHT5
	 bDdM+1EHvIzOAGG+p49YphbM/A8e6nTcNblRji00ACJqBnpzFA+GcXZYpFTUnWz2pr
	 HZH5AP2rQQQRTdq8HHTVx8lPzOJrnO+xQjOWzM3n9/gyfSM4DW6p1h+lTCaNZOO4Po
	 b3AT3/fUMsovA==
Date: Fri, 4 Dec 2026 12:52:32 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrea Arcangeli <aarcange@redhat.com>, Suren Baghdasaryan <surenb@google.com>, 
	Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Message-ID: <axKxBT81SLDf5ngA@gremlin>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
X-Stat-Signature: gps3d7xgfcx4znbjmbzfnzq69qi3p5qb
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D030DC0007
X-HE-Tag: 1796388760-732886
X-HE-Meta: U2FsdGVkX1/aLcaS4k4+IY5IyLii/27JInQUJFl1njzJFGqFwRbERUMDhUAcuVoQm/Cqdj7F8GCsO07cOeZuXshCxAzDINZnIgdrmieiPssmmjq5hWkcp16jfH/NpPe+TPCjYOoHHjnfvBUQO0afRNRxxDQ1BgfL9ghHQ0ltq1VSD1cj4QVJSbH2ElQOdNnaWd78U/YMaF0lNCy07R+TrCJ0KPt5vjblZe1XAnILefFJMBjBCDU8QqRIvMNR3kOeb9jcP0ImVWRW0i/blam9xtLxOa7xCZP8/EMvQwZx3QvhxPc7XOkgH8VXcRZUukzPEKBkSvH8/9qRRumRgG2izOBNUqMi5iq8rlCYAvW2ZVEMtNQ0oMkiuVMXqmokY7KHBAsjPBucWMcVazVB8gulzGtJ+Zh1nh8jzVLWThM/OgjF9wdl475zIyqdHRevoHjZn2b+PpggPvRInbX5fRechruc0KxOQ30Jwz0OUNtFfjrcTTy2Rq7s8TFvZoYkvhU/ovUbbMs2tM8/EkuiFkfIcsDRL/p9mFy6DggvbUoS183aPGNiG0t7rvwfS4irHKyP2J3zzDW2k6/JPpo+QE1DHVeZ8u0Ldj8qHVfpyJYUGswICnQbtyC+kVOztKvq33smFkux6swS4QJEJ/bW7Ujk8rb/8a4SuQ5BzU00/zd5Qpnc8CQdGwqmz0Y2LJvkgmPW22jqqWh5pWh4KjecK2Rgs5Y5vZ2zsIAp+4fSA30GwV4K0sbZjff0DLvrZZFumJQAnaU9Xe6Cq1NuLhBQ4dBtRJmZqwO2Zc8u5UBausH6dWvfL7WrBEm/1VM3WbjC7UhE5w9t2KD6PmZmd0iKpVIjoddMPSApbxqlU9kDdnAjEfjNXMXUmw98P5x8iOeZuCDCLykpdpGmjrEYWPCX9cGGr58UyRZOKDU/shVipGyZr8n26QlLcujtsEiAUjYsBwtqRMv+QFJJruFdo9lQu9C
 R5nE1W+/
 2DjpcJDbSDqUnisL9w5x93XFz2kPo+54r+2ZC6hQxhUc3D/cMpHCvBazO0SFPuxwbQtQmF7wGayLXiURjjuxGb97qOLKDORJUOt49cvpcE06l59Pdi7evcWtxJm3g5QZ+Tx/hNbECKE6mV9RY5rK4IsraU/xxooHtmko0STo2crOk/WsHkMCwjUxZ5iRlZ5X80NA+4d4IIpHGT/qvqdSCZdUxTGcsc/jWgqd9cMNgCwni1X5sl5UtwyOLqQiVCdd4uSBKjTcfNeM62iHAaH1gu9trKhwOA4fDLhwEBlQF3Awk3+FpMorDPbzMzMXEBSe4bkWs26DNaH6Y7hoBGdwUBsANo+OG/kCTW0xOlpjapDku/QH9ajtAsnfFmrxsnFp9VJSvLw/7lfFhjwTHeH/4Sv3mwZpH8m1TNgLYQMY1Wm6SAE//TEvzWapTx7wCCYxYjwTvcWE0MPfughhSqD3JR+3yXyyvRbg8dtbMvL8ZDU5QPRiE86Blanz1QXSXlsDj6R19fN6a9D4bcYSCaqH+HixCdqOweZqyE2JE8rLqaaMN+WayPxyx8eaT28EOia70+OGzRv1y1BSUD8B3ONEdVdid2zKE5/wUjpiGevpXF+KE4ttRpAATHuYykSzcdn/4KnPN/qX46as85c1XnOhEE3Hn56zYs9BU7XknZ6ULClquAPMlztwhgX7tFRqUrr/txdzqfHQijLOj0GOsCnIdZxeECiiAWxlgtrKXyBZ+zdKU9LehORJf19rgdxLHBJyQBn8SsJ7aqwNXv1VZKu5zoPCOUD9HECDtjzSmk83ICerTwaFHMwg1Zi2uKLCl7xs5rqRGSG+5DnZ7ZFSgYGbGEB1D+bb2IMUpMLizM7y6WyluVsFV7YqWTvN2AQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 11:17:57PM -0500, Zi Yan wrote:
> UFFDIO_MOVE under the page table lock clears a PMD, checks if the folio is
> DMA pinned, and restores it if that is the case. A concurrent zap can skip
> a none PMD without taking the page table lock. Since UFFDIO_MOVE holds the
> VMA or mmap read lock, those taking the read lock can race with it, e.g.,
> MADV_DONTNEED. In the MADV_DONTNEED case, the affected memory can be
> neither discarded nor zeroed.
>
> Fix it by invalidating the PMD with pmdp_invalidate() instead. Also add
> smp_mb() between pmdp_invalidate() and reading folio pincount to pair with
> GUP-fast.
>
> Fixes: adef440691bab ("userfaultfd: UFFDIO_MOVE uABI")

No Cc: stable, on purpose?

> Signed-off-by: Zi Yan <ziy@nvidia.com>

With nits addressed, LGTM, so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> To: David Hildenbrand <david@kernel.org>
> To: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Andrea Arcangeli <aarcange@redhat.com>
> To: Suren Baghdasaryan <surenb@google.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  mm/huge_memory.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index 72322bb86ff4f..6a9635c7e0b48 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
>  			goto unlock_ptls;
>  		}
>
> -		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
> +		/*
> +		 * Invalidate the PMD so that a concurrent zap does not skip it
> +		 * in case a restore is needed afterwards.
> +		 */

OK had to read it a few times to get it - it being cleared would result in zap
skipping it (+ thus not blocking on PMD PTL) + potentially a restore would then
leave an unzapped entry.

Maybe slightly rephrase like:

	/*
	 * A concurrent zap skips none entries without taking the PTL, so
	 * invalidate rather than clear. The zap then blocks on the PTL until
	 * the move has either completed or been aborted and the entry restored.
	 */

> +		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
> +		/*
> +		 * Syncing against concurrent GUP-fast:
> +		 * - invalidate PMD; barrier; read pincount
> +		 * - inc pincount; barrier; read PMD

Worth saying specifically 'pairs with' and the relevant function by convention.

> +		 */
> +		smp_mb();

Real nitty but maybe newline here to highlight that you have a fence here :)

>  		/* Folio got pinned from under us. Put it back and fail the move. */
>  		if (folio_maybe_dma_pinned(src_folio)) {
>  			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
>  		folio_move_anon_rmap(src_folio, dst_vma);
>  		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
>
> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
>  		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
>  		/* Follow mremap() behavior and treat the entry dirty after the move */
>  		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
>
> --
> 2.53.0
>

--
Cheers, Lorenzo

