Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F9A1606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmJaBI66
Received: by kanga.kvack.org (Postfix)
	id 5B3B96B05B3; Thu,  3 Dec 2026 10:46:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5651C6B05BF; Thu,  3 Dec 2026 10:46:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A1C16B05C0; Thu,  3 Dec 2026 10:46:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26DCE6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:46:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A367780747
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:46:36 +0000 (UTC)
X-FDA: 85503099192.21.B38C386
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0505716000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:46:34 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TmJaBI66;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796312795;
	b=NxaRRAiOrKOcm3PeHxZdrzoB/Uh+shZ7mfRe76W5oH6hnt02ubG7Im9YKT3g898P0rJZGW
	ZgMeSf31jk0Czd20NdLjwkJV6NEubdoKyVKFFSSFJ9LBfb2wzjCMfKrMrLZnvXtdrpq1nk
	QhuUTGxHP0Fk/JtklWBKcwuIGQ7PM+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796312795;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pFRItqJLe6PYiaG+MWFadRiLVOcqf980jXuqB0y2RJE=;
	b=PDHEdQLtOph4LvKecToFcy115jTCRq+wEMoaYDKFifS6OaRlHRgPrij+ehLrJFMNSGnUnR
	HVQ3tAsiubufvRsFw/SMPDj+q3c6k1ML7CgjFHRis4cdY6bE9g3x2hmlIDgeQMB4T6eejl
	kJyvRx7RFghg0HoByqM07kAZOpRbuy0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TmJaBI66;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C85A41E46;
	Thu,  3 Dec 2026 15:46:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E661F000C1;
	Thu,  3 Dec 2026 15:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796312794;
	bh=pFRItqJLe6PYiaG+MWFadRiLVOcqf980jXuqB0y2RJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TmJaBI660UzL7mm4T+/m6DWBYuZMeG7UkAU/P6UORGJhtmSQ2Qsf34VdGtSn93zBS
	 yC3PLUwSpIq9OQaugJuMbAAAkLyz0nvY+HXi+4qnsw+FWLmJVdd/wXlTfSaTAF7Ri+
	 7/49gWgxInVMjZaokUB4e4nRoUKUYkGGCxw8uZClbAEo1CTbVNI5izLuoGZeMTGLmA
	 rm5iH6PQA3WrJsnYJd+TfpQYLmhjYi9DR3OGhofoxHrFLWU4Dyk9AQHt6BTk11+Oy7
	 8X9ROlVZsHvcv3M+LYtUeQlyYi18IEEXeMKKvql53IwfKiGCMb5TCuNpc1aD3aqVXc
	 NyeWqwHGmWZaw==
From: SJ Park <sj@kernel.org>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: [PATCH 0/2] mm/damon: aware attr-only mode in DAMOS quota region selection
Date: Thu,  3 Dec 2026 07:46:26 -0800
Message-ID: <20261203154627.734121-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203151352.731319-1-sj@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gsw4h6urkozbmkawd7sh9thi1f7476yb
X-Rspamd-Queue-Id: 0505716000F
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796312794-291494
X-HE-Meta: U2FsdGVkX183VEnRcFkj6pfsecT5YxQE55TFwmX/9XQl5/gMeeJlMpvDfAFAYoXPtqU0/FZqFZjXkiA7NPyPB+rg2xJxVXMA8pq0AoQI+UA2VDWc71PQtuicZvwJYyM+sv6CpoB9zJANSSWodY6BJFMUXl33Yd57LGqMBCWDWcqWIGLmanFhQERzTVrvYv5FV0jiErf7khSCffm4sD/SDAEy+DBtjleJBfAMGsGyV76GOqqo2zV7bsuKYgn4fbp36tqWK/W910qSXCF7iwXR1i7NjAs8VpbV5NR3IJdbys7gBfbdoFUbHL+4VlTFPsxMqyoOna6xS1Sj6S6ksfDWIIcgdDZw1NWGrf0m4IOFKLj1Gi0ahocApty9hBfS9lGKM/dHddzGdjwegbLyX2Fy6umWdPbljc9PBfB9WLQT0hPjFDTFB6jgc8fNJdRZbyHBhmliotn9f6tojQ28hir4P5AgbAOerT2Gmk9VFrsybYlJaLI8xdWrw8maGPxPqgYTmOL362oyCtqhpVR+pvVupZKZcqbY6W+1PAcUFKjcFO2feiB1/1iX2hui+LHdfRHrrEd7ezgX1edAVX3n1i5GR98hItpPqsNsjvi9BPb5IkTZOfUxSap1muaJcKahjFgytZP0i1SDh/E5Ej73wbHspDB+izDce6Ivlpo9JSktbb8VQA8rE8lR0l/63/W8ye8d4C7tJ7pixmbNiJmbSW2pf6Jow6FF6y2bAx5AbVm+CELgs6llA4/AQoGJ+/AdPH9MPcyErc8ELcBEJSpIo/vJ8Lv7bWkSnpXGRS//+0wV80Nb2DAwquulyoMeaNp78NpeowtJ15laf87SZ9LIKKLxMHHPgZJltJ5ROuwj+gqul/jpkp86qCezA6OSBTwMhhalr2Ll5ZQdbFlyFHvZagqiomu20Dh2qUQVxh5rqfkHJgRvj7xG9GjirLdeEKlcGYQm+OBLG2AaMwQwoEjFLQV
 JG7pwyak
 xiqGaJjfM4d85fdv8RHm5atG8Xp8AFBLyIAzvFweCxTohX1DyVcdbyiC8QQQbGUlb9lk0CTSVsB9WaYz10J3NB9yuLR8WioRAL+rAetjJHTuDiXxH/WXfHB4O/gmHG3ainu2N5jA6o/AnTK10L36NR8mtaQVAkKJWZTPEofvKIFrjyRKXWIpG6WUrCuTiFv2cxq3VeU6Bncg5mR+eKi7EUAYa2VClIhy3sI0sQNsPAS5I2KSxvFm6mnVGTX4tRTgFC7QvSCR7UhbBeoMCgGHudJy6LBFSRa+Y0tpL4OMLMrAzJ9O8DCyOj5UgudkDBzGqfhr0zQF6NQUeTb65AU1rf0Vy4CLBUQBfqNK5GxfsN9A6QCMNK4Mnxb9D0SofXTcbTvykxiRfUcWjDlxHAQ1JsGOpb7dD54SOPfRM5fYMwoIJQ0eU8+WQTtxPizy8bh7v2lZxRuRAfdpb7D0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 07:13:49 -0800 SJ Park <sj@kernel.org> wrote:

> DAMOS quota's region prioritization/selection is not aware of the data
> attributes only monitoring mode.  It uses wrong information for the
> decision and therefore becomes useless in this mode.  Make it be aware
> of and properly work in the mode.
> 
> Introduce a core API function for determining if it is in the mode, via
> patch 1.  Update the prioritization score calculation to use the
> attributes monitoring results in the mode, via patch 2.

Sashiko raised [1] a concern to patch 2.  It is no blocker of this patch in my
opinion.

[1] https://lore.kernel.org/20261203154509.733967-1-sj@kernel.org


Thanks,
SJ

[...]

