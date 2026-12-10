Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DE82606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csvVKSet
Received: by kanga.kvack.org (Postfix)
	id 2C3F86B094F; Thu, 10 Dec 2026 15:13:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29BE66B0951; Thu, 10 Dec 2026 15:13:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B2446B0952; Thu, 10 Dec 2026 15:13:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A71B86B094F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:13:24 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 263721203EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:13:24 +0000 (UTC)
X-FDA: 85529173128.16.869FAA2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 3B7861C0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:13:22 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=csvVKSet;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796933602;
	b=jw/lsu92RQX3yUArPHXMuYJ0CsuviFhvS8B3QNbmhZnLslEOZvYewkMmRr2TgFVAHauJca
	x12kYI73PFw3JbmTnVD35u2e61vXiNhHszoybtHdrEhlYtD2EEVIWpFjpWdFdt3p6Wsn+q
	lCX6eUlKR0odJ5UWgq8yzpi5cvmHasc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796933602;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=10rjZT6rlDQWkepOOT3huA0WNQ1S2H5+ZIOvN+ycBWw=;
	b=aCx4dA6myP4TUh8VGkBDAM5Z/2QfgOCrgO721ti/o0NMmBWQFp+eO+d/RNQDJZbLSjfhhz
	KNFdxFR4OQW8eBR3gbGkBEALltZyypCG/Wu64eTfdy1UKvz2nG0lAVcPz6gf9kchMg7n8a
	HnlxI4VYwI+p2qaYIIS49RkQDDokQ5Q=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=csvVKSet;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C5E844D94
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:13:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178111F00A14
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933601;
	bh=10rjZT6rlDQWkepOOT3huA0WNQ1S2H5+ZIOvN+ycBWw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=csvVKSet0zP3cuFubEV98teAx1E/aVaHoosykg8Z5Xc0OAfopwyZglqOEGdAkEtqW
	 HqHUlpRnG+BjqiTdIqRvrs3URD4BddwARhd6Cno1akXzjeSYVf1GSiOQIyJHU40dQu
	 MUOAz2rqLas2IJfC1Yh+aoU54vZkkF6+8Jj6sWBKikaOwYSFbvohaHOXDW398z+vAt
	 ypvtofloqrjJxO0edl4dZEIbZheH5pjQj4Dl9JWRs8A+hdD9Bx7gvdvX4XZAcyYHxg
	 fAAVsxi61NNDOR3MG/nihghLG7BH0ITyw0oP72s72yobhR8ZNl3YnZIKZS+w5eRtE1
	 pprTKkb910ZXw==
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92106d5371dso1699296d6.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:13:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEm3mY+ZNJYJ3tGAn4Ed0aA4sQ7YLv4rsGWov5garkC7JDCgP3QSziaCuwcBRxw4ghUVmjHbSbPRA==@kvack.org
X-Gm-Message-State: AB4q+uHSFnX9r9sGc80AjLfii70wGVbrmEzWRa1nVwd4oju/xaFzmNMV
	Om/26ugnFAz0Gxv7OHmBXtD3E0b6L3AY2xQ7u7wiIOcAxjh4LlGXczywrdG1VSIYKjZ15KPaarA
	9gre/qGjih0yrF93OzLSXNEyqqo8rC1Y=
X-Received: by 2002:a05:6214:226b:b0:91e:85d8:f3ee with SMTP id
 6a1803df08f44-923e49b8942mr3360336d6.3.1796933600462; Thu, 10 Dec 2026
 12:13:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 04:13:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMKkMopFsKSZH6udT+pmX8XsNVD9qoEO9TrvfP7=hKLA@mail.gmail.com>
X-Gm-Features: Aa3M54qQSG4_A9dxOsYnbT3l86Rf21ksN3bE_VOU0Y7KEXYMl1t49W4h7SyXejk
Message-ID: <CAGsJ_4yMKkMopFsKSZH6udT+pmX8XsNVD9qoEO9TrvfP7=hKLA@mail.gmail.com>
Subject: Re: [PATCH 0/3] mm/mglru: fix premature OOM under min_ttl_ms
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 895ppw3exbsg93g1515hh6qo5tnemzge
X-Rspamd-Queue-Id: 3B7861C0004
X-HE-Tag: 1796933602-698809
X-HE-Meta: U2FsdGVkX1+VyVsmdyxCl6dxBfkWusOQ63iB839qi+4zBXqfwTIKGglBg/keS4+asl9yWAm1AIOUg9f1GuIAiYxPqIakQlmj58RrJFnSuzU5Nb9l3708ERtK8NM0m3LBgLTgnnWAyECr8YImMZ06RGy3AXXbwXUGfHzP00+op1BidudW5pqLs++gGol3bTg+J6FxzIw5iHGcFTAEbE+nbJmGx4eXfkAeK1b3uQUu2E0+qxMa5+Ol+6nxRkiVYRBsSnubUedOESu0bCIon4GJ6IPbO59lFUQUnP6uEIDYxTjMbkMVKRME4zPtTO80ERIv84oO2LwcivA5eQF763d3NYNyF/be77p1orpsW2uxO+xR3oqrLbt8owQ1KeqOJNNvacRXTpQBB5opF3qtad1s9BPdMxfmXyZyYAINTW08hEiAz/qMZkk1mDi1sI0M1rrbWp+CswcH+L1f8XwD3wGgfc9LWuAL2meFa2PQu+sHd6Q7IM8/xHipUEGpBfbzQ8b2ajERaSzY/I7HZYQRUmTEhslN/KLloV8NvU3Z/ATDMiljfEy3gofNR5sRsV9QWa88/c4nAjXKe7LljU1nIgiBbIdPNjX+a5YIvOd/fbenEoH4FpjTpr1s8Qq6GFl39F4U4cDYXxxMWPC7LQYI1NCKzvnNgd+wJgO19GoZFOX89T0gLgCp89zZ+ujEcn6B4VS7JFbIhr7fSxJ0P/KcJPG7pifhJ2f7ElaQtQU+Ocmc3tDotNeZ5dTvb7mjurAamxiwz3ig2uDbNJt9l7aa/ykeDy/NFYQQ2IvLwNJDA3TheHQKZ/RIa7A51UaCy8Cf4YyLdz8MhHST9+kYue4kIgT/JWsm5wMMhBGDQT+np/ZlDDulxhjVFR1ZEirRSZsTGJ43NC/C/BAzIShT3ErgoxklDpBA8O1MKX5AhPwd4hD5aPM/Bl/UnU0ujE6IrEnF9aWEzUZd7oo+yPEondRF+KL
 OcdOKmX8
 PmbLnQPkZUQ0FKK557kFk5cl0yjDgMw6IV9eik+p5/Ok8mBO8ZCVg3Io53y079UrNuUmfwEzIO+voJnT226vBB0TDGgXE11x6S0oDfBYg30MlYd1rOF+Yiu8LMw7zfkjdUfbecQhQV5zbknMKmKM8KiWNbSA/tiN9ANc6gpJBFuTrBD8DnTvUR217oivTEQOEI8+4iyVBXs5C9VxoRqNYi4qP4tSR4FujTv8uPXfzKYQnyElH7jhgagJ6s23U4whopYgysBaD0r02NILDO2N8AewvjoIxevPxcZlmikNX4WakxRGubgiTkbXFYJ4FlzrdHVvI0oy5jJAdp2crLs+FxHqLaqMeu1SuwuOmLi6V/lU5g201Oeo/kMa+LZEYCIk9vDsiD/Q2NAC7lVbvoqYcxRqvXrEbW5DQjID+Qq987BfVMz8vIjPVkFjzzfO0tIa35ancbK9GP0gBOajo3gAzq4EfycZvNKHEzjSOU/7VLJ/dUlr3d6HRh1NYMKhA2ICf0jNtIbUn5rdyaknOTbA5kBVb4j4bldWjRpnctSIfYggO60vWGCMuNXqxWXGb0hvqbYDWsmDmZjVX+e3r08xjoH3/DHxqUnN/HGoObIU8ceD4kv3W/oe0oLmGVQTrCPzNL/F8oh70ZL45Zsc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> This series fixes premature OOM kills in lru_gen_age_node() when
> min_ttl_ms is enabled, following the discussion with Barry Song and
> Bo Zhang [1].

[...]

> Xiang Liu (3):
>   mm/mglru: skip lru_gen_age_node() during boosted reclaim
>   mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
>   mm/mglru: clean up redundant set_initial_priority() and max_zone

Thanks for working on this! I noticed there is already a bug
report on Sashiko:

https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0

It's nice to see you addressing it here and helping share the workload.

I guess we could also add Reported-by and Closes tags for
the corresponding Sashiko bug report in v2?

Thanks
Barry

