Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9182A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR5ygCVC
Received: by kanga.kvack.org (Postfix)
	id E17446B00EF; Tue,  8 Dec 2026 16:07:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEEB36B05B0; Tue,  8 Dec 2026 16:07:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2BE66B05B1; Tue,  8 Dec 2026 16:07:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6321F6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:07:49 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E7EB6120208
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:07:48 +0000 (UTC)
X-FDA: 85522052616.22.D2E8C4B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4A6ED1A0017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:07:47 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RR5ygCVC;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764067;
	b=AZhHd73ScEubJao5Ke5HyIe/0bLgeF32gFlSblfepBv3KlF9T7bwGzgRa3E2AzqcIRzyVr
	y0GBU1iucEAz09/FSXFUN3wSM4Vf+cCxt3Qb27nLNmvSCML++jsZdcVk5ZIQlhZtixam/o
	7blFLoB46DthdH+dGJEDStNE8546mJU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764067;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g1shBmwuiec1unyXknur0spNTqlvsagCtglVOC4A1zw=;
	b=uIPZ5pKM63yEI8g0Hx1ON+oVxVwFWM0rHFwzEtzH2xsLLUq5sEXkuSzimVUYAeCGCAGs06
	fPQZ5nzUgHcrswH7DsxIWxqIzlGTPJHIDOngIfovbDH4+9kSqDaoRkF4vANhsEH/4Tevs/
	Yc1qpPlMd7pyqZenL18K2DHxWiQtwnU=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RR5ygCVC;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 980C6441BC;
	Tue,  8 Dec 2026 21:07:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54171F0092B;
	Tue,  8 Dec 2026 21:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764065;
	bh=g1shBmwuiec1unyXknur0spNTqlvsagCtglVOC4A1zw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RR5ygCVCOVFCOyqxihpU+UBqfJOgi85/N5UjQgIDlfQIGoRqDgmQEJfLYNEN02qOa
	 ZH/vVmVHKP4755OXpn+tM8gnS7nFJ7ukEvhsbXhE3mi+CcyMsnZHv0HB8kuNOeWiKw
	 t5GQRaWDl2wihxY2+vzvzy5iDpfdQxktsE+YiDN0GtwBSCqLNDoBLFZtcT/uPr/pK6
	 KI1tq6EaIJ4tErrmKMaL9PE7L6Xj1M1JKrdCRvUjhGvH5AbMl+4+9/QDpi4d9p5IIj
	 dztMBToeAmDxrSA3jrOrXkTbcm+mbkvHhqWzxN7x6dMRBVpLzKhp9oq/1RfOSR1EHX
	 p8SnfvPV+BUpg==
Message-ID: <sashiko-outbox-257474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, linux-mm@kvack.org
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>
References: <20261207210723.703678-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:07:44 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 4A6ED1A0017
X-Stat-Signature: jket4nsf3wk4bn768r9xd4e93yftcujd
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796764067-181701
X-HE-Meta: U2FsdGVkX1+ul64xxZKW6PgJWippopdz0dJkG9y6lSolnwbrIvyjvv42VJ3HcVF5oby1etZfCAWxRtXrBhqlP1fjcUvNsM/dcwCdoekbksKMImSmpdpLSTPUTJDuFAQgZ4aTvttnZCWIS1POnCabJGgcR5wX3XBVXT6ZuROQDAZlEwP/g8XpgsKXKT39GIG5ab5Apv8RyUFadpiqulpO3+ZofLZLt83lh3Swhoin6iGpyVep3a7i4bVj6sLSsSKuDmv+slgZxMGCke+qvqI4Tm4qS3780ZRDnLKzYWJVn7ssaUIMOIVR9oJ1gNXLRYvH4JhdTKq6SnfrRqmD2ofBaNkzuJdfyi7xbY5qadzYwqSU1iomPZJUFV8sRxfE64NRbnHQ/rElviafse2ADnZ5tMx1DXyMd20eIrGHUUDpVr3FiaHb0uwIUbzjM++9G9QjkeeLghFLHC1UMKbQ3fdf4Q0QflsmLth7KhTevOEWKvW8Zvi607KZz9sTnuR746xzHwVZJOW4StBwtcDv2hBOOm0Mm7PjXJS6YQQ+l/khQZ+zy87TYLIstAYWlVjfkgYe3GLOGG+WbU07AcFQ2lb0efVJfSNuIm7phI5k3kVQK/+edGhjtlgbyxNwWJrTC3NxqEifp4Wx2elh4tdaR/ZHXlxVnNlJSrK4WJQmZ/U4Ztue3ZeZELbZCsPrquwp8AASysqNjvYzuKBnUkrTlj73wHSfbh/UdUmRT19tbTp3BP1W1jAki8yf0fX6EXhFIscXEq6mGeEXf/Q4uk7xF/yOh7VD6O6xeDGn+JQaib/sjnr3Ufd5j3ggmp7IW9ea6EYomC1XZ28K7aw823C2I6Sa0ALjJFOhwtp3gaQX66NbjoJWsWtSfFIqOFzYWTkoeLyPeNsb99eRzbFoqov13r0qcBmFV6SRAxm4uLOe8qHbNmMkA9UJxe/pAEeLqaoES2XUCHXgPDB2SA/wHjI/EGh
 aO8Rjabb
 xo3oVO1gL1VSx8bk/I5S1KtBuBt16er0/FZYUfpoZLxG6Q3w1FlTREduOifp3FCM7xxPiyW4UMrF1jCnkpoQKfOMAUD8hMUP/lRCDqESle9AjPfVLya0XyojVI8iJ28d1dkQDkxliXXnMPMy1oUSCcZdI+B8lQc904bMq7B2PW3lThbw56DBpWC0IRXu7kwvaZ7pS4zT7B+aRJ25xVKsvmfNaoRHL46EvA2pcrbtyifaOS36zaRwGZjZ6FgpnqNWYf7aITw1pJTPlYSICvvXvm3KRY4lOJylU5mI+RGWdxSkEcVSqj9xfBqFdzHeIlpgRhJUZXyA2nJLs5CfAQtqBipaBtwDzxvV4WlelhmlTGg8AG5t+p2+I/mf6n58R+gV/31rIk2mXkL2hdBkSMoVYkfxBZB43qGJP2ytL4TeSdNTW/So42J60p3xVDVlnE9JHEvKkk0Z4klAahSJLegoNvgQoRYmvFW4ZXO/x63NduTUVrwVy2c5ePVOj0VawT486TUqzD0AA7gPrf3pknN3KO3lf1iJZs30dXbonaD2StLZLNsLza4yoh896rsQv0oe6TUHxX6aggwcsf/mRfahQaJzMuXuvqECstNfq31RMYqzX8eGjRDlE7/+CEv3++7jINDR7vBkbhzBKgR1nGCJgzkG02iTRJfZeQpKH1Z89ejfclM9VyHEn0OL9A4zeTe5ISXSlLIapCrMtg0BlyAgoFsmAWOvxdH5yjamGNf3nLol5ggxU4nbmqts3FQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm, swap: missing Signed-off-by trailer in commit message
- [Medium] mm: swap_prefer_free_cluster() applies zswap policy to
  hibernation slots
- [Low] mm, swap: missing Fixes trailer for commit 2ec6ad932675
--

commit c186fcf137577ffe82be38279327696f382f04d7
Author: Usama Arif <usama.arif@linux.dev>

> mm, swap: prefer nonfull clusters when zswap is enabled
>
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
>
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.
>
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
>
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.

[Severity: High]
The commit message is missing a Signed-off-by trailer.

[Severity: Low]
This fixes a metadata growth regression introduced by commit 2ec6ad932675
("mm, swap: only prefer nonfull clusters on synchronous devices").  Should
this include:

  Fixes: 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on synchrono=
us devices")

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..5688241065cfd 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct s=
wap_info_struct *si,
> =20
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, =
to
> - * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * spread out the writes, or if swapout writes directly to an asynchrono=
us
> + * backing device, to keep the slots of a swapout batch contiguous so th=
at its
> + * writes can be merged.  When zswap is enabled, swapout stores pages in=
 memory
> + * rather than submitting contiguous device writes, so reuse nonfull clu=
sters
> + * first to avoid fragmenting swap tables and zswap XArray nodes across =
the
> + * entire swapfile.
>   */
>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>  {
> -	return (si->flags & SWP_PAGE_DISCARD) ||
> -	       !(si->flags & SWP_SYNCHRONOUS_IO);
> +	if (si->flags & SWP_PAGE_DISCARD)
> +		return true;
> +	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> +		return false;
> +	return true;
>  }

[Severity: Medium]
Should swap_prefer_free_cluster() apply the zswap policy to hibernation
slot allocations?

swap_alloc_hibernation_slot() calls cluster_alloc_swap_entry(si, NULL).
Unlike regular swapout, hibernation bypasses zswap and writes directly to
the backing device via swap_write_page(), then reads those offsets back on
resume.

When zswap is enabled on an asynchronous non-discard swap device with
entries on nonfull_clusters[0], draining nonfull clusters first scatters
the hibernation image across non-contiguous holes, defeating bio merging
and preventing extent merging in swsusp_extents_insert().

Checking folio !=3D NULL before applying zswap_is_enabled() would keep
free-cluster preference for hibernation allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207210723.7036=
78-1-usama.arif@linux.dev?part=3D1

