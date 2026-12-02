Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07DBD606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7KiH5FT
Received: by kanga.kvack.org (Postfix)
	id 003BF6B0615; Wed,  2 Dec 2026 02:04:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF6FB6B0619; Wed,  2 Dec 2026 02:04:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E33326B061B; Wed,  2 Dec 2026 02:04:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C4FEE6B0615
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:04:39 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 50CD71A01EB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:04:39 +0000 (UTC)
X-FDA: 85498155078.01.355F60B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 7628B40007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:04:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g7KiH5FT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796195077;
	b=bSrs+vNrD7jJlP5asKQdvn463YaGS+1RphWqWlKjLYwq0PNXM4PiOG95+uUvscYg+xtg7y
	0TglwAXHa6cD2GBjr9FQAFVf7IEuWB/+SZLcWHQUHctmF9ENQuu38fn0LYUwBoiGOqnpZ6
	Fog4pIVrBckcTq6lHJz1lgFQUB9dj7I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796195077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VSnXITdPTkvmj7buH97EuC/MsE+awykvk5MtceXpjhI=;
	b=EtgNNbH1gWpjisZKEsT9VqV92LKxbFTsYpXYfy7qfVynjOPd9O4sVWvS6lTAfJqEvAg7oC
	OWz2EpoSvpSkEA523uQnQF2MtAa1l3AUHnuObnB1/VA8ErFIAHTycGq9vL9ndGKXlMA3eM
	sAzNL5LBjgNtoJngFS2gAfWbYYZJk7E=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g7KiH5FT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F2C316217E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:04:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0711F0089F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195075;
	bh=VSnXITdPTkvmj7buH97EuC/MsE+awykvk5MtceXpjhI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g7KiH5FTG5B1bYQW/OV/aHGwOpeizpUyi5XJV4j6BCszec0SoreMNyhhxESSAY5+n
	 nGtP+QQ56bhlqnoBw0c4nzgY+VAdOoYUsDh63so91U6JrAcjuMALTFIeStluthGKkP
	 jmLUO1B/9Edkdoxy9QLeN0sg//EQnIMIBJjeBv2QNfeKRH7V++dYevNP1aaLjWt9nI
	 8aZScomqWX45/DqoSKCnDvtoyCJaJFPu7eZXyN1ClfidD9AOrCwkQWDKsc6VHA8Qk2
	 5l0RUITCv7CoPkgqNWc4CGpk7oFKWLbaiBgvrCGMVvwK/lNiq3zQTEnTmgHSoURtx8
	 s8b/CXZr4CGuQ==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20c3aaa5so1035863885a.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 23:04:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFopFKObbCBT1Y1d32/M7pjxYMaX235pb7xG52SGy1d56/tF3oGtm1gEOjj6yhaIOl0TAe/HnxydQ==@kvack.org
X-Gm-Message-State: APuU4Z+V1ybYMYKmn0eOuI5l5O5DtxXPNGcfyK+rAY5NDVfxYwn4gwGy
	C7+FuCwEV4XvekSjmHbznfvRu/dLJztmFfEZEqH2j8pavsNIm3IHANLABkaw6EmT+wIpB2OBn41
	wBCK94gqj9cbYXrYOGvZ2HFpD/SMPHfA=
X-Received: by 2002:a05:620a:4446:b0:949:6574:f367 with SMTP id
 af79cd13be357-949bac8c5a9mr7160452985a.80.1796195074863; Tue, 01 Dec 2026
 23:04:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 15:04:23 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
X-Gm-Features: Aa3M54o2wjgT2axXgSQrDSqP5bLGWlwgwZukVp7sbhKoL6xEj78U3u_sH2Jrb_M
Message-ID: <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: gcc9thkbi8gfycg5kwgzcr4jtiuj1dt9
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7628B40007
X-HE-Tag: 1796195077-279884
X-HE-Meta: U2FsdGVkX1+uIB8y2Oe9BF9iIpS1EBnDX9PYhLP52BBGA/A2j5WUK2QqgZyXa+VlGkqOXY1Kj5N7XoErcO0AXY9wdtSXUsLR9eLSzr3fDyDOQ6aUbIbLVkEWMUOL5KA1TNRCMdNJJGGIdEroM0o7djoZ/PibgTryIkjKK2lZKYym2d415CKgz2cE+wYDXBGidR7wA19xiZzZ4UNtCaiLWsaktyILrW5YYcUkf2x/1d2KnWu1z9RnAMJQ9igSegjxTt++xpGt5YXDaHZ1LpIT+RdkBhiwFrdg1tykyM3Z8Hy5J6F52nFnNln5+sZ+c7QgJZRUcM+bF6bLZlwZZrdm5WVwc+w5zOddrZDqe0ZG1/tkzm3ILD73C3UXqhAf0kQ+/XQGqqnv7Zdoho1kmY2BmK6tzVHbLQI0mq0plBUfUED0nPzwRVaF2AeOXdzK1io0N7fnwn7WpvcKxdhB5q0Ktkbq7tL84Ob96E+CvCvFPsXo/+8Jr0xiJQAcDZc80snodpn5VKqDHoZGZ1bNt102kRS2Iiqxnv1C2UPj2R4G8mu6xfijPOt3D6m8hagjnztiM31hdaNShh77OgdHmVzCHFPUsyz6kFPXKq08zUsZwstowQ6wYCL7Job4moNaflrna94ykFjcSv1AY97lLGrR/1K6KczHXHVgXsuQdGKQJjEq8Je3117cRyOlNZAEyok0zhKNNZxqbOEeK+7+AS+/0dzVXcpHcbDW0j4fRL7C4SxuwvBkKIA9AW0OchGnkrvjCp3HPn+D9Z68NKVolMfhTDiPVKN/FvPgPRBO0tfJ27Y7+bXfJbrhn5XsUVJiM4nwfUfksLeqUd79jV+UC3kD3IpKxaXls1v711cEK2VRDAKK6/eQdO+isP8wok4iJpfQjKoZaixBMncSgfSSX96R2uVRUMLS9oARouOrKDQrqjolYuMFTWv2FBbSuueeX96cg1sPf156pDhCRjDxZeR
 g/WMN9xs
 9DJoSlqPDRK7l03pnWpN1AGmEqDw6Q1HhFZZ2z15xVa9qWC9lzNqkAegKH+0/5M/E1Lp5kadomZRS1ddHHSkSlwfU/M4CAjoVfd5844POOmKfF9ZaYmFbJH2aIZCq1aj/JijuXp1k/wxLCEVhiG0svcBtgc4fq1dSlOQqLIn9eTreyvDZgPKf6VFUEWQfzNLE5mdgyPaQeyO0By6gaNWm1mIWRN+lybvBb+pj1LmcENlH92QEtvGtGwxRwMXXdUYWPOIWA5ZtnVdO2AsghptjKrd9OEcyrw0Wyp7WMX8l5inILRV9m0OkyTuHFoSb2zg34rU88enthvMeYLNUyZ7UM8grJjrOOB5iwjhN29Cm21lLsY4BfPAYRbCCooX/0YcvWRo5G2ci66SAt4rN9x8NgDQVBeGohzq9D6RHd+eW0slDB0dL8gMwx+WU0y0g/pp/RSu+lWZDIllmRZT0brfkB4h2cbeRK0zZn0pBMFyIVKVt4ddViWWhKrqD0we1MrBUXI+9ifsf11nd1RgJmTAvL/cIlFF8tKKdHjSckT/Y2BD2sOVVEBB5NwVm5aHysiG9XMKd4XBL996DLPepMXOfHMTXRbjhL9U7hDAR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 11:02=E2=80=AFPM Chris Wiseman <chriswiseman@google.=
com> wrote:
>
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
>
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
>
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
>
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
>
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
>
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
>
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.

Hi Chris, Xueyuan and all,

Thanks for the patch and the report. Just curious, do we need
userspace-triggered proactive compaction for zram on Android after
this patch? I mean, do you have any userspace code that triggers
compaction via /sys/block/zram<id>/compact?

Thanks,
Barry

