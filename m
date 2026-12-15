Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B66B5606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcmbc0cY
Received: by kanga.kvack.org (Postfix)
	id 55A6D6B05C2; Tue, 15 Dec 2026 14:28:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50A4C6B05C3; Tue, 15 Dec 2026 14:28:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FA256B05C4; Tue, 15 Dec 2026 14:28:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C2D166B05C2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:28:09 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 64F2FA7CDD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:28:09 +0000 (UTC)
X-FDA: 85547203098.22.2EB0259
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8BE10A000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:28:07 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lcmbc0cY;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362887;
	b=VbciChKwKD4so9VvQ7lUIIqujpv6IwL45jxRTzzdMXWN+mAMWu2I4ejr8QXG9SlMMfw7WW
	fVZ/d3TrGcTHprfgNWY6R2KsD5zyqXJXJhedDaPzEeO0uOTUJ6cruZ/uv9KA8Vgjey8g67
	4D9yk+9t+SQP3a0XfGSx+ahZ+az/1uU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5w4em1g2QkDtGPU1odBrN9kWKHuaUwzz7wmmvLo3wik=;
	b=D5sve6QMEcKMoNkl1aPWPxvN9ExJvcUjvjIsTlJ9H4709h2lO7chyGWeboFcEz6WOUY9QA
	l0c1CBqjixmea+rkgnZSsFMBsVJeNfOprqcutGJsFZXYevbeU5VaaLZJbXxVBKlAE8zUtW
	3lw4hatOFvRa6Py9IHglbqwBYZ0fna0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lcmbc0cY;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0522861F67
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:28:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D851F0156D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362886;
	bh=5w4em1g2QkDtGPU1odBrN9kWKHuaUwzz7wmmvLo3wik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lcmbc0cYC00WYK3c9DaKEpqBX3m4U/nfwilMS4uCST20ICHUGKGHipyCAm0QWhbGY
	 zDwnHiP8IWNCcDZQloU2sSFbu1vH1Nc1+JHkKnfHDL/vQ5w3FvQatvhxjKFY6kaymd
	 sKu7Fdn8kzxzpq1Hy1iTbijSVP2IpPHY7qCyGdDZ1WaBfvtVma7TMgexg/h6JloXhg
	 l6BiTl3P0BC0VlbDaGzd4CuUhfQZkUvpPYL8PLwix8WmaXf5MOFGrhBnX1Kq1D5ZMd
	 yvhhrUOUakql4IynsNcZ2zXNIaT/R1hL2lpGPZK2tDUJB7nOUTAFNkTjdnQMTf8lMG
	 zPNOhnSZpLoAA==
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9908c849564so288784241.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:28:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH//KPO6i3emrCc+XBZZL6q28Zp2eXLLGE+KDkXjXJQ+oWEWL3GUW9s3jY4Focqd+SdbUJbO2LuBQ==@kvack.org
X-Gm-Message-State: AB4q+uGuaLRbjlZw6yq5esEYinrV4L5NpcXZtFitevmsxdjLOfi7u10x
	83NHglYLMiWVL1e50X0aFeJm4BsJD4UMjEyvmXDqZsvyHEaX17Pf02hl276Kzb32g9aj0rbYe7g
	9r4QNhRl+KgetSsrddwDrC6vJcrklJjI=
X-Received: by 2002:a05:6123:552:10b0:5f0:35c:60ff with SMTP id
 71dfb90a1353d-5f1ab6d7f8bmr477039e0c.22.1797362886033; Tue, 15 Dec 2026
 11:28:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131554.799168-1-liuxiang.277@bytedance.com> <20261215131554.799168-4-liuxiang.277@bytedance.com>
In-Reply-To: <20261215131554.799168-4-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 03:27:54 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wM2_LYpdJXnJNvpvnAk9i_wiVUSAd8aLwrYLLU0fufcw@mail.gmail.com>
X-Gm-Features: Aa3M54rXZdPl3SLvHrx-J8hX5OU0sOX-91v4GzZkDNsGjVdgmQN3qf4H4cmWprU
Message-ID: <CAGsJ_4wM2_LYpdJXnJNvpvnAk9i_wiVUSAd8aLwrYLLU0fufcw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/mglru: cap priority in lruvec_is_reclaimable()
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 8BE10A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: dmdwpi4n8ojctdyyt4i6e896ate7fuot
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797362887-65035
X-HE-Meta: U2FsdGVkX1+b1MLRKNnQXiSt6/rdcHbNBITllx2YU4Ni6l9/jxcOMlZGlWJ9cpgM+sGQ08xPNjZxdie5IbSG548D78CLzcAEmSxtaBJq3tPJLaDV922YIpYkzzGd8cDCycuB0jxkibHbfR6yUPmPdZI/qoU8QyKy0LAZLYiPVVLqVuZvSuGiz4NEj5weH7Qo5gvGw41RGvXE6slC92FgV4GMB8K9GyqrNsSjeE82naKHdKPop2VhkUkROAsNzxZXMfJ01sWfCJTmfQgP2BTdX0UdkfXTHv1rBMD9GfXY40YWZvdchggorMvAa+8QUXRYa7dYZI90GVD7TK95t/hfFdQjQ1wphi76rDzKPIbmowoxKLh+OgIyLka2J13z9RwAqWMlO1wvaAvTkxJ+RDrLLyGqO0UMW3+fGfwzFmWvb0Q9y9tGW83//6DWA8M61JIH9NMdlTulderdHDfPlmfUy0Z4JtzvhML1sGxhDnpbBIvyyAgMXSGImC3kuzulf0ocZMn5D7nIoy/FxwYdz0i1gEuXRITop2dzGYnPWKtq/IWNJApCy8jVGPXr0qTR34czOxs8hV/oN1gn69ZdsCVeNZp/EcQ5YjynSL7JRgbwBMlo1fDKkwitbHqux3bMp4pPmAQ6SskKA9Ed9geHj4/XcgI2i4c/pRXte5tEJCMAaH87BHWQZZAIOOuwQRL4kBemBiIK0lB2qGn3HnjHcb7Q6Q3QB3V63Yk5zLxDIT/kKIJXF0juMDua4/PluBjSuadDj3N5+PbQtcvHisIUyvLDRoQ66Es/lPNkbOQSuzezd3DRHLc/JoDwTLIkt9kVpJu0Wrda7NoMD7XX9yH6sPLn5KQGgRtKhT2FVpIpwBS+VSvBObc71ufTuWSTg5Z3N5dosFi112wEn1EjgDRC3ZzwPXv/3P04RletgiRqeGTqR07XlK7AMMoLgw+kUTgwVxh8Wb+7HBwOGpGR0U0M+/D
 ASkunDPn
 yCRdEQ9dFLFWJpap0iRUCVTe7BiujoTWHcxVmcFLitNBCyEzDt8TVHdrFIcQh+bKl6fz+MPKKgiQbaWfwiqliA1fMAWkAmc0QCu8uDHjxXEOh1u8NTLoHWrw8criLyOhsveYyjYNPoXzWUTQuCRaJYsVRzf7ug4d7UiP4ZSX4skado7vlXuSB4UiS+LHJ9QRWitzTxLBwg+yC0We8gpo5w3r6Jj8s7IAIHN1CsK/+h6YW2FPSBuXHhSHMOKf6WP6Zj1iazSNXDliddbADUvG+wDL6lR/zW9iRErV7/hvrUgKLxD5XCd8Ds6fyt5gHmXRWSnls5FOAfCl+WLeObjNFmSRnsG3qT+3z71k+sh8q5nND4mHdvAMuzGgl8Qsy4woHyqOmkt81u/tzOqUMOLZIMyy8rg8GGaeYKiCadNRifPSVuWLzp8QvCeBimnQTs3VAevfia8ztR99s2t6IpOd0FfxZZ0GSOwCrEavw/qEvb/sEP/RlIbjtbPzU0Ghj+hTsFxgjyr7VDV/I5qtgOMiNFWEe2G6f591pRameGlD60oF/LA6+f6acPoE+uEUTL3H7cmbyr9wLVPecelOBy9Asbt9HMqPoWA/riAae2sAYJW0tGZrbBhsv8NWrs1szH1FkMP6kOq6J2i1FhTOtWM3R2xOSKIQ71yadaFW2NOudidguA2qNnip1sR9IPzCQYOkAB4rSb1cgFWZ9VmlSH5k2PEoeGGRp56AVvAkG7dnMYUP6KvookAurBkXTO7EuHtfVaCfxY2OLU2KqHnoILF2++sYaOXtlUTgnigH3A1THEcGYck59kn+1kuqnULZySmUboxgG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 9:17=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> lruvec_is_reclaimable() currently evaluates lruvec_is_sizable() using
> total >> sc->priority.  On the first pass, sc->priority is DEF_PRIORITY
> (12), which requires a single memcg to hold at least 4,096 evictable
> pages (16 MiB with 4 KiB pages) to be considered sizable.
>
> While per-memcg (total >> sc->priority) works progressively in
> shrink_one() -- skipping small memcgs first and scanning them later as
> balance_pgdat() lowers sc->priority -- reusing it at DEF_PRIORITY in
> lru_gen_age_node() turns it into an irreversible first-pass OOM gate.
> On a system with many small memcgs (for example, 100 memcgs each
> holding fewer than 16 MiB of expired cold page cache), every memcg
> fails lruvec_is_sizable() on the first pass and kswapd triggers a
> premature OOM even though hundreds of megabytes of expired cache are
> available to reclaim.
>
> Pass an explicit priority parameter to lruvec_is_sizable(), and cap it
> in lruvec_is_reclaimable() at DEF_PRIORITY / 2 (6, matching the lower
> bound of set_initial_priority()).  This provides three benefits while
> preserving the existing loose min_ttl semantics:
>
> - For sc->priority in [DEF_PRIORITY / 2, DEF_PRIORITY], each memcg only
>   needs at least 64 evictable pages (256 KiB) to defer OOM, avoiding
>   premature OOM across many small memcgs without being affected by
>   set_initial_priority().
> - Empty memcgs (whose timestamps are never aged) and tiny idle system
>   cgroups (< 256 KiB) still evaluate to 0 and cannot aggregate to
>   suppress min_ttl OOM while shrink_one() does not enforce per-memcg
>   min_ttl.
> - Below DEF_PRIORITY / 2, it continues to track balance_pgdat()'s
>   priority decay down to sc->priority =3D=3D 1, where 1-page residual
>   memcgs still evaluate to 1 >> 1 =3D=3D 0 and cannot permanently suppres=
s
>   OOM.
>
> Verified in a 512 MiB QEMU VM with MGLRU enabled:
> - Many small memcgs (72 prefilled + up to 176 total memcgs, <=3D 4 MiB
>   clean ext4 file cache each, min_ttl_ms=3D1000): baseline OOM-killed the
>   reader at group 110 (oom_kill=3D1), while patched completed all 176
>   groups and reclaimed 62,150 pages via kswapd (oom_kill=3D0).
> - Protected memcg (one memcg holding 160 MiB of expired file cache below
>   memory.min=3D220M, alongside an unprotected young pressure memcg,
>   min_ttl_ms=3D20000): kswapd OOM-killed the unprotected memcg while
>   keeping the 160 MiB protected cache completely intact.
> - 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
>   each -- 70 pages total >=3D MIN_LRU_BATCH, each below the 64-page
>   per-memcg floor -- alongside a young pressure memcg allocating anon
>   memory, min_ttl_ms=3D10000): kswapd still triggered OOM on the young
>   pressure memcg, confirming 1-page and sub-256 KiB expired memcgs
>   cannot aggregate to suppress min_ttl OOM.
> - Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
>   or 20 empty expired memcgs, alongside a young pressure memcg,
>   min_ttl_ms=3D10000): kswapd triggered OOM as expected.
>
> Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard"=
)
> Reported-by: Barry Song <baohua@kernel.org>
> Closes: https://patch.msgid.link/20261114200803.23129-13-baohua@kernel.or=
g
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d44=
1a0
> Suggested-by: Barry Song <baohua@kernel.org>
> Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.=
277@bytedance.com/
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---

Feel free to squash patch 2/3 into this one and address the nit
below. Once that's done, feel free to add:

Acked-by: Barry Song <baohua@kernel.org>

>  static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control=
 *sc,
> -               int max_zone)
> +                             int max_zone, int priority)

Nit: no need for an extra tab here.

Thanks,
Barry

