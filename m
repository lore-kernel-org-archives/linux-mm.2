Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1CDFA606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cv1aO99O
Received: by kanga.kvack.org (Postfix)
	id ED1E16B05B5; Tue,  8 Dec 2026 01:35:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E81F06B05B7; Tue,  8 Dec 2026 01:35:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBF8A6B05B8; Tue,  8 Dec 2026 01:35:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B573D6B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:35:25 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id BB0B71A0AC2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:24 +0000 (UTC)
X-FDA: 85519854168.11.269A5E1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id CAEC880012
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:22 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cv1aO99O;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711723;
	b=nlS2YJmWnPyHcpo6mC74MLXBHRRSiRctlRASFPzxbUJulaSqH6kRLKX5iMM31GlYXcf6zv
	I0bR+BGKYzpMEhWh/k3xtgR/e7DRzMDzYKSaQa/SA6ODRsIBt6pgpHqV1/irl0v2xJVLsL
	Im7N3Z8gftfK55xodIpCHI8Skt4++4Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711723;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8Gms3dwyFh/d+DqbM8tgA95V7noXLLynYA9BC93ZrDc=;
	b=K5v+TfLT4wtc2ORIMd5C0tQHD2hG42JULT62S6g2nAQ6/NUd1rWriPN4lGY1Y0TW1vU3XQ
	6AgeUF8hyS2SHfOZHWqH3HcYZf7itQCUd3FCLuF1haQ+TZ9hk42NPAcISzC/cP7PCmyfRz
	FDZ2K1h+hvLcOGvbj5XxhmAiwq8237g=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cv1aO99O;
	spf=pass (imf02.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0675F44586
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1ADD1F00A12
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711721;
	bh=8Gms3dwyFh/d+DqbM8tgA95V7noXLLynYA9BC93ZrDc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cv1aO99OuzNMCxkNmuUnR7jVvAdM+qZ1hx3EvyAlFbgPVtsljtVSNy579IXZvFDTD
	 XZFlfLnAZB51rmG0UhZ0C1BQ1SiuR9s2DXf2aqutsyqSo8sRJdCoB2ql1RV7tKndLn
	 aKhV+euKkcAF2CbEGmgjPiRZ0xzh5Kg2rtXNv9W+YRvydZ3jkvayYvEK2QQbOhC1rV
	 zzfG6AKYBhY09+BUipN2vbX9Y7Up+Wmnf4CGJhr8eXbguy6/wHZJnFQTSzNIygPxEK
	 PjOca3s553dkPrROJUV9CyTwuOLmLuyRvunnYMWz4BNepffiL1W9KbfCtl6h+mN0L7
	 XiwiBSp0eWlUQ==
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso45880446d6.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:35:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHCNvCBtzjL995SUAMiW9ZysYmGBJBc+UsKv9WjSeZzniejKBk24arcL3VVQD5lAd2JT4h7oGY8w==@kvack.org
X-Gm-Message-State: AB4q+uFFO+L9z4MY7cTjpxaEL8fZtOji02NsR+ZtVqikK9nEXifK88al
	2P994uoKMqnmlECknbms36i015+EoNWlhU0bl7PyMWZGOlWjwua3e3emcgkYHIf56q6MIJKfn5I
	zTZPWwSiQnURaQF9UutoeTwBYpt+sj0I=
X-Received: by 2002:ad4:5c82:0:b0:921:2e2d:2a7f with SMTP id
 6a1803df08f44-921e245179fmr183166806d6.14.1796711721195; Mon, 07 Dec 2026
 22:35:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202084826.2131931-1-youngjun.park@lge.com>
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 14:35:09 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
X-Gm-Features: Aa3M54pHCc-g-6uoe1lLIWOQ2K_s3CNm9h3cQ33vb-L_D8DkliKaDaU6xJY7DaU
Message-ID: <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: CAEC880012
X-Rspamd-Server: rspam03
X-Stat-Signature: gmb6c886skxnbahb1i9h4wmao68ynpiy
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711722-354162
X-HE-Meta: U2FsdGVkX19bCd4Z/fZ2tkv+j9EIwaZZHzqW1FW11vBFzJUmEh3aDJ/Ul7wEtrWpaVx8OeDlfJGnfM/crx/YSqQUOdjscd8MiWbdtZjmh/p3ZQqBXsCKY1GTfUxUP3zhKEz7hXTTRvTx7dEomcECLQMykY5iWwi+N1/F0j822dMNC9aaE/PCQB50JfionCtyM72xST9UHB1XJRYi/A594cex5wxDr/LTKnQsO272gJ9HejL8pUBG5LSuaxaQ/NuSBRn+Kv0rNHGjxFta2+pLNV6j9pO/H0/6YNXeHhr2tShDXVO7oRZHM7U7MfCIps9aHS2R16qTsBXaPVzVvukvA3G5a1s+YERvlCpGrmzhsOiJzjRyu+1BUgN/PWg8CaAm0GytDCCsGHdtQYKZGpFaG94Wb2fo+Pk2/PaKH7ND/WbGySjbTZHtfLw2wbP9fHc/IZlB79nm2WSWlzofPkO5BPjZj0AUEyJB/i95A6MCRxOJMc27u7IThD93KyFKk47ImCUTDviRagNgFA+Kd7guex0Tn58ohjW97SjZVjziS4XEuH8TcNMrf15Log+Nzgy9N01xsm/Gg77GJ3HgCkqGeXV2zQad9WjA3WBHDzs7ZSq1F94864OuCsqFAQPPKbCWJKZashNFJLx84MX2yOMaQG/8p23mVlk8t47hpsKTL8c0dExDn9fyTv14Uta/KcEugOYj5Iuy21fsbYeXu6R06c6BCaFybSV2F/l2fiXd0wnqT0/KGah1AL/CfB1OGF76/o/dI6UYRPFOFJqjE67e5gaeMvOPNOEWXO7Ug5hR2VecUWjrIM8Dp8jknsHr+TJcpXxFPNViFKZSNRpvYRI6O/2llizena4flR/rDyO6Apds+aIDDMY/+8155JkCb12kSyuaXrfOH9AMYCu0P7KpobMPI7C6bs9KMjRWwVC1xT5398cF+fpXGX0qF/FOFk5XPcdfPDQlwEaXuL0NzYB
 bu/nw2rz
 vjzYYG6TF7b20hrSPttDHSJdbqFS5moIsGo/vV6zmzJQYoqDldWms6ajNZSF3YwxAxCWWGHeJ4HHdtFn+5FshaKyApigf6a1OboNXaXaMB0uoiV0C83ykr8XN7qi4hXfZ0Xf1XlUL4/M7o1BDi6B0ltyjfxuVKDykSUZZFj7uG+///4RULftZcvDsuy93b1tguh2s4F4wgrKijiogIoOIAqxDvitM9y3eRP67lTXkysyxZFDrJnoG4yFrLGQUG8XyKMO74jg54YjYsfuwCwft0KNI42yU4KTnWKLr12rHfSJv1m9QLKKLoqBXoLs7CmJuIhXMmNDUSgKWVsTOao/URpbrAHJTV2Wva2jNq+VoOalFav+nMI6nlUzOGvbQ0Re9kAlf3ayMs9B+jEZl9F4W6M68i8Y29hV1PYBfhr3HqH1PxVA2KXjphnwPQrrtVv4O1DKhg2qbTHCfhmjUNH8GC5zPUxtHV0lAFv268TEEuSRCG2ZP4SJ3Siuwib19cdaRzJgQUPniY1J/XDi5tLl0W4HQ79qWADS1dxo+QLf/+Hm+jI11R6gOen8Llcm8IVKgja1W+z0yseG4lHinh65ehG1wtdK6IIU2dofEHvwLxiAjaps=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:48=E2=80=AFPM Youngjun Park <youngjun.park@lge.com=
> wrote:
>
> This is v12 of the swap tier series [1], reworked after the v11
> discussion [2][3]. In this phase 1, a swap priority is the tier, and a
> per-cgroup maximum swap priority is set through debugfs.
>
> Motivation
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> After the v10 discussion [4][5], I would like to first land the parts
> that do not affect users, before anything touches memcg, with two goals
> in mind.
>
> - Make per-cgroup swap device selection possible.
> - Serve as a bridge that causes no trouble when the tier interface and
>   memcg support are introduced later.
>
> Swap priority already gives us a tier-like structure.
>
> - Devices with different priorities are used in priority order.
> - Devices with the same priority are used round-robin.
>
> So each distinct priority is one tier: a round-robin group, with
> ordering only between tiers. The existing plists are already sorted this
> way, so this series adds no tier list or new field. It only filters the
> existing allocation walk by priority for a given memory cgroup.
>
> This is phase 1. When tiers are extended later, the same view holds: a
> tier is simply named by (or replaces) its priority, and the debugfs
> limit becomes the memcg interface.
>
> The swap queue of the per-priority allocation series [6] is such a
> per-priority group. I think that concept could become the swap tier, if
> the discussion goes that way. Kairui, Chris, Lian, what do you think?
> Whichever lands first, I can rebase on the other.
>
> Use case
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> Interactive groups should get the fast tiers, and batch groups should be
> kept off them. A top-down priority limit is all this needs.

Hi Youngjun,

I'm also thinking about another use case. On Android, for example,
people use zram, which supports writing idle or incompressible pages
back to slower flash storage.

If we view zram as a faster tier and flash storage as a slower tier,
this model essentially allows data to migrate from a faster tier
to a slower one.

I'm not saying that swap tiers necessarily need to support this model,
but it might be worth considering if we want a more generic
architecture that could also work with virtual swap.

>
> Per-cgroup swap in debugfs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
> Johannes suggested [2] trying swap priority as the tier. Based on that:

This looks quite clean to me. Sounds good.

Maybe I'm overthinking this, but I was envisioning a swap tier
architecture where data could migrate from faster tiers to slower
ones based on some idle tracking mechanism.

For example, in zram, slots that haven't been accessed for a while
can be marked as idle and subsequently written back to slower flash
storage.

>
> - Patch 1 introduces the swap tier as a swap priority.
> - Patch 2 skips tiers above a memcg limit in the allocation path.
> - Patch 3 sets the limit per cgroup through debugfs.
>
> The effective limit is the lowest one among the cgroup and its
> ancestors (parent 50, child 100 gives 50).
>
>   # swapon -p 100 /dev/nvme0n1p2
>   # swapon -p 50 /dev/sdb2
>   # echo "/batch 50" > /sys/kernel/debug/swap/memcg_tiers
>
> /batch now uses only sdb2. Writing "max" removes the limit. Limits are
> keyed by cgroup ID; a removed cgroup is shown as [removed:<id>] until
> deleted by ID.

I'm fine with using the cgroup path. In MGLRU, however, the current
debugfs interface uses the memcg ID, so I'm more accustomed to
using memcg IDs :-)

Users can write the following command to ``lru_gen`` to evict
generations less than or equal to ``min_gen_nr``.

    ``- memcg_id node_id min_gen_nr [swappiness [nr_to_reclaim]]``


Either is fine with me, but is there a particular reason why you
prefer the cgroup path over the memcg ID?

Thanks,
Barry

