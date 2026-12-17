Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5701B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 02:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qW/7nwfE
Received: by kanga.kvack.org (Postfix)
	id 5E1816B05B4; Wed, 16 Dec 2026 21:45:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 591F66B05B5; Wed, 16 Dec 2026 21:45:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40D896B05B6; Wed, 16 Dec 2026 21:45:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 002086B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:45:42 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 78B17160148
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:45:42 +0000 (UTC)
X-FDA: 85551934524.12.B8471D8
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf30.hostedemail.com (Postfix) with ESMTP id 80E5680005
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:45:40 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="qW/7nwfE";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797475540;
	b=LPgLTs8+luH0+AB8sQM2+Epg3a7ZNaxKXMnKm/Cpf6TzJbzjLc3mR+VE3Wg8JvZwGWE6w0
	+c+zisaKdtuSYDyg/0WZmInjDcX+iMB9+hMWwQE0rHSTxs81hgJq46S94Oqeqn3e8M9M7s
	lERDNryl6OqWTxdwunfeL6BXTiP3Vts=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797475540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
	b=xna6WHkuQjwR3a7xq4Rl6T35j7nD1Yqx8oS8I/5QHzK5c9c/4hwGAWk8yvsEomLffJcbP+
	aV9/VdafrlNY5akh4GUXQ5kk0MpiF8XwRjSqyACupC7o9EV9PWZUPngB1x4mWYye6bkgIY
	Oy1YJXjoH2BZBffeuPWVZoTyAcJEKko=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="qW/7nwfE";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.54 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so2009345e9.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 18:45:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475539; cv=none;
        d=google.com; s=arc-20260327;
        b=KzjUZZ7RWSs0vCED+LKvNHapAAfXasoseOgYi9KmGpZTvwjXMd9VZgEINRQ4q6pUFD
         I8QbVPWILzMzgrQ2D0EKw7wkTtwQ1uRu5cQ/xWXjOkEcqtgxxvto7l+ofNfx5h75Sy9d
         KBxldHNXXiw9ZOeWUA1vv7sLbrxBrDD34w0jLLx9l5uw2WzBLBiVa+Bg0/X7bQsvU16Y
         rl18GBzJrQzns+5W3nVGPQWgjXnvHsBlReIZ4z3eYwUm4Zt2zYsnkkBVscPRmUmf+Y/5
         jc1058ej5d3QOQuk7w1luySumd7/7hqpPF1zyGt4f7BBWSHoK5JWw9NjZ78yaTKrL5k+
         VONA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
        fh=9fYjuLdzgEHtnhfi1DIlE4QFyDeJ4Mvv9oUi1WAFRtc=;
        b=DlX1hK4dvekd95mJ+X9lgKxeBYyZdNGXiOlbJZ1Z1v4I629GZInvCJGN98/FT4rYam
         seVlDKo9EyDSly0ptxGQmKxDB9ZjpD6qzJ/hP6lKkAWVMPZwmLgoYIu3brhXVBdyrfab
         IGEEnwFhNmQ+sfzA869IK23BOAqi6z4kdlvdvjOll00By5fPXierM4LeSomXkmxsp3Et
         ep/pfSv5tDx7SlStXQgJkidnUv4JJU/ORoN53ebC58TG+dCL+KErRUtZFMqY7w+DMQ76
         1KTXvBGbxajyw46DZD80z9iv5dprqf6cdDSx18nm7MJzN2F7QBe+nIRMK3uG5043PsYU
         JP1g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475539; x=1798080339; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
        b=qW/7nwfESwJlc7+G8G+oEGqAR6Qwg0yUUPZ5NK+TK2CA06lpduuZpTdf1qFQ+RbkLT
         7rB7Z0gS7/BNcjVfXEMZ5fCzheR/lKAlbu5sFLTyXaGJSu/oM4PLQO3MUfZWKmHMojuZ
         2GyY0mHW/zpVxStans5iv4S/lqlncIfKernkMiKoR4UGkzpcUqB91+RvRC1e5LuzBdY7
         29ICvBg3KS/+5q/YBprJXpVd0/7gCjLiWPPn+wtMPSFda4eTI4JZe4tIK4edHUhbpgC1
         qKbd11A4m9b71dsyUwJJOFbw8C50EN7IjlFAibl8H4wvKV8zkq2ifiOJZmXiaRYV+aNX
         lu4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475539; x=1798080339;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wRnYLxE8c6p+OrdDYzMOLmc8wlUwPstjl/sXJHCj0l8=;
        b=ZK7XWe5sIZjoTkeSFLKQmkmCqcXAU+55GLX6gSReq0b3wELjlFoJqLumZ/YhUZbcLC
         xw26jkjdPFabXDM1Mc05jCJBEE4qt9qMp8QOsnz9a/8mJ4V1nevfW4Fr05TgICssmZrl
         zjq7ZKHwsWj5+QhQ7wh/ZUp1DKZWRIxK+j++b5ZNARTLIk3E9f2p38dZ4/bqcGcrYEq0
         4gCXSqnl0jOrr5qEloUVlEX+YZmX75JMEg2Gu3of5kwWhEyT/ggpoiq/3EUilt9tHya5
         TfuvIrloVAtAKVA0M+4Dhwd89Ju47PpHNHeFveDBBsgq0ByiF741T+sBEVnhvcQX99kz
         DODw==
X-Forwarded-Encrypted: i=1; AL+hErHnFJwGj3jnw3gHTtj09WxgXwPHqroQXeOLkM5xY75SHdxQ3GS8xiV+kWX1FLygWKQDiXM6loE7sw==@kvack.org
X-Gm-Message-State: AB4q+uEz76CYLh+MAqfL1Zyi0j3Sn5L0vgty6uDlzKysugi43z13DlvQ
	McP4tKW7bLGJHJkHo3KJlTKxmLZmPJFtEtKch2WdJ3+GV4BaBDGMKY5dPXQWbAIZ+v8UxKCzb2u
	vVEe5zu0qPLLYnhzgVjXVgw9KNj0haW0=
X-Gm-Gg: AZFdTZdY/sQVUDPB9RG8avAjH909AG2pnhkGeHQBjEdc+74iF4dsuvdWjnuxWQeeIhs
	GYI7Ik8l0EcTMNz4cdaSU/fAF4CKiD8mMbKoF/8HTVM+Fa8CKesjAgisTgnOgwzhELF61SX69Qm
	kXq7GyfbHgg8UJnAArIHxmaeBYeHu0CJa91nq4Bg36K81zvnuzKQtFQAgx0iwEsno8O6xufnauG
	izsC+SYF/+kgjyVCwZa5OcEWriRVI5ezmgqPg50hwTN6Lty6klgwCIjFjTMtkNTk+KxLkQTJHFW
	VFiYt2Z3f0Uv5wIqK/B5kcnRlnOy8+stwVwjTZMs4DhEapNSxDhAIdSoeKgrUIKBOKBY/yKhU/q
	a/dbqt0BthhQl7lkQLpDcCWN3p9dSmfRt7f0Wzjvi7q5FI2B1uwHiwt5stJ/QxIwPRL640kRKYr
	f3JC2ubWRT2wrglaOinSZCU7ge+hPIcA3smI01oSpkUspyUKsR2e350tb/qPVlotIH6x8JG6WXz
	2M=
X-Received: by 2002:a05:600c:8283:b0:4bd:8348:62c1 with SMTP id
 5b1f17b1804b1-4bd9e12966amr6946825e9.15.1797475538946; Wed, 16 Dec 2026
 18:45:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com> <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
In-Reply-To: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:45:27 +0700
X-Gm-Features: Aa3M54r_WtPp6RDCqICcUfxq-Ah-QbKVVButVblpfF46-yAEno92IDeq4u5crwo
Message-ID: <CAKEwX=MHXUj0ffd9Yn2cuiCYHnS+VkyNuBDD2Veizjb7a0HUag@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable
 for defrag_mode
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 80E5680005
X-Stat-Signature: mehy63wjig356cb5yssrcpo8kdaxpeju
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797475540-452469
X-HE-Meta: U2FsdGVkX1/H1xTG4t+FVcIWdOrLBzRykoAP/M+ATXread8Rh945dMwa1mfu79uEXtYmnrm7Fe3Gj7y+bv2fLaEXBYpTaRj36F3rB3gg2WkTUvb1DU5BD/PFQMBnTXTyWBan7yF+566VAVK/vSpk63KNwdyeyqTxk+1PZoJ2KMeTJtAE32qBUD3pZ0bJ14gl9JCmcfwZIDVWw0N/geQkhhaLQeN5eBmwqmaaJoW+w0dcsAAgwGJal0mRf1xtwL/u9f9bxNpBXPOqpwBs4OiB6NPvCgLWuKs7aZxbLyUH8Ef5qDzn5Qx6ccBnt4aWDtEJFldxekeIPGExp5i4kCZbMlfHDOPpj6B5Ms/+o+S5GvFnAjdtszVdvPT09zbLirbDeAGFYkdADJQdRrdfrGGMnQE+KU1ovbKmk8MsTRO89lChlxSKdOmdLe6IyKIGfASJlNKSzlVVlmZCP0ntF88sA99sRNHDxXkdFhvPpoSSto31nAuzFDI7sIDnkcE773a9HD3lZYwc4Wh8wG4at4LQxswFHHyr06CUMDUcVHWKCoJJQrYRGv1SFmrqDl1UiNtLFs+4vBca9jZXPq64ACl/fULmIPQh0p8fLOSRKDmVBxm65GPDH79a1mQaHcOCE/R6OQyH8GFvisAPqdmp8owCU59VnIcFJ0VECcS14wwPkxzd2lV/aMm0hc9J69jtlegwIks5h+iqp2opDcHlE2ndc8vz+OKB+KQxDXHPpqeUpqTvcU+ru3iLWL+SS/EoeKtlo/pq4qGsE0WULHuei9BVrbBJsm2AT83huQpwZB3YWHXZTutCK3SH/Yd1oPqHA/pmlUC34ei8tWfsR0nTxGxQb2E47Lf8dUXH4433jLgOuGHkErPVPX6JxUEdUtVptB0fb2ADkCrXH63+H6m+nmm7j3w4lYEQvtaTCxJlZQsPIKXtOomEnWEJV70YFSIW/BEHArmJj0N8DiEszsB51Hv
 jxs/Bvp3
 9yD1VtG9YOnTtVuPaST9MD/7DFwEpeA9It5bqzqi8i/lNq5kIfJlf4SW82uhfPOHRRTzgN9sg9HoLff92HIAFefqem2lBfSB+3lu1UYZWX/JXCTla3Tn7VUuNWwOHxXKUwEQ1GFhRulMexBXMNEsTgSydwOn8aig7SJwwdQum4BAOBoodQ98o6qoAIdtyW56obIBif8I1QuKN/UatnePz2UThzjNG2jYt+cLucBeRmnUbALZBu81MOziSMCHIy9CJbWoAQyM8bBk37JX2ItlISAkxw66DSSxR1mYcqrun3YqbPTCqjuzYIZlPh0pNLCp55plorfVyCKpUZERb1JgdyqfR/BPPR+1jh+H+nWtskWJfBoNRtwGZO6kqZfUrR3MPAiEleve5TtlRMzHohYO4fOrXUk4xYnkAzwoT8CU4aqJZB9HGYclm62+3pBxquGW6jq17ajqE4c0hLxHMGQR33R4/lES5UxZBFKMOBSnf4MOPGDVEnzAva+oqccPstmE9+0aZEWrUsMq74+9uWK5x0ZkhEwWP/PNJT9iLkiMn5HxxKmyUK8x/cafCQlNpbeHmABQ3Iqsoqu2+Q+QiMs1Izu8hdzBx9omkOV1qDwEQ9cDLigUysLvGd5mofby6YZ8h+PjCBgpzs56CJctTrHffqmiWr8MdRYHqYM3WLz/JvVh8rqlicM+ZtTNvUqu0RN7R+t8qS+t0qKUwPwJNhTLJzTekFAbs7icLG6Ah9eU0o9imx639hTqGojcH9F6dlCAyiX4JfJ+EIO4Wf0c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 8:34=E2=80=AFPM Joshua Hahn <joshua.hahnjy@gmail.co=
m> wrote:
>
> Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
> non-reclaimable allocations"), allocations under vm.defrag_mode=3D1
> that can't reclaim can only fall back to other migratetypes if they pass
> __GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
> flag in its atomic attempt, it just fails whenever there are no free
> unmovable pages and no free pageblock to claim, even when there is
> plenty of free memory that can serve the allocation request.
>
> Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
> wakes kswapd and can fall back to other migratetypes under defrag_mode.
> Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.
>
> In a VM with vm.defrag_mode=3D1, atomic attempt failure rate across 6M
> attempts was 99.7% without this patch, and was 0.005% across 20k
> attempts with this patch.
>
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>


Thanks for the fix, Joshua!

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

