Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5A2D606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 12:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsZWYpdr
Received: by kanga.kvack.org (Postfix)
	id 8EEAC6B05B4; Wed, 23 Dec 2026 07:12:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 878816B05B5; Wed, 23 Dec 2026 07:12:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7196E6B05B6; Wed, 23 Dec 2026 07:12:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CE5EC6B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:12:11 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5C9DA1C577E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:12:11 +0000 (UTC)
X-FDA: 85575134862.30.F65E451
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id 9F736A0010
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:12:09 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RsZWYpdr;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798027929;
	b=sZUbqZDIzuVXgei2sPyEn8GnWO9ZmT643yUmrYvYT5fzfiKOWMq3vZK1c6LZ+gJS0caL3o
	1vUD3XAQC98w/M5hzQncS+ctrfK/0H/bjH5WD+V/BoTeXWa/ZNSzmWkwuOVmb9Ti5dO2GI
	Px+L4ygg58qNFVuDMryRq5Sje720y18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798027929;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eSIqkY8ZcWWAXIn3u6RFObrnrO+N6f6829UsR/cB/xU=;
	b=1hJP6gOFMd/Z+w9qa1C5uVl3o58134KKePU9/ODisZ87lScINeptPN+yvLOMW+HuXzO8FF
	p3jjzgeek03e7rIuVUWCzaL5NazkCguCgYAklKBoGIUAOBm+2qOMaCnM8kh5mHfKujejRt
	w6WWcEk3k8T8fYzfHtDRbBq2OoBfnEk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RsZWYpdr;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EED5741FDF;
	Wed, 23 Dec 2026 12:12:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E0C1F000D9;
	Wed, 23 Dec 2026 12:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027928;
	bh=eSIqkY8ZcWWAXIn3u6RFObrnrO+N6f6829UsR/cB/xU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RsZWYpdrhERkBxT4Ij4FPtKilxw90nP+5RbqXuNKL1jI4HhYJnI9Ml3d2w8HxNg5o
	 M5biCpv7xu2bQed5KIFRrlb+LD6qnTOUAkua7Dxgq+sRA0LrC7gn9WwfX92+FwQoSD
	 L6u6iUQnwL6n7V3xk3DNSGb3U4yhWKjkawtbjmWjob0xB3HmK34+TN4JWIrRxSGQTM
	 WRZ/dLP6831/pBUWcMqaGSyGsNmfSE4v3p4niBcHn53YdzF8mBYmf4gzZZI3D74MJI
	 V3lYPH+S16elYHDMNF+7xmLV9msqyb+K/sEfm/4lJw5t8NiChqEUo6/Ek57iBsIRwk
	 0TPSD8mxuAyPw==
Message-ID: <sashiko-outbox-286065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] mm/swap: skip non-persistent block devices for
 hibernation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianyue Wu" <wujianyue000@gmail.com>, "Jens Axboe" <axboe@kernel.dk>, "Minchan
 Kim" <minchan@kernel.org>, "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>
Cc: "Nhat Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Youngjun Park" <youngjun.park@lge.com>, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Pavel Machek" <pavel@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261222121146.209419-3-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
 <20261222121146.209419-3-wujianyue000@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:12:07 +0000
X-Stat-Signature: iz88nb8si7kc5uoq8giwpkbcf1y3cu7u
X-Rspam-User:
X-Rspamd-Queue-Id: 9F736A0010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798027929-715150
X-HE-Meta: U2FsdGVkX1+nnUGnoJgL7nh4ZjxrvO61hRxHVlNDyjCTFD1EhEb4CVPQydYVbf5lRgKX7lfkkovSp9S+jyK70yBuMQPgbHMMV5Ajc7yUlH4ipb6d/UcJ4CErD1Zo1WwqmEsmhJAPCS3RiEmrBpLgaA1Fa8PT4rMUQ9zBmuT65AvwRpPEzNNxb7ITZAw2dXzYGLMJ+3HJKneSlG2+1fnKymAtgqVNH4OWH9okFdnfD5ktJlx7/8PHeP7pHJ1ri69nXzdZEhUeNPuleUOtw07cZ8+5V+xB10KL1aDVPlWey+FXbnIGipnA9oh0o1EO0SIT6y2iLa/BxwEaYy6Og64rHwmWSYWJYsZ2BZDulnxE6Ua+iyDys0/0vWQrU2TyIkC4+CG7JSQPlxo3HozapXHOjJvral+LSpwjJbdkA7Nt+GGx/MJHWIPvftK2GiFDUdr0KkwtuVvddQ/aIZn/8VOv/TC0CUAOET/nUhB+xpnUWnFke1UzOS1k+usixSFyOWRUTaJyel4/ie4EsB7Bp6YCp2z+L+tWki8lM6XYvfJd5CvcwKsFvqrEUFSLj7GG1N0aYMFTHAk5VHynk8Ss/im0USqSzJfOyi3TNsnpBQL9w7QZRAf8e0eRUcTX4ZBNq/0WdCPc6g144F3+MqoZB1avmvouqW7ETru4j3vrYwSDtITkqS5WJJ9SYxYZ1uErTZO723mVPXzvvRWf98vXzfPgFyMX/5xRZ60Ti8vv4BkE6QB2PkzarX1cuYYfEb50pElVfnbt68XymNpNWbht1TsBaW77r8OI9gUnuAKp7U03H9M2lWx1/05aJhHpqypWiOJQ+fUKUy0CcfFqYoAsX1vJUNpxbLL1kf0CZmSSsu3zwhub4OFmB8TDOxVmuoB+adLmXEZViSCJjX8LfLmrSD2Ii7YZBCZ47VIkR9cG5uWscd7xLtNS29bEzezzlF7Un488SeUJiBKoN/ZJq3xYMTU
 CMuafeqc
 g2IhfVpHxP/J1T0yM893zV5COCoMJeg7yO348GtfZeOrXJseZYIje3LQ6h1Aw2Ki3b2Zfcq0Nk6XqOyPpI7azwwdP7KbZZPxx5aSpAGgojecxYmOkflGxfKS2DnqaVVZZOyPrMcyXyygUGBNuB8hOUSBxkIc0Oh6r3jyUNYczTKAmx1vrqEsQsWRvP9vwl2isoYEIEv50VQeZwTt28dZAaTBunzGHIPuuefD4hvZf0o3Y8/bfH8vM0Qo8ib+cQf0UACpbEMiw3gorzBwO8ez7y8VOq4e3+BtvOP4Y/1leEVb+XQXs3vWhQrKHZxVEPot+Nl0ooWOZ779n0OslqbyDm0ZOacP7DdhdX5cIL4cM3w953nDUbqXRM4p+x1aGxv6sv7cEnEjDhgc9sxRrQHNXhiqPxjEKcL58BKpsWPd/ELiCaRuMuFwj6zZDvnJyaqZrIizNq0WYtYXstI6RDg2JnziUH0D7G8FjSo8UUl2kd0d2kGvPz19HTZnxxENeb0vHJE+snwDsKe8IUqxhnu2ctMmSJ66gPwpWQEK9D4p0K2fHXULIvtnCWYic4JF2EP4ppXWPznJZC/QAlIFaJ1eUwa0luUVt3JdKL9nzTbSAvGhvJx05TeZLm+l3pwr0wZpBIRm60YDI93Em7UUdgm1tQA6RsSM04hbPA//ceA4WItWpDAkuv0NO+VShg28lElDH114wwj/LSl+O5ZtD5o6fHDfoNAwj2NSVWSkaeMuOScc1mG0VUOk7CDf5lFV0jMdMjtbFh26ZJ0A5WbSylYZUHfIQwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/swap: inverted sis->bdev NULL check falls through to NULL
  dereference
--

commit 928e63a861a373ca8edb4d6586e4580d6e1fdbd5
Author: Jianyue Wu <wujianyue000@gmail.com>

mm/swap: skip non-persistent block devices for hibernation

This commit skips swap areas backed by bdev_non_persistent() block devices
in __find_hibernation_swap_type() and find_first_swap() so hibernation does
not select RAM-backed swap devices such as zram or brd.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b6283..0cf40c6bae934 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -2300,7 +2300,8 @@ static int __find_hibernation_swap_type(dev_t devic=
e, sector_t offset)
>  	for (type =3D 0; type < nr_swapfiles; type++) {
>  		struct swap_info_struct *sis =3D swap_info[type];
> =20
> -		if (!(sis->flags & SWP_WRITEOK))
> +		if (!(sis->flags & SWP_WRITEOK) ||
> +		    (sis->bdev && bdev_non_persistent(sis->bdev)))
>  			continue;
> =20
>  		if (device =3D=3D sis->bdev->bd_dev) {
> @@ -2487,7 +2488,8 @@ int find_first_swap(dev_t *device)
>  	for (type =3D 0; type < nr_swapfiles; type++) {
>  		struct swap_info_struct *sis =3D swap_info[type];
> =20
> -		if (!(sis->flags & SWP_WRITEOK))
> +		if (!(sis->flags & SWP_WRITEOK) ||
> +		    (sis->bdev && bdev_non_persistent(sis->bdev)))
>  			continue;
>  		*device =3D sis->bdev->bd_dev;
>  		spin_unlock(&swap_lock);

[Severity: High]
Should both checks use !sis->bdev || bdev_non_persistent(sis->bdev) instead?

Regular swapfiles on blockless filesystems such as NFS have SWP_WRITEOK set
with sis->bdev =3D=3D NULL (via claim_swapfile() and swap_fs_activate()).

When __find_hibernation_swap_type() or find_first_swap() scans such an entr=
y,
the check evaluates to false and falls through to dereference
sis->bdev->bd_dev, causing a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222121146.2094=
19-1-wujianyue000@gmail.com?part=3D2

