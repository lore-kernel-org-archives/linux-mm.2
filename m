Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3B72606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnjK8o7W
Received: by kanga.kvack.org (Postfix)
	id C2F1B6B05B3; Wed, 16 Dec 2026 06:00:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE0056B05B4; Wed, 16 Dec 2026 06:00:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACE606B05B5; Wed, 16 Dec 2026 06:00:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7C8426B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:00:44 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 04706A09D1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:00:43 +0000 (UTC)
X-FDA: 85549553208.10.D8D1073
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf11.hostedemail.com (Postfix) with ESMTP id 24AD640010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:00:41 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jnjK8o7W;
	spf=pass (imf11.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797418842;
	b=Du5qnD7peU3sm3BaPhw1+bBe7gvRJCGrzG5k/lwORB8yD5+HPw9cU0jqReporHF7Dkdcqi
	q3fZDfz0A+Nz/upGfkFVDLooB4FTxxP2ki/gmj6POfQ3BkEWHgiyFLVE2vy8s6kRVvxsFg
	XOT8NQRGOudPJCJpwIdxdN8Ifx+ZCjM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797418842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lE50p4W41ucM5o47YeEWXQZ13cPxIvM3+rbzz/x6N1I=;
	b=mB8keP59k2szuKqkz+ymFZ3tm6KSJBndlff1emR8Gfy25+3D7n6x1neBLm6KDulMMB0N22
	5pHqhQ3hytlhypIj3OTtH6AShe/oE391XaxRnZph0elD1876mS8PvvVIb7SGXBshGvO+wx
	E1/Ry8VxFYHRy5y6N5WO5uk0nnL738U=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jnjK8o7W;
	spf=pass (imf11.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.180 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so170310385a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418841; x=1798023641; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lE50p4W41ucM5o47YeEWXQZ13cPxIvM3+rbzz/x6N1I=;
        b=jnjK8o7WlFMjSiUaqSXbJyNhw/rW6Vy+xF7bsSNo5kKvWq4+Z+Oi55nwiTec174BKO
         AY1w2bJTx9kAw9mCy/yYSVHccSdXBH98/b8DGQJSZ4hL7YhNTK7x26vKQTmdlhX+INRO
         uqfzDZBLzK1TxF/2RHrWynbvv69jLtGyMjG6e/TlzUf2Pyp54uFQtMjCzoBWFEHg4EhO
         bU6B1EeWKG7mniJcyc+sd0ak+ET7FmEn+X/DSisEvNFEkXfm4vZ7sJRBobuCBkUlaXYP
         7WWhAbD7Kpz2a6T9kqazugLoNMpv9cRODltEZ/uqzI7Vi4cpaS3E785jKm0AjNp19fDC
         MwGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418841; x=1798023641;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lE50p4W41ucM5o47YeEWXQZ13cPxIvM3+rbzz/x6N1I=;
        b=1BWRtL/zGPkM6fVPL5b6kWQJtzRQouiJ1HZcdJy/X1Vx6MWV5jQnhgt4DGrgpmgEfB
         Gsexyz/cIH8bmUo6j5GVsDNlOb5jFfD3A2Agb4QuBSxTkfbAM/G+n/RPAktvDQRs6zW5
         LekeQgcHU5LY9XBM0j/j6yVgePrnGJD0hC3gAydVYvwGxCuSwAaaj83COU8Dh8iusmBb
         N7HUE+MqL6ns7nZweCDfJc8wkp1KQ8mamuFO05wsR6OVIz4m0cP99ubLEaOhyQrah/zI
         M01wWiCMFuq8qfNItc3mc0ATtnawQYQVhAzWqxbUz4Eq3dAFV92yMpamzk+0uV0Yfvxh
         h/AQ==
X-Forwarded-Encrypted: i=1; AL+hErH7xIFVqTs6pLhuA7QAgMZmp/NCNC7iA9CcSQ06BuSjxnFKTDXuN512XDJJoZ7Bz6AyO4xE92jjvA==@kvack.org
X-Gm-Message-State: AB4q+uGiDP79W4v5DBvn/OZQFCQl9SlGPywpBP1mDbocnbdHYICfA6p0
	+EeXEFPEHa0wJOBtbtlq+tLKLu3hFwqWe+pKBIDWL1JNmaByBTneH3wA
X-Gm-Gg: AZFdTZfcxDzwDB5005DNuhJZHddMRl6yPgBImJrTsmcEqJ8SDZ8VjpiOyIQy0z0M8zc
	QKKpDiQ3fVKjL6ihSqAojgqwRMFjn49JEYQOhbgUJCOhkxHXoTOmvQWG0X6i5QqAIq44WWw1n8D
	a8Y74gQCdy5v6iMwU7zrHLYQkC1RU8nwJjMAU529wFIrIqqSwjgxZTfgpYGTJ7Q++Uctd6KLSvN
	gvAANB8SrOExMYsjUC1DB0nriZcRP+VrUPdw6d89dE6v//WP3BrJzmT68OjwYnOFjS6vzWP9pbR
	3mUghzB3Nc74sdj5JgKfT1Ig3p2ouHXLOKvKqqLGHc8ox3v0lDGm2b1rIrl+KcgB1rby9AGYdXz
	PiL9WSIm5U226wUikXByuhm5GZUaUtm/RmyKS2cY7L/Iys2zSN5PD2jLS8jK/rk0zY5uBr8REAv
	YO9azHu+OqOI6ZHy+9T2kieGAFTRLkAtqimYa+F8lLn60b2kbtPfahCu4CFKV+ipHkVJs3Dwamq
	CaqPtJK/1XzuZ7NnUm2iUYzX6o6BzRjHJIdpMFsPiB8lRv6sDDXsntdzSzuBpLcqoxeONzQLnY4
	AtxbERgSS+l28M+jIbTYGKbfA/t9xG0d+QMyNymoK04/Zi+VAZXYEoYe+scSh0GF3uDtCuvEwdH
	h6Hy1gw==
X-Received: by 2002:a05:620a:701c:b0:949:849d:e3c7 with SMTP id af79cd13be357-94d48d70c05mr375381685a.33.1797418839585;
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm153833285a.24.2026.12.16.03.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:39 -0800 (PST)
Date: Wed, 16 Dec 2026 03:00:38 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <20261216105113.500509-5-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <sashiko-outbox-270785@kernel.org>
 <ayFtdREbk3S8tmlJ@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayFtdREbk3S8tmlJ@linux.dev>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 24AD640010
X-Stat-Signature: cwxh3rx9zuj9ef44754yr397j3tzqfgq
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797418841-414125
X-HE-Meta: U2FsdGVkX1842DCG7GuGI8kivit2+6HQTi1x82yT9rkuwOgQtOTy9vcmrxMZjXSSP5p5gH7+cMMEbz9EAfHhhyG+fQTgGTM8mt9gi37fQ7h790zEu6HzGjuWypgFemKsLkI9+ME4SGrsMQ6TzB15aThrxejL5yEryeiAP88hmu0y8RpSKAMXUbhp1MMuEhTQZxbfcWpUMeotrSfJejl7lSi5gaQYxZldiMjocHXBNwHkcFdJnKVN2CmWnb++dXMoKPWmgJ3M/LVreoBzfHY24G56NX6HvASq6pANWIpISo+hDmwwpcFP09U2NYgz6QnZaHUlN0glHAS3Y6lNDpN1H8kwLoVqjxz6vFLvalNdkmwTNGd3FzaqHYqcbY8IioGI/edANURPXNh1RUPk74iGNvQZ1s+NSG7ZHvUFKZy2k/16TywD+Qjr2/YAIqico7lcoVh4coG+as6Ynp+xEXFT0GxKsEMFx9CEFg2V1o8MIBss3MlNZzqJmyz95ngVKekgJHr5cgUhY9ygOJzEb2cy/RjqzuX3jZgXGQvoEvs2+clFYIB684PWZ+433UjPjjF/QHk9YWhuappJx5+VStwrC4SWQ8uKX4UydbSj7RqnyTCNQ68hEVM/q4VpGZtV+uH+yMN6FKY3lVnDS3Y8NTajwawRKiWHBT6IWk4N8Mer9cQhpjP6CvjxeuKGuUekroEv17RjOtFvSiKyUNk2a2QItu7lt14KcGv6mG5ZKC7G3C5yS2VfDPPChUYyV01cu3M710x86kbecnjbeIts9DYpT59Fc0qSlleKwofOkDMkcpJvJLIId+TSofLNLXXcawWVKSZjMN8QBRuqAcI7XDw7EbrjVCYTJ1fVXTzQTxJjSbz4hAuxW1vAvMuNefRldKgIwEAxpf6FYyZ+1BJksnz+zh20T7kPZI4tZKzMsfwWkuy1KTzP+7A9aZ22s479uWbzWpZudaWgUKEQVZM9RO/
 YxNEXbx0
 k91tmhb6TeVA6uLY1eVX0fWlJ4lOnZlQCxbzgqGgSWsBSmS1/tYJ5kCla0Zo1C0gKHJzmLqnnwrDX+8YhCAqIPhdgdvZptJECO6z/JaKm9XsSxjzl+Uh5v8aS/DRvG1kjoxpkNpCQ0rCFHfePVbcyRBxKAIg9TU+Gerxf/P/jGV1TUuVUwHHZJ/mLIhWi0IQFpHaHf+gmLbhBWpvsQv9cX9XZCPPUkmHjVt7soolK5px+XuNl3+zHr3iNSqoKvej2j7gCD3ok9FWV51rIZL8cx9duqIsOFqc1PGM+Tpjfrccr0CSLjGBc3nnj+5PCiZkmq98qu1MyDvVzzyVCfOM0SQzM9f3DJnK/OURodeBT/3KQANPJNhz0njiVh7VhfQFWyCbKwj7JmoKgmFmx12QCe+fr0GdVFveGIa4i1r7EpA/8It2gYN8s5RTw87LEtqtM43nradWzR1BOAuc4/a+2tN3eBTDI2Xrh68a8TSpK5Y7QDEeehh+xGDETDwb6QKaBm3bkkMZCPrU04vr+Nq4+QBxqem0aJRv5KHhgZy0/LaRNcnlQw6RU5wpyQBSyY9v2V5faOlTj9sI7U5GyaFCGQ5/4c5tryksiVb3AhRKk8xBN3jVgyRZvNJ6/TyC90yM2MBX6RjeiuHTV9ueLL8hF+7wZ3BmerAyhC0V4zY84VVD+Or3BpuTQRG4/1oht5wJqupQjB9RMLSoDvGS7YFjQmYKF29CkJszO6rjhXI2XWNV75OfFCKvQejmau/kbJ2cd2LBIKrF9fcEZQFvg4CK69fTB3cdsqxgXUlg/3SWF5cXjOMc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:43:13AM -0800, Shakeel Butt wrote:
> On Tue, Dec 15, 2026 at 02:17:39PM +0000, sashiko-bot@kernel.org wrote:

[... snip ...]

> > > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> > >  					      __GFP_NOWARN, true))
> > >  		return ci;
> > >  
> > > +	/*
> > > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > > +	 */
> > > +	if (current->flags & PF_MEMALLOC) {
> > > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > > +		spin_unlock(&ci->lock);
> > > +		return NULL;
> > > +	}
> > 
> > [Severity: Medium]
> > Does skipping the GFP_KERNEL retry under PF_MEMALLOC drop kswapd wakeups
> > during reclaim?
> > 
> > The atomic swap_cluster_alloc_table() call omits __GFP_KSWAPD_RECLAIM, so
> > previously the GFP_KERNEL fallback was what called wake_all_kswapds() in
> > __alloc_pages_slowpath() before bailing out on PF_MEMALLOC.
> > 
> > Reclaim paths such as try_to_free_mem_cgroup_pages() enter
> > shrink_folio_list() with PF_MEMALLOC set without waking kswapd themselves.
> > Under vm.defrag_mode=1, when free movable base pages stay above WMARK_HIGH
> > but whole free pageblocks are exhausted, kswapd and kcompactd stay asleep.
> > 
> > Repeated swap_cluster_populate() failures in folio_alloc_swap() then force
> > THP splits (-E2BIG) or fail order-0 swapout (-ENOMEM), which can cause
> > premature cgroup OOM kills despite free swap space.
> > 
> > Passing __GFP_KSWAPD_RECLAIM (for example GFP_ATOMIC | __GFP_NOMEMALLOC |
> > __GFP_NOWARN) in the atomic attempt would preserve kswapd wakeups under
> > the held cluster locks.
> 
> I think this is valid i.e. skipping wakeup of kswapd, particularly on
> vm.defrag_mode=1 hosts. Also its suggestion to change the first allocation to
> use GFP_ATOMIC seems like the right thing to do. Though page and slab allocator
> has moved away from "lack of kswapd-wakup gfp flag means no spinning" model but
> I don't see any reason for the first allocation to skip kswapd wakeup.

Thanks again! Yeah, I think that makes sense. For v2 I'll make the
first allocation attempt use GFP_ATOMIC and then still skip the second
retry. I think both combined should make the allocation more reliable
and spend less time wasted on a useless attempt.

Thanks again!
Joshua

