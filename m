Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5751D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUhcVwcJ
Received: by kanga.kvack.org (Postfix)
	id 810E76B05BE; Tue, 15 Dec 2026 14:24:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E8336B05BF; Tue, 15 Dec 2026 14:24:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 725E96B05C0; Tue, 15 Dec 2026 14:24:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4D10A6B05BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:31 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E112B12080B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:30 +0000 (UTC)
X-FDA: 85547193900.10.1B640D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 09699A0019
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:28 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUhcVwcJ;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362669;
	b=M72pAeDioHiYQsNc24HjtZd+OuQse4kbbodvHg/QzM2NlzxHdzPa9iaDoBu8tldpY55IsX
	K+Dw+WAO/97JnqvM2SkjdqreYEtxDxIOXYDXMkaiccJ2ZS+Ap1cGMne4wjwjCiizKbj8BF
	qD+q9v0BuaSR/UrfKOYO2NMqgu10ucQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362669;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EmHJbsTxKLyFMkUPEWufarWpiOrDLJO7VJ/thz5F71U=;
	b=lo3zqve+oSfnz7eezXyilLvKg8dK7azKn9ETZY+OqEkREOywOv81X3F7QmIW9GxyyC/f6q
	YnxBaecxa8blOy8Q/FqutIFio8TToIuv7pj91a+LsfRo3i/hT01rmA4ja8vzgpFTI+xv8a
	Dx9lgney5s9cIXzh0gRuG4PWd0RyyJs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YUhcVwcJ;
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7FE3C61D12
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383751F0156B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362668;
	bh=EmHJbsTxKLyFMkUPEWufarWpiOrDLJO7VJ/thz5F71U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YUhcVwcJotG5D6VLNRxQun5j1g3kwp0rkGCQfYwtNiiznIkVBsnfRshIFkZFWHUSq
	 2QHL2h1WnUOwL3mQwq8cyYdwrp8CfMOMJCzQpYvAMKsiI8iEcEYOdQS2exKmKqpkaN
	 5IyxDA5b0hQOOAaeUMrJ2xn6eIQjgRsOFZmcKJEhtDMF8Dnive5qD5AgTC7rScYBUY
	 4I2DPhHDD7RcgIIEqFaF7DHuNfdgXmDKmlhBUzVyMW8Eg8vEc6daWAWsvWBbjO4T5U
	 bH345DsGcQ8LyFni+jDLjCea8W/PzM3RtmL/J1kw1O5xWCvyrHEw6huFmYKnN0GdRx
	 f36owWAbo3bXw==
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc81984fceso351532137.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:24:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH7wo/8dATSBGESOiyutrpI1SjQvcjasdSh5rdvwKC1li02QgczkApTKNtNta0pebI1T44Xi2b/ZQ==@kvack.org
X-Gm-Message-State: AB4q+uHP6yOZ7/H1RhhYjU+DwUsUK9McLsAkUYLfajmNpi1eYB5CXLpS
	Ypok6lXW2USi7qu/5OfvQ15RO8cF9SO3Xu+ypYg5GwBdM61KcGI0ID2ZGqr5PvC0vRCuw/dG/ge
	+iA3fgyisGc7/C8FQRhHTVNiKVQvc74w=
X-Received: by 2002:a05:6102:2926:b0:7db:ea6:922b with SMTP id
 ada2fe7eead31-7dbd0267bd5mr253907137.21.1797362667496; Tue, 15 Dec 2026
 11:24:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
 <20261215131554.799168-3-liuxiang.277@bytedance.com> <sashiko-outbox-271323@kernel.org>
In-Reply-To: <sashiko-outbox-271323@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 03:24:15 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xFeUb9aR1zXYTywD5=uROeWxOnraw3ic8o-bjGC1mG5w@mail.gmail.com>
X-Gm-Features: Aa3M54o60tp7rgY5YMvQCw4TcVvUoMllKih8RL0o7cHVNz7ae_pFgy2IE7TBC8E
Message-ID: <CAGsJ_4xFeUb9aR1zXYTywD5=uROeWxOnraw3ic8o-bjGC1mG5w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] mm/mglru: drop set_initial_priority() from lru_gen_age_node()
To: sashiko-reviews@lists.linux.dev
Cc: Xiang Liu <liuxiang.277@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Bo Zhang <zhangbo56@xiaomi.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 09699A0019
X-Rspamd-Server: rspam03
X-Stat-Signature: mh9ww9oxnpfbb8cwgosyswwokpn45351
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797362668-614537
X-HE-Meta: U2FsdGVkX18STrPcYJGUhY1mNdm0Z+pMv9ManE4smqE34Zvg/k63+WDrScSN0QP7sVDH5jICm0SLHhW7etnSimWSw2xlDaWOGUFqeiZ/TcsIHiwfp7qRzg4L4ggnuCGEKIMvE70OM/Ddw/Mmz6eghMvbJJsrbnOnK0PtBxrm4GFlzii1C2/8ZSDbPzqETMcbwvH2iOataehMB149tNXeH/vrI2xXPRsggMdXH7Fs60qf0kR9bBI2S79Fkwk1yufrzmjnMVwksra/3ftXthtz1fRasTIMTeNc8hQT6gkWI0rT2U2/nyfwcLhbzf4U1qofz5qX6h6vLsJljbs4xxpdM5d21mWXIu3WCHL1bwPuGSmAC3gD3bLiYa8fSiqTI1kKKnwRDDV8nNS5Dsnavxm6AhHfQuD3cqNovau349un8aCFSarrGfN8EmnVRaRco5x1IA3gU4Wj+tYXlsw2F9PzKUr9VD/1LYX4ATlhelwYYp2fqHL/ghupZBt3lMo+yy/jAtUVKLFOM+CbbeLI+yASiRQK8tsDys5TKGHDn0tWJckFIOYZbYddPxKNlI2e3qgZhvFxtpo9YRBpw+XlxtjbCXwYMDk1GYdtYFc0us3dB7fEqnGnNiXBKSmMk39zjwj/rgyP9bPk4lJbrWf339S2wJRpy04L0TSqUgnvl73I1aIuBDCnqbCNAT5Si3W0/SY/AyB1S0OQftDcMoqgkRRM+RCVmIbCQM+mxeP+uN8G5TEXXfVO6a3dHl0RWWeS5e4yzTcZ35Hm3iqiGxN7VJU+ld96H5gNb0Fq5jCBsZ2kIRC1q1tsVBjG1lCHyMgvrTon7rODObeGDTM6+Ca6wGoZEq++xBcNCvlrutF2kJDf4QrAhYw/reF9IR6IV6dmRR+dxJjqodxnKD90ejV/b+EjlHqmoKvY4MerhcakX3pgUGSA7E1Ma+3uA8eQjfOfTTFfrbWZMRh2sMp2A6xYMw6
 5odh9PNw
 sBB2G0vn9rzzOHICFFGQrtljzhNoPhwjNNUpwjsR6QpXyGVLJZurmwqzm5M6A6Ip4WAv5BWHBKNcF2i5r54bV/gL/gZYMV5Jk4kfnuf7AJB7iRwH5tE2LknXZO5//jXlsRB1dPbd8lcz0eNpewOMA4BGEhGD5pAhmHiFaPPua3G/xe2wermPvzVTGDA53a1a8ldd5m69KprfT1jqPfk5/n3HS8m93YnmT46F4UEEjvkOSF5buO6WifDNPR8k3WaeYLELe2g84gD3nkjWEMJvohXbohphC+EqUTbdfNqAk2un/3RTQUU4mZzCd/yTLkx+I34IoA+4Fm28uD7AwAiNZ8XRV+z0FhciMZ5PiFeiY6Qsrn0Ijx+DtaUoX5fB2+LOT0r/0uAXob80aJNvqpKVaR0agTHRxZWlIJ0JQSILW3A423ZPKHxxrkIIxozd+//KRjONPuJXPJ4E09MiI+uj9FCzCyk2ieU8IMEYVWlUeSxg5BfWx6QQodsFOSNQo3DxYjY5ySWhsK8sggXryMiDxoRi8Yi54c/44GNjmvuaYGpwhh6sa5bYFCjjXZBnjCB6GGvcTlmuFdtRQKQTO+OPWH9/AsvK9QmyIl/yybwkqlejQysGQyEiTFDCz8d/AVc6m1YYNwEptcgkFnu+QOJTsNJxMWA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 3:22=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm/mglru: premature OOM regression before priority cap in
>   lru_gen_age_node()
> - [Low] mm/mglru: inaccurate commit message and misleading Fixes tag
> --

Yep, I've checked Sashiko's comment, and there's nothing wrong
with the code here. We just need to squash this patch into
patch 3/3, making it a two-patch series.

Thanks,
Barry

