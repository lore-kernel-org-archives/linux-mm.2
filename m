Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D016606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+cbwMxY
Received: by kanga.kvack.org (Postfix)
	id A06546B05B6; Tue, 15 Dec 2026 06:01:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DEA66B05B7; Tue, 15 Dec 2026 06:01:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CD796B05B8; Tue, 15 Dec 2026 06:01:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5C0306B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:01:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D88D3120EAF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:01:19 +0000 (UTC)
X-FDA: 85545925878.12.0B9C131
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0A0D71A0019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:01:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t+cbwMxY;
	spf=pass (imf19.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797332478;
	b=p1lKp5ymuwX7SUUiR7Y8h3+8hqTX2PXINL+n8HsodqMFzWLXFGz43F1gJqryCENioxrq1+
	ucFHkUsNAvgYXfOJB7I6136G11gta+28ndczIaXp8zzOHDng3D1SWHihsNhHPQI15Z4YU0
	Qd7okgdmg+xUTuaam3N7ZxIkUrgx6zA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797332478;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+6mQaMkwzjrmJGSN2faYRiZyiR6CUWDSk3k12TIp8Yw=;
	b=cn0hEW+MbE0bp2qzvLIl6UqIZSI8dYoLd2QGmmjjDaU0w1zPY+sBMgNmP4Ta+UTGzPhwvW
	/+REbsab3qO0IdZHXSHyjd31qSA4azmkBzByTkNzZeEL6IZtliyo37tsKXXjqg9Zx3zWoQ
	jiGGBKfpFEJM14QTw9Bg0Yo7RK6aGWw=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=t+cbwMxY;
	spf=pass (imf19.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.219.46 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91e7fc8265aso5711096d6.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332477; x=1797937277; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6mQaMkwzjrmJGSN2faYRiZyiR6CUWDSk3k12TIp8Yw=;
        b=t+cbwMxYEOlEzFJZLQ2zLmJQJ3iLyTUHgUtlCc0bsEu8K7PqeFuiZqzHi3SQegpbTf
         RLk6zzCzJNYCLUohjoYimd4G9UnA0nKV1sufOCqmLoNlfRs+zgcSfpRi3q070krU6MfG
         rk+Sb/ovpxMyYjo8GuGb3n+VCRubIk7U2HfJZw/F5SvP9iJhOnVz8rDTMM9ZEs47T3VC
         aZQWKfaYxr0YGwaT0aLbk4Vrwc0RQcIzkyALxlhq9gTHJPM5ZNaJ43pbfEVSoTEpPuRm
         gXobIuv+fVUr9Of9HJ0FRgtZBZcWsrVAnyJWgpXUNRwaxO9YoLisksPqvy4S4fLDgtJm
         zbmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332477; x=1797937277;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6mQaMkwzjrmJGSN2faYRiZyiR6CUWDSk3k12TIp8Yw=;
        b=0yNCVHTEhwD6zkrgGtk7l83PTo0ENZUEwX47yUEicc/n5kjO5eJ1JfpmNCBmv6bcdj
         iNdHhYPPRyOb+5PwXuQ+Poh6hKAK+9Qzm3YrMA+xEW0+bjA4haxm6YNQNYeLPgvHjeng
         ZgKuzByQhlexzQj5XGvrPAihX/X5Yv1ojyX6+ey0zuUkqkN0Mqzb+kGNBcwpDNgY26NJ
         CQelR3CyykZ0AOd4LANboELhOBD4wWGxUe+i9AtylEPFdVHreiHXZtHH8LtQ9f+2AjjO
         5Yb1LpCtzl0FesvQLVUaNjr2qsEFJaBJ/ODR/SMUuzwKJdxf6NQ5WhaeUlfPyyaPshg/
         G0nw==
X-Forwarded-Encrypted: i=1; AL+hErGdLkrc5DyUpY2/0sF6J7aNVs+v2930rMQgh2cCG9/WiU7Qo51UjEh9Kot0nHdtvshUVPofCmb4tg==@kvack.org
X-Gm-Message-State: AB4q+uG3ViNBCJkaLzNctIgfcMa15jroMoBTMUgp/IRFURRh2gnLwm+z
	md6LYaA+oH1QRFuh+usonrOvBFAq/qTCiUOzsQx+C571p6xEVt7sAeox
X-Gm-Gg: AZFdTZdYhkKlZy/5Zj+OqFofOi7IVJbNdaONp0tAxTbABA0w6gt9MfxheFeigGi575b
	NV7jOT2AitEZUggx/R2HhtyYIw4S91WcYtXZ8/EwwxGX/klYdf3WPAqJDQOGwZPGPFb8U14xmsr
	GrjLGGvdDOxidTYgDa7Z5zv6dDj0fNtZkvA4ytUQSEQJBunh7HeUS5olPKgVMr7M6VFj4wM3bzl
	ZriPpZEvbv/RUI1KcKQ7z8aX2OdXVnJyIK6HvPdJRXfaGEqMOxIuEQVULVkqEDjwg2ojz5uQF4r
	gAi52Xxp8OTS53rMvBMurKNFXW9/eCewf8kOFnltazQZ0YX2z75U3VQn/+idic8JZhmLnm3nh1R
	Fvf/hCfhLBqdGouR1HSGZceV8WHTWf88nLIF3IEEgu8tf/rIXd9txY96HZsUSfHrMhCSrZGZFxp
	9q91xqhlJFVBhRVmxVuzLT5GBuUQuC7onHWxk4RtiM/FfH5JItxirctDSCo1ag3vh0Zj8o8Z7GP
	94Wvcb2ZcOleDPyG+BdXq+Vkmko+ArnL+cnXmNMlGgsd/fVj9dColm/eu+o9ACQnYcKSENBGXtn
	he+rzxeWRMlWgCHV7KI/mIABw3t+OUOTf5Tgg5CUwyJjM6kjTjemcTu5PP8egce+qVuim7OG+4f
	XHloT+w==
X-Received: by 2002:a05:6214:3c9a:b0:923:b6c1:47dd with SMTP id 6a1803df08f44-92423b56ffdmr31687916d6.46.1797332476979;
        Tue, 15 Dec 2026 03:01:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:49::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9242690da89sm8227796d6.2.2026.12.15.03.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:01:16 -0800 (PST)
Date: Tue, 15 Dec 2026 03:01:15 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <20261215105121.500509-4-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <ayAsfxOoj6oqo_Cq@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAsfxOoj6oqo_Cq@linux.dev>
X-Stat-Signature: hcqstoesf4b67cqx6ny96fka176dpm43
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0A0D71A0019
X-Rspamd-Server: rspam01
X-HE-Tag: 1797332477-440400
X-HE-Meta: U2FsdGVkX1/GfueueE8+0g2+H+u8OqgY+P+KJD/bzKekwnDcALFUIPeeBCN9rhXiOUrOxiQ9hR3TNCCICNGOvG/fbYOMFo68Z8E+qGEgm9MKKIaV2CG3Xa/K8Rr9NjTWeO8C5NnQkDb51GAysKZHZOh4PXgwdi1A+mKR9VGiqgtVRm0weoNTFAdr5NniWROoOdnfbLpUKFiEAedYpX+oAJFFd2mdcAXJVGLs3JUMU3FsC6aZURckijxVLe5xCaZaliaDEzwUfAjICxuLOXSqPlpYNlUeP2RTMhzY5W7HJzq5dHN/lPaRyQklKd+EjJPwJTb7rIFdNE5b+XRy9RJv26YdpOg2NOvlhV4C1Kzx8EYNY7/kcy4nxBgIfO21YWcJJ2IqeOxIdvihh4GaZxul+hPXDQrxyvkRkWiacbyy2c/i8zYFpTXeoUYf4tGTlwokM0eKI8fLb3YcHYVvZAwOdK/7JYtXhZ3O1fPs1/AyOnL/IKnXYuHbQCfvYYsvVDcspdIJr3V1yBae74rH4P2Y6NI/kFWvyJCF5TDTZ7ALtgYpv9OO50uuHwDiQj/9iidCbHemzEdnyMd8GzYBONCmLot+m+sBQiSUepkevoxbtg6yUqPmyb76AvgMLNITVbiwVbwh8Z+FWcZ7Ow6Q8/aKnUKoPvWM9eLvOSaYXYnJ5Bux/kVAxqkKk6lh0Z9Y+ihhb5flLKfiIKaZxzZWdfkRsortF1uYWsFwV7xja4mZC2LwtEZwPdCqQcXaOzjNQOd4Am6Wr4TuvNKPEiZkV82jiDkgqF3vq9PGNmlSrUGZ+zwBKSt3cxU0wowu9uYRj33em6qXMIQwhgKaY/hhPxaOaVSxu4oKcsMyhy99YeL9nIHzIaH4UIWgCkihNLCF7dlXDX8M4KIYOLMFvSCntZJK8ROpkH7U3da050303DVH43O9S0wElngOCeWiAJqdn9tJoOCaSfz0GVM1Vksi9f7
 N2f21eT6
 Z2IGD6HJkH2CQKXe3JuI4Am9J6+xEMQh6hH1rmyPaKz4OzL5L9y8htDccinkIj5VGYN1xb1UJXR1iaWQ/jbAV0FzIrp2OnWtNs3lRGri5+rrHMYjQKaJUSOtxgycr1vFiYwmkZlmFi1AzCplAsQ7Kx6tHK5yYJAWdlVGjnxZCpfo/w2iU8fsSIzEYCzcZAEkE8j+YzBwUgMg/n7bEoJ3cnywCY8K1TjcGYZd2ilFdcfyWMKt4iM1sLQ6ytWRhQBmkpcKNvMbHC07CdWoCNVahKf8ztboWtLjXIhNl+YGEXGdlspNrWPj+Yj03PSAqV9aoBUIJlLIZJGmOmuFM0Jmtfpj4QzZorxsYvSL79YtokO2P9N6ZIbK6oqZ/SwutyF6UyEwHsDI+/+ajTXCvYw9yBDRn9rhk390DJDhtbJd3peYUSEoiLt0OsVMflRND/+/yMYVNUiGG7IXwNz4qKBDNwMbDWI9CExnsAk7hiy4FF3CQ0UJI59/p5GhO4Y3bGJ1Bt72oDew7DRgxK9jJq1hwDvsjRI5tebSoSJWdgppar5ZqlQrR4IDcUBl6oy0I3MFUOnQAjVOuFoPbKHsWdSNxD4snS8RCJwtdRrtcTTWqEn4vs+LaRH4/8lLOFFW1fRwBYoBC6pcxZ8WCe2KPAYRZ3dpgrd+GkBSJNGfqSLTJoIc+KrzpHDOu20r+5VIDgtGLT5EdBB5l9oAbecx9vrccWRgc6mxyS3Y2seGUYrKI7uOXjBThxm1N9/5KqBc53bfQ8g+EkZx8LZb1qwI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Shakeel! Thanks a lot for taking a look : -)

On Mon, Dec 14, 2026 at 10:03:48AM -0800, Shakeel Butt wrote:
> On Mon, Dec 14, 2026 at 06:17:28AM -0800, Joshua Hahn wrote:
> > When swap_cluster_populate() can't allocate a swap table atomically, it
> > drops the cluster locks and retries with GFP_KERNEL. Every caller of
> > shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> > apart from waking kswapd, the retry can't do better than the atomic
> > attempt:
> > - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
> >   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> > - __alloc_pages_slowpath() gives up before direct reclaim and compaction
> >   when PF_MEMALLOC is set, to avoid reclaim recursion.
> > 
> > In theory, another task (e.g. kswapd) can free pages in the meantime,
> > which would let the second attempt succeed. But in a VM with
> > vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> > succeeded.
> 
> Here we know how many second attempts failed but no idea how many succeeded,
> right?

Actually for the VM tests, I do know know that there were actually no
successes. But this was under a very specific scenario so for the
O(100k) production number I don't know how many times it succeeded.
I'll make this clearer in the next version.

> > Skip the retry under PF_MEMALLOC and put the cluster back on the free
> > list, as the existing failure path does. Callers outside of reclaim are
> > left unchanged and keep the fallback.
> > 
> > Previously, the futile second attempt was made without __GFP_NOWARN,
> > and at Meta this led to O(100k) warnings per day across the fleet.
> 
> I don't see __GFP_NOWARN in the second allocation attempt in latest mm tree.

Yes, I'm not adding a __GFP_NOWARN but we just skip the fallback under
PF_MEMALLOC so the callers outside of reclaim still do warn when their
allocation fails. I'll reword it so it's clearer in the next version!

> > 
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > ---
> >  mm/swapfile.c | 12 +++++++++++-
> >  1 file changed, 11 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index bad1e45878cc6..759bb5746aa11 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> > @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
> >  
> >  /*
> >   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> > - * then fallback to sleeping allocation.
> > + * then fallback to sleeping allocation outside of reclaim.
> >   */
> >  static struct swap_cluster_info *
> >  swap_cluster_populate(struct swap_info_struct *si,
> > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> >  					      __GFP_NOWARN, true))
> >  		return ci;
> >  
> > +	/*
> > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > +	 */
> > +	if (current->flags & PF_MEMALLOC) {
> > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > +		spin_unlock(&ci->lock);
> > +		return NULL;
> 
> What's the consequence of returning NULL (or allocation failure) here?
> 
> Overall I think this is fine as only swapon, hibernation and DRM shmem writeout
> can call here outside of reclaim context. We just need to clarify in the commit
> message what's the worse that can happen with allocation failure here in the
> reclaim context.

Returning null here only means this free cluster can't be used. Then
cluster_alloc_swap_entry() will move to a cluster that already has a
table.

In the worst case nothing else has a free slot and folio_alloc_swap()
fails. I don't think we make the worst case much worse (in my VM testing
there were no additional successes on the retry, so it seems like we
fail in the same conditions), but I'll make this clearer in v2.

Thanks Shakeel, have a great day!
Joshua

