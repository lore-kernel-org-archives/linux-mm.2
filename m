Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A2BB606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 14:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T4XwASY5
Received: by kanga.kvack.org (Postfix)
	id 8E7B76B00EF; Wed, 16 Dec 2026 09:19:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BE6A6B05B1; Wed, 16 Dec 2026 09:19:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7D4C46B05B4; Wed, 16 Dec 2026 09:19:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 618AC6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:19:09 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EF085A87C7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:19:08 +0000 (UTC)
X-FDA: 85550053176.20.347E273
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf03.hostedemail.com (Postfix) with ESMTP id 1E3E420005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:19:06 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=T4XwASY5;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf03.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797430747;
	b=xuf5CgnSmb5hJC2eFUjVU026/keLtD8dj/kpRVfL+l0r95DtiVoeYSzExkbXWq0FEl/Y0t
	em+zyaB0tX1VYYNavEAMiElyNUxVJAeO2qomSfWkX/VIM1XwcRq2Pnoun6EMVBmNvt26jm
	9H8D3pFjrDi80rToYXdMa6WT3jRtuU8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797430747;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mzcmjGBw0gGTxi/c6FTU8i/s+BjGP5V39p+mLL71ZB8=;
	b=je/ut0GBj1/3WtocQmBvNPQea3OQS82FU/n0a46H/SS8OhIoHL1MsXKU5I3wQmvRj2z37I
	KEHsR1TfG2pcfm1niFuruHBHftDBFCtw21eQ/g7/rKhMPBqteio5ndA1flSyYeuwafA7Ur
	GxqIrO91nHKv3Bun4vRJ4UqfuaCfEXY=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=T4XwASY5;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf03.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8965B143D;
	Wed, 16 Dec 2026 06:19:03 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 80C253F628;
	Wed, 16 Dec 2026 06:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797430746; bh=beFrj/nXzeb6/oqNcFBonBtaDcdD+WENghn/oFuJEtM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=T4XwASY5LzTuakopLai+NZwa/nHAQdCmVWKOW+URGQ9TqfqFJXzU2k9hGx2Tug0xG
	 tpJ444TnesiqrrWSzgtG4ekxQlT8Ql7wicW/d7qAe82BKq3Wupnq+77C59cE1DbjK2
	 aGLVIpLEjca9tiJE0lFya2w6Mz3DunxFCVTO2U/I=
Date: Wed, 16 Dec 2026 14:19:02 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>,
	Alexander Potapenko <glider@google.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Message-ID: <ayKd1qyZLzkpyg_7@arm.com>
References: <20261213103641.857677-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 81wed9pd1kjdcjk847cyy5ioh549h87a
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1E3E420005
X-HE-Tag: 1797430746-246475
X-HE-Meta: U2FsdGVkX19urMVgOxDWV4HTjRzZEp1a5CK7s/Li/13u7tLOubzl+M9MY5zfl74xJW9bybJhAv9ezstU9S9l5mE0xy/hTXRWLEX+vhjaD04pkCzM2P/LgDYQ6pD8vV1ZjLv4Ye/c4NUCBunkuILG2V75BkYX5v4Jnuhf31XSpDEdL07fSItI8PoCfEXMM31wUPIW0653fUpI1qXEzRLe8jvKIlFrnUbwwL3Iy1ZYGkE56TKTqYGlJveG4QQICPLwptuSFuaxhphs5oswcm7Od+f+vIJWd6Ve8noXKzQAfD+Yo4tdMASssOqdrk6KtF2ccQUVoPNINUHhLm+OGRnSd6g/JNgAYdoQpVDHyl1fCYNb8In3FCL3thRQzve9/YHXczNXERxAVMLKOoYvH2dTDYt5XXRgpBRwYssj8CpCN0fL32GYoSf/08y9Rrq6Og0bDdf4hssDwvyN6tt/ohuNTrOhFpw5X106DoOfWqOYbdW6HY13M9XLnnziLXjIgqkCeXMyEwXakJRigj/JAvB0HcfVUTtDFvBdFmahy5liGL1Ay8lsQGqTzmXwKzVflq6g8zSE8HH/Sl/Dv3pZwaSr0WtTWKSixCckK0u5OyaDBzDlxuHdTS3h14r44wdHfLwJDv9cg03AgvK9g9Mfx9gLRZMKmSp+TQ18PGly90sZojVAun4Vyl2GKhBFLqPQGTifA4RqOkhKh3xILoeUAkgJkcpLv2iA7gDf1KEDwGHCVnrEodTMRCr+qblku6EmlD0vbttnFwFQnB+lo3YUqx0i3dRH16RKFrqG3xYznNtIAtvcP/w3tZMM9YqxjOA5QxY0IA66+3KMFAkKgo+VpXWLpYSMQaC40uj8YB5n/7h40o+GsrRuCJO+l7TlZFb1eDuappFiupn2PjynN+Qczdahvw04EKK5sjRL1qer8CPMxY0S2vO/u3lOSqY6g35DyVoFIZSmLak8R2rpx8s0JLr
 yVVPbXNs
 y49/n57faWohCSOYmapvzJlFUUDUuTmaP6TaQV7us5Q/hXWcAgUgbC+aUmuA1ZhWSBqd4rjO0E2b2Rw3gLHjKSEpifP5vHDM823E7KBi56OpFdWwerjKF7pGttndtIX4XlvKx4Fim0FcrDsiL2CvlkOJLqIGVSPnKRhTaQs2ju0FT+qH9ddmEfAqXSXeo8ini427xHAUZtOI7N0kj6/Uz6/juVCmCu2dAgevP0MBJdGAx+9RHjhVlYeNysnQBxvy65vcqDVEWV/rFFV/82SwOwDWaEJ5+g2Qx2++T3z93VK+v+xBmSvqqAKKlB5gaySM5ZoKYI36QCDhfdXFMZ81u7r2lC4F0CSLjml1j04Jy/oP5DnvCZQhGvpr/KyW0S/iVY7qtDl4oLOQpRtNXsO/NeTA3Q+redVvd/IF1UjOdBkR+U+C3rdbUD0gdfvyMmedcnL9XuB86HGJ5aOrkWZWUBfaSBAlvIoazYvXEJDlHMgXQULPNInUx216PGCpXFqZh7h6GkZBl/Ov9HtrrmPRbb2teTwTPkxlNwfAMaA2JOWreP+S100dHmQGvoP24aFQhmu/sUjqZjJhd8blyOq5lMex3Dw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 06:36:41PM +0800, Muchun Song wrote:
> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
> 
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
> 
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

The change makes sense.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

