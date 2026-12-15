Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94CC5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HS04ltv7
Received: by kanga.kvack.org (Postfix)
	id 662676B00EF; Mon, 14 Dec 2026 22:45:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 613946B05B1; Mon, 14 Dec 2026 22:45:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5015F6B05B2; Mon, 14 Dec 2026 22:45:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 153F66B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:45:39 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D3F54A851E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:45:37 +0000 (UTC)
X-FDA: 85544827914.06.A798A6F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id E4D761A0014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:45:35 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HS04ltv7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797306336;
	b=8a+RzdDFeCQ8AYLEbbmRfy89XXdauZN62PkVKW3qO1H/AmiLtlVjLojnjlc0iGZtTNy3hX
	8kDLMqQDnfQXY9+xuG/tdlSIdWrHg+LtuT7+DHGsKHIrWNOQraY7KublWTqBVlJKyRuC9O
	lOiOKUhGY3EBi5ci2di2TiPGNnxrTTY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797306336;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jTz+BC0mzFUt/mBxmJn+Ov29OZNTMjM/nk0RxzYd8X0=;
	b=TcdC/9HtJLBxLExNZDehF1Vfb+mGR08Z5YefH/LrmZhE9T3/B57kXKm+M8GdFr4/nnfPqi
	QFzsrpjBscSVN7npH7xyBkZ+CPToEF9xCyLojBZn0E7aHjAswPqtDkoKiQDvMEbWBsjhRu
	WkkVbx2D1bm6Hxm8UtxNPOAeQGl00J0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HS04ltv7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB5D741158
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:45:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8811F01565
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:45:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306334;
	bh=jTz+BC0mzFUt/mBxmJn+Ov29OZNTMjM/nk0RxzYd8X0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HS04ltv7E1w1ov18neDqJxecgn1GyaqF4simo1H30H8l7Ej/HJNf+YCAb24jzO/hy
	 BbSg/cLUl4QTyG+6iHK+rAz4SGjx7aS3Dh6SsOptmwJhIpacH5KtJAzNxG/rXzjzox
	 6GB13E1b5QIBDcJWH6dEUHcmJCOS2HQighMhBcDZd4h6slPNeBUngM8MjVSI5QKWhB
	 EJh+UPNbArHhPGqxfspkXbxiwNhvHLjvO7AQcA4JXrlhLnonYdR6XKCnP4dNETxGQ0
	 /c+rAh+hxoqcNEhdtV5PAPiAcpWwlYwen7xMzgZDKhmQ0wvdxK4nFsRHlZs9HOI+Bm
	 QDdb6D0WPL9pQ==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-945e6d9ceeaso30653685a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:45:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHDLpqevQAawMPGUNudQGK+c+lwxy5fF1l8YB50Ukg8HFKzz0fWy9GzY9XjYa+AfqNIHgY1+NFoqw==@kvack.org
X-Gm-Message-State: APuU4Z8aDhBwJ1s4HexJkDER4NXl/o5KLJLKlWmJ8soQGA2gEOrA//te
	ZAGGxudvZ5nlwwVJOr6Ao1s7ZvOSUqq4rYm35x6h7kOzpFTuASD5YdYY2zbwE09TM2KHAxWXBll
	Cr0J6exC5noA8/87PxjUD4hRIHeN9yU8=
X-Received: by 2002:a05:620a:a7d1:10b0:93f:5677:9950 with SMTP id
 af79cd13be357-94caeaa6276mr120330285a.53.1797306334106; Mon, 14 Dec 2026
 19:45:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797230276.git.zhuhui@kylinos.cn> <c047b200200f7ace9cb14d7cd45d4ed5b684edc4.1797230276.git.zhuhui@kylinos.cn>
In-Reply-To: <c047b200200f7ace9cb14d7cd45d4ed5b684edc4.1797230276.git.zhuhui@kylinos.cn>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:45:22 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wn-d_ZTcF6PMarz=pHypVdp9jMJO2X7TT_tGi4Mw_e2g@mail.gmail.com>
X-Gm-Features: Aa3M54qy9ub3EQDfjwloYnteQT5_hMSICqdFHjfWK6JZVA6APiejys5b_FRPepA
Message-ID: <CAGsJ_4wn-d_ZTcF6PMarz=pHypVdp9jMJO2X7TT_tGi4Mw_e2g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mm: vmscan: honor the page budget in scan_folios()
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Down <chris@chrisdown.name>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Steven Barrett <steven@liquorix.net>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E4D761A0014
X-Stat-Signature: rfeo8n4bz8nnhmaguu66qeqrbcfd43ci
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797306335-404621
X-HE-Meta: U2FsdGVkX1/7ggt36HQDnMdJ6AIIRiislcJ1Vjsrmwzn0YYOjcs7F7EFgyYZKrCXzmv84T8q0oRrpFbaHqWpCI/ncMINvcBPTOfjwgAHNevxz2LXTGpgu19LATtpRhqE4UzDs1zwZx5qkZA6WorcnTnEt/R4IB6zdYglL0/m0OMJEMqck8cWIzBciTaE4c+CA1cLt7m0PaeAyegMSd4xQ4hwo4Bp22kzZqbGj5gdKZsXtJYtY6+KprggMof1mKjR8A6CY93SYdxVeTwQ2g6elJ7OklWZBJx5xWZJ1tI2vXMJdcclrLRpQVZnJ/CQDuUO/mxV5MVgLMWRnOLczfdeW7EWKwp2qpi37E4AZpva12M2lMaY6FAe71B8x7dY11zxF1TPSuXQCnBDi/o1zZLUKzw5PD/54MSjyayKHFvQPZvkucpGg53rKdhgE8LkGOaIuzu/QBaP4j8/1XJbdcanY/2SvyMcbGV0Lhz/5lbOp3d0GH15IJvwN4UJxL6c+PZOfhgJuxefOk2o4uZ1gIcDQqYkeP78hOPilcaza2LOvsllalcjcSnesio3JmdnbvRMr2NPxappybj0iqMlD7rt4OsDzmz07QEUuv1ZplltLH0UBboy7ZWYOmVeNnU2bJLl4H6UFx5/mQqhCmIFUbMdQerTRqNBteeWnrW+0p/W7ukIdiFB7oWaOYJbudXboebVo4f0zBEQdU4iYanSR1MSf6YEHqZKT1Ml8UujbNS1UkXkcM3PqIS0LVUuYywu8ByE/00CRqKa/OTtCoGLkZfz+EzW1wevN5BV90Dp1w04UDBfP8tgu01B+TQ747mn+H2mXO5I1Uk9G6Z0GXHOraKtcbpo+XkstQPH9jkayKdkamfYswEDFsd6AjDCWAvBXENTuQJ7slWWAwNl9NURy5CobUzqtB/49hWTXfVPU/fALQugqAw8VsUAHRsG3j7HiSiaE3wpK2cGEkjdHftA/4P
 chhvrCD/
 js3AlTncDOrDEBZ/DdMsJ3k3eyUH+4NELHF/X8Kbf5n4g3pj40/51eIJJYn495Gvg3+BNzO5hMW+yNHmDufOWvab4y0RhCmc+fMK47dwV+VL9BKZ2wf65v31QKW6EvQG8n1J+RIySjNpjq8yLoDWkhaacvJ+8tEEbTDlEJid8/C72GcB6vNTfFD7qsCZ0ytAYHTSrnx5y9+bQbqofNRyoaLbX1Ol4x4gijmKDl+jiCpyf3MAVr8w8tp1LJQalVqSyfdM7L0BdWb4tSuZFd2wKYzD2FGA16NLbQtGHF1Ek95f3VPb6MOMiwUIODQqrR9gmYvPFz4Ds8kLmBn2vA/1qJ/KMU1J/M2mFoq7il8XtuNCHCriEf+tPfaPseHC2qRCcjV7d2XkGRm++7dbeUxYAHMfnpUvimnrx8S7W3GyGJKW5bQN9NXtjjuOrLd+sS24G9WDJQjpkNXA6Th/20E0Pg/5XjDk8sGzI+66rwKvUiozVWAawKuvDipzkRLMD115QBp8wol4OGQjszbYtwaQk3kvyAaA8/L3A0l6lFzESWr+dltL1efcgtNlU2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Hui Zhu <hui.zhu@linux.dev> wrote:
>
> From: Hui Zhu <zhuhui@kylinos.cn>
>
> scan_folios() decrements remaining once per folio while isolated and
> scanned count pages, so a batch can reclaim more pages than nr_to_scan
> allows: with one page of budget left, isolating a 4-page folio still
> reclaims all four, overshooting the debugfs lru_gen nr_to_reclaim limit.
>
> Count remaining in pages, deducting it only for sorted and isolated
> folios rather than for skipped ones.  Remove the "delta <=3D remaining"
> guard so that folios larger than the remaining budget can still be
> isolated instead of being permanently skipped.  Always return scanned
> so that callers correctly detect forward progress even when
> sort_folio() consumes the entire budget.
>
> Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure for=
 memcg when MGLRU is enabled")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Hi Hui,

I've looked into this before. Yes, remaining counts folios,
while the other counters count pages.

We basically use remaining to limit the number of folios we scan
in each round, avoiding excessive scanning and holding the LRU
lock for too long. On the other hand, we already have
max(isolated, skipped_zone) >=3D MIN_LRU_BATCH and
isolated >=3D MIN_LRU_BATCH to limit the number of pages isolated
or skipped.

Since a folio cannot be reclaimed without being isolated, these
checks already help prevent excessive over-reclamation.

I think these checks serve different purposes. One counts folios,
while the others count pages. I don't see a problem with that.

Unless I'm missing something, I don't think this fix is necessary.

Thanks,
Barry

