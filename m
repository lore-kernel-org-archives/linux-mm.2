Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 104D2606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 04:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPHQqHnt
Received: by kanga.kvack.org (Postfix)
	id 2DEC96B05B1; Tue, 15 Dec 2026 23:36:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B6546B05B2; Tue, 15 Dec 2026 23:36:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1CCA46B05B4; Tue, 15 Dec 2026 23:36:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A41556B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:36:31 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 378771C4227
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:36:31 +0000 (UTC)
X-FDA: 85548584982.02.4F0EFAD
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6C7C6C0007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:36:29 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MPHQqHnt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797395789;
	b=1u7qqjwrfqnMgZ3cS8kNTwMuag009goNbWFxA2pvJ1SAjrYNpPUphDm7M5l4z/2XNs5ica
	OskRBJbQkokPahfnQNHBA7lVAb5bpm6eCAC2LfCocadxrnGn7Zp3LVqarA1wSinYKTlmdm
	dEqmgPLfpuzQQTbgeUwnfOPkwCk1h0A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797395789;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
	b=wm4tSQk1+4A+Hga69mcYWOn2rQd9c99dethJ2MK2drW8R2uTLqztGb+UEHJRiVZ5L9o2Rs
	/fM6gyRkbD8ucYxRKv7zJMm/5771cZXorJzhCh7KROM0WKj5IxYSaPTXfZduKs90u9rriy
	Xf4uPnuMPqYthJfjKe4uWTkdI/pM+qI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MPHQqHnt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of chenhongfeng0212@gmail.com designates 209.85.210.170 as permitted sender) smtp.mailfrom=chenhongfeng0212@gmail.com
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so136264b3a.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395788; x=1798000588; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=MPHQqHntt14wygZ7q45pzUg/j69acS2q7Wh0GXAI43nXdNla3ZjYmicSCEx/V7NwhF
         QBFvNeDkvpsCu17JmfMAT5HCG0h0i04o99jkkfKAGFe858FhrFyMjPwWb8qfirNkN7J+
         OJ0JsVQmjUZieVHSI7wftlwRIPzr4Bp9TIfjUTUcuUwWtCWK+E4vB+JGS+uasSVue0Qp
         mUosM2jqKegLaUN4XlK2ZXFVyOJjG1C8/pxvW2AOIgC2uOzhN8P+jvXZzoJBeCbj8zc+
         ZfjbjtzL1zW3BBdxQNNVszG4Db92OJU3mfH8HIVi/aHFj8TpuoENQ+anDkgVnkvmBMwH
         Mkcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395788; x=1798000588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=vOiIOh0rC10hLCXbUVshn+a8eSgrwovA5bdffATS+wEZn5biAKp+HCh9buHGB3qVeZ
         TV9QKEyE6gpS9PNVVBQ13CFodJQFB9k2V6VCnSFMS+GDmh6pYrj7vLmJ8KgnhbEGXyrb
         49yWxlJSO6ksNUIiR88RG2XddRLkt+1YV1wbGR2FxGGcCWQLNx6p53VaMYxNLztG0y2r
         yMWa/ajQk4TOp3SRRC48ljlSSJJMlJmfh5e7MbhI/lToU0fyLRfkrVv2W6Rvt0Pb3Gkr
         kIeDzJkydF3rDb0mVNWxC//sPtk3FHQVkellflKP49lvtYlUVQHTCKzqY+uh5doBF5Jf
         dEOQ==
X-Forwarded-Encrypted: i=1; AL+hErHnWLrgPfwVr3F4DRsEI582ZC+dNrV72u/B+85eqFh6ywpMT9DdfNvJ8MX4rs6+LiqNrE7XZ5+CzQ==@kvack.org
X-Gm-Message-State: AB4q+uEtn/Gl7kF97J97HCDeOOz3ow0XM77lRnUY887q9Bcs/HDPa+zD
	royWbrzH9RNfSyyDhfqpMxxet7HmAzQOBNZp5Zj6nrxLwHNC/RtTKc7e
X-Gm-Gg: AZFdTZcuURJQmHQpfAMI5jEBLdKGagxoWWen+8LHwIMxV1jy9FUhcry8KVxePx7sGYj
	znxTc744HJl+cCNUb9xDW2FJ05gVd7q0s9HcNZhveGvSTP+ROabqOA6YUd0K6LHHF9r5Dh8bTpA
	UC9yqOEy650Z6EdR4FBemY0yE46z2IEK5Y6F2q0vmGsezhqLzMlmsNYZU21n5s4jCP7Rw8gp8yG
	RXK7gzCAwBMTaaJZxOtBG+aXI1JOx+wBXN+3R+EKGVIvSuvtSew45iIhutPTc0FKGwfHkjPdXFw
	1d++gIHxf7qk91c874un3k/ahkbCv7kfSyQwJ18+/b1qK+e/a3XSFFMTBoMMwKzAwZ+oHw5Utko
	ce7qgbN4UzRBiZ8JYasX1r4+ep8lmCg/HAf/bC6vTAY7USY6YCxsVmfqjK/kfYhTMjpMjj+yIUP
	1KbHJ98mgvgECsQNMjYszD+Llc5yiGX4DuUSzzQFa+Io2AIaxqL+bNZYoYUlDiA6XfJzIf41ZYW
	oFi+ZUjOWIagyuhcniMuy6qB5cSp0F3FHfM3lQrfOuPMEqCe9+qybxVXvyGKukEj43oODTC9TaO
	8yguAi1iKKVtH1gXGYeTuRC3Rx2Nl50+Dr3QZXhJf9Cbzup7FlsEetu7fm48wfD+vAEfr1w=
X-Received: by 2002:a05:6a00:1896:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f0a287d32dmr918104b3a.23.1797395788109;
        Tue, 15 Dec 2026 20:36:28 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm3715343b3a.47.2026.12.15.20.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:36:27 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Wed, 16 Dec 2026 12:36:15 +0800
Message-ID: <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com> <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 6C7C6C0007
X-Stat-Signature: tm4e8y74tidgk8shx356e7bxqnct3f3j
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797395789-763677
X-HE-Meta: U2FsdGVkX1+aFHDBsQKcE6yOngIUt1MmTg/IZOTM3kt3MdwBmqk03sfBpG0BJUock9CU93DBjjf44z6QX30GZq8zQ2JPDeIKzHkiquSKIce4ZBn7MUUH+eDL0wb9KdwXB9FytdisLy1HMhZPf7KkUU4fYMKrcPgRctdr6qP7sz/hd4BOCX7b574y5brUEPTOLRvnAg3KV/4wPW5wJja81KG6fV35amlryHsVPt3MvxsOEFzmtewmmjzLlbIdqqYMHcFepmDx+L/nCzVPU4g6h6NBaTQ06hfaA4K/wiBhCjEkJEIfNmzXL7XyKc3OGKgSppsM3OfxAFvTDeuePyI2ULEURSv+KQDVPQHoAu1g6AwYWN1CruIEjnpB7OvLYnYySkjEA434dKeZw96FHgiaEnYQceVw+ki/BbpvN/KXt8xmTDH8DnJ3rL355+JEx69hRwatgqejtpRW5rLdEGgb4lu5eCDOdC5EQFaz9K28a9MT3WJVBOBBb7LhS+hhF28lbSB5VBmKhpFirWYg3EvTouT1GDC6GHjiO2D5fBrR+7SdpscMrZqbaCYXaWtjFIHhS+DnYeqVp5BAy3N0VFJfAEZyCH+UqAiotiizZqK7s21DWoiqGJ5W1Df2XLnCxjEjdY81aHdBVQjX3+AGdNc429vPpixJcHhQ8wkF0xHYHJqbvTiZkV6HKOGz7CT58AMOj9pXSPaKFEKHqbk6VSDiJYW5fsa1USGUSqmaMx/J9Y2yfGnwkMmSh2TqDGUkJJdOaZNof06V0ViFGMjV/cCkV3Exld4fiRLNURnofLQtFehiQeONcRXVo1qG76SBicMWU0nNc/8qp7LWrYPwHlhOyX+ah0R8z4Y/8jGA5GW4QQneCcVu6PuPL46SiIOiyMXuJ1rAaQOtqRumnXj6crNwq3BcqzKIlBbinR6nBBcAQg3AdY50nsCsZ+cIF5dUrnnTAKtEQcF0vwchqreBAl7
 gYA34yUy
 Kp5MFn/HflTgX/9U0YtezffglT1y7IaFEOT4Ml8l2OgoxWjWXGP+dG6gTcQvB7/DmkiUN7o3/m8QaL/DSGrtyD9muk9Rab68XKc4xBmLkOfUclH+NJ7T7bq+swWzHP3vfD/gqvKIUadacAOv3BqDxhjaqZ9FdXBBJ96mCtWVEtOpuXNJvhio6Qm3JwebuwOjNlfarAMnnhIH2zT/0qY3hYP14OhEDWHPvWa/+qRKczremXz7NvsE5UtVZdRY4IrX0GniKbcb2p6gbOxOsbTd1aB4BoXpYlzw2Df3A8eNbzNWfpyl7llK8oVI3ldaGNPL56PFoUmsHqAfp6p0gqbWhsXbtb0TCV9Di4gL7d99CcFKwqA2oRa2asitZs3br7JlEN5/4impC6ILXAFd2H0f+HpvkWNJ+zWkdHsZ6nrpUgzfO1EckFbRGVjNNUKyDN4Tnx6OM0Bsfo1onBWv8mH5letB3CHGP07uZwDjaIMyC4YboDM7OzfVesfipzoXvgQc7kkfNT2NyiMNQ52KSY4ee1QvUf/ENGphkjOa8Rk4VMbsPtME4Z9K6mofC/Er4fIIHxztUYJ81hxQvJBEfLFfyI7MtKiNCDrOdWtbBvtx+HcHEmwMuKzFCUJY3tL0hXWi7g7iM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 4:51 AM Barry Song <baohua@kernel.org> wrote:
>
> Having reviewed both patchsets, I think the following three patches
> should go in first:
>
>   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
>   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
>   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
>
> Then, the remaining patches in Yosry's series:
>
>   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->lock
>   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
>   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helper
>   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
>   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
>   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
>   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
>
> and Hongfeng's series:
>
>   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
>   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> swap_slot_free_notify()
>   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
>   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
>
> could be combined into a single series.

Hi Barry, Yosry,

I appreciate that. This plan works for me.

I will combine the rest of Yosry's series with mine into one series, on
top of the three zswap patches once Yosry resends them. Yosry's patches
keep his authorship.

> I noticed quite a bit of overlap between Yosry's patch 8/10
> ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
>
> I think Hongfeng could use Yosry's implementation, perhaps with
> a Co-developed-by tag for Hongfeng if appropriate.

Agreed. I will use Yosry's implementation for the overlapping part, and
move the prefetch into a separate patch with its own data.

> As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> when freeing"), I think we still need more data from real-world
> workloads. We could collect some data on Android to help decide
> whether to keep this optimization in the series or drop it.

I will collect data on Android phones and report back before deciding
on patch 9/10.

Thanks,
Hongfeng

