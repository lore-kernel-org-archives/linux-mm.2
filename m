Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7DE6606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyVTc5Sf
Received: by kanga.kvack.org (Postfix)
	id 845156B00EF; Mon, 14 Dec 2026 13:16:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F73F6B05B1; Mon, 14 Dec 2026 13:16:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E4D96B05B2; Mon, 14 Dec 2026 13:16:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BC0866B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:16:42 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5136240E84
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:16:42 +0000 (UTC)
X-FDA: 85543394244.05.3E82E24
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	by imf03.hostedemail.com (Postfix) with ESMTP id 33DA820017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:16:40 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eyVTc5Sf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797272200;
	b=Qj2PEQUBPL2BHutYqGlmcfLTzeQkL/S3Xpkw/WYQbnvlfKV9eMptFbzC7dXNDiNjI1Q1CK
	viVTJ9JzCCGXvqiEZ/qstAE0qESnazuNOLQYCeuDZ0y+C5Z1I7azve4UI/cYaKSGsc3PfB
	k7juWza7Adn11WflORbfEwdb+h9vYUc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
	b=XN9rxB9rdF+D6xaFxF0/zF+dBPF9m1D53EoH/ANoJX709vMZ5T2/NmJy98yXlx7DM26LEI
	a5ie93D8FeqeIaiLwGHrm0NBeX3pV8tDLaonLbQTgZ/0z2sVyFm5+4UUA9mt7u6rMEPYn2
	AmXJMJq2s221JKcSUMiNjmy2M5Ifho4=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eyVTc5Sf;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.210.171 as permitted sender) smtp.mailfrom=ryncsn@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1749163b3a.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:16:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272199; cv=none;
        d=google.com; s=arc-20260327;
        b=DceQ+Ob/pQA87dbmsQ8QCWT0SUY3Vyk9ERDImL0pmjYEebRyS53ZaTl+HyvlUWX+ZW
         WngjZgLD/tn2h9mltJTlMfHhoQ7trkiKlsE/UNQ8vLBHAePKLMwYwtQ32PEDE4NGYg1v
         yCs3DxRdHQS4dY5cesev09HI8I19zkQrUKoRLwkYVLvbkdTnWmuANEfr4pfYJbDJpH38
         DyW31ES9wKA3Ju/ziSIwkF3bR75BaGQiMc1maxS/CQMAKp5D6a3kAViwOoZXqCPQCzgg
         +7rINr+IRu5ug0mGn7+fNrRr9Vb1HzW91TdNlNsqzbno9SHEMDxlKZNs/TRc+j3dKVfJ
         J/Qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
        fh=PQN/WEyp6q9pvhsLyVuuqdRwDcnLZzi8aS7iFvRZBv4=;
        b=XafPrBmNU81au4dFdvw187EykrGaCGopk0DR1YYQRI3kKGahizFdxfPbyeBRSQY7ko
         Hd8VpwoMYY6ZPhAhghC/mFrYaT+Z6OOwtjHfWMHrACSMH3sFYPqy1nHOMwa5GoJAWOMU
         K3tVMdG2AR1oCFA37r3ZQ5LTpbXeHIEDgGFmECgO7wlS3jw0K2DqIwmj/FVnwU7GcJnu
         urmvGNsu8NEQ6FVxIsnSciph4zmbr8SICoQHcOrusYtU4eViniUjf7ubUdMd4z0+R1f6
         tlCAxHwP3hq9DBJbX+fxd3hQO0V95hbNotC7qJsTPGHnEDEg50o5Na13mDUuCyzqxB41
         1L4g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272199; x=1797876999; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
        b=eyVTc5SfMbtkBMY0agGAgjnBadWQHzttW3BxUVP8vDk+tItwXgjunV2vVRCjXHkGVS
         15mh+TMRgXaRAparECwoOx2Eyz1YYwWCq4RQsTXw12iGujFmiwq1JYsoxA414jV/fHvb
         sSiDhZ6MrT/S6po0T1HHddnETgFHWNcuzOVwWdkuByty9iWeFlMmhhYL7+0hIgoxRJ/B
         xfxOXkVAW7y8VBD9oQ3nh6H2rUBlgc/dH/hI6M//FoTnP/Atg1lwKhZVFfnnVMKMkC5D
         k+CZFOOBWVKF2jhjM3Jm4PNa9TvD+qXle20BC36zZGKpQZPmDp++WAQvNfTD/kDI18Ny
         FZ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272199; x=1797876999;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
        b=ZgQ29kyqE4pu4XG9Vdn6Tmu1p8UvBaWsBUZ7rl4vmZM9Ze+cLAxbQjx7/5A6JIY8xH
         DYJA0+2S1VLZFisQJqD7mKvQFiCExHK7q7VWLWopzGsQZPcTc3KBdr22u2xmFPwao0X2
         RFmG23jnERBNvtrKhjJQr7bBUVIKTiiqQU9bLJDFAN1oEC+JA/2QYNodpGR1bPOAwB6K
         zu1iC64ZeWK1XwO9LcCUffV4gwGPFcnyi94f90lWp+BtN1+djtYoRds4EYp+HqkyyxNA
         raBgAWZXRsfTiO7ortcr+5yZLADJXLBocJhDvY1N3mLUEJcyU9JtYQ/qhVn/4ToLGtn6
         mEiA==
X-Forwarded-Encrypted: i=1; AL+hErFKH3q62VYbiHIdkQjGoI0pMvgUjS2OXIpZ8XOz/351upMysCRtOUrfjinpNb58lmlUkhF19s+Mzg==@kvack.org
X-Gm-Message-State: AB4q+uH5i35XGsnNzBUE7+mLpcrd32cdszCQ+54ejt5ZeMdwEUpZq6au
	zcHYqDhUeTUU8qozTZrm28dkHGjOgAcNSlNA71Vif3Irtzm0zTXXP0Jm+fnj9rRgTo4iNVfh5ef
	S19MEBc5UV3ENuYMGrJCRVg0l31+c/sM=
X-Gm-Gg: AZFdTZdxv7PEFDgYSioeL4D8lVm/uIHc6AXUapkbjs5VEatWPcxWvnHd9FXo1rqp9K8
	rzvIJpjWuZd+163vZ0pEktfE09gdRZ6CwCNaSZWDtgL5ShPeQ1lv3rjkEYDvYvhyAsHUD0o4gqe
	t+WqNnv0aujaRIMoeld48O2532RH/piIts3nqzZtNUd8MEAZgFgl2bY/itCKNjKwns2rlWaXgZC
	i4/dy/D76YG8Kw/XNlYhSspKzNsOGmesEO6kJKnmhaYi94C8t/Cb0b+GKmbkI6v0ZhzFHtiRXYR
	Gxwab9wXAwFexvT+cJdouA1TOm+Qx0QDCMD1DI0IzWL6SJB4CtIG+mZdp7YlRQj4Mf8aGcZS5oJ
	VZfr6y6MZcupNpiYUyyASDmduCZHyJ4lRSZfUR8aNyvVmPuBWwNtpKnIQ2GLo0q8yhWW1YQ==
X-Received: by 2002:a05:6a00:32cf:b0:8e3:c62:3f05 with SMTP id
 d2e1a72fcca58-8e9ebf6679dmr5562531b3a.57.1797272198689; Mon, 14 Dec 2026
 10:16:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
In-Reply-To: <20261209193504.737094-1-shakeel.butt@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 02:16:00 +0800
X-Gm-Features: Aa3M54rPP-G5WmiabEKXIG-sMMkHPHnjjSh0bidUgNlx5im4D0CpsOA6_yy_ghU
Message-ID: <CAMgjq7BRTdtLZ5LEEA6vj7qu8jntt9DEuthjpViiiZCgwKEX=g@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] mm, memcg: stop orphaned swap cache from using up
 memcg IDs
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: eudtr6bnm3uoc89szbwjno8bqow91ph6
X-Rspamd-Queue-Id: 33DA820017
X-HE-Tag: 1797272200-439066
X-HE-Meta: U2FsdGVkX18setz3Xf7EOku/cOgqV37Yprcmiq529HsdES7eYpvkLQyO3BRm1IwayKuHu6w/v39O0pN86DA29Jie4O6kv8/f+vqsW54JMl59ucVuqFwF37IFpgVbqJQrtchsKi9JG5I5xjigWii/S2GT3wNtHjsSbDb+WMlOyFl1Ll1oM5A7MeDM2AvgcTwq87DXOJAB+9AG1cbyw8AUiLuLejhrPEaQeHUwy8ss9CL3M2vy127mpkh22raKxa9uZleIYS7Z7UA/p0we5yH5YjtKhl2oWmb9QGyDQ3e/Blc/n9wEN6BbJWhrqWpHbHBNJ0m5V3NWru0J5t1pelipCC0JKgD6U3BG7FHVltkzKAMQElzoJb+dcIiivDP7YpTfrierlje7f1K2lQ8CPyV8AB/+q8lN8FNrdhaWdNlhU+vQpWj/nb38zrNBr3TtTBIehftZkxdtPh6t5t79It92BXBtWBAJQPm2IV0aeifKekJ06oYU4Fjlf4LLGrF0r4HM7x4eQCLUQAftJqI1FejSWaTvX5WOgywiRWSsy+bXMM/mtnMOUjgRKGCrDznkbYjNmTpBCZdSbFTLbSIS5VIn7SZuEJ48W6UoxTJlo9Db1cGHtHlEQC9YiZ1sAB8AS4kU7l0ni3O0VWlqTH+2Q40/yoOnf7LM+B6KSIPH/4xGudoxfyztyiwFYwjN7HHvKHL9a1tvIQ9MWd3HXmWFGMAf07oTt1xh9izvBZe+hQVoCsiN9pWryi2QNxPtzQO0Xucy2rIv9YFaBX+TZ/lFzDLLRdvv515orn7PMrGvTMQDVF0YOHiYFyY1NaSzzIchIons8kU9CJT9IvFGl9avy/fo0rmExi37vAjAmWhG9CusPC4K0W05T51Lt9GAzTS33qFFDbmodVjF17TKBXryWb8Nim9lP87JT6kjm//GzJ+sne9huATmo0NIYvDZZ6yxHxnBxG+yhRHPCACNDTu3Yup
 o3W4H5b+
 csTmDQv+UC2FBboWd+bFcIwl0RyJfJkkIGHO5FFd77PF8n+UltP8Wbq8UEyefq6JfmCm7GYPnNYyPnDdp3VFZUkq0EprGPpKzB1UGiQrSCsR0S6JPitDU4o1S1u4Ceat7P6s4pnga7jVXWaZdwPT8V/A/GrSMpQuaAYWxGXn8OjZcQ1yOgYnv0hJxbQSX88o39gnNW9w5OuoMKNQG3ZG9JMIEuA8NCS+W9mAHT0F5QMbe5njN5GTw8f0tPkNIM/JSCaIQrU6DRO4pkHBh5uYWeZPI2BaZeNk7irFzpONcQJfQUk8PzY/s1GSCKEWnqm2zG9bo2IIoNyCutjeEvRHaGAXtExACemcRmEbqwwh4J/vjRuifuOuPOfOqklvCYbuvT2kLWSvSr+mXIW+BIhVfQwfZbacCRFtXBTjEhYRhE6bKgWaBcApaR+7P78xUd2ocmOE2XWTSDWOT/u9gLJjM2+35AEVMF1FtvOKTpG2spJ83w8Pnk9TBEdTSecSEaqO4yuh4n3iD1G2U9/05XBa5UI66EAp5jyxRLxHmnjVzysbvdW0Kfn9BcA9OarwzAKdPg8ZTeP7oUyxwF6oMdLeXjAJrI/cAsY6uGvK1KcqAR0CJ5ZDDysZ/y7zZk0F86tiVKLMJ2l6utOKyrXQqECb4eb9VA8K3SvWDFl7elIUHCEeL5kU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 3:36=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> On Meta hosts that run many short-lived cgroups, about 13,000 new ones
> per hour, creating a memory cgroup started to fail with -EBUSY. All
> 65,535 memcg IDs were in use, nearly all by deleted cgroups, so systemd
> could not start units and container setup failed. drgn showed what held
> the IDs:

Hello Shakeel,

>
> - a 7.1 host: 58,431 IDs in use; 57,803 of the 57,806 dead ones held
>   only by orphaned swap cache, 262K slots (1 GB)
> - a 6.16 host: 22,777 IDs in use; all 22,284 dead ones held only by
>   orphaned swap cache, 1M slots (4 GB)

We had a similiar problem but with a different source, we are seening
that swapped out shmem pins the ID. And they can't be reclaimed, until
umount or swapoff, so I think the root fix should be something like:
https://lore.kernel.org/linux-mm/20261209-b4-objcg-map-v1-0-a896dc7ca970@te=
ncent.com/

Not saying I'm agains your fix :-D, actually I agree with fixing it
first. And orphaned swap cache is a problem, and we have another
related report and fix attempt here:
https://lore.kernel.org/linux-mm/20261014090821.227366-1-jiayuan.chen@linux=
.dev/

>
> An orphan is a swap cache folio that nothing maps and whose swap slots
> have no references. It can never be swapped back in, but it keeps its
> memory and its slots until LRU reclaim frees it. Each slot records the
> ID of its memcg, and the ID stays allocated while any slot records it,
> even after the cgroup is deleted.
>
> On these hosts, reclaim did not free the orphans for days. memory.low
> protects the parent cgroups, and since LRU reparenting (f1cf8d2f36dc)
> the deleted cgroups no longer hold the folios, so reclaim of those
> cgroups does not find them either. That makes orphans pile up faster on
> 7.1 than on 6.16, but both leak.
>
> On 7.1, the leak still shows up in nr_dying_subsys_memory in
> cgroup.stat, because a deleted memcg stays around while its ID is held.
> Since commit 8290f45995f5 ("memcg: move memcg private ID refcount to
> objcg") in 7.4, the memcg is freed and only its ID stays, so that count
> can be 0 while the IDs run out. Then the only sign the kernel gives is
> the warning from "memcg: warn when memory cgroup IDs run out", which is
> already in mm-unstable.
>
> The kernel normally removes such a folio from the swap cache when the
> last reference to its slots, or its last mapping, goes away. Each patch
> fixes a case where that does not happen:
>
> - Patch 1: the folio is locked or under writeback at that moment. Retry
>   from a delayed work, and sweep all swap clusters if the retry queue
>   overflows.
> - Patch 2: the process exits while the folio is unmapped for migration
>   or a split, or a split hands back an orphan.
> - Patch 3: do_swap_page() maps a KSM copy and drops the last swap
>   reference of the original.
> - Patch 4: reclaim gives swap to a folio whose process has already
>   exited. This was the largest source in a VM test.

Hmm, will this cover all paths that can leave orphaned swap cache?
Seem not and this is best-effort?

What about reclaiming from the swap-cluster side instead? The existing
per-device reclaim worker could be extended from full_clusters to sweep
in-use clusters with cache, just an idea though.

> Swap slots can also outlive their cgroup for reasons that are not bugs,
> for example a tmpfs file left behind. This series does not change that.
>
> The series is based on mm-everything-2026-12-09-17-42, which already has
> two related patches: "memcg: free the private ID of a memcg that never
> comes online" [1] and "memcg: warn when memory cgroup IDs run out" [2].
>
> Testing in a VM with 8 CPUs, 4 GB of memory and 8 GB of swap:
>
> - 1,200 short-lived cgroups, 8 at a time, that each swap under
>   memory.high and exit, under global memory pressure and with
>   memory.low on their parent. Dead memcg IDs left at the end:
>
>                                  without the series   with it
>     v7.4-rc3                     132, 27, 21, 39,     0 in 5 runs
>                                  15, 108
>     mm-everything-2026-11-30     51, 17               0 in 5 runs
>     mm-everything-2026-12-09     26, 62, 2            0 in 5 runs
>

Thanks, nice result! I'll take a deeper look later.

>
> Shakeel
>
> Shakeel Butt (4):
>   mm/swap: free orphaned swap cache instead of leaving it to reclaim
>   mm: free swap cache that migration or a split leaves unmapped
>   mm/memory: free the swap cache folio that a KSM copy leaves behind
>   mm/vmscan: don't give swap to an anon folio that nothing maps
>
>  mm/huge_memory.c |  10 +-
>  mm/memory.c      |   6 ++
>  mm/migrate.c     |   9 ++
>  mm/swap.h        |  17 +++
>  mm/swap_state.c  |  12 ++-
>  mm/swapfile.c    | 263 ++++++++++++++++++++++++++++++++++++++++++++++-
>  mm/vmscan.c      |  35 +++++++
>  7 files changed, 343 insertions(+), 9 deletions(-)
>
>
> base-commit: 19fa4df9d8ae762bdf939dae7c9aa72793a59737
> --
> 2.53.1-Meta
>
>

