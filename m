Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9780606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mQc7HmJ+
Received: by kanga.kvack.org (Postfix)
	id 031E86B05CC; Mon, 14 Dec 2026 20:34:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F244B6B05CD; Mon, 14 Dec 2026 20:34:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E60CA6B05CE; Mon, 14 Dec 2026 20:34:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C2A916B05CC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:34:55 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 657C2C05D7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:34:55 +0000 (UTC)
X-FDA: 85544498550.24.E5B3BD4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 82291140004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:34:53 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQc7HmJ+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797298493;
	b=2dMXS7Ncl78KGLVxYB/cnHgo/WTuNHZq97yt7USfxGxZ9Yd9LlwBC5DQjakSGnZlZzVeO/
	e2AwjgHlo/cBXy5ejLY+XinUZzsPzZad5/9pttfxjFC6LJRKjr+BSHw3STzWraK0mTWos1
	whLFxxKjePcs4kRdcuBO+Rb6wOgHVQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298493;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AkhkHIoN6Ls9w8wYXIKj1M6soCdpXJJlKW0Gc3OflvI=;
	b=dbVbPuM7EAdVZ8MHor8TP2WY1CgiB2l5g5C/vfhIWtwc2eBYqjZDRiaDBNYCHvAPvSNV27
	li4rWL2UPn8r9pbAYD9tQXl/fbZ2OkGAEEczrE+jmEQwJxt8imipgqhKLoMBSntvOeG7Rs
	G/Qdnu73c37ATN8i8reIsAZYyfhiQbY=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mQc7HmJ+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A05C744500
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83C221F01566
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298492;
	bh=AkhkHIoN6Ls9w8wYXIKj1M6soCdpXJJlKW0Gc3OflvI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mQc7HmJ+iA9CnIGDc9DikkT0iQVkYfgrau+H2caoDJRKwQvtoqRPTnmUpJotK8a/I
	 3V8FaotGNwAnr6v9FSSOIlf31iIfq/9qne2XAjna0x5NEbivpVEfhTyD4Q+0WtStbn
	 yd3B9kaRYVC9aV8fI+bxqaDeWyF9eXnZecjCOCluj13l02rN19ew5egCfo4/aq8rc5
	 ry7SiFaLyxW9oLX6uf+Kgb/rZRiW/mlaDK2DzVMlLE9z8c5vdipZBIah1XN6+GrVQu
	 p2bDnxH4BUhMpWcJc1kEe8L5CSzkdxm65RiHIODUz7diBHPJKUb7xLJM7J5LBoNAK4
	 nwk4JWd10hgaA==
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-93f2049ea7aso15989385a.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:34:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFocmyNQ762QPcV0QXxUa58Le0ftn+D2SoLsIQM8StU72ijFNN11qcO1CtUM5LgpapIcBVHl0SSIQ==@kvack.org
X-Gm-Message-State: APuU4Z+wicoJC0MdjSNRkF+MxZi3c6yvYwJ7ymVP8rfVCBgj4VUQkGhs
	UfU8ZVgh1m9a5f3SlDt+8cH5k3y0DKUiG5V2Eb0oGRPuKgfGNi8ZzQI0g1LudHMwri7zMKAxqcE
	LDG8pF2uytMFOdF7kex6xVldi2YVxRCk=
X-Received: by 2002:a05:620a:4052:b0:94a:82fb:2cfd with SMTP id
 af79cd13be357-94b00424ce0mr1497010585a.71.1797298491642; Mon, 14 Dec 2026
 17:34:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 09:34:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yd67VfX+TwhHajo=ME_sGRjY9z4C7a25fbpov3AL5AEQ@mail.gmail.com>
X-Gm-Features: Aa3M54r4-7WCPslJa1HqUw4aQrIAyg8lxhvqIf-2H-cKm53kVEc6sZxkJSkTR8c
Message-ID: <CAGsJ_4yd67VfX+TwhHajo=ME_sGRjY9z4C7a25fbpov3AL5AEQ@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Kairui Song <kasong@tencent.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: pqi7o16ax7e9gd5tw59wo43adtr6aad1
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 82291140004
X-HE-Tag: 1797298493-688953
X-HE-Meta: U2FsdGVkX1+cQf908dCWFtm+eP4BhRBjfoUZRdxVsSvu3sA7VjXaoRZbJRYPSFf+Al354CC3Yfgz0s6zTv+qSCFjShUQmYo66WtBSLJLXgBfglYro4KS0dOIAGcPqmR+I59GaCZlijdd38RxAN09/sbK2IaSDuuCU2DnlNhO0r5o7VFcSlPv9zab5AJklkzfK4nmNaU/dNw2iBXBzzQ4OKyFhLlP7PJ+HA8gZmwbTJuV22oXwAK/es1OqDWnX7FZIlmOh9mSSY3bon0wIvpp653IdyFfugLRdUo4fT1OlUyQixEw/dQiixZIfVyX0kdY629VOsi9vo2DKk6LU25abmfRvnArh4+Vfha+P60WFDEavKLVjSt8dWlCFEHKH7LfJqYcDWOSXDkzuNRB51QZs9mGV4vgXxNFaQoOtQrbWbTo0PAG0VTT2TDvrX1d7G2sMAkKCVqwO+T1ge6sxaYltkvX/iL4hb5z9rOD03g2ZZh1uBsuNCL2rB7SyvC3avGSm617azFJpGS/ggaG/Bnevir9sAeidYUomkDFlVYhmeMXQ1HeS7V0cccvKTBvwwo94tLGdwllTI/aGAt9nRHXzJnm/bOdF4n3TYLhCzgJsgBSyNsWtWG+CAqlaWhapHn6E+zE2ABS1ejoGHyakLCjgRiezhN5E/Y2bSlmS6HCENfuEBToEWTQUwyWMlNqXLOHhEIKGBHRG6gBRUK202kYdPTxsLXZnwSUTmk74divde0vbKn83BnTgLUuBTPfWJ4tmLgokUZEcsaVV23zOXDxNKq1MG00HYbowWaqis3lA5+YU4cAIxXdxlUj1Y0VN4cB16YiocnI/BLGctmh2jvqKc1EfBitRd1XAJ/miP9VEApKzBZ+MllPivPiAg/vds1YdWknG3ARFa3/10KpRpm2j6NVMDMAQPAcj2lV67XYewyOyNef4kCbA9Y9+VxEg4sXFiqPhXIXvG/Qw8FglH1
 4IiycIFS
 8T68oC5GHj/08YE1jEITVmZJ/qVAc7spOKDvY0e1llB3nxLU25orRo3qF0i7jcCoy9BxsuR8MQno2NoVpX8ol4FBS11VR84Nys667B4qCpM3CRWBEWgK/aNGb0UIfvmKekREmlWLBsaExpwNdVYeB/PmEo49dfhs8gMiboW4138MBKB4qvCkzW+Q3rRBs9GRhW+XBMf/2EUjNY45EyJehC0P6/X6J2Q7mtGAePzYouiAC02HoWeK01zd06szKUmmyiKWewMRHQc8pADUqI0yR1cdWE4EAOqVeIQYDNIOyRkf1B++D0BL13KBi71sUu3iOJIEsZhor3aNh4/OUFZzANF9Vqgp03fdV6/OLNMNA95wiaVtddXg7HVtr8EUjlvhSmAVgElxiIOCfl6OrTlz4R+c6FKNRvSvZb0tt0ZnjvHVPKMejkvT2+Nie7MbheEIMgIy2FB0oLV/sB7q9YYudwatGE6I+OUKmSMtP5Ezmv0QH8S7rR5hhF3DX4OWObDq/uHtGzq+TAkSUUvoXBsBdnoTnvCY/CscE6Mqyly4s1+blPSrd7hFJs01+8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:36=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev>=
 wrote:
>
> From: Ridong Chen <chenridong@xiaomi.com>
>
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
>
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
>
>                               workingset_refault_file
>                            classic   MGLRU   MGLRU, patched
>   A kept                    +48648      +0          +48643
>   A removed                 +48648      +0          +48643
>   read back in A            +48648  +48643          +48643
>
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
>
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
>
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

