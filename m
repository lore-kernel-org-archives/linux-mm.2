Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F1AD606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz4nFArv
Received: by kanga.kvack.org (Postfix)
	id DFE496B0633; Tue,  1 Dec 2026 11:46:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD5826B0634; Tue,  1 Dec 2026 11:46:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC4F16B0635; Tue,  1 Dec 2026 11:46:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9CA626B0633
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:46:14 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 36EF81C4A13
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:46:14 +0000 (UTC)
X-FDA: 85495991868.13.CDB80CB
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf22.hostedemail.com (Postfix) with ESMTP id 383A1C0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:46:12 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kz4nFArv;
	spf=pass (imf22.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796143572;
	b=TrU6Sd2KQmZ6QKOgfxWiwc5kTabcG/CpJznAC6s0lqoEyv28kJ93xv9wcrfHi/aoxJraNM
	WPBGo/6zWn+7+kjm5/9V0wfrxaeitcv3bjuqaobgLG55nqUtmvsrSmJdbeOSGmCw5culZ6
	U7TDKZNq2/GhyUR+Fv4FP/LRpSG9Iyw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
	b=CkgbFNG7L4vd97qZZ1UgCfqoQBoAoOgEBNNjJvz+VUKiMOiUaLo6LfMCjKLp0GpZpOkpUk
	7vhHV5ndhvUZKnTnVlQ9E//44c7rhW9fxQoXVYCrpql/VvROLbSVmCnOBqvri0ti92MZap
	V1sW91DImbXi1gOJDkVsYHRHIUrvIO4=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Kz4nFArv;
	spf=pass (imf22.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10978481f8f.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143571; cv=none;
        d=google.com; s=arc-20260327;
        b=qMprTQwatkr1v20POkPgad/8gHGs9LZdtKcToK0qJK8mMS6wG07iBQH67YSKEXV+fM
         pB0LtW+ES1x+6xO0JotLYpFGrjsaLTgUNIZ6eNQjXA3NKQFT2DsAO3bB9IU5GF2+vHn0
         z+b1n8qoDO44tOnsA2HpTYCrGt0NXN68CacYCXp/ZLhGC7QEPQPBxoRegN8k4B0U7DI9
         yPyYfiG3PX2bNwYEorVL65KWKqvJJsfBwUPvgwkRfRBQj6vq9SEin71RmKz46GTRLiWS
         KwLU2ABKqJTlTyAR+yG93jwW+8U358EvgJX+Rlv/l8Jp/vFRekMOi/TaU14BMU3F2mrJ
         O5hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
        fh=EpRnA2eJQMilfSwBjU3ljFtMlvWXlGSevoLr7ZWla04=;
        b=EHl+JppuJp2wbp7vtp98eCO6qwsB5u/4DEI1NXkGgbYqV/Hj8YtuGOzm7V9tsI3bma
         /NPcTHsF+iJSQO+kFkmPOkZC8A3NUEowuu0QxynUYxusg17OCXdqeIb9HiRlYR8yxDbf
         rHKX7CxL6pWTwEL5JvgXkrz9ZBKqFfpCOXxRjoE98a14ynHM7vv91B2BuRRekn5iIo6i
         GCnQyHpqj6EMjsd3kSdgk4vxTd1ySjz8iSMZhuqtscmdtLA4XAO5u58+Rl44bsqFlSGI
         amR8w+8fTqxt73pL0PkGTLYYqd5HCcjEBNwHanvSd+sOswOixAgPDhSDr/05mu0AhBwf
         ZqMw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143571; x=1796748371; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
        b=Kz4nFArv7gukmuGeFpz8mb50GcfZb9MONOksJ6aWmR6LdbdUlsKwHIxrCx3A1vwgHl
         nhX3Xh0A9i4DcBZPFXVzHauKdFgV7xbBUbC9C9ju+yAA6ytWQOVT8uecNWE/CJ/uoWK9
         K7cAWt4HC01LOkht+TzpXST7+c8pdRnq82oTGzJnurWgFQg6r8iZJ1ThuHPX8MPM2tj1
         RTKeV9mNhX7p0CTQ80fREOa3Wc9LoDnRvBMXlDhFQxNl5vqTqtLZrrdd97dowSKJMAVJ
         kz3ag0tKpmDWNQzFpP1FNP/mmct8vTi3O1tMM2lvACRvKsIbOwB4kPbBirWOGB+qydzh
         MfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143571; x=1796748371;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8c9etWK8gTDnxe2PTSA4M0r1IWjteUc4Pwt6/Yj2Ow=;
        b=pgxZZZs5SLpI+0/lbCdDEi6CM22o1WNxeZJqasI5KKgb9dzyLxGcTThPKCAvAKUWKS
         t3jBJaKYi2vTz3oD2nifjeYOY4v8pIP3KN3UsaFnDop9nm1e9PG3ddgLvQsrK+NH7bVA
         Ab8/fRG+L5Urst6O4SdUJ0Es8XlnezCJ+Nk4Ef5juNLD24v3UYCthbGT/Axn3dXo+tVj
         Rt1gqv0CKhDT/zpak2sXyZARr6JieRfQIb/q2KHGQugWLlkrI13fz5fuFx5QLkCEAYAK
         COPz4FRxNXVePBUc6ALj7LjtzPSx8D7FAr3xuC+9U9Nj7RkY6GFTrXgxAQ1yjt7pAZLS
         ii5g==
X-Forwarded-Encrypted: i=1; AL+hErHDG5NOxB7b3jLFJbLH+0HMgHTZfzJW77xdMUkatKnzjH11zFksqTCmRwHUD87YhcOjA15tRIPnZw==@kvack.org
X-Gm-Message-State: APuU4Z+GG7gT9NOdmAyqPVlNdgcBqtzZn6O9SoA38lBCdxwNIFok1LAh
	IAsSUjk0uuP7XRXnp5I6FKK2B7Um7kJJi6kfjei+7iS9T1JTHcVX+kXczGMQFQZxJQJaHO0HMGU
	sLfXD/kWdxbKH8y1md9QaSVn0n7eTsis=
X-Gm-Gg: AZFdTZfBducy3FoGKdrfR8svWPIJ44qvdK0BjbcHAlUQafE2pJ/mxENtEL1KUy1zhJk
	5n7Dl6tLwSI7GuVJkIwr/d3Lik/NGCTyH2TcT4LJoAO7zvrjtyrihoAw0OuwcraEmLPqbM93YgL
	tYIgaxlHd0htkyljD0LspU4E9XGLgUA1ER4tvVQc1DYOKXViLL1MPUV7m8p60M+4MmxtCbHxxNg
	WImP5tbhxCDJgS/w+E7XFpAEawD1hOJwIPty777fU7Bp+e2pQD3yRLHQGQ6om9AluQX2JZabjT+
	2t8y4VMhEC5StaGEdkN9g1hoOA2NzMm/KWKDaENMIcEcZI0BQCIqCUaPcMeU44sewkXBAJfj/Sx
	OMKYRDQQvvAOiJDb0VYatTA5RAzZxwvxPLOcX+IDwfOtA26qJY7T8Moz7sO0ZlITJOkKVHewt5x
	FHWjxFjp9MoQQXVELMfiZAWswrmdwscuLu5XJip0dQ1c02cZAjiRLG
X-Received: by 2002:a05:6000:26ca:b0:4a6:4687:2ce9 with SMTP id
 ffacd0b85a97d-4abad5ac73dmr73076425f8f.4.1796143570633; Tue, 01 Dec 2026
 08:46:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 09:45:58 -0700
X-Gm-Features: Aa3M54rK_AwPF-VYsQX9wyuGgkAXI1psee46i57sVOWNVEHlikiG1SU78Agu8AA
Message-ID: <CAKEwX=O=foL1i1Pc+m0c0sReYs6JzsbvAYsA9FZcyE8hzALjJg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 383A1C0013
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: p4ugs5e3b1jpc4wg1cfjxxjykct4g5su
X-HE-Tag: 1796143572-836652
X-HE-Meta: U2FsdGVkX18t1OZj1K+K/j0gVmmKq/Nz3Woc7S93pgxzANgvHIYaw6oMtBK8PuKf7qv/PqVLx5wt2uzhYd3nvTaLxz3Qpxxy1CPLlfcDzC7JtycOnXHKaP+otH4Tz4kQJgbAKPguLQaSUQnF+aHasulPmKB7gYoehzymPhHxUFDLbfR1ZUbsQWyNMysQZyIbGD1mzC2RYB6WRbOPYCKWvP1aDUWA3IHm9PkZZoGX+DGevF9AETQLZh0j4YfspLNWf3Fl1lzA0IU4oI3iie7hdKSUXIrU/S7jCHzVT6/Gj+Onf5FTh6qETEVgCuD1nOYLyHIn7obkEj9psOBpvASzeT9Ie/oEZBJgyms7cAxqRBkZKUuriwVAoAf4AnmfSWulzqPxhYxNmwGlbLX/wKuRD9ookc4J2HdzNmUsoasJr5XBsJNGTFh6PT1AUz7NVLMuNQpEPG2csXG7EggdzPasyv+8aD/RXk9tQpRaAXVa3PneiJ6qfpN3QXtKBPlyKSnE+320W5ILl8vzkFwyhYkWmb/wf40oMmrnfzAb5L+2HMUKrz0rUxLW6T8J+MKWVpX74rwTAPa0Yopwy21oFiKdNxhrt5vVgNIeHqt21l1yscibgcdvYCHPQ7+e0fBWTzDH93IfmVCVeNT85Bhd/+p+sbjX/3Z0B6prnyuejEg+fTMjPa3SeIUqVJB5pPkNd723pDjPUYq+Mcs19YVVd8CT37AKZ2Dz17WIgleZR/PR9tuQDbvuaq940VlgGuTt/vy1J3Z3Hk6Ql5zBFxg74NDUL2MebDckJZMF2+zRyqhlkq1MrdXV5QGQbv9F8NDsvVZClsGoHlvon7nePpHWBOZOm7MbZjupTHyLWs9NF17l3S4Lfp3/27Hu/nbrM3ogfTxqhjgfrXrlplrVD3UoI+52wHa2m4CFrdf8z7vO412FXbGkPq2wCq3LEF8Jg8cHBgyFXNsR3Fpvnp4YjdPL3Ad
 J6Nharco
 JBNpE+/dYwwMguuCVeG0VumKZ9vcT6BzlduWZhPifZKqE+K9GEWDHe+i2RpAz2qO7JmNDCkXWIx4iQyBSlf/zq3YhRfAG0yvrYpLnGl0HiZIDvwcL0TO6CkaB3QSn7hS8Vm3ONgJvPgFOm/jOM4aX40hkHjXGL5aRIlpqCU57PRp8nVSxoosFoWGhIjLfVzLPpFcpamMMe+rRGWXDhz6ZVU42U4585fH+nRzIy5vN02DdTuQ+dSgZub4BYfCNNHmGn/IsTCm9IPsvUJc1icAKsvx7IXqObnGssyghSq3eeBm2eVXxi73uZVrFg39MnLugwTuoEWL+bYM5L5Sx/JVoL6vN20ZTYVA3JwLyR57IkdkinOcxxxFunruXk3kBJqO45Qw/Mq091Ta6LHqcCPy2+D94QnRmR8xCW5uYgsnuJ6ucRzPVCwHzYXErg39XRXJvX8Z4met5Z1zQAZey7LslE24p5YSeIPF0AYpn26ggP3JbsW0bRx7uMf8k/TlPEkBbjrQ+IQ6LdAOIe1motXNjzxDhTkYE8Z/iAq/Mq/Ts5xlCymxndsYqaZWj+Z7YMqyaESeeOxTHoL1L/gNkIwY0cfD1HjTplz0JbBmejEB4qTKDN6GAQ22A6EWNln8wi7tipd6VoIDuPDTYeg0w+INOeSJwp0U0z3nTcHrOjqAmDeh0mwkyrUSfIz0EvDosOcq1vCc2rhmnIFI5gBpjB2kDL9Q/owwS5lbKUiO/kO3fyzfYtC692OjMQikrbTdU0aHyg7Qood168572jjM8YfT5ycbxYOJluMAWUdXlutGMTRdYIAXGL4SkKcxijg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 8:02=E2=80=AFAM Chris Wiseman <chriswiseman@google.c=
om> wrote:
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
>
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
>
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
>
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
>
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

