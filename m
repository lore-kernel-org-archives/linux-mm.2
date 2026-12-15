Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A252606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1NFgeTc
Received: by kanga.kvack.org (Postfix)
	id 4DE886B05B4; Tue, 15 Dec 2026 15:17:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B5626B05B6; Tue, 15 Dec 2026 15:17:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3CB226B05B7; Tue, 15 Dec 2026 15:17:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 17A456B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:17:46 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 94BE5C0805
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:44 +0000 (UTC)
X-FDA: 85547328048.11.B84BB18
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id A41B98000D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:42 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X1NFgeTc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797365862;
	b=pMWTNoZe9SNTy5m8WadCzPJrvfW9fwB64QHAMjp7hLGODTHqargw9PqToa4xm5K3MJMPT2
	2g6npawHuJh/G0ecRqiTQg1C8E3yOFSJjwctRc63pDyJgAwfHGEOvv6HE5pIO1CwYYnD+K
	iodZi34QvtF7LPR5WkyIvXTnMptPUjE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797365862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3BnDPWUeN7U1sfeFzCn7KUEv/FtpeN5DSDwATGzpv5A=;
	b=ZWsDl5XMv1oPqvncQr2dGJ35EZAk30+Iiz8oVJmEp/TakpYsy3mT6MNl7AWrkHSFUopFXG
	jWFOjyJs6FDNU/9eEQsI7Drh26QfgZ//GsxpMaACcGZ5b1OvLqDSN9fkc01WT7brDqdQUs
	0rUrjXD4dQ5H94mwcQieGkCJ86O5nn4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X1NFgeTc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DC8F741A14
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFBF41F01566
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365861;
	bh=3BnDPWUeN7U1sfeFzCn7KUEv/FtpeN5DSDwATGzpv5A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X1NFgeTcOm7cGwR6i8fWpVPcKEPGTnEFtQTkdOvfbJbN0RvZnIa/wy6bETEhL6bOU
	 LrzEUNZ0z/Gy1CyXajz7Kq48c8JFHvj17r73tnq0JRpPIGT8xTMrzLyM96IdHorbvq
	 +ygaYNzuY67AiVn/VKOYF4qw1pvUfjDUmfQ0t+QOG+OAmaTwUXfnfUqFw4RnjGIHNQ
	 3a5ocmS4KoswfVkiD4gmmTi1RI5WwM3eCgjh8OfCzSrKimOuph2lWjVn4cN9eAU/qK
	 4C3KWLPyt3Ol80yy0TVTwYM9dABY74GeYIbGHkNj3szGTtp9pGJuYYNYGzBMVtCr9Q
	 3dVW1TK4rfcfA==
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so372282137.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:17:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEMn+jrExIBZ+bYmNjiLfHi5VzbNRf241kaeN4PByK1fR1+/O4mtw5dSzSCXwmyXX/CsDPUJNg7jQ==@kvack.org
X-Gm-Message-State: AB4q+uGA0iRyfFzeoVZOWz8AOwfrriz3GXore3Gfc9zSSNdkl2NsnS5/
	hVAqzmQ4rqzpTIvBVy36GgD3wlDerjF01okYcrfOEN1CG46Exv/RkaRXRGAOoTowbsiAVNc9ZGi
	fSHa9N46Dj9maDJM/5wK6tYltUatA108=
X-Received: by 2002:a05:6102:508f:b0:7db:30a6:d8ab with SMTP id
 ada2fe7eead31-7dbd03a74eamr389656137.35.1797365861119; Tue, 15 Dec 2026
 12:17:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com> <20261208-mglru-aging-fixes-v1-3-7005cc8d3f9f@google.com>
In-Reply-To: <20261208-mglru-aging-fixes-v1-3-7005cc8d3f9f@google.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 04:17:28 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xQ30fUvrWurmaQmiuc=6JnU1o-5b_SvOuwo-cmHZOogw@mail.gmail.com>
X-Gm-Features: Aa3M54ptS9jUqz1yhtiJgBsjElI2FiRLym6gApO_hfN46TKkhqlT5jdua3Ea-rg
Message-ID: <CAGsJ_4xQ30fUvrWurmaQmiuc=6JnU1o-5b_SvOuwo-cmHZOogw@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/mglru: apply protection in lruvec_is_sizable()
To: David Stevens <stevensd@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, "T.J. Mercier" <tjmercier@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: tyyw8i79nohxbcg1uniekpx4ysxc5of3
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A41B98000D
X-HE-Tag: 1797365862-41036
X-HE-Meta: U2FsdGVkX1/8EiAPVEvqc6cyIbkhkktYSgRx9sS7J47Zr4TEpARzLaYw6UfTYzUx346HdPX/p4DqsP+GucurmkyA1zIZDRRts+v79erdKNgA7nahkODVdldBaTAy6d5dYqlx55AQQ3ogpg5PqtdseHGOZfp96XSptiMlCHCvfjYvPr9MhbZAx2dQ3qybYe5Eqca2KDzbtMKnAORzFPPbB9lg5XOCFzzOwJr3JYUS87/9HmgQ8JTBNr2iReUVcfhj+8D9haw1BecFJ+pkk4nurwrAVWvS2p4A/q6vZ+G2gBKnvhynJkuB+Vdb6461r2NHcpUrC7GAQQmd+nECPSY7AFyDXXD/V3ex9b8H03xeoDO7+U4hNobzL5EDurEvWhGq58tk/1d6edmTlRmVOOPBBXaPvvnJY+WIhxcZwblL/TfDocwMlmro6HHrMKewO9saQ9XhhKlWLExdM/NwbN1hLWN3rdc1BryshEPoREka/R1NLqh5lbe2DWPGXi+GQwoED5zGRkFFwzJpZXgFv+uoKTqTnqRR+KKcdigVfTih6UVSHZiJGqBCiwzKesd3TiobcKmCzXLNje/1AIkLaQ6P7uDKCgzCpSC8kDG4f+s9rz5e2ufqypQqxYG7W/o9WMlgp7q+vUzJdWhzgO71CUBvBx7C0ejoOlw3288lqx/k7JIMQUbZzHii8N5mugGrifKaFGweSmSJs1yOc1uwOj80fcz+W91xDCYPxgBRd6IJdoj8p4j2sbrV++6TYMPhjAvLWSWtQKHCHygpwAS7QuG3gl0yHIYPPjlLzcLnIWQjgTYYsFVMoR3rPNksj4hrHNYmplaKu/rLFip2bfeIpCeUXM0SkdF3sJAuiPRjVJxelYZvHSJD4BrcarzdRZjMnELyZNE6bEKFwYZjFEQUKrTS9aN/uA9TY4VZWuKP3B7tPisb4zWaJgD6h2sSv3KGUY9xee0CBT844MRuuOOv1py
 k4NK3UO+
 JmhVWf4kQM2c6fRSWAY07IL3DfdD+m54Lctq2rVIO+HOjSWbgNGI0vVIQPH7Sc8RFlSsBk9v1UNpf0KjGl7xC8OP5btezbAZwkzf981fann2b/2392McTkhfwPNksyFp/Y1jJHKmxDucc4bQaZ7e73AJIY2LkK9M/QFgtE/9167zLCSM+uGLfU8dVi99sX8wHkXqJhoXL4ZIKUcf/CkVPI2E5a2uE5LvjNzba6nd+YqRvo5IKpClPP9p8Pu/L/eLzEdDVtyNqEcDsZ4yqEoEQBRT8Qx5774iAjwGY4aryRbnYjET+0mV0j5IXqtm0dCct/tDNCtIVbNc977cvu5Jy4T1ExflEgYlHXdYtWdkzKAZYr0oSKPAK1rn4AD4ImdkYPzI3sILj65wshmf12G/8oLvpRot9F3//UHLm6PP3DuCaO2+cVMZU/9kVtAu+uVzAubnBy0BwuvyyEvwWKQKQf4zxRRW3Du42+jwyuWG6EnZ/+JlpOk36qm2tGLWjbvgNO7bw7g3lworuBQ/276hCwOskYpG3tZxtzLAWP/jD2VivQxVToPAqQYWzzwV+JX61OUB1G3FbQEgXs1As3nYlaFoavuxGrMA5uB5+nLWrk2q5jYxrtIke+CMBD6t0qLVTZLE6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 12:47=E2=80=AFPM David Stevens <stevensd@google.com>=
 wrote:
>
> Make lruvec_is_sizable() in shrink_one() apply proportional protection.
> Memcgs made !sizable by protection will rotate to tail after the first
> scan and young after the second scan. This is skipped inside of
> lruvec_is_reclaimable() to avoid premature min_ttl OOMs.
>
> Without this, supposedly sizable memcgs can end up with 0 pages to scan
> in lru_gen_prepare_scan(), leaving them stalled at the end of a memcg
> LRU generation until shrink_node() fails enough times for priority to
> rise enough to overcome the protection. Even at high priorities, if the
> memcg only slightly exceeds memory.min, then the number of pages scanned
> per iteration can still be very small, resulting in shrink_many() still
> being unable to reclaim enough pages. This stall state would continue
> until either the memcgs get drained down to memory.min or until aging
> gets triggered.
>
> This brings the behavior of memory.min closer to the traditional LRU,
> where protection from scanning is not purely a binary line.
> Additionally, it avoids hammering memcg aware shrinkers of protected
> memcgs while they are stalled at the end of a memcg LRU generation.
>
> Signed-off-by: David Stevens <stevensd@google.com>
> ---
>  mm/vmscan.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index e0fd66818804..8848d47c17bc 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4512,14 +4512,18 @@ static void lruvec_evictable_size(struct lruvec *=
lruvec, struct scan_control *sc
>  }
>
>  static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control=
 *sc,
> -               int max_zone)
> +               int max_zone, bool apply_protection)

Hi David,

Things are getting interesting as we're accumulating more and more
arguments here . Here's another one:

https://lore.kernel.org/all/20261215131554.799168-4-liuxiang.277@bytedance.=
com/

We're ending up with three separate arguments just to handle
one special case!

Basically, we need to distinguish between two cases:

1. The OOM check in lru_gen_age_node().
2. The normal reclaim path.

If Xiang's patchset lands before yours (which I suspect it will),
would you mind doing this cleanup when you send the next version?

Something along these lines:

static bool lruvec_is_sizable(struct lruvec *lruvec,
     struct scan_control *sc, bool for_oom)
{
if (for_oom)
/* All zones, cap priority, ignore protection */
else
/* Normal reclaim case */
}

Thanks,
Barry

