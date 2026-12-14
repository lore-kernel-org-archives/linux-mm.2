Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE0B8606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgM27eyK
Received: by kanga.kvack.org (Postfix)
	id CF4936B05CB; Mon, 14 Dec 2026 11:45:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCC186B05CC; Mon, 14 Dec 2026 11:45:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE4856B05CD; Mon, 14 Dec 2026 11:45:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 995496B05CB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:45:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2E6C2C048B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:45:31 +0000 (UTC)
X-FDA: 85543164462.22.81F08D2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 552544000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:45:29 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MgM27eyK;
	spf=pass (imf01.hostedemail.com: domain of "SRS0=/YZm=KB=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=/YZm=KB=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266729;
	b=jV1vJx0iIdBb5NwPgzIYVOOieDWDNq6B9XkkMUPhE0nUv/mVmHfqaX5mqa0EBIzxRPkhPD
	Af60YSf3rBm2RH9uGL5CQ2Mb6iwI3Ll+eHuPWyXhIGV24HBcqmifRIJROdNRqrOvaFaf+O
	Q4BzPg2Yf8XXnVzEsCAHYAoMmi58iso=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266729;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GFeBcfe/PFGIFDtUcGJHYMBS8uBgTBEqIFsqDNv0fOE=;
	b=Mb3Ijuywzt/DyKCE078mUQwUMPG+ttSFjSjuTR7p9UuTLTttXtpZsmoxStj8iVmROLd7GO
	RrIHiKsPKQeWGJFDDyPHbtzqPzhNuzh5xcrbm0XUPPMbaStn8/4+mKnhzoSVNvFrS2qD8M
	oC/yJOpRUZOWjVYWUmbFYigOqPKvNxQ=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MgM27eyK;
	spf=pass (imf01.hostedemail.com: domain of "SRS0=/YZm=KB=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org" designates 172.234.252.31 as permitted sender) smtp.mailfrom="SRS0=/YZm=KB=paulmck-ThinkPad-P17-Gen-1.home=paulmck@kernel.org";
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9E9B74117F;
	Mon, 14 Dec 2026 16:45:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF1F1F01564;
	Mon, 14 Dec 2026 16:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266727;
	bh=GFeBcfe/PFGIFDtUcGJHYMBS8uBgTBEqIFsqDNv0fOE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=MgM27eyKIsRWAwq+DwboNVqcuhLcExiX5cMeWzf4mAZxUwRqJsDnj2mGuzXSM0RMY
	 L5tNpC/fVLaWuw5V+CA4H+nPRyPEDf0R3l3yhD0iQPG6vZuFtkfPt6HMm3IndWEPn4
	 KpWn+wUraOXieiZLvHrPgT6i70ZjUgk4d5cpphflUZU4JUnbLDTELYx0WZURjA/uUi
	 hAbpzhiUcA/sPZ1IqyhbucChmFVoe2DPbinU4JnjqIWJ7OB8bhnTPK/21hsmbK9If6
	 o+/recHbnBR3WfZE7bVBVzXVXdEAYIxPI4TCOvQHW1MSeREMxdehBSJ8IX+66Dug1B
	 ShiJgvBhsdrxA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 397F2CE0A73; Mon, 14 Dec 2026 08:45:27 -0800 (PST)
Date: Mon, 14 Dec 2026 08:45:27 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>,
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v4] mm, oom: move MMF_OOM_SKIP after page table releasing
 in exit_mmap
Message-ID: <ed0c3747-1cd8-4dd3-8761-1634329d33d9@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop>
 <20261214134257.37706-1-mhocko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214134257.37706-1-mhocko@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 552544000D
X-Rspam-User:
X-Stat-Signature: rjed5w91ap57tforo6ue9k6amo9h9be3
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797266729-365275
X-HE-Meta: U2FsdGVkX1+oZpWMQrBMwW4652NJCYKB5twolg+ZvtAu0u/6ATqaLSIjIl/sKHwEKl/ldI+xNF4sybGOT4cKzqIL5xuiiQwh9VFwKjrOLiOJJeFTuK1KagzlQuBbkLTx0QdnpbywnxZZbsnluCAtFYPqWg6mqH5jOWkDlHTEbq0eTM8jPr5V6B1bWF3SOe382iy3YJ5h/b0p6YXvha67YmNIF8brL1WQXD/aFsfckjCT46BkrNxU4wCRCNfEhGw9XSvXrTBVn4+K01nRYwdP/mtbJWFDelHgYHXpuYcP4eYLoeXXoI9lOHLOrAOFb897TfekKWmZZYmPZcB/T5vjUNRbIhItIHGJ3KrJ5sjIMgfpcHBwsooFiThr/WGz7W0AyX9ZQGWDsVnCrPDuAzPnJUmiJ8UpaqkvqjahFe1rv+sC62nCJPwYNu7dAH2i9aVc4LXmalHSLjiGS1Z0hOcLNQE3BA2L2P3dDXdM+d7nxvCbsktj6w3qAmi2PHMTNbWUbP1bxl4eWuBWle+LFARzisrz6VhhSv45psmU35ZdEh+Ln8v9ThEPZhpaZiC21kCTC5YHsUKgJTwGUTFfdq2v4nj+Q8R57z+yIMbRPoQn4/RxzoSMjZIUPuBHlBsntokG/v+UuS4E4qeF960Vtm3Q/L45WCfIz6eE98Wzy9pgk5FUbcNW8KnOTesUHBh8EMbqpUjvOITZenjssIFzZY8vilqUVsQFvY6/uNgYhpjGAbr0hRqz93CutORja7C1EvPpBzQkIBrqiYBM5hJve1dCE6eFMANcduUaw2KceNyQg3Ka2hRvSepdllxXi8lACmvv4bN3vBBrvii3lf7hC+wzfpOSfpW628VI+q+mRzC0q5Qa97E/iXwIur5IVsLZksVEu8HkQSo7hnnf+bNz7N86UHDWtaONzHMJG3Bl6VEARWaOXYHKEZrXedaJGwqcAtSV/dik+JQ7iqwwS8vBfuY
 A9FUVjCs
 c34tjfsQAwfy1RhLMNUTO4XvTJG25jYwndGOL/sNGZ3tYCjkiI/gQxT2uTLJOMyTNXCurGLi8vIAGjPNmDaecFmadjS98pzz4pkbm2wmRT15pFsy4kkOP0zZTJe1M9pDd1FmE4pwZ5bRlmcBVaGPr8Uj9J25gZEXkMdT9VTNMD91jqQRYg9kMz7hiOiZD8hwqgcH5mWThep8N+EWrUwDzOBI3FK8A09GVK+ArUwD7N9//A14xbvC8P8Brn2OAFEOg6agPrqnnA8K2jzc8QgkDDZMLGi1BlO7aj80C6CMGKHuUNI1sSP0jK3sx83wrd7XWD5gXpYwT3FsNTiOv993m4CuMZCI+IsxjQwn4uOEh7/2kblyI511NYso/zz8OLI973mOoGcxlniCQhQJcgqCOdowh6lYDd0k93721oe7vTPbrMG1fh9dPS8m3Lxk/Tu+tPpB4aVNfLSAYbCPnZvK+zyDiujP+KkIAAXNkNDoAr72OYWy/gTSqC+YmyeBa87gcdP5aIKkKko2HZGSWrBZIPEj/kymKQtkh07RoeJZVKhWKESsrycDtzknD7tBZsYk6Dv7lxX24j4C7KHGSmbpHGKqFUGJgaxMd+dt5YaRLefcQ+rG2uxcE6N/A4QiWzKwskKDWNafsuWwwYyCknxPk9rGuy9JL6Bu6QYVysqONiW6NdWk2B3tThpJhKNKo7lsAeQD6NyV0CEhMSxX5DaOD0kwI3t1DUGsBEq4/UzkZQXhYubHlXxJ5ji4TeVqUvvoI3NoXgd7qBi8updLmeGsWcSdnthAIu/JuJqsrr3lC5zIuhXy6QsSKKmOOar8lBsJnuNTrJX329Csdnn2a0BRi1/jdE5saflaLZ4gut6mQSHYQkFmwiTSyEQ8tv3HGB/DxDYIW8DUsphAd0ehWVsmcU/sbQpIq16cXDpeT2S2vahkSfwNH73Q25B2CMRwH9SojVeXgBj27CCoqQyB68zeb0zNrI2yR
 vljTqEqM
 xU3B4/hA3ZC4B2+q8i0y4A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 02:42:57PM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> OOM victim could have consumed quite a lot of memory through page tables
> and those are currently released after we set MMF_OOM_SKIP in the
> exit_mmap path. If the memory consumed through the address space is not
> sufficient to recover from the OOM (e.g. most of it is shared memory
> etc.) then we could go after another oom victim even though page tables
> could have released enough memory to prevent from that.
> 
> Move MMF_OOM_SKIP in exit_mmap path after page tables freeing to capture
> as much memory as possible to be released. We need to wait for RCU
> callbacks to see that memory freed.
> 
> In order to prevent oom reaper or process_mrelease to stumble over freed
> page tables they are checking MMF_OOM_SKIP under mmap_lock for read
> which is synchronized with MMF_OOM_SKIP set under exclusive lock after
> page tables are freed.
> 
> The move is safe from the forward progress POV too because oom_reaper
> will run concurrently in case the exit path gets stuck and also if RCU
> callbacks are not making forward progress for whatever reason and it
> will bail out by setting MMF_OOM_SKIP. Up until exit_mmap takes the
> exclusive mmap_lock they will cooperate in releasing the address space.
> We are going to see less memory freed by the oom reaper because it
> cannot tear down page tables directly but that should be acceptable.
> Please note that the reaper execution is delayed so the freeing should
> be typically done the exit path.
> 
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Michal Hocko <mhocko@suse.com>

From an RCU viewpoint:

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
> Changes
> since v1
>         - restore tlb_flush_mmu after unmap_vmas
> since v2
>         - dropped rcu_barrier from the oom_reaper path as there might be
>           an obscure case when RCU grace period might allocate
>           https://lore.kernel.org/all/ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop/T/#u
>         - set MMF_OOM_SKIP unconditionally in exit_mmap path
>         - reworded the changelog to better describe the actual problem
>           and explain the coordination and synchronization between exit,
>           process_mrelease and oom_reaper
> since v3
> 	- do not rcu_barrier if MMF_OOM_SKIP is already set to prevent
> 	  pointless barrier (sashiko)
> 
> Lorenzo, I have preserved your r-b because the last change is trivial
> and my crystal ball tells me you would agree. But please let me know
> if you feel otherwise.
> I believe this is the last version of the patch. We have concluded with
> Paul that rcu_barrier is ok(ish) even if sashiko thinks otherwise[1].
> 
> [1] https://lore.kernel.org/all/dc25a189-620b-4a4b-99de-320fc705c56e@paulmck-laptop/T/#u
> 
>  mm/mmap.c | 18 +++++++++---------
>  1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/mmap.c b/mm/mmap.c
> index 4cb18b217048..982d50690997 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1314,19 +1314,11 @@ void exit_mmap(struct mm_struct *mm)
>  	/* Use ULONG_MAX here to ensure all VMAs in the mm are unmapped */
>  	unmap_vmas(&tlb, &unmap);
>  
> -	/*
> -	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> -	 * killer will only skip this mm if it's already freed all it can.
> -	 */
> +	/* Free batched pages during unmap_vmas ASAP for oom victims */
>  	if (mm_is_oom_victim(mm))
>  		tlb_flush_mmu(&tlb);
>  	mmap_read_unlock(mm);
>  
> -	/*
> -	 * Set MMF_OOM_SKIP to hide this task from the oom killer/reaper
> -	 * because the memory has been already unmapped.
> -	 */
> -	mm_flags_set(MMF_OOM_SKIP, mm);
>  	mmap_write_lock(mm);
>  	unmap.mm_wr_locked = true;
>  	mt_clear_in_rcu(&mm->mm_mt);
> @@ -1334,6 +1326,14 @@ void exit_mmap(struct mm_struct *mm)
>  	free_pgtables(&tlb, &unmap);
>  	tlb_finish_mmu(&tlb);
>  
> +	/*
> +	 * Free the memory before marking MMF_OOM_SKIP so a re-triggered OOM
> +	 * killer will only skip this mm if it's already freed all it can.
> +	 */
> +	if (mm_is_oom_victim(mm) && !mm_flags_test(MMF_OOM_SKIP, mm))
> +		rcu_barrier();
> +	mm_flags_set(MMF_OOM_SKIP, mm);
> +
>  	/*
>  	 * Walk the list again, actually closing and freeing it, with preemption
>  	 * enabled, without holding any MM locks besides the unreachable
> -- 
> 2.56.1
> 

