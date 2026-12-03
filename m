Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A68D6606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=Y32noRFL
Received: by kanga.kvack.org (Postfix)
	id 834626B00EF; Thu,  3 Dec 2026 18:27:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E5766B05B1; Thu,  3 Dec 2026 18:27:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D3E86B05B2; Thu,  3 Dec 2026 18:27:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E2DB56B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:27:21 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 60454401EE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:27:21 +0000 (UTC)
X-FDA: 85504260282.26.3B9CC1B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 94588C000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:27:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Y32noRFL;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796340439;
	b=JclRh0CoAQGVZq46jP49V4StaUkQeNIa0x/7ch4Nm/C+m3DjF8JlcePSKw3g2gqCPRNjU/
	JJmGQEbJidqi/X/9eeKyThY+Q+/oa+RPZIDpnR8MA7/MyEyBXpRqcLUFxg9kQtGhLdlK78
	JEUAiS33dN5gECuoXXhJNH4txl4/fGE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796340439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6FHbYx4TC+90xOo5Dg5yCdk3Iml3jeiva2NLIJaBKCM=;
	b=LufdIMjJjq+HNyIf/7t9QT47CPrlaFYqMih98ZJsvlHBiYnZ0hUXJSVtjTORziXcx53wl+
	02aoFDLR9z4FhJz2EKhzUHI8sP10flTx7FHXgDfiMYPaq4o/kpVa9hCiFHTC8MyvYr/Fm4
	qBt/q9e3c4E6Qcq7+d4fYzNGEm5GeDA=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=Y32noRFL;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E0B656011A;
	Thu,  3 Dec 2026 23:27:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534B61F000C2;
	Thu,  3 Dec 2026 23:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796340438;
	bh=6FHbYx4TC+90xOo5Dg5yCdk3Iml3jeiva2NLIJaBKCM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Y32noRFLU2FLpiMlDrkyLyRZWq0bT5H63EVlR0P4Z8jyq6XyXmBVuZ0KeCUrw/wpf
	 4mQEmj+jN0LNCQgnmv93o88lzU9mcXgjeF16i/7pKvzz/Xv0A0oJh6LzwHoBnuuDeb
	 xORBwWeTbmMpz979LuQJoBNWyjURVrZlvexlfX2E=
Date: Thu, 3 Dec 2026 15:27:17 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Daehyeon Ko <4ncienth@gmail.com>
Cc: muchun.song@linux.dev, osalvador@suse.de, david@kernel.org,
 tj@kernel.org, hongfu.li@linux.dev, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 RESEND] mm/hugetlb_cgroup: prevent use-after-free
 during cgroup offlining
Message-Id: <20261203152717.67a1fb404c483f2fb1b55560@linux-foundation.org>
In-Reply-To: <20261106060347.637480-1-4ncienth@gmail.com>
References: <20261106060347.637480-1-4ncienth@gmail.com>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: icekph5jgusbm45kugdfpychn58egphw
X-Rspamd-Queue-Id: 94588C000D
X-HE-Tag: 1796340439-456660
X-HE-Meta: U2FsdGVkX193kxHcTTl8TOnSBlc3tCTJeLP/txeeDvV3tJzGNgvgS3OtXSA6NrcWQY5UjcdQcPyGtBqRHkU2WwQICgnKW80ttB2vRBMMeloJAg6mAGY5IcjEO9CbgXjJ7V3++eDsyBNxvfWKouSDwxRUbswJTM3iaMgsDxw2g+O1gwHa5rB7ix5XtwcaqTKdE0nJPYKREt78hM2sQXStliFsEU1uWTIYcx689kRJV4rvx7LLXXHQwpK4DaBAH2idwqcGoGQhsLVrFbeVBL/ZVU/zs5G+M+fHyLMTFrFG9RaB3OTpIwhd/TSRIl0jqCyCsk41eQ9Vq+bb/y4pTrV6WK8EaKm46s7qOTDuxOiyesEHNhKTprA2lIMZpvreZUTZAhK/fdiKulFDRSKlfuwIL9IBuKNl72JBGH0224Y33mg1raoPyogv2gdCgFGAug+8Dl24cx7UnD4B6wyZrLDT/81lmrbhyG90DEsj32YIGPvoOcDhfmJPlmlhedcWdodvCnUAkGK+WUzUsw4SfynqMyGTVYbfShi76vgWIooleh2nWq0r+RRUtwG/GMlY90gw1MGCtq8UjH5YHbTSb/V1rgZ2Vhd4OcV1iWUFL9Kur6AsX3oPZ80UoFwAnVCfPXfOscwraLeumMNtsS+5L3v5AcauNUN9TyF1+KSMtGI42swsYxMdZrP0H9yELZMMCjx8F2zC9dvcdxccnybBkBWwrFvrtLrRoT5TEEdLxeFzw6oA3geSL6b+6KfsP+JsVDZLZ2yelZQXG5xqRJbC8TiPfJ6LK9gwsciMIf8PlrraxBYGbBzziSpZQPVge6vhmhPQfxbd8mec1f4ycH6eC5cfHmBYPvOYeQ/l489/WslMzjnLUFPMZqbv4wiqYGOv7qL0bw1AGmrDAl2UYo48eGiIJVCcINkmkjVCbWmDKLD58q4k/U/EWRyZ7MIXfa/0CCRMOc5GVu+ON3uqdVSJ8gc
 mY4/WzZ4
 SFCv6x7WiIFzPMcPUMUBmr+60O5foMVB0GOkevLgCB3didi2yMBr4PCFmEiEjq95NlAHf9TtCHdoaKEeIXFU0sbxoc5y74D2FNXDFuuuIh19pQ+iRw7BO+s5kvhUcL+SWeqxjrmZmYI8ZRbgaSMGYgTltmf6XxCZb89RAkrstoJOBtfElcGqoNhKKUxHAkwDtmvoowmpbdXZZNhKxcTxdtPLJeuaVITJ/8jP7eZbZV/gGB94XnGdWgg/RwFNs7YOthq6a3D9QtJBjoXinDUtUYrChcdjI6+Gkfql7N1PbF9azdFtIYx5TRhCa0C2MCe0iD8Sm2+wQb1yePIm4lsKLIjSN9y51L+z7kxy24ALfQSk2MTM5+zOBpDqqLn9D+pjCmKpSoangeLpEb+CNJFf+y8ji4fuawDwh1OedOmH+jzKWRsS6ukvgqzTaI4C7sGNqfZK38RWrZbEvJ33RNmf6a3ZgnXhqc0gR4B7IdBsRQ9fNDRJ13zaDWTC12w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  6 Nov 2026 15:03:47 +0900 Daehyeon Ko <4ncienth@gmail.com> wrote:

> A normal hugetlb charge obtains the current task's hugetlb cgroup with
> css_tryget(), charges its page counter, and drops the CSS reference before
> the folio is committed under hugetlb_lock.
> 
> The task can be migrated while the allocation is in progress.  If the old
> CSS is then offlined, its final active-folio scan can finish before the
> charge becomes visible.  The allocation can subsequently charge that dying
> CSS and commit its pointer to the folio.  Once the CSS is freed, uncharging
> the folio accesses the freed hugetlb_cgroup, including its page counter and
> per-node usage.
> 
> Keep the reference acquired by the charge until commit or cancellation.  At
> commit time, while holding hugetlb_lock, move an uncommitted charge out of
> each dying CSS to the first live ancestor.  The hierarchical charge already
> includes every ancestor, so moving it only requires canceling each dying
> CSS's local count.
> 
> This orders commit against the offline active-folio scan: either the scan
> runs after commit and reparents the folio, or commit observes the dying CSS
> after the scan and selects a live ancestor.  The retained reference also
> keeps the originally selected hugetlb_cgroup alive through this decision.
> Reservation charges retain their existing CSS lifetime and are not
> reparented.
> 
> On an unmodified v7.3 kernel with a 128-page 2 MiB pool, a
> capability-free uid 1000 allocator racing administrator rmdir reproduced
> KASAN writes to a freed hugetlb_cgroup in three of three boots.  Controller
> disable reproduced the same fault.  With this change, 5,000 rmdir rounds
> with over 1 million successful faults and 2,000 controller-disable rounds
> with over 1.6 million successful faults completed without KASAN, LOCKDEP,
> page-counter, or refcount reports.
> 

Could we please get some review of this patch?

Thanks.

> --- a/mm/hugetlb_cgroup.c
> +++ b/mm/hugetlb_cgroup.c
> @@ -310,11 +310,10 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
>  		css_put(&h_cg->css);
>  		goto done;
>  	}
> -	/* Reservations take a reference to the css because they do not get
> -	 * reparented.
> +	/*
> +	 * Hold the CSS reference until commit. Reservations keep it longer
> +	 * because they are not reparented.
>  	 */
> -	if (!rsvd)
> -		css_put(&h_cg->css);
>  done:
>  	*ptr = h_cg;
>  	return ret;
> @@ -337,9 +336,26 @@ static void __hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
>  					   struct hugetlb_cgroup *h_cg,
>  					   struct folio *folio, bool rsvd)
>  {
> +	struct hugetlb_cgroup *charged_h_cg = h_cg;
> +
>  	if (hugetlb_cgroup_disabled() || !h_cg)
> -		return;
> +		goto out;
>  	lockdep_assert_held(&hugetlb_lock);
> +
> +	/*
> +	 * A task can be migrated after selecting h_cg. Once offlining starts,
> +	 * redirect the uncommitted charge to a live ancestor. hugetlb_lock
> +	 * serializes this decision with the offline scan, which reparents
> +	 * earlier commits.
> +	 */
> +	if (!rsvd) {
> +		while (css_is_dying(&h_cg->css)) {
> +			page_counter_cancel(&h_cg->hugepage[idx], nr_pages);
> +			/* The root CSS never dies. */
> +			h_cg = parent_hugetlb_cgroup(h_cg);
> +		}
> +	}
> +
>  	__set_hugetlb_cgroup(folio, h_cg, rsvd);
>  	if (!rsvd) {
>  		unsigned long usage =
> @@ -352,6 +368,9 @@ static void __hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
>  		WRITE_ONCE(h_cg->nodeinfo[folio_nid(folio)]->usage[idx],
>  			   usage + nr_pages);
>  	}
> +out:
> +	if (!rsvd && charged_h_cg)
> +		css_put(&charged_h_cg->css);
>  }
>  
>  void hugetlb_cgroup_commit_charge(int idx, unsigned long nr_pages,
> @@ -419,15 +438,14 @@ static void __hugetlb_cgroup_uncharge_cgroup(int idx, unsigned long nr_pages,
>  					     struct hugetlb_cgroup *h_cg,
>  					     bool rsvd)
>  {
> -	if (hugetlb_cgroup_disabled() || !h_cg)
> +	if (!h_cg)
>  		return;
>  
>  	page_counter_uncharge(__hugetlb_cgroup_counter_from_cgroup(h_cg, idx,
>  								   rsvd),
>  			      nr_pages);
>  
> -	if (rsvd)
> -		css_put(&h_cg->css);
> +	css_put(&h_cg->css);
>  }
>  
>  void hugetlb_cgroup_uncharge_cgroup(int idx, unsigned long nr_pages,
> 

