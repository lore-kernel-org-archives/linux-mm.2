Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FBA2606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAkCYEyT
Received: by kanga.kvack.org (Postfix)
	id 9A66D6B05C2; Mon, 14 Dec 2026 17:57:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97E786B05C3; Mon, 14 Dec 2026 17:57:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 895B86B05C4; Mon, 14 Dec 2026 17:57:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5CCA96B05C2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:57:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D3CFB1202EB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:57:15 +0000 (UTC)
X-FDA: 85544101230.30.6E4EF35
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id E2B89180006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:57:13 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HAkCYEyT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797289034;
	b=f7ImZGDwuwxuxOeDc8w/8TJpTsSRFu0J7y9c4nK73myoKxr49uuuj+JsPP097u3JfZdbfE
	KUS8A7dADcns0rkWtoU/JB89tQvnPus+K5ABgAE40tPMuhWS+CqeDlOWGPfF/7KBxj5c1N
	F0Hyv8u1ZlUkUcT7IAxgD5Yh6Ls3LBs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797289034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kd+kYCGo9lFewPGoEyvL4mvdfi+tC8wEdWvZxYz96K8=;
	b=rPdyjB634BN4lkC5k5fvSj4taxAmDv5iW4gYumJ8diZCKXMwT+GjiriY1Tto9T6Ckj83iE
	CE93ujeAOWaeneI2Ark3hJVlZFqhEouc4av/scJqi4FnkpWpDLkOSi7w7jYUX8rJmRD7s2
	lkh8EqSRqgv/QkufviCwex6P2HwnnhA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HAkCYEyT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 449D34343C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:57:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20CE51F0156D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289033;
	bh=Kd+kYCGo9lFewPGoEyvL4mvdfi+tC8wEdWvZxYz96K8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HAkCYEyTD/VmRJXXyMe5Cyjckgx6uAI86xRylmOfEtfcEz65z620kwoGdeHFiyNHD
	 mSuMst52yfSbNYhhDWLGziDC5kOib1wP0IMnJWzWjpcNpq6y7wZnlwP9lieMfIS+sn
	 3njs72QqnQKU5MxlE8vaWi46TFNNkUEivcRmpm5aBkaYwzCbbWXIMq/MNg3ecQ+IvW
	 pON/G5ZJxi4TBB73V9/HDp0ybDEJ46/tq36TvyOJj9L2ymoZ+ehhik8yvWbmWgmMVc
	 7tHKpzz8NsZZOCH6Q1txl8LU429SNnTLTEh8pSe0KecdW0H64AKqsTLLMLmtejJ1Dx
	 xfQZbMA7xO3Sw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c521de65d01so30921166b.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:57:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFf4b6D6afgKb2SXwqNrt4OHBhF7Zmbwbh5M1Py1hqmGbR9YXnz0LbA+ho1HvNTFCWgJ2qGNTKg9w==@kvack.org
X-Gm-Message-State: AB4q+uGedvbAPm38y7++Ati75YYThUQ+SUwBzQjpzdvxyl4TDx4NFVME
	PuHgmJ9eqxnVBj/YtybMFvkJHm7yKEy+i7pS45oTumAyjAUL8/YNEf7G9vmHFWRZt2RxdKQSQdT
	9nxw9djrYhsXJBoCX/zPAuVJtKl2bzFM=
X-Received: by 2002:a17:907:3f0a:b0:c51:40e:847a with SMTP id
 a640c23a62f3a-c564ae9ec85mr33988766b.0.1797289032091; Mon, 14 Dec 2026
 14:57:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
In-Reply-To: <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 14 Dec 2026 14:56:59 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNCy_y3mHQyjbEumHJHj5amrPceLHEdQAh2HOfpoec4zA@mail.gmail.com>
X-Gm-Features: Aa3M54qk4MSssCWN7gjdOon8jzgCjrX0GO4u7GJX71srHo6tB4o09YWSH_uIqM0
Message-ID: <CAO9r8zNCy_y3mHQyjbEumHJHj5amrPceLHEdQAh2HOfpoec4zA@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E2B89180006
X-Stat-Signature: x39576ut9hwq8zzb9jkztje94af6acjg
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797289033-246886
X-HE-Meta: U2FsdGVkX1+tZEh6K6wNjF0s7mtsQD7BBPYNsOslcpDO/v38GZC8LG4u6PBnI4jXgc2ipZLHpKjYX8qjJHa0l/t3cc3jWNYwivJ+oAQ0Mlzz0zO4+sZ7HEdeXfmnllM9y/4DKB2I6dkwvf72nWT1Nt5nQLVqAMJs14qi606LUNJd9iLIpehODjruiZ7SFoP902ORcoIQCQ2j/Hme1vl1dBvdiDf5+rg5ZVFJSlRP8vew6uYsacPf+fB0IcPDnldSDhN2RmHVqsVg2oxOqUD66ZJ6ufXkD48jEtQVuvwm4GEX3glPBiqpWk6KIcpVVxJY6FbMcnEV7GDzpclbizSCaJPlYfeV4cn3c2VigVmmw22ieN3RZnwbJhL4HzK7cR9z3uH5tXXLtnTikgb7Ipl/SLQ8DMIqqJiLlnEaXjTCbR4Fy/MyFBj49a2wQ0O8Y1LjfO/yx09yrSJC1WZzwFKjr7Da8A0TiiM/7+vRv+xMMl1AlEejo+jzJQiD6KduMhdA9QLkDVmGeaVPEePxUgxYGZ0HQRibq7nYVqm1dhiDvEWyxEv1fcS/zp7yKhZclan2AqFt69+0Nce53ksqsq+uIns5JqJ0+WxI6FswPinvk1XaU8DOQL+Iqrsaq0fD7+P3vO334xAD04YvIC7Kqjb4gNgBZmv3AIK2OC3W40qA5TY5uAqCSpb42Ub6oqS+zItehkqNDgLPsl8RUMgqpSj26Ah1NT3vdyO/pjsPrudUBvN6O3VT80R+qeK82ifqkclWbtWnoE+NAJ4CVDQPX10sCkL1uMl/2AZqabDjIGr23qqBt4OAi26RwOESfO+AyPwbIlo20uKBDkjcJYHnwXqA17IuUVZ0LS7xrcQW6OZjzk+QcPEscXMyDiK2+rwTpoIwX6q3HYLs29Skxq0ANZXq5AgiENSo+tkHE3hK1tqqeDrdTNFuBccM7jN3TK0OP5SGG94vhJrofbFwYU2c7ik
 Q0qRLZOM
 09LdQccS6pZrP31UQ0wEmKd3uXAMU0b0/3/Q3VJWL6iYoIeqoJIVdJXTbR1/gK7MRGo+r2/hLhOuZ4L3oHqTIaRv+9BtVEyEq0BOtbmXtTp5mB4xXFZWiwKnkcwY6eErDpYXf+nFqXPlD2Hui9leg5s6Z2FlvjyKQx4LBoRsi6VUQf72LsjDnf1K/8oLt754/cqjh2um991KyItykcG33aryQ73fIB4B/6qFVPpw6gAKg4c7PSxzjblJtNA3k9/09Py9WojcZXROgKutNdTf71KBiXAp7jVqLAMdSXBl22saGUwJhjD0yBHzRwWHNWjG6EhHifCDejbgBKKBDYmpnMiTxUeJuRXpje+oERdmG3vPObPrZxFGxHZcmYneczRkl5izWAvyXONGu1BlekpUnBKvXpIOJAbQ/2NRm6N5vo68dZY1OFlJ0KSGIDK36BFSExaxuURq186dQUY1EeKowk+l6iBhaET3+IZNFEWot0DKIdBuT/B2VXX/Z926Njr3azZ1u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Hi Yosry,

Hi Barry, thanks for taking a look!

>
> Hongfeng and I actually discussed this approach offline quite a few
> times, but eventually gave up on it. The benefit could be highly
> dependent on the actual distribution of size classes.

I was aware this might be controversial, and this patch is a large
part of the reason why this series is an RFC.

> In practice, we can have more than 250 size classes, and I'm not sure
> how often we would have meaningful opportunities for batching. If
> the objects in a batch are spread across many different size classes,
> we might end up hurting performance due to the sorting overhead.

The sorting overhead wasn't too large in my measurements, but I
admittedly didn't measure the worst case where every single object is
in a different class.

> Besides the approach you've implemented here, we also discussed a
> mechanism similar to the lock batching we do in the LRU code:
>
> /* Don't lock again iff folio's lruvec locked */
> static inline void folio_lruvec_relock_irqsave(const struct folio *folio,
> struct lruvec **lruvecp, unsigned long *flags)
> {
>       if (*lruvecp) {
>             if (folio_matches_lruvec(folio, *lruvecp))
>                  return;
>
>        lruvec_unlock_irqrestore(*lruvecp, *flags);
>       }
>
>       *lruvecp = folio_lruvec_lock_irqsave(folio, flags);
> }
>
> But I wasn't convinced that this would be worthwhile either. For
> LRU batching, we tend to have good locality, so consecutive folios
> in a batch are likely to belong to the same lruvec. For zsmalloc
> objects, however, we don't have much empirical evidence that
> consecutive objects tend to belong to the same size class.

Yeah I reached the same conclusion. Without sorting, I don't think
holding the lock for consecutive objects makes a lot of sense tbh.

> That said, I'd be happy to see performance data from real-world
> workloads demonstrating the benefits of this optimization.

Unfortunately, I don't have any, and I don't think I can easily
collect them. This wasn't motivated by a performance issue in our
fleet, but rather while doing some performance measurements on
batching the store path I noticed that there's room for improvement on
the freeing path. If people don't think this is worth it I will
happily drop the class->lock optimization, or even all the zsmalloc
stuff.

If people are interested in testing this to check if it actually
matters in real-world workloads, that would be great of course :)

> It would be interesting to see how many distinct size classes we
> typically have in a batch of 32 objects in real-world workloads.

Would that be something that can easily be collected on Android by any chance?

>
> > ---
> >  mm/zsmalloc.c | 128 +++++++++++++++++++++++++++++++++++++++++---------
> >  1 file changed, 105 insertions(+), 23 deletions(-)
> >
>
> Thanks,
> Barry

