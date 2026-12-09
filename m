Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 200C9606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqUgS7Om
Received: by kanga.kvack.org (Postfix)
	id 3E1726B05E0; Wed,  9 Dec 2026 04:36:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36AC96B05E1; Wed,  9 Dec 2026 04:36:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 281206B05E2; Wed,  9 Dec 2026 04:36:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id EA3C36B05E0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:36:08 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4D4A6A035C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:36:08 +0000 (UTC)
X-FDA: 85523938416.20.7B8B937
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id A8A4020009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:36:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eqUgS7Om;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808966;
	b=NKoUEmu9hmQulcUWGoX+istoumcEEyrkzne9WV2H10rOA0CiZy2NGKA84c2CBnVNv4T9cC
	YfIpVDkKXLA3i9nsKcIA36vTRrvQWiln2pecSXzp4fG9ydXKKaThT5NrBczgfsvp3rrECl
	EoZLos/dcmYTaFkHVbikDz46UE0m1Rg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808966;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7sZYBIz5zbS5MRhVz4A2ysydb13DvITQSTeqexnGNcc=;
	b=jRM8lnmRNOweMfF65af1OcJyyaUi6V/abY7/V83lrs4CIsnOUu/UlfrtgvhTRNkG20Z8oD
	xwmcT0hhMtHl/U+kasvp9FTGHt1M9XpVPsTEK2i/NK8Hd5pKmoHilMCdrO/5Wo1Pe6E7ry
	PeEC0C3KsB32+R9+mYBHi+BMJjqyFoY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eqUgS7Om;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E6EC944D0D;
	Wed,  9 Dec 2026 09:36:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D761F0092B;
	Wed,  9 Dec 2026 09:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808965;
	bh=7sZYBIz5zbS5MRhVz4A2ysydb13DvITQSTeqexnGNcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eqUgS7Om9yOzEo/sDdHOWRzGwxI+uxc1/Lm7t7UJ+aG9RXq4AjehIWQJPjENB+Jr9
	 sASGalakglbIu9qvwH+WGXeickrguISHGThBD+4bwEzUcLgbyIiHV8NCJKJmRSESa3
	 VBU8RPrbOQfn+Umvd61/qGo/cCKJKyB5PgQk/3qFeec6+RqN7AZrxBHLliI7Y2/rp1
	 MZcVPomHgRNgbkAKSy/JsnFx/75XJ4mrwVMdiPegNOh5f9p8LNuVUMjUKRbOUF/CiT
	 +UztyrRG/3FDuhNWoVQE3v/hjC8wrdNCMpq2ocq/TMLPYOHY13lCLtLR9CdNP2n+lJ
	 zWnpimrtpHVyg==
Message-ID: <sashiko-outbox-258407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] damon/lru_sort: fix div-by-zero from invalid
 active_mem_bp
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261209091543.846766-1-liujinlong176@163.com>
References: <20261209091543.846766-1-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:36:05 +0000
X-Stat-Signature: zfi57z6pn83qu1wqbanutkbrhgng63pg
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A8A4020009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796808966-291612
X-HE-Meta: U2FsdGVkX1+9tLVjBhW+H6IXf0jsSJs+01FJbxQ2+GSK5JxTbS3XXCdotcIym3AvzQLQclTOIqs/OAs1GMaUoLaaJI4TbSPtaLTGfkgzUeHzJwogVYhV1HbE7yHKbZAjuf0DYM1Tw6xhZc8fHI2cn5xdh+gU+z12L5FkqwEDBZ/5EerkFVevSyUKdofEYwjxcGbutE00jGSsCLrYUui8ZEG1gKbGXTVD1W1OMdtEf1LOMBeT9RxXAIoVQ1xSdu3W8ktnA9XivJ0PZEsOhiy/4reeDRLYjAqE19f26lWN3tmMS/7DWB2d+8EM8twgiE0v6U7vsMtDbbTEji3iJ2mz5W80WcDxnAUErpzmPPnwCdrY3KYqvAeI77qY/SlQxbwXi/gJ6vsgNt2yBcM6CjS5QN6GEnHPFkC023RKXnXxzElIfmxwJECdq6QvPmSjX6I4oXQH09ycjxuooqHxdeFnC8Wq/+T1UJ+BZ9cOOQQpsfZ38PFHZGJRwdqQiTFR17ofMzjqniwS0+UMhfXItOxkjxP9XU2iFDAM1FjerQMPhonSKlSAugF6HM8X2EbyfY9edO+aiax/fxKFq+a4Acwzuvw4AbpxDXXHs3EV3xqyGqO08bOhvte/a2PXbp6728AQl8CwHVjhG0oc8gNqqGwMM9RWMKmelrVxUF1H8qJFac3st8R4HqdonzFYWHN2ZsN9dSxWSVn7qq4Y73XmfEeHeuUlysL7MtojgyfbCOPeBMt47xkn4xzyZem+/Q0Gs1L0nXB/ceUqcTbzG8OfoyvBdm4B1/lsN/DIDawjybUylCLGuAqL5lD/6AlI6a2PCZW4DmqOUAGvwjE1/JB9N9IJDypunBi1HQpUBqyi6N1dJAV6weL32+mMtUrX6IFQ970RG2VMpF9vDyLG7mpIXoSoKECNZ7dg2iqFrLDqXXOuZvpR9B73CCkJ9LMx6b/AXrD11RRoyiuYcBY8I/LvzFe
 KeY2BSC1
 Et/zMaMOBvlU7yM3CGvCdPKoaKLUPeY+en90TE3Q2Yz5r18bt/rMXewDewuE4K4gTSvgcj0Gv3cNRC/vY+Y3DE+QSHniJOwEg8PZRUZVYqrYoT9gBuD8G8E9V/AQFH0Lj/TE99Zcs9aVpGquyVIG19ZdWMfuW/trPvjqEeTqfOMmdmvBmCHy42ZNr4er1lu5pgOyEyWi7PY8/LBEMVLkn1syDFmvbi2216MpuwNhi7aNmtgUhyXkKQwa0HiV8uDsUaTL/ylzjMHFXQcBA4GFpTdPfSd4edoU6pjcfMPBZ5e34S8xNSoIh2vxflWDhXwabl4scVStV+J6W893TVLMSBFl6mxLBK/ienRhpGL/PNgxVN/7fClcsaobzFCLuhGbCIzKXbtUAC/Va8UZU9D2bmIcFCPulY4DjX/ZPncq4kVnTBP7rq3VhWdSy4wqjzgcVysohv96N1sZoylc0QGbddsO69X3ssxXTG/cmba2rEqBszC6mvtaZSY0Z1GKnbgfJo+ffjC6EX+BjotvZIXS0SDdcwQBIBcoz2dDaIRbG0h/4Ys3vioKSpovefhL080mV8MV+Wek4mX6S52t2iSNzXAzq619FcNscrGxVFCtN7sepBkWkgK9HhFwLHTIPMnI/pt5FDEibLw1BsAeX8Ydmm099tX8IUaL3jSafg2ZcWicAtUJ07i1PGUI704Xp4dVM82XZdHKBndFbt2xs4fOvr9tctQ7OqkPYywpDLE+TjHXRiuwtnlJ+PuBoGobKIuEe2u2oCAuWcpkIupQ+kg+ZfU0UoasTdigfOaUGvHjBBTDKaz++73x3xu9pKo80NIlnO55h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: lru_sort re-adds reverted active_mem_bp check on
  false panic claim
--

commit dadb46b27536cb2117bbe7f8b1fc95631e5cdea4
Author: liujinlong <liujinlong@kylinos.cn>

damon/lru_sort: fix div-by-zero from invalid active_mem_bp

This commit rejects active_mem_bp values above 10000 with -EINVAL in
damon_lru_sort_add_quota_goals().

> diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
> index 64e086985eb55..044c304422c7b 100644
> --- a/mm/damon/lru_sort.c
> +++ b/mm/damon/lru_sort.c
> @@ -233,6 +233,8 @@ static int damon_lru_sort_add_quota_goals(struct damo=
s *hot_scheme,
> =20
>  	if (!active_mem_bp)
>  		return 0;
> +	if (active_mem_bp > 10000)
> +		return -EINVAL;
>  	goal =3D damos_new_quota_goal(DAMOS_QUOTA_ACTIVE_MEM_BP, false,
>  			active_mem_bp);
>  	if (!goal)

[Severity: Medium]
Can active_mem_bp above 10000 still trigger the divide-by-zero panic
described in the commit message?

damon_lru_sort_apply_parameters() commits param_ctx via damon_commit_ctx(),
where damos_commit_quota_goal() rejects a zero target_value with -EINVAL
since commit 610c4438fb66 ("mm/damon/core: error damos_commit_quota_goal()
for zero target_value").

active_mem_bp =3D=3D 10002 therefore fails before reaching damos_quota_scor=
e(),
and other values above 10000 wrap to a non-zero target_value.

This exact check was intentionally reverted in commit dd07497616f2
("Revert \"mm/damon/lru_sort: error out for >10000 active_mem_bp\"") after
the core check was added, changing non-10002 values above 10000 from
-EINVAL to accepted.

If rejecting wrapped values above 10000 is desired on its own merits, the
commit message should describe that change and justify overturning that
revert; otherwise this patch can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209091543.8467=
66-1-liujinlong176@163.com?part=3D1

