Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD05F606A33C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCXisiCn
Received: by kanga.kvack.org (Postfix)
	id BEDC16B00EF; Wed, 16 Dec 2026 11:37:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9F6C6B05B4; Wed, 16 Dec 2026 11:37:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A676A6B05B5; Wed, 16 Dec 2026 11:37:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 32DBE6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:37:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B54371C1EB7
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:37:50 +0000 (UTC)
X-FDA: 85550402700.22.0CF183D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id BFB24160009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:37:48 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gCXisiCn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797439068;
	b=10ENW3qFxqQ979SQ3FtaGsiw7DGWvPuyVvtxD52gfZUJf/Vv6d9OszSJOcsAIzp7vRAmWj
	evou2X4Ek8qdOGnhEYXXMlejrof1XJxLPvabxYLvadBfbzrxzY4LowsgcG56gAQ4tnfb1j
	MlNcJ2+NVqaOgiRk48NyK4xwMLQQptA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797439068;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8PQkI34rxjkFGa8mp6gw9aw9HsAYiR94Ejy0szCBh2w=;
	b=dH2VwRLbvjhuflHI4tsKNrOHuh14r3wnd6R8f9gjCLKjdQPPry+WxtqFc8bAl81gADDei8
	5Z9lFN1ngMrj0HU6T57Tq3cIKyd3fJiFK57/tRSFvJ67omzpDciPf3CcShsFy2V7UL66P9
	fryVzUXCKX9WLkJUL5JR64KnE6xB8Uk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gCXisiCn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E80BB4598D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:37:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C65B71F01569
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439067;
	bh=8PQkI34rxjkFGa8mp6gw9aw9HsAYiR94Ejy0szCBh2w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gCXisiCnDl+k/zAS0d0KahzFd4fiT1mpoXoamG893XVTz1Z7DGKXgnaXoVqs6HbVL
	 FDfE02yQkkXvQqZT1V8a7tqsjtr6hzJgvT2JYFKOfMb+qaRPW1yaJnct+ytXCBrSXb
	 INMjVgl5KjPViBxbRkeSVHV9X8jXxAIjytpQ5MOXXH/jCfwTgxMX+vCg2XBGbjQg8w
	 ORWWoL8FZAaMZBoiI5fCFSyUYRMiF2yMx7k1S4FnPOZvT6aqc17tDE2EVXA363PlXZ
	 Sh/Z1oKufUWhmTS924xbad0CaIq9X4j729h/y4JL/hjqnkCFPV722StQKn189bkdsk
	 CS5pdP5so5lpg==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5235be7be9so345157566b.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:37:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdMqbjkfYTnq21pUBbg3m9hBQguoX3qwUnPH4VGcGRmKvLshk2hqMDah7n/fHKr8n9CX65qtS1MQ==@kvack.org
X-Gm-Message-State: AB4q+uF2LpDqdJ1qsyTlU6VmJm4SkuBUPusXraEiM1IJZ7o+PlPf0H2N
	rTH766DrVorWFO2RVIBhps9CGgRUvxGjX3f/uOZd9k/tlL+X5EYNSgGyEWQDJbNCs3eP+yZXfn1
	NdxwlnKTZANhNlLDua4Eu+idtF4mzwwc=
X-Received: by 2002:a17:907:2d9e:b0:c56:9055:25d7 with SMTP id
 a640c23a62f3a-c56905527b4mr74736166b.15.1797439066775; Wed, 16 Dec 2026
 08:37:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:37:33 -0800
X-Gmail-Original-Message-ID: <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
X-Gm-Features: Aa3M54q6ozjYwSb4dQpgVkC4w1Z27lq5VAQG9wex1u1oTI_sWi9KSeZGnPZLTwc
Message-ID: <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: s6qstdjozejwpiihkebudwdiewuekfbp
X-Rspamd-Queue-Id: BFB24160009
X-HE-Tag: 1797439068-432708
X-HE-Meta: U2FsdGVkX1/BFVzmXFLirEcoRsC0JH5Zf1jLxVQEk8eRzSq9EnlAzeKiIplxj3Dva+eKT3D12130CGZV6yxAts6lgNNH4IrLE+0W1nHYmPF7LrkaPWghU2k6j4CX4fzRIwqbUr6UZZD3NnC+FXv18o/QYi1coPE2+f86dmJaFATEjvJhl5NlXKbFmii4ZAON+seKf4r436p+ZNYwg+N10Tw3sApq9Dgd5Kbu6rsfbvGXvJhD4lrEErzMBYQvydP0orik3PgG1mMeJweBapbEBlZ+ELTLHb8k1grl+KkgEP+iP70pP4YK5vICrlFM0KMhd9fyTOEPOMbJNUwabQkoMSZ/nc6IaoghFqRDLaPAXTfqZJIuXtHGuJOkEeNLgOdcqre4GxCDBrr14dq0kMY8mccgkSuLHfLG6mG3AkSgkEez3MOcFLqfFR3XXjq1fHM+2d+4SaEChzYwm8NZgO/EyiK7lmUdqyWU6A7Q/bjmWDqGzGba690muWVu1rEpiwtRJ9dz3p5eoAOZAhu2D1u6APkqAqGa3bXEcsy+zCJEhY4giXCurTgjiK9Eqo+62pHupA3D4Hb3boAp+y42M7mWyXumtCB42W9LS+MXQbyI2olUGYnBFqQ9VrWktUbQme98R8rlktFX2a9evwpWtBouBpU67V0WhXgYH49yzXhLfLUjv7jQuEq7ZwwdWiG50V9K1CRx5eQS3LCCHuJfIOXy3cN9U7HzxB5/QD3tO1GV7eMnifGKInsNqXpJ9ZvDlZXrCFzbWkjWaann+d9ysw+Qp0Col11pCZaMH3X7ZlzXsgXowTqXnVa8PQvUKjvmZUaYiPJo44XJo587RCvU6wC2h5GQwWpWfpOaPBFZByUzw+KNQiJu73ws3jxgox9MloM/y+YwOAh74wG89fjjNvqW/7IDW5REl7+DWXpepJmF6aSX7uxFtO7O7S6L/KE30tRdWYNNxyQwCiPMPDTNbxL
 7GedN/Si
 AqIybKnjiO196Yl7QVUisZOSmRKhjA08nNyXpwLRSSBrFc+PDu0ZSPwC3qsjpXdmDqO8oN0QEdjg/HWJxymUH5S6sM5R3C9/M84Rf+aZ8PwKt9vgRUuZ8S/ImgJCMTa1wT0lnIo3ZIYT5eQCj8+Ewtq7UzBee0ICkrkQ3PZkE5CyU25eTbRzoWhDzh1xGRKLCA/nIiWkHgJLhwz7p6HtDp9apfUJSjRvV2LPpcAZAAOy0pYDfXZWsSHWXQ9Gh+5ogpCGdTdHVkQ7A5Tjt6EJ4BCl3CoLgMv+86Etlioou16nob5dnRMFx0GLMQvHvdQaU7UW73VtqgUojg1INGwGj+OfO+nRPLkri12HWEdGTn6aq4k96yDE+3EVqVhuon5OJrkp77eFYRJvPF8c4MW/zreRD4o/ovgOVSf1nvIdh8+56YY9bGnj4ZKYuFOFmTAXcvDb1XPdNQ0s8nyM/VJUdjCI9FiN3670da8rc2YdNS9vVcmdSdRkp0Zqbi7/ma6EBsPwfx/UqCuIouxy51vxaBjyXur9A9DQSsH0ST7Z5Ek3gX3GEYay38nBu2btpHAUJuw4Qtf1Yz2h53xGAu72OGqxT7HU3BO49pY2reB+CIq30iMwRA1Y+mzdWXI947Vyo8zzkeT684s4sr5HEg32t3h0ffauLgnB7out9wE2ieKRMQ1Hiu6eLsZrFDYzF/zAmYcUf+LiEifZcGdC/X7dYXeUwVjMZmay+RXVQp34920+n2+5RbVJUl35DzsA+wLOW0H8GmDCVyWIhzLrngbmyCID6ERCxm3lyTwqTTQL18E/G+Dnc8T+j59WVVRfGA6a5r3sAEQdcrte61hyJYyjIjFtD5bnlVOgRw7ZF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 7:45=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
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

LGTM, thanks:

Reviewed-by: Yosry Ahmed <yosry@kernel.org>

Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
while locking the swap cluster.

