Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EFD4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PH+DYLOS
Received: by kanga.kvack.org (Postfix)
	id 854EC6B00EF; Tue, 22 Dec 2026 21:53:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8060A6B05B0; Tue, 22 Dec 2026 21:53:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71BB86B05B2; Tue, 22 Dec 2026 21:53:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 517326B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:53:00 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B1298140595
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:52:59 +0000 (UTC)
X-FDA: 85573725678.14.32FFA75
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 216091C000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:52:56 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PH+DYLOS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797994377;
	b=Dtsb5nAUo4pC867hugWf81Muoe7Ya1rWurTWuhsFOqV524PSC5rP8nMIpxvp9BkQ1401iB
	0P6IxVhQgRNnXi4K26Is+UQJHJRUiWYMBbvoVqkMd0UyuyBUQ4/LQxjV+tg5nv5JucKzl4
	6lqhNO8zq6zCDGxhikoZc/WsK4CeJ5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797994377;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bdtLbT1zwRs3vuex7cI/ldWhkxQjsj4BVJ0T0n3WVnU=;
	b=BAscwst0bIUp8Bbp97+vtew0rnVsZQ2HxkIf4GUYr3TEyoZhkSVXbCiA1t+SeBlBZ0RqQA
	kij/q3BFd7tmurJF3a9nFtltgeqL+ACvdguGL5Uk6sUJt1mWDszyYQJD0sbLyWgBKGASOK
	hwsodQoeSBcbdAiHe6IL37GDZYyeFcI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PH+DYLOS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 92D6C60E6D;
	Wed, 23 Dec 2026 02:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A3D1F000D9;
	Wed, 23 Dec 2026 02:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994376;
	bh=bdtLbT1zwRs3vuex7cI/ldWhkxQjsj4BVJ0T0n3WVnU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PH+DYLOS9vgjDpQ7MADSH/1r+oNvQ/IxRFv6eOYQCzRSmnRqhpg1ho1Bt3DUvtHzd
	 KD9TA3ZXQLA4jSSmeIxq/HV5DFfkca2Y9Eere6AvdvpaYLhUHpnHpWqPDxsQd0e9Gx
	 DNDzdRQnQLRh1ZOQNJqWcS1Q80laE3kUhGIFMYBjhdlPYMd30txZ9es6oQNcnxy+1S
	 dKe2h8bALU2A/h+VwulVaCsRu+Mg4kIq73zuWVFab/O/1YbgR7eV1F3HAJIlKyK57z
	 CJWzaPWpysCipOpN+StJaorK90BwRQk/n9L9SsckdOQP/0QvLXRaCDP//3S2ALxmV4
	 FCYplau0yrUUw==
Message-ID: <sashiko-outbox-285294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 04/15] mm/swap: clean up and document swap device
 availability flag locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lian Wang" <lianux.mm@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Kairui Song" <kasong@tencent.com>, "Jihan
 LIN" <linjh22s@gmail.com>, "Kunwu Chan" <kunwu.chan@linux.dev>, "Kees Cook" <kees@kernel.org>, "Gustavo
 A. R. Silva" <gustavoars@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>
In-Reply-To: <20261222102026.16f384397572-5-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
 <20261222102026.16f384397572-5-lianux.mm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:52:55 +0000
X-Stat-Signature: n3miwd3guuu45kqr4gc7xcbtd64mu6tz
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 216091C000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797994376-981275
X-HE-Meta: U2FsdGVkX19YeypmJ2fswAS517UXo7TSF9D4S/AIBoc/g66jwiwgUhpKFxqQ0RsY9SgyYXBVk7OaiuxzYDgJCz01Mw9IG403COjYAKq5rqRv3Pzv5Fgpz92q2hxJAEEVNBR4g3S9oOGEY60F6hS6qdI4R/MyJd14bqF6MTKMi2oiRaS+TX4DOAAhLRdejjHA5/wELkGofJDZ5EHN50bd5ySWmt2gMifvhSllzlHHHzX1DxoCK6ruxglzZNsbX9VUQmGFiwGYjwgv0hyRcZtWSzjrWu8rgbGH/71vINBpCM+i+F40xZhLeSmi2wu/1QPzblVUTUj/RGmfriMjvmuFSKHB0wMMqsIBd1/OvUcQVTBzR0DnJBXB6k7cujzNbTDwbN28qJ7UXmkFIbpZFchBJY7LXgdITsnCYZENpOHfdyMGNNd6PapHwpPSzPkCNuwd79GNYVHxC6IUPQqQOOVCbaN5JRHQgrH2W89Tp61mWpRsOIm/gKFlVvFq7r112W5HjWfXynokIGTXV8rRArnCHwG+buDH0CsV3tlRduJrG30JHfYHASOWdpR3gwlmTrWDtfimB3aC4E12uoGltOM+ABdKJ85mH5etMfYTI6wP37sk0QjKWW2YEo43npSvySss4/xzt5lD+5osiXKMU1J5sI6V92t0ByhPAKmYApavj/Mfebodewa+T+owf6MvNOC9j9gD7rktNcd+WLvUmCULtUTyLfl3Tji3j8vCYb2dHt8G7Fe3tLHjn9TWTQfmbm4UgzhKzVKCBt33YtHOCd6WY7E7AmBrQVWYWEnJmt15QBZDOnfKZpKOQWOu94MyL64CTpbvDJtnf3VPEEmU5KmzH78IJXzhrXXWztCjGI/AT0bAxmKX/8ECCM8gHZJUNVv8yJ3uJxckKeQ6li7UGCMsKXB4szIaId/6jlW1micYCEWMt+ASMPmVBxRS/MfXGljhPq34/4t3xpIlQTn5wca
 8BfvlM9i
 ZWddj7749y7Ghd5POlKoj4Cg2RK69BN4Ie18KRbel7PBAFRe0iLaMNCePEuWP9c/K0+X1AsRIpWBNfg6KrPumPG+Z33RDxuUBLvyEM2bcGw1StRHlEHM2mi76YITryn+o/AE5xy00V7mVIa5EriiNG5c2WQfLH3ZiOUAq7BIRROJIvD/6esfJ9BX7YSn8PDQJTWshlzvCyKsm5fCw3lxDEp4YW4c552blnRS2+9WAWTdt2ZuF6Rf/N30pDbH0adSP8vUwIplzRx3VjKNgcKZfIbkmxd1zrn3vKrg16JAKoYU47dlP8tlGuotSze6DIXB8PxDQ4zUuQ1oFLxntuCTU1xzOI3La3yagUnftgwXHTD++uRhu6rlVJXnquu+4ddmWHco4Ue/2n57k1fYYefoChRb6Ha4dYtUP3hbrZfpAejcLS19oEdFUDohrqU1crO5xLiu0R+N+DrAL75Pjsc0L0qXg9Jl38azkoWQv3onDLZu6ecxALiYh5uRlrSb8NG38YVOGRxVWyti6U1hfRXqbJYblOIcQRMQr62CYGiLX0lIlUQsKH9M21HNEKjIxysezX6BdkHVKEOC65B4cSapRknyHJ8qBvPOI19stJo/ETA19ukDzhPvNa0aeLbTC6BVbwukgGXNMDE3dEQB4/6w/1xcY+J2tRoUIb2AdW+b7xOEgMrBgOStg482Zk9vZZLjOPlzuZygmT1v/a/9RWGGLHP09e07o1KyufrLT8+7Gc4tj0VG8GH5pIztVSBw0m2BVvyuTm3W0fNScY5brV/TOosv7NM7a6Xj2bIv6WImAUFtqWw3oXVrZhUzO9ec55SW9STFP93x18AIXffnSiqhMiUpnjuc/nPqMEWHv6sc2nKDwUp5q3Xp94oZstg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/swap: swap_device_disable() counter reorder can underflow
  cgroup v1 memsw
--

commit 45ad8b90987933a1589a40c6691449d9dd3ba0ce
Author: Kairui Song <kasong@tencent.com>

mm/swap: clean up and document swap device availability flag locking

This commit narrows lock scopes in swap_device_enable() and
swap_device_disable(), removes the swapon parameter from
add_to_avail_list(), and documents swap device flag locking in
include/linux/swap.h.

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index ad694890359c2..46f7eebfce2d7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -3182,12 +3187,14 @@ static int swap_device_disable(struct address_spa=
ce *mapping,
>  	}
>  	vm_unacct_memory(si->pages);
> =20
> +	/* Serialize with the WRITEOK check in isolate_lock_cluster(). */
>  	spin_lock(&si->lock);
>  	del_from_avail_list(si, true);
> +	spin_unlock(&si->lock);
> +
>  	plist_del(&si->list, &swap_active_head);
> -	atomic_long_sub(si->pages, &nr_swap_pages);
>  	total_swap_pages -=3D si->pages;
> -	spin_unlock(&si->lock);
> +	atomic_long_sub(si->pages, &nr_swap_pages);

[Severity: Low]
Can reordering these two decrements underflow cgroup v1 root memsw usage
during swapoff?

Previously, nr_swap_pages was decremented before total_swap_pages, so
mm/memcontrol-v1.c:mem_cgroup_usage() always observed
total_swap_pages >=3D get_nr_swap_pages() during swapoff.  With the new
order, a concurrent lockless reader can run between the two updates:

CPU0                            CPU1
swap_device_disable()
  total_swap_pages -=3D si->pages
                                mem_cgroup_usage(root, true)
                                  val =3D NR_FILE_PAGES + NR_ANON_MAPPED
                                  val +=3D total_swap_pages -
                                         get_nr_swap_pages()  <-- underflow
  atomic_long_sub(si->pages,
                  &nr_swap_pages)

When si->pages minus used swap exceeds NR_FILE_PAGES + NR_ANON_MAPPED,
the unsigned long val wraps to near ULONG_MAX, which spuriously signals
all root memsw eventfd thresholds in __mem_cgroup_threshold().

Keeping atomic_long_sub(si->pages, &nr_swap_pages) before
total_swap_pages -=3D si->pages preserves the previous invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222102026.16f3=
84397572-1-lianux.mm@gmail.com?part=3D4

