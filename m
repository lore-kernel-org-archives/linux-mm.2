Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B11F606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aawPy7/r
Received: by kanga.kvack.org (Postfix)
	id 0B38A6B05B2; Tue, 22 Dec 2026 21:53:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 064456B05B3; Tue, 22 Dec 2026 21:53:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EBCD16B05B4; Tue, 22 Dec 2026 21:53:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D29066B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:53:02 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 44A791604DA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:53:02 +0000 (UTC)
X-FDA: 85573725804.29.66DB9CB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 7A88B180017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:52:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aawPy7/r";
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797994379;
	b=OJjftKkDw5cHxOTmx4pf8LgpOqIE/zL/pugtHxJXVfXrhhHZnQxvyFdX9h4/CCncYHvuyc
	mY70Ag4cw32/5wWXZe5pAJzsIDr7J6ZXpcWUX2MHYQYtTDIAeE2QkS2uY/Zajo6jPzu+82
	FkG2o5KzxzwPwaOHAnJvFZg0xg7fRlQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797994379;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qGCjSGdBk4Si9cKPIpl9zBzY9MQp8Ka75DowvKnyRds=;
	b=Ge8KvvhF83MsCY015vpod7ZBGwBuou6xB/0G6Kz1HiiSkluIRmgr8+lONfhI214E3/AYCQ
	k3u0bgsQG/JmCpNmmxxj+u+BUkLGCa3twkDpsBULLo/60bwK41QKoe3PaFUXIPFjMtpNqC
	7diNoYXUC15UaPm4iYL2E0DtDK5gMxY=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="aawPy7/r";
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 169DD61401;
	Wed, 23 Dec 2026 02:52:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DECCB1F000D9;
	Wed, 23 Dec 2026 02:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994378;
	bh=qGCjSGdBk4Si9cKPIpl9zBzY9MQp8Ka75DowvKnyRds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aawPy7/rETYXgJ6caBBgLiFG7eDR0/GgDRV+TA2MyJ7qyZR8wBunxMKK+yy01iHLi
	 BPmqT6GG4OwCw7oGLwPwE7K/I6978Qt5XzYdjvcuVnFvIke3u9XJCqHJFV9xMCGFtt
	 xhNTwdd+7ncJdqwjoQ9DCFLdLTvzT1z/D5QgyRCBMi59J2HyGkNV3KtQUJaWHvkN2s
	 0vurrGn8/PrfDjUgCgQHjs76TOVXDBnFc6Y1se6L/ji3T6hbvQuaZd4AMi4OmtP6ac
	 bpu3ptZUCs2HoFxAINSt+vpkbtY3epe6Hqu1tPR9vDTI9vLsZZ9Y+aZkbRuk8pjQpb
	 AYJ8QreAgpFqA==
Message-ID: <sashiko-outbox-285299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/15] mm/swap: change back to use each swap device's
 percpu cluster
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lian Wang" <lianux.mm@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Kairui Song" <kasong@tencent.com>, "Jihan
 LIN" <linjh22s@gmail.com>, "Kunwu Chan" <kunwu.chan@linux.dev>, "Kees Cook" <kees@kernel.org>, "Gustavo
 A. R. Silva" <gustavoars@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>
In-Reply-To: <20261222102026.16f384397572-10-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
 <20261222102026.16f384397572-10-lianux.mm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:52:57 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7A88B180017
X-Rspam-User:
X-Stat-Signature: wzpq46rmo8cf48r4zdd7basw8hpdkew6
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797994379-511213
X-HE-Meta: U2FsdGVkX1+L28EGWuR8GjXiXZbWQhKNxTDLzyQoTjKPSxpFbRpOqdulfMpxpx2FgUBuBVqpFMVQD7ODndeodnrfwWhAMzg49IfJAHC++MMnFBUMBM4M/NFoc6xoRksnXAwHa/Of1ANx60KlVSPsX26+I9oNL1ivpd4S0cv1fZCCFyue8SwSXjGdGuD3Vt2n6E5oumJ6bJJd4n9ZHN537qRdRv6L17pFhico7oAIGUeBiX5Qqm2tb1cWjoe37oL5zf9gZz2aRz232E9ckGx8OYJJUGX8gNWglJTF+w6Nmm1+4GJJqKXKZROkCWWvsC7ot5URF8zXf4NWh+QDkncJ7uXFENBjTO9DuFuxA+EmJlhx9OUpIo/u3zulQa0UgKS4Dw8NanKswrVcH0kp/MgL4Ky9LOyDNAMwnYyu4BlxMyQwFOVK/EfMAQ7Er9Gw608v6KFbmh2zNnCkfrnQ6SvlRob+f/kZGWyVMsvEJ4OwSmqpMqRwknyaRuAc0ZLKMXsnqw6XAyc4PyneL6ZOh4+NletG2N2nCdyP5yeyBUVHwfV+eL1aI6zXmM5RsnTLghTTsR7o6xaLiFYYfMS2hp2jCrXJvkyof64weWzDhk1UeNj66kPJ7oYEYUQkhs/LYdPcXfla2F0oy5EYmseZ/nx9ccBQmWa9h5hu3ATDQPJ1Juonl611/vAHG9YjPLtHELl3QUkm3bZ+Bte74Iht6nzdiZZjzzA0gLWsphiu1HukPQdvu/gfpbouhovIewEwKnDJ1lA21dJzE+8HHV+nV03Fa54eCUX9Brz7Lg3E6IIP7aFDdm/k5N4AphRWGkXVK7JVWzF9zu70ihnbHSTIfuDj5G719FMm7Xov5pFUda5lFYo1oRNLt/M0W/AY9D2jHD0eqexgLYfQaYmR601a+qk7Zqe5fBWrKwpXE9EbHBObOroVi1H7FqyLGKLSzw42jamTZcX1ilw5+wlXlGkKDB4
 5Q4zNNqC
 inFFWSZd6okkLYs6k0pFmIKyJ/q98W7bg1UrToKLv7TlaOLxobfj/FLmGsvtCPJhCzd7xU2XYnGTjcvJdfwL9vVUfMzTFLYvL66DUFefIiQeJDbpScv0tx7UO6uNuKZjIGayaYME1pi5yjmJXvvHtHXp/YHiyBVUK+H7PZ+5Pel3kg/yLtPqRi/Z2ylVznYSgbtnQRBJM8J2LpqOOt2m1Rjkd52cxAWGVKu/xdsJS3HiJHcDXUuUkmW+SDXHATbIRPmXQQXyNIVjng45YQsWLLwoW9D9oJzFLblS0Wt1cPvtkJMnT3qdasoJUTKKeKOVt1E4VL6gqrdLtdJ7JogTckDEVuuxKK5CHDu37g76KYLOiNX/q3+RgW97H6indnGbjXcyNGGsI5xKmx0jfz2qGankfNzT+3jqntPcinMDu5Mc5GTZbnjeJybg9Yo1TqYiKxX5WaSeWLnzFrF3QDuSDR4xUD57v8GE2VJPxOv2BSzbC+2xcsTIHJsnJUgcPic4UxrdTtOq8mhykdnGBChVn+5Z5sr8HAuhsDhBn1/yP+nKqTP6xVJEIrc/VdR9Vf/M2pyDM0AG0FCKFhArH9jeOn6uQklDaHoOOTw4aieDV4uIg8dy7EIO54P4rh6aqm0pk9ra+3GCtiQNWBdVv7A0M6/e3IUIeQuh5LOwNdhmJ7w630XV7NRYO+4RmO64+SNSmcHejcHe6nPSE2WVla3kX+m6n16maT4R+NI0gxaXCYjsgd/xrxoDvX7zcgg/FqPACXP4YBGDOJWC4eLDUPaK6gZFyL8Akv/oPv5t8cRtH4xgkHeOkshoo0bm0ZSt0EdwIa6Z5JD5V09L+yBPD2IEl5qrqxQojj4hqsKuwDmTVdoyeEV1DmXKEsdHg7A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/swap: false sharing between inuse_pages and percpu_cluster
--

commit e141f216fb8954e01546d0a5d0e9d01191807a9b
Author: Youngjun Park <youngjun.park@lge.com>

mm/swap: change back to use each swap device's percpu cluster

This commit reverts commit 1b7e90020eb7 ("mm, swap: use percpu cluster as
allocation fast path"), replacing the global per-CPU swap cluster cache with
per-device percpu_cluster fields in struct swap_info_struct.

> diff --git a/include/linux/swap.h b/include/linux/swap.h
> index 2aa48afa5ae3a..d1dd28a843417 100644
> --- a/include/linux/swap.h
> +++ b/include/linux/swap.h

[ ... ]

> @@ -263,8 +270,8 @@ struct swap_info_struct {
>  					/* list of cluster that are fragmented or contented */
>  	unsigned int pages;		/* total of usable pages of swap */
>  	atomic_long_t inuse_pages;	/* number of those currently in use */
> +	struct percpu_cluster	__percpu *percpu_cluster; /* per cpu's swap locat=
ion */

[Severity: Medium]
Does placing percpu_cluster right after inuse_pages introduce false sharing
on the solid-state swap allocation path?

inuse_pages is atomically updated across all CPUs on every swap allocation
in swap_device_inuse_add() and every free in swap_device_inuse_sub(), and
percpu_cluster shares the same 64-byte cacheline.

As a result, reads of si->percpu_cluster in cluster_alloc_swap_entry() and
alloc_swap_scan_cluster() hit avoidable cacheline invalidations under
concurrent multi-CPU swap workloads, including on failed allocations that
do not touch inuse_pages.

Moving percpu_cluster next to read-mostly fields such as flags or
cluster_info would avoid this false sharing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222102026.16f3=
84397572-1-lianux.mm@gmail.com?part=3D9

