Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15AFD606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8qRlir2
Received: by kanga.kvack.org (Postfix)
	id 0D2FA6B05B2; Sun, 13 Dec 2026 05:36:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05DA56B05B3; Sun, 13 Dec 2026 05:36:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E670C6B05B4; Sun, 13 Dec 2026 05:36:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E4976B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:36:47 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CDEB980D89
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:36:46 +0000 (UTC)
X-FDA: 85538606412.02.D2D60B5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 47D60100004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:36:45 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e8qRlir2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797158205;
	b=Yt6skAi0CqHzeJnphIbB0ilZcEDGhOKmrYyPVkgNy6QpWf5W5c/AfCaM6jvZzIWny1WWq1
	14ew9qv0EKd7FCkAKKZOxueJuS6Km1pKY45jynfK3dwUr0g+ob+9u7TEZas8drmeGqMQfi
	/MOuG89AWFxyQo8KddkdUAdrTnwMtmg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797158205;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OfSOelIpIaKnpPC41U6JVtEzB7I5j+AA+4WzfkGek0I=;
	b=BswX5JzpiUgT86ZYsZtYDDqW31+4G8nnJMIO4Jsty95y1TrwMaCP6mMm2GovCDOYBFJZwu
	8iM3k96ZtJX/oYuwCKgICTvPTw3/RK8fAiCPH0XTktnDAdNg38uw5YBS0niCB6fkSqguav
	7iCYXocpXlX287TG85ETwhnuYl29L70=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e8qRlir2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4FF9600D9;
	Sun, 13 Dec 2026 10:36:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D081F00936;
	Sun, 13 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158204;
	bh=OfSOelIpIaKnpPC41U6JVtEzB7I5j+AA+4WzfkGek0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e8qRlir2wSvc4PqzQw0eG9qQHM037nuBYRbhu7HtLn/XF7OPwPo0Jlin5v9cQewqJ
	 VNOH/E9gPoObpsLjGzVJnF4Ya1wV2HHC5QZSiW5kbeWlIUmmkxAGusoKKmbQIOt7gh
	 NAXBOA6OB1G3Yml8UI4G1wz6AM+E0zvt4KyxQo1nu7942KCLBCMwL7Ebj2rK/DLsjc
	 AyVMzs4mgEmo05OIcztn9mKSyiv2dUrKKagsBVkDTrX7tjDbLJfrChbd3VppeyLpyc
	 SZ0RCQ34gatI6RxIklSnUD0a6Ixb/YYy1hbWinFbNEaZF6+0t/TXQYqO58rRSPOfri
	 ST1khN0km0BCA==
Date: Sun, 13 Dec 2026 12:36:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org,
	Peter Zijlstra <peterz@infradead.org>,
	Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <ax51M7DlxnRt7hMh@kernel.org>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: g5ypcus4offebxbrtazww6xcw3cxqzsf
X-Rspamd-Queue-Id: 47D60100004
X-HE-Tag: 1797158205-819392
X-HE-Meta: U2FsdGVkX1/ScfRUJdjVkQ5AkUDPtu3rcOvEcbaBm2g7DfezZhMNhRawbWxAITD3SK3DTrypha/2dzN4PPS+VY7ABgVt8up+JGR+PkZ0VhYaOHIEh9F7a3/AdG6hhSgRkEj2dOIA+bdMqNm/dE2SqmoEHb1jKSI5mRB5nsvG9/MXxv4CkOInTr7smvsUGjwuz38d4SwTWsnQz3/3NqBXWWZ2i85s1HXY9oXyYvCX9rPWSuqxuJH2zo0iXwFmKZiKV9TFsHsNIOa/Ux4pz9YZ49jozqt7G0tsftIL+t3i4gGqHNht6y/d5pssBZnD73H9uUpl8tfExIDGFTGTtDCJknk3Voll5mpPXwn4rmveKfEGvrXOvqRGxhELoG/4/RuEHdMc5DJ6+/eA0FaG5VQARVt+7ehwhDji6xeAreLtkdmg7IQyOa83HN4Fjfq4W092G2zwp/MZN1RuyFkd8kw74tZ1Ke2TWSywxeoRFhXT/l747KVJ6wFWFNqkXoik8pYVic1v0QgAcV9+t4yk3Hra/1goTmvVDC8i0D73xCNOgcMb3xNT2vaQBFh47EHSf8Wo2eVCE5xImfZdTbXFf/o4YIhgDDrn3YRyz4DKbkprImQ7uyYE02oPy7wfY+A/Pt6Mco8P1ncvEzaGQDYUSidx+0cafzc3y0L0mastk2I7dcHbEPpnbPZ7bSooZ+4Df0be6wlV8AmxW+D31Md0vPSpglTkxRImoSJv1RFqgFkAGL/+bOoHSJhLscdGx/Y7dg9T2nQbfDCAAv3jyjzqSgM44wjv9v0G47dZw3NXx1SvmhNqj0w9/wUyC0ETQ8TdUsXfMmF0u5xJnUwSwGGwtU6IKhjVzVmaMOef3GNgQL/7UueUgzasOWd9Nsw8k5IAUeun2GnX+lmOoaIWd4ue1m1lracs25ywDoKyjKXmU/v9y5W33wMTVT8iryK2ha1VLaee+eCLEUVyn6GqILEgJPy
 K2J7jRNL
 X3Y0h+kzJORYHheNKSYQ4Nn/8YA1SHm7G6ZUGWgEL6NMsvvrQH9joJ2ArmR6b4kEao1GwXqtSAaRO8VvJGwfxd384f7Euml4YcarlaDCwffb58fVQzcCznG7pGOb9+gprhUzU03pUdrrNdCnG0DEEXQ4q0UnD6QsDXphJHbNwb4O+4qVK30XvuaZXVPF0za+6mDIw62krSG8QhlUnH3/l5QgEX57QdqKzUturmb/Fv1pqzmJ8avX39mxCiTUtqrL+sfcOnoMZsXNt7DRb59Wgacp/TZEVMdznVwe+FtX6D94Ls7SO5/cyyaoijd6CAR9hbAWsY/acbDQXKMnPd4xqkHWuai3y8Vx0RRYvLphPeFlaxp+Lw6JwQdUejEOiQGE6ulfJYBXJcMuk8r87XzRhkKXe5gRUxYzNQ/uhjfJvVuetbFvkTum/3DRRqGiF3r7JfD/QYJyI+eyYcufkNm+I/vrHoKjrf0dk9+TijJesiTcCSUAn4nxexhqf/8bcgDd2pmW86vyRBdheIdQ20CwgTKF5oSEHLz+QWL8EHGxqdbLWCCI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
>  
>  /*
>   * Scan a region of virtual memory, calling a provided function on
> 
> base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

