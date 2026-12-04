Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CA49606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp6zPYWG
Received: by kanga.kvack.org (Postfix)
	id 6CB046B05BD; Fri,  4 Dec 2026 11:48:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67BD76B05BE; Fri,  4 Dec 2026 11:48:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B96C6B05BF; Fri,  4 Dec 2026 11:48:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 24BE26B05BD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:48:25 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5E0041604FA
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:48:25 +0000 (UTC)
X-FDA: 85506883770.09.980071B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id AC0EC40013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:48:23 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lp6zPYWG;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796402903;
	b=5ZCE6sWy1eUOhFA/B7gnJezQdv+yktv45u8tJMHdxCiSIlYw86LiW+Gz55XfEPiTZk9FM7
	94UdNA6+mvd4OMRPMTn7ox4IXHJq7sJsn6c5EK9IsPR+vhDVDOORJLxXIaVjtuPVygSjcX
	Hmx9/08UGWuueJMaD8mOB8XJmPEUu40=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796402903;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bH00wrijM3zBVHunfinaG3MfshxbXk2D5KJjG8EafAs=;
	b=Wgj5K6s3yC3GP6OjSdkfY9eGCaD0107apZ4LwSfzp8MmEP4j4QU1PpsIAVuKclkywMNn5t
	usYNWRpFmVoMV8tWESHagr3iQ/aHei5PHxLdfmJzoVTlu3Blv/Hpth6fkNXYQFdBWqhvGd
	HP6ZZEflmJsNqm0YoK4wvSKZztpxHQc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lp6zPYWG;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F337F44161;
	Fri,  4 Dec 2026 16:48:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DCD1F00A10;
	Fri,  4 Dec 2026 16:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402902;
	bh=bH00wrijM3zBVHunfinaG3MfshxbXk2D5KJjG8EafAs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lp6zPYWGUQXKrDhlv9SL2TG70IGgLZ7J43Ead6GDTOQBmDriuSwBi4Lz2pr9pPUcf
	 G/qS4fTd2TR4XEFduEFdKolZGox8eeJx7BNadn+DNCZ588893Jkwxvw5nqjCsFWLzQ
	 2i+0Op1ogMizhTPk72ES2GfZdJzVlr11iyNs9FRifK9eMrd5UAabjlWU6SmNcngap9
	 v208ln3W3ZZFf47ZMQDhqwYDBaTiutQDJ262Dh3jaiZGp/4SpngI6tFNMEXH7y5EvC
	 iIro5+6KSeMZZn5by/3WrAxLQ2HsId4dwuNWPTlY3tZPOWnmLvt6Sco6gju882b9gD
	 mjhkOmdW8BSmA==
Message-ID: <sashiko-outbox-250226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 08/14] mm, swap: require zswap for xswap devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baoquan He" <baoquan.he@linux.dev>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, david@kernel.org, corbet@lwn.net, chrisl@kernel.org, kasong@tencent.com, urezki@gmail.com, hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, baohua@kernel.org, youngjun.park@lge.com, kunwu.chan@gmail.com, klarasmodin@gmail.com, "Baoquan
 He" <hebaoquan@kylinos.cn>
In-Reply-To: <20261203164336.864691-9-baoquan.he@linux.dev>
References: <20261203164336.864691-1-baoquan.he@linux.dev>
 <20261203164336.864691-9-baoquan.he@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:48:21 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AC0EC40013
X-Rspam-User:
X-Stat-Signature: mcz91bdn6miwx5q1u6tino3aucrz9p6u
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796402903-380920
X-HE-Meta: U2FsdGVkX18PCh+UkhntjdTRXfDqiRjyUBxX6FBnd22mSWZUHqS3jU8XrhudTVHOBaQzcFvWDGcP5eQIjDq0JPg3jlEwLNoK2w1CkiUKQqGHN+RX8ek7XYcNt0G8XLWx51mO35QdU4Vy4eNFEOZg02BNrAkZ18DjbHj7v/xUSYytg1WH4TFQUjgufPJOI1ozoTMtP6uLpnG6W7tlkRq3IvMyaSza2hVZRNzResvxNBN/bI24GPaTFYn+raghxMvzNe25tsOdbYsE84Wnwn6EAzlzU2Eev2mMeg8BqExXS/S9PpVCx/YAB6IytTqwuNUECOO7A4KJegAc4WClGumeLKIMf8b8qVctOxZt3BKrS2KCXcwCNO4V9BooX+cd/bNSiYosdjjSgqjAveGIOf3QliHKBYtXfRwMaBVVb2vFrSmlGla7NA/Y1SjKgoS6f+/OILUOkJTcNT3Ur2vfqErnLzZGwwIvNWZLTzp9+V+/0gwZ1nieEV/ynHfihOfwt0imXCqCIHJ1gDdP66978Kbr6dNExyPJzbazsMjBArgQzDymqX23jEG5PY/vDoh/ZXEdWg+J9YDd2lWsTDDkqtqBbw9sxI5icyP2bAyWoO45MOvytDpYWSYL/eA3K6pVISJpcW4lFvLinHHWkUvfm7vWPw6NUGYOcYrtxF5s663lgUA1/W3znQqGy1xxhkIxrZVPEzrzcoIwMuem3sQ3WGtLyreqVE2RTyGU4p8/if1M98s3/0psOvj60o4RvaqzVcxvTSQmo5ecpycbpOyhY2EmrTh8jan0tftCWfOKSwW+MJTiV8ZhcJ1PipCdjUnSeY81ezkqDJmI8vPTVTN1VdloSbAK+3+dX68u8aMVbCDwzK8J6VWFrNwaMKLMBvjGDMgaHzmNJUCxHoBwfztAR3SeR9ixAwK57IRI1koRtJdtlgQZK+O2gTJ9oOhmflSfgB+kyioz0gEApDbcPyGrgom
 j8pCkmjf
 Yt7+uJs09rOK+Dzl2bEkCnhUFZYU5hGZYKF5EJFRKhCqdDaVCojDGmriBgAuKcRxk5Rx686i+DmkI8HMFoNV81qWaD0/BBq6VqjZ+McNgCsr9LqhpZTwn5nKAJPn7FgrLtPex9lMxyhFY6leXfkpumeVw3RWT0yEw/JDNJF0XZaVZaKDmAD95jejOZ5mOwz+YenUEDHWbNFOc5o2APxZR5lpkKJAlHR6Kkz5KAiWoBDkA8Mxk3WFmrBBA/+vxH5TuTp82lwFRwoRKSpHRP6IVrE83HwE+ENFQanmLJt0KD92k4uPBu9wx8/+A0dI5vujOnsAwqQFA+MjEJ6D8tQ+XiJIDsK9RlWzBVifqnfW3dGM4DbW4dyEn1vVLjlZ8ldypJw6YKicSDPWAkztphVcL7dbZwzjfRKZnhPIl47SWqPSIxRf58eXdNTBtjR+EPI3LpXR+xDyePxCt9SBlql1+0OJ2GLOURkpx5wpVqDt+bzTcPedvO02T61EWly7Igxtqbw1nSw+hY2lGp/jItbgm3jdVtY9LjMVTulQJc0uBMiPR0MQj6s1wyJ32At7faAThhpLbwdPntUOIJgAZyKxtoMtASJ6sUS+ZCmUg45XBw1wtHdft72N2KMmwkBEql9fORPVbgC5P9ofKGJEdwEfB91UMQQDgBsvrK5G3+ikyVuO98qQkItOu0wWB9UceBNgFMZBgBETyspWv+K+tHPY/ng1CgmaKLLX4RKXbymde+7bow+b5x2Do/+k0OzvSWvMzxyiRcPBJczq416xQ7VSquKZeQ2jm8sMZW6Qj18pq6Wh5BTg5cCa4VjW2HisQbg2oXhvTHcA8UKca3aOtM2gAiXXmX/kwOUha7jYqDW/CVDyEp4U=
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
- [Medium] mm: xswap_create() zswap check races and allows runtime zswap
  disablement
--

commit 23d5b372a16f8090564baf7fd99d6589959b354c
Author: Baoquan He <hebaoquan@kylinos.cn>

mm, swap: require zswap for xswap devices

This commit checks zswap_is_enabled() in xswap_create() and returns
-EOPNOTSUPP when zswap is not enabled.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 1f319e365b68e..ba899e349e992 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -4089,6 +4089,10 @@ static int xswap_create(int prio)
>  	unsigned int type;
>  	int error;
> =20
> +	/* xswap has no backing store, it relies on zswap. */
> +	if (!zswap_is_enabled())
> +		return -EOPNOTSUPP;
> +
>  	mutex_lock(&xswap_ctl_lock);
> =20
>  	spin_lock(&swap_lock);

[Severity: Medium]
Can zswap still be disabled via /sys/module/zswap/parameters/enabled
either concurrently with xswap_create() or after the xswap device is
active?

zswap_is_enabled() performs a plain unlocked read of zswap_enabled and
shares no lock with zswap_enabled_param_set(), which updates
zswap_enabled under zswap_init_lock and does not check for active xswap
devices:

CPU0                              CPU1
xswap_create()
  zswap_is_enabled() -> true
                                  zswap_enabled_param_set()
                                    zswap_enabled =3D false
  enable_swap_info(si)  <-- active xswap with zswap disabled

Once zswap_enabled is false with an active xswap device,
folio_alloc_swap() keeps allocating xswap slots, zswap_store() rejects
them, and swap_writeout() returns AOP_WRITEPAGE_ACTIVATE, keeping dirty
folios in memory while consuming xswap slots and starving backing swap.

Also, because this check runs before xswap_ctl_lock and the existing
xswap device scan, a duplicate swapon of xswap after zswap is disabled
returns -EOPNOTSUPP instead of -EBUSY.

Should xswap creation and teardown synchronize with
zswap_enabled_param_set() to reject disabling zswap with -EBUSY while an
xswap device is active, or should swap allocation skip xswap devices when
zswap is disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203164336.8646=
91-1-baoquan.he@linux.dev?part=3D8

