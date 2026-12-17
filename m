Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C66E9606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM8vkuma
Received: by kanga.kvack.org (Postfix)
	id 45EBA6B05B3; Thu, 17 Dec 2026 11:25:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3E7AE6B05BA; Thu, 17 Dec 2026 11:25:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2890F6B05BB; Thu, 17 Dec 2026 11:25:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F102C6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:25:38 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8973A4035A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:25:38 +0000 (UTC)
X-FDA: 85554000756.21.E127BC5
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf04.hostedemail.com (Postfix) with ESMTP id 840AC4001A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:25:36 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SM8vkuma;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797524736;
	b=immzZGPM1hgOtRA+QvHVYcRbkCmgaGOzx+1oV72z+UjUkMlMmj2zdjjkZiBulcboac5Vhv
	sEBZ/3YB3yA3nT3wOSsE2eq5/omZAo3VUPwETNWyQPo3M7NthU6jA/4lM+MA3j2y2LUaYo
	4efFe003W+X1CoTIxvMX0kPLj2k9Afo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524736;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
	b=OnF3tw0gO7D+naZxggGosHKwpsCKT1xSWtizLaSr0gyg8af0cXFaZQL2h6hpnsv0CEbqQm
	9xoe13P2ZgostPVkK9gEim9RGGg87fYaCqTvBExlLb7vvfpoprvdNYgGT5JyyqtO4wmS7P
	0wN6JeNk/q69yj4nkXPCxycQSl5yto0=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SM8vkuma;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so783594a91.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:25:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524735; cv=none;
        d=google.com; s=arc-20260327;
        b=f5+wBftJTY5OTZiazXeyEgsHbGc6eLxSnAhLgdNRyyswvjyqgFFPV6epkEu4SY16qg
         yAZiQAAfOobqaPV4ZiAVENa4Ka/ujnGcGy1huatvziB7Wa8dLumkBa5hiynqYUd7q9UZ
         H4tCJu8ct5rGhQuh7mhPIEkSF346LXAmYBoTzUwm5zCXO9+wzoVwVBMf2JJDRj3YWtU2
         7BVNhY2ioA7J6gc/Bna05zr2gpZlhZHvPGz/dhsGemdu6IR428ieRMZYQc2BLWe/5ApG
         f/qLUM5bLCsbBvB14f/B9jDxamvFYV1aKXvi2tgAsutjkgYrnhqkEonnwWI5K/9Xe0+5
         ll2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        fh=r4MW0bFWFxgsxKNKEb19Ll/RxTqRgDBWla2bvbZRuTc=;
        b=KiocvYPbbOWSBYyXhucFQpsa0Q4DWlo2T5Etv5iK0Ihm2z59xBJ8JA9pREhXYoXV+l
         /jwiHRWfLqJTkNdadJILojeg0IVTEVv9tCL50J0uKPCscCr23tnJp+vIsKyJ3LVNxZ0E
         qaHEqfCke5cfj02E31cEmvB1byZ2UfVZTy8J15PfjbfJXxTpJ23WUPVDnRhT7nkJ54uX
         Wfz9+vTPxd8xWfRPoej3SV6zLR7TPQ2mWdaUv3yzHbXCsrPjEP0WcDv5lbf3YpkZfD5w
         j5+VHQK+/f+zA4IUcFvGysaX8UKEFc5SZMkCL1mEwIFvwZMGBAjwUwR41rk1w3XB/YNF
         uClw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524735; x=1798129535; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        b=SM8vkumalwr1hL4bnjlSM3+UJNuxqzq7Ajgozcf/EXrWHm9fvKcNPjg+3QTMSgqolC
         AlLE6G19J+DLkJUUtXxLdcCDIO6UCdIXQMnKZdD9+9C34D9PAEgDJsCNE38P5QQuzKr3
         +4wFJNZfIRGMnhMj8gIK15fRv5iaKlJKlQ2o+XEuuwx1H7q6fgfJv40H+UZkFd5ZBK72
         DvSCL2PprtPvq0su4XG777X3utg4827pjFJtiPS3XKyrGl80QinNAPsxApqTTEthy4nz
         FmwHQ2g4Wkax8koF/QQ7AaO6COZSiUmS3R36FgN52JMvoI4EGpnxTsGIcXc9ajecvD04
         4axg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524735; x=1798129535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGtWzFgv3MBTZCqZIzg6EfOJbOrh/H7d8lkjwt9XY7w=;
        b=nWSqNPABkgwj2tuIF/KWgb910n3eKqqZFgbhr+y+B9zTI50i5KI5DobKp/TWMjm2yu
         jT3vbs5PfuOU4qy2sXcHLmLp1hSIb6gBgjIPtfv2AJXVq9guZPYdBAWVY8F87MAyrzF0
         bmtCjFcEhn0i99g3iSm47ySxvJQPSIpPvf12t8J9LP56B8wc/+s5fKXp4U9MpfhYDGkB
         bVPxOpnCyhgMt+zkM4Njeor7n0WjFjcfYGoHAp38I0VctovIQN7osU5LCoxKcBvUOFGb
         B8gk3II0CUH/KomxkimTJ+4RCbEw6QyEgqxx40t0aOmhuZr3TJs30SCNuv6PLSiSDVtl
         DJ2Q==
X-Forwarded-Encrypted: i=1; AL+hErEqKuBqB+NF1XWwnJp+PraF9KbLwfBVYm8IieUiSHy/utjBx2GnvJtm87/1fnDPCKeGELtccaxmMw==@kvack.org
X-Gm-Message-State: AB4q+uGenpn7LOEXuPXreEG3hLpvCoCtVbDHTj/CksQsL+W2ztFJQn6b
	8BFZkJCq/7QKLhosHaAU8QXGg4IHv3O5JXRR+ZQpgOjSbmhm2t4FkjIOagBnXeFebkrp3L/iHPx
	ixiOwuaDq4T/zjbb4uZyXpA+QgJVOiSA=
X-Gm-Gg: AZFdTZcxDEOqDpZUH+xYIsOFrhbB8f+GrLn+0YBt9LOb9OR1tZgNfGowIdtC/b1ZyHw
	3qmnjWhMQfLdIcZv2LLkVGuO0hhPG6nDL3E1SSGtm4LGsfxftZIf2GAu3zEJdfLu5hQgAp+IkyF
	pUPC9cN10Leoxrak2vAf8cNtazljSx0zC0xZZwpXdP2+AsMQP+HwW8M2jayqHPF60q6n/0MuTZZ
	Sc2x3gqEOzpXfB6n3ghhFfMQID9Rm5wu4ZlaN3EzO+ha/YG30xkISeRFLylebEfZRlRNdVdcDQC
	42cWAf1I12HFQxF0fKqxIx2QmzONpBsUTykhW+gKNI3uOIJTJI3TPfJw7abOier70CYyoYofYal
	cpH+f/WO8PExh9TtXArrsn7S92oK66R44rpCs4lmo41o08fr2Tp+5+HEnkvSbxPx4nRj5cSThbW
	OQIxX+p57mBRAHtw==
X-Received: by 2002:a17:90b:2244:b0:3b4:1d3e:3d5b with SMTP id
 98e67ed59e1d1-3b95e5a44abmr2689184a91.28.1797524735230; Thu, 17 Dec 2026
 08:25:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 18 Dec 2026 00:24:53 +0800
X-Gm-Features: Aa3M54qPvHksmQ4xUox2lkujZe8fZx1THhGE0oXWQGXcfKgTuO_jSSw_tb3gysc
Message-ID: <CAMgjq7ATPFh4JNKEj0axiP_kUjbXuthDG5H34agoQEV9ngejQg@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Nhat Pham <nphamcs@gmail.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 8nrcr7o84qd1sqfqooeube4kz3mq9mph
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 840AC4001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797524736-448973
X-HE-Meta: U2FsdGVkX1/zr9zzheEIEurwPZDWrGh2/kEkspv0WL6GgtqDxrQOJpzTZWZqQ2XOW7+2YsphzY/0aqLTu3VI7YU/Tp9phG6IakJFXgVICYSDnjohUNWfwCHFllmRigiFmB90t2qp8Yu7aj9PCXHAJmxevsuwdZNmaE3Va8DfztOcAY9VsFuWROD2aB+hOVWfobCCTXnJtCAYhrUGWt4hWF/+SPfKJnKTVNCk7I0ZkJdxE4dM7lfA66y8HgwmSBQQgZUwk5SxDrAIgLGt967XJiWIb41yQIVO+81IWNeT2l8IyVF7BA7ESluqbNOGfVe5ysnuJ2AOFSIUc22hZKfpq4hrCkrAyVntLUuYw8rcFLUhJipFR//g0ZbJoLNWROOI7cJpBnZSKv4c+dd2YWurx3TnXLWCSz+L6hDHRy2Z/sOJ4Mkotg9DcUMpCw7mDAwz2yBQlsR11jimk57nqk48l28MqtUysrQ/qYqU3J9eDg6eOBDn7mfYwneB2Qc22oej3WnUyEWHkFY52Iqb8RrPdSzjD8Htav4vKj/q5B3jN3x9HJASAtk7Di34CoqcokX7NSaLNL4HAWMEI9NChlSD5pH3x3Xc+uK9Ofkyb2ybcdh3o6OBAAmIPh4jLkvZlMrQj0I3iZTbyZV74QbL93iKzEZ4nm0ZwGPWo5kQbdvdtS6AGNq+uRU8sh4R9UGDmlhv3IvWVFMLrbMvCXTghiuD0wJh+gUnCPfkHgFIYxj5DyOnp6LZaL7KIKUvWeSegss3oSuLa1yIwWeIa4PTzkZ1mRKUtbEy73Vrl9jLSzAO/QFabjPFsydi7Sct5r/Xcc2NlZyaAj/SzfPakN9V7iTgvzCMCTJFvgeMTcauCTy1A9nuGOdV539dd5QktJA3a94dPOtIoszYoIFKdgCmXY9+N1pl27aVg/1edirhD5isq6TqjlN+D1GCVfKoNPKotbCs3xfKOqSGAJEm/xA660o
 y3BLMql+
 SmBWDuTbZw+q9pHzYRyqctH7hkBHmgXXYh9K14AZHi8TGkl0aGS/L/LkvjmcKI+xbXofr22wM3ZG8/wIP5FcbM7yo/pOSpMfasZ5U19EJeYH+fQemFiCkSgso4Z3TneY5uoC5cEjXMyrIeuWDFEmOLHWcStOMc3uP/J3FVa/aMtI3OwgCmnDoByfWUnL4EDMyv5YpwcbZArhjko9aIIDWlDIZc4nQiKCmsUozG0ms75JMpaEAHx71r6iBXqgw5WY2ve8pEiGaU7/ypsC9dOazTiDdH8w1emneYDaxTmO1SpEiQyc0QwXRP9X+aOKbnc2Zo0+h0d2NrroEsmKdGRDviMF8cWlcfpwNWiLnFIvC65cxjrrXDLm/HLhp6yzFOafcr943uPEs84UHa2W1g+rzemrzHw/XBIIzHcexvxHboivxUYu43fz9yefl1FRxu2v57D3R9BA3ddXMoMzgIanyeJE8kXS9JBbprOVq9vrk8CciRk1AveOJQi1YOGFJ6Muf75vhak3b454sfvNgSY7D7G/s++4SOcLe89y1eksf/2nxLj4Y5FGe9C9YPSttSK29DPs872hmhZ31m/g/i0WuWnrs9MPAshAFrlR3LrsYZXRcWGy3jiPizExB7V2dbXN7OSbuJP4cAYDWruPCrWEtnrCo9KxgtQ5inlRzDiMb2I4WcWjVV2fR7SyYvdbE4Vtn+/qqtvNZyfM+xDNXlsDTFYQWVd5umQNu35D0B/wqbUs9jJzyodKDTNTDPTHHqIJBdBqWODlgjpFqMcCRD0cX3EchOtP83wTPx9VbAOUyASMxmm9/IWRu9MAyE+RKWNXVIJG+oVni0nB06OHFzLmrAlMvf9igd8XbNIkgDqlarYPDVnoiOxQ8KadekSf/0eIzzf9FfCeuEz9XIWl9pAb9VgircQWLpH90vAotVsZ28gEbsNtxZ6QO73gTaqtBWBGvZsIQ4RtrBGMfx3l60U7XViVKKB2S
 u2MFqKrJ
 cstP2RoctTY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
ev> wrote:
>
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as it
> is never taken from IRQ context. The only reason is __memcg1_swapout(),
> which requires its caller to disable IRQs.
>
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>
> Then take the swap cluster lock in __remove_mapping() without disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
> ---
>  include/linux/mmdebug.h |  6 ------
>  lib/Kconfig.debug       |  3 ---
>  mm/memcontrol-v1.c      | 13 ++++++-------
>  mm/swap_state.c         |  3 +--
>  mm/vmscan.c             |  6 +++---
>  5 files changed, 10 insertions(+), 21 deletions(-)
>
> diff --git a/include/linux/mmdebug.h b/include/linux/mmdebug.h
> index ab60ffba08f5..dcfb20564bce 100644
> --- a/include/linux/mmdebug.h
> +++ b/include/linux/mmdebug.h
> @@ -142,12 +142,6 @@ void vma_iter_dump_tree(const struct vma_iterator *v=
mi);
>  #define VM_WARN(cond, format...) BUILD_BUG_ON_INVALID(cond)
>  #endif /* CONFIG_DEBUG_VM */
>
> -#ifdef CONFIG_DEBUG_VM_IRQSOFF
> -#define VM_WARN_ON_IRQS_ENABLED() WARN_ON_ONCE(!irqs_disabled())
> -#else
> -#define VM_WARN_ON_IRQS_ENABLED() do { } while (0)
> -#endif
> -
>  #ifdef CONFIG_DEBUG_VIRTUAL
>  #define VIRTUAL_BUG_ON(cond) BUG_ON(cond)
>  #else
> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
> index 2d22638ec13a..f63c89ee7d95 100644
> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -871,9 +871,6 @@ config DEBUG_VFS
>
>           If unsure, say N.
>
> -config DEBUG_VM_IRQSOFF
> -       def_bool DEBUG_VM && !PREEMPT_RT
> -
>  config DEBUG_VM
>         bool "Debug VM"
>         depends on DEBUG_KERNEL
> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f286888507..70d54c712a47 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -264,7 +264,7 @@ void memcg1_commit_charge(struct folio *folio, struct=
 mem_cgroup *memcg)
>   * folio->swap.
>   *
>   * Context: folio must be isolated, unmapped, locked and is just about t=
o
> - * be freed, and caller must disable IRQs and hold the swap cluster lock=
.
> + * be freed, and caller must hold the swap cluster lock.
>   */
>  void __memcg1_swapout(struct folio *folio, struct swap_cluster_info *ci)
>  {
> @@ -272,6 +272,7 @@ void __memcg1_swapout(struct folio *folio, struct swa=
p_cluster_info *ci)
>         struct obj_cgroup *objcg;
>         unsigned int nr_entries;
>         unsigned short private_id;
> +       unsigned long flags;
>
>         VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
>         VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> @@ -314,15 +315,13 @@ void __memcg1_swapout(struct folio *folio, struct s=
wap_cluster_info *ci)
>         }
>
>         /*
> -        * The caller must hold the swap cluster lock with IRQ off. It is
> -        * important here to have the interrupts disabled because it is t=
he
> -        * only synchronisation we have for updating the per-CPU variable=
s.
> +        * The uncharge path can update the per-CPU event counters from I=
RQ
> +        * context, so disable IRQs while updating them here.
>          */
> -       preempt_disable_nested();
> -       VM_WARN_ON_IRQS_ENABLED();
> +       local_irq_save(flags);
>         memcg1_charge_statistics(memcg, -folio_nr_pages(folio));
> -       preempt_enable_nested();
>         memcg1_check_events(memcg);
> +       local_irq_restore(flags);
>
>         rcu_read_unlock();
>         obj_cgroup_put(objcg);
> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index 886b58bea86b..3ab1a2e5d8b5 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -328,8 +328,7 @@ static void __swap_cache_do_del_folio(struct swap_clu=
ster_info *ci,
>   *
>   * Context: Caller must ensure the folio is locked and in the swap cache
>   * using the index of @entry, and lock the cluster that holds the entrie=
s.
> - * If @swapout is set, the folio should be in reclaim path and IRQs
> - * should be disabled.
> + * If @swapout is set, the folio should be in reclaim path.
>   */
>  void __swap_cache_del_folio(struct swap_cluster_info *ci, struct folio *=
folio,
>                             swp_entry_t entry, void *shadow, bool swapout=
)
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f3..a395d4c4f061 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -649,7 +649,7 @@ static int __remove_mapping(struct address_space *map=
ping, struct folio *folio,
>         BUG_ON(mapping !=3D folio_mapping(folio));
>
>         if (folio_test_swapcache(folio)) {
> -               ci =3D swap_cluster_get_and_lock_irq(folio);
> +               ci =3D swap_cluster_get_and_lock(folio);
>         } else {
>                 spin_lock(&mapping->host->i_lock);
>                 xa_lock_irq(&mapping->i_pages);
> @@ -695,7 +695,7 @@ static int __remove_mapping(struct address_space *map=
ping, struct folio *folio,
>                 if (reclaimed && !mapping_exiting(mapping))
>                         shadow =3D workingset_eviction(folio, target_memc=
g);
>                 __swap_cache_del_folio(ci, folio, swap, shadow, true);
> -               swap_cluster_unlock_irq(ci);
> +               swap_cluster_unlock(ci);

Thanks!

Reviewed-by: Kairui Song <kasong@tencent.com>

