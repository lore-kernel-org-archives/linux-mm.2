Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B3BA606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 04:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iW01abeO
Received: by kanga.kvack.org (Postfix)
	id BE7166B05B0; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBE426B05B2; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFA166B05B3; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 84CC76B05B0
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 23:29:50 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D2D0180414
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:29:49 +0000 (UTC)
X-FDA: 85588484898.25.3069176
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 202991C0006
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 04:29:47 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iW01abeO;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798345788;
	b=2gBJPoer2UpeEHY4XXxtaPlTkKz11vcaNX1VLHpGT95KhcVvzs0QSbk6/jeyEHaMRysJim
	JKfKbPovQMhzxFpyDQ05J04/a0YSyOdlcwpmWmhEsJ6Wngf+LkT6MagZHgt4YzcftFJy6g
	/upEPsapPxAQ3qkkKBDu3BJYk3wd9sk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798345788;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tbqUbie38xZxNCU1ecwG1p18MD0P0THQ7O7cfWsk4I8=;
	b=BvuF4ASjYryaYzeiTFoCTCdBnN02nqMBFqXoGNB5TM9A/AWoQGN2CCIjio2J0WCYypk40b
	UoR95dloTNN4+q0pk1ffQHpduIKbyqv57ntX7N06BLhbUs0OlnmTMbgX3cOGB2bvoXJbs4
	ySz0+Emj+RHm44STcISOG7B8KpDSIAM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iW01abeO;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 68ECE441D7;
	Sun, 27 Dec 2026 04:29:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A808E1F000D9;
	Sun, 27 Dec 2026 04:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798345787;
	bh=tbqUbie38xZxNCU1ecwG1p18MD0P0THQ7O7cfWsk4I8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iW01abeOMvllIts2SnCrMMx9c4k7ccmdXPWOIasOOJtbRcFSdErzoVSqpNVCOdAJ7
	 ZW8/7yOd9uY4FyAVBeC8WQFDddBm2UZirp/XWyhIRJ+WriAtIBUYYG9EgoHurf0eHk
	 P/e/oVoniuwxVbXsSSQ5dzmhyNS5v3vYLlb6OQpbzJtoAVJk5/7RgXHJnmCStu4gnV
	 TaSBVk3EIG14L+3aVZrlHhsgCvhHSGn7HAqw9NLvkDfboSrO/hR4U4OLpv0KL7ltBK
	 33VggcDKzq72nAZlEXqpYX2rpR4KUa+F6p7PnQ+KeHlz2fY3ebb1yDiUbrnjU11f+/
	 186DUCGCNc42Q==
Message-ID: <sashiko-outbox-289401@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 2/2] mm/readahead: use large folios for initial
 readahead windows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chi Zhiling" <chizhiling@163.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "David
 Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R . Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, ChenXiaoSong <chenxiaosong@kylinos.cn>, "Chi
 Zhiling" <chizhiling@kylinos.cn>
In-Reply-To: <20261226042743.1976694-3-chizhiling@163.com>
References: <20261226042743.1976694-1-chizhiling@163.com>
 <20261226042743.1976694-3-chizhiling@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 04:29:46 +0000
X-Stat-Signature: b4ybqhf7u4wazjge5dudb1mcai3m38ug
X-Rspam-User:
X-Rspamd-Queue-Id: 202991C0006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798345787-246577
X-HE-Meta: U2FsdGVkX1/zxf1iDSPPDpyYm8vm1/6mPdQmYWEsq7WGvcEjH5jt2dGTNZkoUxRHIo5a82AFuGbOYRHMazGx92ajVG/iBqlmXJgHugtkknfsPuGTC6Y9TjoNdhSd54/f1X4MzL9yYU/t6Ufe7DEMRofZAlEPEdY+EHJTdDqJo0H4qsvqhklRAlcV0mclM8T9hEGpbQOaBThc+3IH8g4zlnhMHDf+rrImCgmCG/qGNvf7PYw9DuUR3wenHOkSpVethD6l4iU8xVYdEWUJgUGhu0CglbksyFAlgmvZ8xVR2DIGKpFAKInD13iFrZ88B8JJPNCYCAHuLqmDte/D9UafBgkPpvy+7k47TGax1410ELlUUP56iPLlBXee6cLwPUdXwxve/U3DKO6U64FC2CznTqfKp6Mrpw3rQL3TQRTsJI9FvbxRdWqtabe0W8TTgWQsbOWRU9FsK3ZDSeSNA69V10MIy1ZOeZyXLhhfq1/sKQoW6AbvxlP1tCm7xNNzzK0IXreFjwUrZJAChvEfpH6nf8jZ9taGTGy166kibm277YqKWbPB5UaWPjKxokf3GcH4mgLDN/OyCP90w6pxRAp0dlM1XK1VvqhzKPN59MKazV8OekzUGLXshUbho0q6RukDKpFGEdZBFVgnY1LP6F0ndyvYbGk50VrbijbCGPUjeY8xXYpvjRura7dzj8OjkZymKDBDFC9HlXj5UD613DbMF4BVk2u32iNUWXf0yXmVvFbP4ob3fYVOzSKy5gvuTJQ0wq0nywP33lFPMUKQ7VD3wL/vxEQ4jVIAafdgyFy0vwbN+ccBNpCWXUqQhMFL8s5AdREthC5L5YmgWiQbf/8z8tuRF9bpogziQMpYYuL/Yp3aDjaBH2UxdY+DboGkDpGsMRIqBc5xlLRgxhpG0cnObWoOmLYfAk78SnMaUp3ydghq9DZVU6YymbDfnLzFPmCLAR5V+AaN9T0Ugp0REVI
 DxlTyxxO
 83yEuZU+UWrGyXIwgyhSDH4gjjaizZiHXZ5UtI2lvlTIgON2vF/FFJ6gXSy9EnXuT+WJMg0N6T5j9XSpehZ9GPSB6n6lK3LnKykwfQtKlYP5HPc2lHu0ndFxItII3+vJf12fqD7XT5GHu4RxpZh3pSaoz/t02sc2s0PNVXjyxAjPbKx4Vhkn3NAMLG7F6N8MxeFEoETo8fqrPInQToXD9ko8YG9I83tWK3R9/ptCMghT9nmsfbX1z4nRFrCO67+hL0tdAPGKyneqzKgsGxVHdTRbUy2t4Kiapw1XiynqptHAXWFBfYnBk4dn0EnrEJcwoL6hr5R7jtA332fXiWTt+LVGMu8MkvZmFymKhNFp/4K2cFYRVDc12RHXCJS6KHANBk33KsFCUvBwSd4NqX0aOFUvrM+iDmYot8uy8jxk4W/ceZHYlzce3+FN8XQbcR/EKSliZnpO8AhzOV9+6J6etsjzoJmEwt9LvOtoekXiJbxXMl4I7Ca9NWHEEwGrTT/gWJ6MhEE+0ZCVSNm2ddCmwN4tbDolrd3eXmKvhnpOHSHuAh2BQZfmy1O567qO5g5uuBmNDqi/KStXKnastXaZnxpeI3XVEAZlVberT1GJiKv3WPlE16tTQAbWP+zEawhWjYzGnIoMUeDUV4LaQ/ZaO4zhJPcsP14fc4NNtVNS7QXfUHm5I8Jpo/Vu84WvGQEoTN7VtiG+3FBCl711rv+VTvIrhjTCSxR1G0bmLSoQb2w58G13JjS0d3CDVSAhP1RG1ubRRswweVQRlL1FO7y/R/Bwp1g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: order 1..3 sync readahead stalls in direct reclaim and
  compaction
--

commit f0b8254b911292f7d8bfa827bab5e67ce2f56cd9
Author: Chi Zhiling <chizhiling@kylinos.cn>

mm/readahead: use large folios for initial readahead windows

This commit adds page_cache_sync_ra_order() so initial synchronous
readahead windows can allocate large folios up to PAGE_ALLOC_COSTLY_ORDER,
and updates filemap_get_pages() to pass filemap_get_order(count) as the
order hint.

> diff --git a/mm/readahead.c b/mm/readahead.c
> index 05b85ee792e05..69cbf82148775 100644
> --- a/mm/readahead.c
> +++ b/mm/readahead.c

[ ... ]

> @@ -625,6 +625,8 @@ void page_cache_sync_ra(struct readahead_control *rac=
tl,
>  		ra->size =3D get_init_ra_size(req_count, max_pages);
>  		ra->async_size =3D ra->size > req_count ? ra->size - req_count :
>  							ra->size >> 1;
> +		/* Avoid costly allocations until we see sequential access. */
> +		ra->order =3D min(order, PAGE_ALLOC_COSTLY_ORDER);
>  		goto readit;
>  	}

[Severity: Medium]
Can capping ra->order at PAGE_ALLOC_COSTLY_ORDER stall initial synchronous
readahead in direct reclaim and compaction under memory fragmentation?

page_cache_ra_order() allocates with readahead_gfp_mask(mapping), which
sets __GFP_NORETRY while retaining __GFP_DIRECT_RECLAIM.  In
__alloc_pages_slowpath(), the __GFP_NORETRY fast bailout only applies to
orders above PAGE_ALLOC_COSTLY_ORDER:

mm/page_alloc.c:__alloc_pages_slowpath() {
    ...
	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
	    !(gfp_mask & __GFP_THISNODE))
		gfp_mask &=3D ~__GFP_DIRECT_RECLAIM;
    ...
}

Because orders 1..3 stay in the non-costly band, a cold buffered read of
8 KiB or more on a fragmented system can enter direct reclaim, trigger
global PCP draining via drain_all_pages(NULL), and run direct compaction
while holding mapping->invalidate_lock shared, splitting I/O on fallback.

Should opportunistic allocations with order > min_order in
page_cache_ra_order() clear __GFP_DIRECT_RECLAIM so they fail fast to the
fallback path instead of stalling?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226042743.1976=
694-1-chizhiling@163.com?part=3D2

