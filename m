Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E176F606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8jbL9CW
Received: by kanga.kvack.org (Postfix)
	id 08C236B05D7; Fri, 11 Dec 2026 11:02:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 065AC6B05D9; Fri, 11 Dec 2026 11:02:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE46D6B05DA; Fri, 11 Dec 2026 11:02:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 86E606B05D7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:02:39 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 16940C0AAC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:02:39 +0000 (UTC)
X-FDA: 85532170038.30.1A51497
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 400D620010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:02:37 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8jbL9CW;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004957;
	b=10QNl+fmaR9OsKz2P+xqmtBL+1cpW3AzTlY7upeoV/jY45gRbLy1jMgcO7HWKOLqGPDuDh
	FkwCPSqrfJGnOHrunynY+ylY1OwWiX44olcleIx1wwJ+ec05nvi6nkdhQDjYAb6SpYWnkL
	OIpw52yFDKFk29RE5FclIU1zv53Ys80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j7VoiRCww11DKaHfxQMPrV3Fj7SkDNdX33myc1AHndE=;
	b=mZb6RTuP7JJY2Biy7UR17IqepdnhC7tnKqf0sPNN75y1d3dgaR88a0LhpWbljdf5x9063M
	aSrFN2K8n+4uXmiWyFDoyuPGocdUSMJ6txCxfSrXk2PTW6jNcp8V7AaTpvWjEUxtbttEEW
	t44WhPbG/reMi2fMboSDB7gLk/hfyyg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c8jbL9CW;
	spf=pass (imf31.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AEF6413B9;
	Fri, 11 Dec 2026 16:02:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161FB1F01564;
	Fri, 11 Dec 2026 16:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004956;
	bh=j7VoiRCww11DKaHfxQMPrV3Fj7SkDNdX33myc1AHndE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c8jbL9CW+u0Nw9ExMP6ODKIyizZ9AKK4/95ayHjxjhJ7ubFz+EctZSbeA6KBuCxAK
	 wQ+O0GyNGSlC9DqCnDTaSarKLXRTtSDHPXGm3YQPJ/K6Ldy46kf1CUZ9Ij+biQkDhj
	 cb1bO8AtNgG+nFOUgqjnuXwU1hqiZx6O5SI1jSTuUVbApS9RhjfELUWWK0RQWC4/7y
	 KgISvwfdCKzYWXP0wa5Iyy/y8CTkD/JLLfiPD5mdts6up82gK9JsmLLgKrLwK92MdS
	 DoMW910nTE7kGJyZ6kdPFNCUEkgyQk4Rz0PFB2LFI4/LuAXacjZ7hbBAGJYqUNP3rd
	 98ObxYNHD1zqA==
From: SJ Park <sj@kernel.org>
To: liujinlong176@163.com
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	liujinlong <liujinlong@kylinos.cn>
Subject: Re: [PATCH v3 5/5] mm/damon/core: fix 32-bit overflow in probe_hits weighted average
Date: Fri, 11 Dec 2026 08:02:28 -0800
Message-ID: <20261211160229.94928-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211030914.2026084-6-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 400D620010
X-Rspamd-Server: rspam03
X-Stat-Signature: txyr8j7moaf4xqgifn8djwki7fdx8qgh
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797004957-645203
X-HE-Meta: U2FsdGVkX18sYnTbB0ZWpWBsMpe9XOzqCZrDhAeuGv7WNH7bcgsTNEpbm7v4ZwhLzoeN7+K1kPl73CL6bMH7oaaxPHlW2aVC+Drlq39T2HxKcVV13z3n+A4yabMF5FwxXay85ZpwvsdxrRC2kvHMJPLN12oRhmbwBElJpjhpl/xO5PLl7mBWo/1G3fV4f/TeFdmVyjzYCH9wPWEyg0c2aGGKk0XU0ZO6A0MNEQYmBRvMO5JG/KgJVqEayNwU8HnFoBafk4ClW8hHrYFwxVfclN1hLLj6Pj75bqJyHYJgiJgAgltd3xdOKd7zsYT3M0bFmbg0QN29shyy5ojefNM4GVxhz6qln0uwhat/25JA7q7/wRaoVK+k28AyqOJGr+XfzWgzecSiFy98/VmE4yWTIuU5n5FxBg1tnFVVMg56z4LBdD4aD0hI9ilYDAKef+oZgLM4IsVuccSJJbRzGeEKLTknHlyClIxs+h1O6V/2JvOOWjsjIYyFZ2J3qqnlOS1NA4D3xjTDV7Qu2VMrnzqneGd4eH58GCqLuqBmJaTdt8WlLuFLpfYykWGnyltPW7RYa1Y+IgifMs9brf1q5TgWwC4CE30VocUlUTVn38vV83YYeAaUQXVYC3EpshFw7QsWpxZPqUJVuBzq36QgAIxNVjZiUTEb3UoVTqvEmmnu66/chdsCk/+I1qhGRfRsCknZKoaXTRVqdcyfBa6ri7TYTyQxb5GsY2xDb6dq4qp11YMT3WXhk0b6OeENMIve0gQ830iwu+MHmbsy2X4VL13n+Bs1sLKlne8+gfxOlx1o+w6KqP/3j182uaFTG/D1FnNKuISjMdOduEGpV8sh8bn2pw1mn30ZHgdyzm2i8v5Bd8So6/SlZZ/Vxd6WvaeMasMod8sDWf7DGJ0OuOqGVZ7iIOREUElsHpc0+MW6M9gfhnMdXmKUHAr6O13+Kd20f+DWp7zH/pJHmgfI9Hw/GDK
 fE83GeiZ
 6+GEicNRR/1AyNHnk9smL+BRLWJdbmvzzU36SSm64JmZgv+LPzZry8gQlLqATy5AZSe/4tBl+mGRdn30Ga+YNCG7Pv39Z9D+4+APN0OB67CSvUj8zGL9sBWHnVV6uBPv2Rr/5Q0fE0yPSsWLwDJiugQPGJeZKUXopkSTxJCzshtAyAsLyAWL1gzjkOIQCi4CB1koSWEzcAysN/0UaG/QF11Kg2u9zp8qoV8kRdQ+YfJCByjj6DvNj0KkuqF9N28x00MiHZ/Q879a8A/pFBUuUglHxIaHOARDV2z256upmqjwIpvnuMWzTDlBxx5uLHqXsQfMWPtx2M6POWChV+K3aq3Sm64+1b9l0vDhaFQwE1xo48eCUuS6sEDK32aOKG2/8FxKtdkmxlTMLCI38A93UI8eE04EL4YtZ6kyHG7dJzxpH6bYWLdijHt1ev4iH8apmKd4CeQ4R/gcSBe+prfq+ejV2R/O9xgUba3PmDyN10oQt/vqWsoyLPvVzWaGGnbILBNE3PYbVWq7JWHCqxUfJMGFysA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 11:09:14 +0800 liujinlong176@163.com wrote:

> From: liujinlong <liujinlong@kylinos.cn>
> 
> damon_merge_two_regions() computes the size-weighted average of the
> probe_hits of the two regions being merged.  probe_hits is an unsigned
> char, but the multiplication with the region size is done in unsigned
> long, so on 32-bit systems the product overflows once a region is larger
> than about 17 MB when probe_hits is at its maximum of 255.
> 
> The merged region then has wrong probe hit counts for the DAMOS filters
> to work on.
> 
> Use div64_u64() with u64 intermediates for the calculation.

Looksg good.

> 
> Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

Reviewed-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

