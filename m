Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2E2F606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4T0bHV7
Received: by kanga.kvack.org (Postfix)
	id B511A6B05B4; Mon, 30 Nov 2026 10:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B26806B05B6; Mon, 30 Nov 2026 10:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F0C66B05B7; Mon, 30 Nov 2026 10:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C95A6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:09:45 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9F7BFA72E5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:09:44 +0000 (UTC)
X-FDA: 85492119888.05.D4CC94E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id E43F480015
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:09:42 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T4T0bHV7;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796051383;
	b=mJ13SSAk73a0qXeAXU0L02xi4m+KcIwxxXy1ZSWMDuy2oVIHze8p4k3jNljExZ9uAKERoN
	uqJKKY295N76qwHPGFKsqlLE9wyBIXh56y6Ixs++RN0i/q7spQ6W49/vfbH4Fg7y25qGis
	diCNyKepik+oKdX1XQZ+mDZTFhTuRjk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796051383;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IvOy3IcsJ+062ja7vxWRvOX7HQM79ZxC7CPoUuCCjL0=;
	b=R0sTC5sfFaYfiEfzatksteKHt8/qv68OO41y2xE+UzDNtPcO9oJMXfCEvJCKEXHvZMmswT
	BghhE+C9v/b9fxDTbsEu/RMPITGyMKTysun3od31KmWh+5F/xKKZZj45fjhEwTfvnrhjyU
	u/f4hNiwmF+DpS6kuhbxWWzClauA4UQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=T4T0bHV7;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DAE640126;
	Mon, 30 Nov 2026 15:09:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2581F0089B;
	Mon, 30 Nov 2026 15:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051381;
	bh=IvOy3IcsJ+062ja7vxWRvOX7HQM79ZxC7CPoUuCCjL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T4T0bHV7TJbfxn7qCgyemGZw4ppA3EymiDRXYLXzsbCjn6vthuNVuumBn6Gfw3Der
	 22emhjILCXlIQ4vIyVorXHJmxQBmGABKJs4ZyY3p7U43zEDxmFuGXgBUYT4LKyAFFb
	 6ESs0UuYsReXBvLPA7rn83YXtL//mwWf20iIbMG47AfiWaYvXJhYk9ml3PjAfNtpez
	 l+9ZKj7vAbPePzpVQV0Uf4oyz8/vsQR1Mbr30xW/OnQ00SlEoaumu3Y44a5vA4rGR4
	 GKKvGvO3/fIQqcI5ocmmW2lpw0E0+QnMgqc+AvpXQYRa7bosR9rAkWQNRdiQzKLtIl
	 lWZgTJcCEpCwA==
Message-ID: <sashiko-outbox-241465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/14] mm, swap: create the xswap device from
 swapon(2)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baoquan He" <baoquan.he@linux.dev>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, david@kernel.org, chrisl@kernel.org, kasong@tencent.com, urezki@gmail.com, hannes@cmpxchg.org, corbet@lwn.net, nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com, shikemeng@huaweicloud.com, yosry@kernel.org, chengming.zhou@linux.dev, kunwu.chan@gmail.com, klarasmodin@gmail.com, "Baoquan
 He" <hebaoquan@kylinos.cn>
In-Reply-To: <20261129150755.191662-7-baoquan.he@linux.dev>
References: <20261129150755.191662-1-baoquan.he@linux.dev>
 <20261129150755.191662-7-baoquan.he@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 15:09:40 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: E43F480015
X-Stat-Signature: kzm5bpoaoydrthputtpuzxigzoenqf13
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796051382-663970
X-HE-Meta: U2FsdGVkX1+C/x30oWM2RY5s6ZV7BjvsTzE8tiVB/TwkVVQLYk7aLjnsiH4r3VRVKxxL5EHkdUW1wNPjGrCh3g2Y5ep6RvHhrVzEtUPkMkubUwIyW8O3V4dybsjXu5xChBsJnzXFVCCYyPo9qWPJ+uAXils5f5ZfeZ0PHBeqKmLYHPKuw5o435fRNfLp5QeaqFHwwOb8X38gCZ+/tWMUzwtDFVPjfcwuIT3sF9MZhscQy1SZ8ieRHD7UO70XGKGeBFRbizvJpl1ELWS4heP6yrCRzyPLoJsq7GZxYN0Qswb6FiQCOjhHb7bsvOYlni1aKv2Leq4KxNlrjUDN8uoLjb8GgEpG9/s0/ZuyH1cQLeIAXmQig9+pbvn+t5ZchFtb1hyrzd5GRukbXmnxDqdpgXsT23UjON0izKC3sjKVw23xokV3355Gnz684E7iCQr+t+OuKi0kf8rbUerjEMHQLKsSJZgV0p1fMy59v18hwoQVr/a8qwGSuN40167kO1UvkXQqyKQzH2vVT0cFRjU+zuPj7IF01CU4TmZb7YWGlaj8uYJvq8uS/cxc2cwPzCpuq+M4jW9Eu2Pu8RERBu56lY/6wsj+zcFF6h5f0TO6hxagvIgodUUTX8JeoNzX37ydVoVchUTJRh2e5dqWze4BCNy740XnC5qXCsfTQS0cM2Xg+x5jrSpv+T4gmz+hwV2raf3ZDcPOuw9IVJi9C8Xbf4Zlu+HpTvsHD/enNyVY9Z+cspD6F4IqqKaibZcFtQ5afLPGipgAlmlESuQaaErFff4HG2rlphM+NX8arUI1mzGDmtH+Av6svdWVDfZsbMQtTLm0xr3T5jTweq/eTmON7miOu2uM/iHjvO7sojdvwBZIVXYG9hkMBBFxKk8tZGxCfjiGW7gZpcXFlXGiM/KA07TuevyBLPvhxo1Ebru5crS1GDPT0RxQgkAo3NT5nIO7kZuW8c2lXNvuXpO+GwK
 nRJ1KEwj
 KUfKnHvc0LHuCnPKWG7x0ye7dHLGB0qafrhG/MGDzj2dN7en7gup6hFvz1RoxNHpe1Gk/tZ15vKx4ifMbk+ygYEM8XhsPViHWbbS0D+DTgbAEz120vSeQZTZ2CIw3AOAUNFA5qvcFg3XhgCoHxwZyxufeAqK+/CFqg0AIOHpXAX6O+zBSUEzxyBma60WbLOm1W7TboCxUhuvAPm/4q6axmWBaOwyqDPThYxe7qZn2+NxrR2256Rb6A4LxgLjCib2+tCN1xiZcz1JgE9fd30wuJxXixOHqvnirLJle1PiUkRGfB8+W0EIeGOWWR4m1PLgpY7wHn2m1itWgKF388ikthrAcSmsgYsYQg5UBgyxClf99L1VCW5FQPBOHpqlkrk+SxL71mrC7w16mDohR34MqYHoHE9xTfoJ22usosyNjkFvmRMWjF1DyTf988sYpoSfDTdv8c5F3jGrz/eFX6ey/S6NX3IkNR3iM4JW85XNhKAA1pg++bFDJQbAoYisxVtn9yOyoBaJdIUcNzkrWyRYKKCtocHObh8MG1Me/FBx9bdNmeGoGpwsTwUVJVDq9sojT8VlX/5f1uCAnOGtHvrmpVWfOYmo4+53nrG76Xiv6hEbHs3G9ihnE6pILNyw0bWClV/qvoUqyX9Er2H6jkQSbzVEOPZFdNuGvQcCmRa4eQLVg+TspLGGmwr8cbmnk7TTgM4SRFYMsJKID+3CJTpQQh8L/LQEOwCPVDuPpjV2z1hUazZVtwpRBARzTBwOHlQMQnilowBb3FXcNb923Ai/E9aU3CfwIHypddPGXg5tWqI1Lr0WjzCUpumZAnglPspseclh8jwvlL0H+kyN+mGjDL0eGdKK5497Xhn3GzPHxO5ClyL8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm, swap: xswap_create() breaks large-folio swapout by
  omitting SWP_BLKDEV
--

commit 282f185a2ad0b754fef5ebdb7c9c3e00cfa24f2b
Author: Baoquan He <hebaoquan@kylinos.cn>

mm, swap: create the xswap device from swapon(2)

This commit adds support for activating a file-less xswap device via
swapon("xswap", ...), sized at twice RAM with lazily mapped clusters.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 912cfa68ba01a..4e598ab8da656 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -3985,6 +4021,117 @@ static int setup_swap_clusters_info(struct swap_i=
nfo_struct *si,
>  	return err;
>  }
> =20
> +#ifdef CONFIG_XSWAP
> +/*
> + * Create the file-less xswap device, sized at twice RAM.  Called from
> + * swapon(2) with SWAP_FLAG_XSWAP; there is at most one device per syste=
m.
> + */
> +static int xswap_create(int prio)
> +{
> +	struct swap_info_struct *si;
> +	unsigned long ram, maxpages;
> +	unsigned int type;
> +	int error;
> +
> +	mutex_lock(&xswap_ctl_lock);
> +
> +	spin_lock(&swap_lock);
> +	for (type =3D 0; type < nr_swapfiles; type++) {
> +		struct swap_info_struct *q =3D swap_info[type];
> +
> +		if (q && (q->flags & SWP_XSWAP)) {
> +			spin_unlock(&swap_lock);
> +			error =3D -EBUSY;
> +			goto out;
> +		}
> +	}
> +	spin_unlock(&swap_lock);
> +
> +	si =3D alloc_swap_info();
> +	if (IS_ERR(si)) {
> +		error =3D PTR_ERR(si);
> +		goto out;
> +	}
> +
> +	INIT_WORK(&si->discard_work, swap_discard_work);
> +	INIT_WORK(&si->reclaim_work, swap_reclaim_work);
> +
> +	ram =3D totalram_pages();
> +	maxpages =3D min_t(unsigned long, ram * 2, swapfile_maximum_size);
> +	/* A cluster index is an unsigned int, so cap the cluster count. */
> +	if (maxpages / SWAPFILE_CLUSTER > UINT_MAX)
> +		maxpages =3D (unsigned long)UINT_MAX * SWAPFILE_CLUSTER;
> +	/* Cluster-aligned, so no cluster holds a slot past si->max. */
> +	if (maxpages > SWAPFILE_CLUSTER)
> +		maxpages =3D rounddown(maxpages, SWAPFILE_CLUSTER);
> +	if (maxpages < 2)
> +		maxpages =3D 2;
> +
> +	si->bdev =3D NULL;
> +	si->swap_file =3D NULL;
> +	si->flags |=3D SWP_XSWAP | SWP_SOLIDSTATE;

[Severity: Medium]
Does leaving SWP_BLKDEV unset on the xswap device break large-folio
swapout across the system once xswap is activated?

cluster_alloc_swap_entry() rejects order > 0 allocations unless
SWP_BLKDEV is set:

mm/swapfile.c:cluster_alloc_swap_entry() {
    ...
	if (order && !(si->flags & SWP_BLKDEV))
		return 0;
    ...
}

Because xswap defaults to DEF_XSWAP_PRIO (0x7fff), it sits at the head of
swap_avail_head.  When swap_alloc_slow() tries the xswap device first for
a large folio, cluster_alloc_swap_entry() fails and swap_alloc_slow()
immediately returns on folio_test_large(folio) without trying any
lower-priority SWP_BLKDEV devices:

mm/swapfile.c:swap_alloc_slow() {
    ...
		if (get_swap_device_info(si)) {
			cluster_alloc_swap_entry(si, folio);
			put_swap_device(si);
			if (folio_test_swapcache(folio))
				return;
			if (folio_test_large(folio))
				return;
		}
    ...
}

As a result, folio_alloc_swap() fails with -E2BIG for every large folio,
forcing reclaim to split all large folios into order-0 pages on swapout.
Should cluster_alloc_swap_entry() also allow SWP_XSWAP (e.g. checking
!(si->flags & (SWP_BLKDEV | SWP_XSWAP)))?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129150755.1916=
62-1-baoquan.he@linux.dev?part=3D6

