Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DFA1606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 19:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c4j6ELAO
Received: by kanga.kvack.org (Postfix)
	id 490E86B05B2; Wed, 16 Dec 2026 14:55:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 442886B05DF; Wed, 16 Dec 2026 14:55:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 358376B05E1; Wed, 16 Dec 2026 14:55:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 172146B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:55:54 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A276C1A0748
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:55:53 +0000 (UTC)
X-FDA: 85550901786.19.350E192
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8FB9F140010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:55:51 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c4j6ELAO;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797450951;
	b=3+nEsR4loAYL3SqQt3xEGQ4S3QBZvwx5CLK7Dgmm5YEZ5v2hkrOnbd/TcQklk9HJmghPau
	HIFz3mHBg8SR3ybuSKWtrUxsUJVn5Jxbcm/CRqwXCvF5ibC5FxiFKa0isT5wUA97b3QNpW
	i4qmpaK/V5rcti8X7sl5Wgyk2qu+UKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797450951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Q5Tr2cVtuHZTyLUM4jD3kElVz75gDXiKwBPjKTqSYQ=;
	b=4gdsGZz/R/GUJLg4cLtnGCFfMeKu/ktKrKCc02zAnvYo9jw9PWEgHhK2v3D8ZOq7XYz4Nt
	dSZR4HdANGaoEo4aHp7K7xrWjhucsrzMZK7JZ3PV0SV6sEGgWn4WiZybZNGFkvWk+mDnzD
	6EnO9DTLZLTrX+rJpG7QHgWlDxSYP20=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c4j6ELAO;
	spf=pass (imf09.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B97CC43273
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:55:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC2F1F01562
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450950;
	bh=0Q5Tr2cVtuHZTyLUM4jD3kElVz75gDXiKwBPjKTqSYQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c4j6ELAOufvQ6EHhA4JTVvERT83XVwXoBiQtW/qTKedUl/atHChZnAwcMhnd2jsTP
	 ZVQNxY1U/vKIOXptgNrRdFPDOi/d7VqlAmN/B8MTMRYy6XQEBL9elvK4+3vgnGpEms
	 yBoSHga6h8UNa2YpJoi+HKluVUpxFBN8zL0aYDihdyBbMq8YsenH+kqI/BTRbss7zJ
	 K7Ai6bPc9FHGT0zQTGHUIgpM5MEDwURWNi7AffEhhljk0Y8gRuTeKGHG6kH2rSGmxY
	 WIVR+tmf8JMrEqq1anok1WGgfBISv5Lz1D3fW7tCrb0kmsPx1DQPlrPnagBjjSbPkd
	 qA/4Va2VNmEnw==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94cae523e11so4669385a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:55:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDDmDwhcmhB9mb7T1BFt5MOTKNmJ6dBZX/08MXLDv6HknSUYwF1U12E3w5w+zo+Dv8IOuiEhtACQ==@kvack.org
X-Gm-Message-State: AB4q+uEZVvaVA11d4HjNSiTVt4tlIPwCw6pyPzCdkH8l9ppZPKzAxJOS
	ZUqtsw3re2Yjq7uZ6cxap2QpQTS6L5ENRtH5zEz+J0+mrYNrlNX5ZqWCnJCB32zrZZCYGugz+XL
	Eubvd21xQbJuLmCMU9zlQBeyVGSHQzsk=
X-Received: by 2002:a05:620a:4444:b0:94a:d402:8706 with SMTP id
 af79cd13be357-94d7d082dc1mr590384485a.3.1797450950022; Wed, 16 Dec 2026
 11:55:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215015244.962018-1-weihsu@google.com>
In-Reply-To: <20261215015244.962018-1-weihsu@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 17 Dec 2026 03:55:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
X-Gm-Features: Aa3M54rzgqMaiH8QQ-HxHTHJXKQSzgpnYFblFNFxBK3U1ESRlA88Ev460JrRpUI
Message-ID: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
To: Wei-chung Hsu <weihsu@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 8FB9F140010
X-Rspam-User:
X-Stat-Signature: u7kdfup1gbp1gkf47ke89r5y634xtt56
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797450951-652494
X-HE-Meta: U2FsdGVkX1+ph9yJoGsKNVEWw15u7x9yuN65dhlKXY/SH6MM0qh0ovBDCLFuK/TUAARlSNzYRIMOgPStDthFKLy8vmKHoJ8CYbyNmsdluuC+6CxM2SP2zsPRrdl84PFDdyVwz2m5ZQvIhbL3WZGlBCfasPyZmUGWB19gcG/6MweUCQNIn/wknJc8BAWdV155tLNX3AkSDUt4oOQmVCA1ktey07sM4PIhwJTdtkkpa5XBrpTdKEFsJ+XnQbH9TvOJ0oFt3An4ntjOrbMjFMN1L2Nv5gUO0JJflBFTA2BxM4IKGtDGZi6l1SvmNWxVSSR/A4a/lT8FBTcovXccN6GNMHebb3CaMeSAKccQzKecRdLe9rRHJQ/3HiHtTUfexW1C/pJx7CuibquF1fTl/kjo+TF+HvXN+sIoqjKMp754HRdOI6l1WlO5YDJEVK+aEJQvdJ/7rcL0XhvBvP5l27zydNtftpkSwJxrKCmKuV5HO3bRX4OP4cDTcIxMtROB6edbX/i2wfHfbxoFd5Jco8QemEV/mgCWaqdqyIWmXqPMGZXoH7HTpKpsLBQl5oA9KDN1xrDkBPPT8rztdcc7wDt42Imvg7EW17j6JAzXLU9u1KmKVjo8SM67uaXbIm9APQc+E4w5UEtNdjTBZ1KVH0U40fXNH0JflptibmBDz7sz0p9kb1nLgwLCLc5QSOESejN3i1AhiQX0MZEimi6iQcrqVX1hjqsm8xANCIYZ60sUu4rPMEk876R7ci31vX43MysUw1Cl8LhfrEqNYlzhDaYSAHoNgPdsO3UscAQm3zjywvzHk15zm0uKVjgpdknBlkA63Jacxd+PoxePQdD+9M0RlyKcBOY7E2mRzAP9pqXv6WoMRDWAiHVqeDare0z+Lg6ea/lkDzRHBlYim+XQNCFaLigXzNMBNvA2cApBF8wtqymzbJRLiPJovHGzpzQiQO9RgX4JUv5XbInqubLyJzW
 odpFuKY/
 Dl1tP/C+tgw3xdVj0MHKpCoPCUL9MMiT8I7Cgo7WPE2+RbO5iOj9JLJRD46c5IIx0EG0qnLsbM3pdDw7Gt3+th+mr78wXZmgfx8zATLcTHxetbljwlwFBMztOLS8z5j8qkGfLmV60OhIfQ5AeMohLZfbSM/3N3m50gH3/jb6up5PZcm3cohZ+AaGVVMBjm+mtsCUXCrNsQI2319wXK9so8KD/C9CvPvSI29m+AOvoI+vlNDwAKzBt/uFTcVw6iFrZ2RSctYszXhaTllCFq8myn3zrlQtYvueTQvJuQNtF8gp4RKtPJ1SMKSlGT5KxpHJfoYdwkZdbecsMmVZWy0re90DGICUqRwJy7WKcyrMrA7+oxQp/1+S+6qGmrH0x8hYlTjcXmyoGu8TjVTYmFDLZpXdwe4RKExhpin5Cner8buw98YnO4+7c2wGqrji4YUkBCOtzixn6LGZmHTncqQLJ95+Yto6UP5WH+yiqfRdQnxTnmYM13GmZA9xFreww+3I6Xgu/SzP0j2G5PTnh/TTFDB8QX1rFSR2JyjJgEP7nlu9y9Msv9aBEmIu9Vh3RNSzTTTCpimHMF89k4FrDhF2XonnN3xmBCEFIHmPb
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 9:52=E2=80=AFAM Wei-chung Hsu <weihsu@google.com> w=
rote:
>
> Commit 4d5d14a01e2c ("mm/mglru: rework workingset protection") defines
> LRU_REFS_MASK as valid only when PG_referenced is set: folio_lru_refs()
> returns 0 whenever PG_referenced is clear, and lru_gen_inc_refs() clears
> LRU_REFS_MASK and sets PG_referenced (resetting refs to 1) whenever
> folio_lru_refs() is 0.
>
> However, the non-workingset branch of lru_gen_refault() restores
> (refs - 1) into LRU_REFS_MASK without setting BIT(PG_referenced):
>
>         set_mask_bits(&folio->flags.f, LRU_REFS_MASK,
>                       (refs - 1UL) << LRU_REFS_PGOFF);
>
> As a result, for any recently evicted non-workingset folio that refaults:
>
> 1. folio_lru_refs() reads 0 instead of the restored refs count.
> 2. The next folio_mark_accessed() (either from a subsequent read() or
>    from folio_add_lru() on a page fault after commit 6cbdd9726fb5
>    ("mm/mglru: use folio_mark_accessed to replace folio_set_active"))
>    invokes lru_gen_inc_refs(), which sees folio_lru_refs() =3D=3D 0 and
>    wipes the restored LRU_REFS_MASK back to 0.
> 3. lru_gen_folio_seq() places refaulted non-workingset file folios into
>    the oldest generation instead of the second oldest generation because
>    PG_referenced is not set.
>
> Set BIT(PG_referenced) alongside the restored LRU_REFS_MASK bits via
> LRU_REFS_FLAGS so folio_lru_refs() returns the restored refs count and
> subsequent accesses advance it properly.
>
> Fixes: 4d5d14a01e2c ("mm/mglru: rework workingset protection")
> Cc: stable@vger.kernel.org
> Suggested-by: Kensuke Miyagi <kemiyagi@google.com>
> Signed-off-by: Wei-chung Hsu <weihsu@google.com>

Hi Wei-chung,

Thanks for the patch!

Have you observed any measurable performance improvements with this fix?
Do you have any performance data from real-world workloads?

Thanks,
Barry

