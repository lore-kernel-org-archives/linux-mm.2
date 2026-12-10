Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B81AA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuSyfjDq
Received: by kanga.kvack.org (Postfix)
	id 23BCE6B06D1; Wed,  9 Dec 2026 23:48:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EC2C6B06D3; Wed,  9 Dec 2026 23:48:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 128F36B06D4; Wed,  9 Dec 2026 23:48:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BFA326B06D1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:48:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B2B9C140306
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:48:05 +0000 (UTC)
X-FDA: 85526841330.18.5EC2834
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1E21740009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:48:03 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cuSyfjDq;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878084;
	b=DGnNZy/r4ksS4s8oBUFTS5ZO/tmD5JKm5q+2eVdZcjiwRkLqzUiIijd0pX3/EPgmH30tcL
	LVcT2w6bBpRbv6NxbSJAsPRyChrXy0ED1XInMURkTyi/I+SCKZsAnIGVqt2Up6NSEGmBzC
	fZ+PoAcCMORjyYiH3fM5h+D0JihbHdg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878084;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6OzviiN2siaBozHft7GQNL6Bpm6qnOXVVekXUvB0iZM=;
	b=Ea8qLzNiBwDRmF+5XcsejqY5euryGA6XU+jDXf/Ti+fi0ytxJ0+39kzpqQ4VyBuCipXVgn
	XAYrsnHpjXMC424A6lqByHtVVkYR/BfoLMXRLTlwvMizym9Rg/mJho2x1Wyo1HxEpCfZ/z
	K7Wq03sREX6HKWTVChh7ea7B8W8trNM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cuSyfjDq;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83DB761D0D;
	Thu, 10 Dec 2026 04:48:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8871F0092B;
	Thu, 10 Dec 2026 04:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878083;
	bh=6OzviiN2siaBozHft7GQNL6Bpm6qnOXVVekXUvB0iZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cuSyfjDqWIEy3BN+pgZbWlfs0wHIdOfJ+2JrxDpIAGVc7+J8kbjjHNN5bzmUJzWfF
	 MLyzvGgL2pXJ7oarwVDtyL681TYQKAu+aDjR+bBQt7js2Ikm9ZVWg5QlqTB11dIxNj
	 AXYtPO7kEz3PSs4qWygjYaDmOawS9lSdtq5vuDSN44r5XJTrDS0nJ/u0Zewkp2+Cbl
	 4X8xyZvWUY7/jWt2HwK5v97OKbWP8kou6CUcFEREFcDfsqenYP43LCX26bSVoOXsdq
	 WviUSMiS5JTx3Mn3v+paZAqJ9Zi5ltm3ZMcJm8Us8gOg3rcRU31VT9hl0BXPPT7Lm4
	 +JtCJGvs2uAKg==
Message-ID: <sashiko-outbox-260198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mm/vmscan: don't let protection increase the scan
 target
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Stevens" <stevensd@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, linux-mm@kvack.org
Cc: "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>
In-Reply-To: <20261208-mglru-aging-fixes-v1-2-7005cc8d3f9f@google.com>
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
 <20261208-mglru-aging-fixes-v1-2-7005cc8d3f9f@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:48:02 +0000
X-Stat-Signature: 8dsie3hcp9i66dg3izs4bdpwbtrcakfx
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1E21740009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796878083-232474
X-HE-Meta: U2FsdGVkX19rNXvgeMZ7FC6saMi1SxvHPbJPCnWvR1eP02bUUc0YMnL48SL9aJwlobOh81Yj3YTgzOEm24HN/eIavOB0quPU2fHahyRbEJ7BPuilJPPruAt3A36mEa5ahnw/1eHdP+8A/u4nLWJBmWBXlGGAcOUqufpRzuMJ9/5LiqfYEoEA80N0FIwNMrEIv7jJWVsUPivGaH+YhZjRmwTIFYsyZZDZp2n3gvMU2M/hgGGnzE3D8Mm+f4qP3H/RuJ7yd7hixNHptBfoYTA0+lAId0tzPTQ0YGSui5ENLiIyUFOys2i2xohIi5MlpFbZNnJZluhYrD/HZhK1S6l7ud03ygzUkBRrUMFhLbvZPzu7P+Yq7qUL246dxqBp9Yq0g3YBsu54DWHqFN8ee76m6fiGsw8klq7E2sRuxsBjOHALeZLwx/VW/WId8C1wGDqLEYYnoXdKjQkiuD3e85+FTuRBjcLKUCU2uYsUuaXQ/7uO5IqgUl2p+ATV2LEh6oqjtAu6fgMx/hpZHR/X35P/VdhFE5vw/qaONVUbo9BLBlIUCk1NqxJD+GwxebGDBEYbXgPr30C3F6cdhTjmlpcH7LvleL2RHNE0xvV/+gtLTz451R/x528TvGfyDcmAwx6jddvA5t/cpvmL58Kro9+XJE78f+T9fhvICT/Shsgy/lRRe74XVZmRLOmtFduWcnBZpZqW53auW4Zf9IW0xKYRv7032K3nNEs4E9cSn6ywiS9C6f/ObXp1fbkl6x+ORc/LY57CIo+fLoJ/wpus+8euSrVIKqE9VlIz2t4CuYmNA/QTXul9ctWWOMGtSCDLWHR3YzQVDDnFtO9e8yxzAm+qutu7SZC6k8zr/8CfacX4R5jAEawKgYTdpBpiU5OstQPTJ16vERgInntkR4f5n7LD29om8R59poY1nDty8K+AtUbCGFCO5yGOhARll/5owhqHRozyYWGVr9l/zCaUI3a
 RtAVDo1S
 zqlxowBgmtjmb/pNziq3Pa9DNKgTKywiuUQWjL8MVpyfzviV9WNY6xYBZ5wVXJouGDee7XEdwEKRiXKh6pwvF7YjqUb7+XiIMmG4XK7K8nXMCzvKaCi0jw2IQxN/3EMDYGBczLjLhR00dXY/1n4pTDs/h9hN5n6aLX3VyxF3ekZ/Y3/CJU8Bd77qqWB4hkPBccx/jfsQRBIuvDP21TuGUWgJho/1ZN6gUnB5G76IKn1DQs3AabZHDKumBtU+2cJ9ST7mRxp3W38jEEQRR648Y4jIOeeza/IJ5E5wNU2vjBE0ykz/5851iGw5+iTEYtKSB0WUy6M6xcVrRGJ9JpnKXRt+NFwkrNF+lgqUzyV+GJdu1LJruYXqjTpuz/TWVl8u2Mvj9/XD4F/AIQHBALpPbRstCG+4twle7AZYzmMPDciFTUhaIbomWZy4VqxXTyJMFn2nMLH7uFquJuFjY/cAi0hRKnnX6Bq1PnFgJ1CmiN1asFioeKdioXxXIZ1y3hwUf/wbvBe0RCKMWEgv7RjtQyaMSr0jfLFKCQBMAidlI2BnvLADtUC2P2wzyrdcE889DH3QOfDCxYR4xX9y4+jr3RLdh3NJblz6c3rK0tK7NKeJVCISdstkSkEt7EjELzLLeSuoEf3+N2cpv3X6mLh5z8f2boNK6I6kBgt6jtmcsjDi5aV4AAbNcyZd+hGTNLf9rdJOTj/1OtKHvYICEq6PYODnEPkY6PQHzgE7OarReeHx/0EF+ixPVIJlB4mkEXF/CgSlqSyh5Wu3DVHc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailer for apply_proportional_protection()
  clamp fix
--

commit cbcc320681b5904eeeea3d95938ab6888c59ca7b
Author: David Stevens <stevensd@google.com>

> mm/vmscan: don't let protection increase the scan target
>
> In apply_proportional_protection(), don't clamp the scan target up to
> SWAP_CLUSTER_MAX if that value is larger than the pre-protection scan
> target.
>
> Signed-off-by: David Stevens <stevensd@google.com>

[Severity: Low]
This fixes the unbounded clamp to SWAP_CLUSTER_MAX introduced when the
upper bound on lruvec_size was dropped.  Should this include:

  Fixes: 1bc63fb1272b ("mm, memcg: make scan aggression always exclude prot=
ection")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mglru-agin=
g-fixes-v1-0-7005cc8d3f9f@google.com?part=3D2

