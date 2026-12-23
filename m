Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15847606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 01:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2KjIjPU
Received: by kanga.kvack.org (Postfix)
	id 1F6F96B05B2; Tue, 22 Dec 2026 20:13:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 180CA6B05B3; Tue, 22 Dec 2026 20:13:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 047F36B05B4; Tue, 22 Dec 2026 20:13:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 92FC16B05B2
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:13:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 056181404B7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:13:20 +0000 (UTC)
X-FDA: 85573474602.19.4CB8C6D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 64EFE4000C
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:13:19 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j2KjIjPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797988399;
	b=1YpJIxnoGdpo+VYKyI95ddOUkl/OXMWvw5wtN2YBh+JP3n7y4+2iJUHZ15qW4NFtIF3P/g
	2pwFPAUDUSsVdB8ubCNAFTBEfBf8RY6/zUgJ2U7Mq/7AzEuPTkotv/s1dbFkvfLERVmY5j
	MtLSKVdwI8WRbKFnAwSM2trDXgD0taU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797988399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fm/4dDkCutokZWz0KoYJCo5+GXsxiKSuckT7g2rau4c=;
	b=qO9tzvm1rNqV6i/i6xomNTUweswxO0jlFiD/dgj8L1WHnA+hHyKPQdZ+oS9vQOn9ebiiRF
	zpxBJaUM4akImkS4SAJqgXzzIrwIM4A6tsfp6/ohov7OlXfw93b0pIFfFKA8nHEGuhhBUd
	m5Yl/NBsxNZwh67Psejbj2RWDSk/6ew=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=j2KjIjPU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 908BB42D15;
	Wed, 23 Dec 2026 01:13:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE54F1F000D9;
	Wed, 23 Dec 2026 01:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797988398;
	bh=fm/4dDkCutokZWz0KoYJCo5+GXsxiKSuckT7g2rau4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2KjIjPUXdM88+BN8qI/bC4nsE6pEwtZhiLvUEjm6qiuHU5k5tYmo45GavYcOk3X3
	 FjXevWol5KlUxp75Mjj6FfhDggyxjcLqFIYVvn2nOjlTZw9s9fPqJbOT1VhnxZwUnM
	 mfarRU5l0d8oEe0D1/+iLcGqnYCQ5Vd22dAnFHQ/G1sWyhzP86QPr5Ej00C3tsXgdA
	 Iyj5P5KblzJJW2GXtv1RE6Ugb7kb1OHwY8zmBfp52Ezg6vcUaz+oNYKov9edrE8Tb8
	 6BuMCvoEKE85w07zo0TyH91e+diw2WhoW2wNeVo3i/2MP994aaCY3e5CVlRJiuNpa4
	 gcBtth3t9goBQ==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	akpm@linux-foundation.org,
	dave@stgolabs.net,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org
Subject: Re: [RFC PATCH v6 0/9] mm/damon: PMU-agnostic hardware-sampled producer
Date: Tue, 22 Dec 2026 17:13:10 -0800
Message-ID: <20261223011310.24457-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223004702.99759-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: jcc3f68bxzmx7f8kz9jit1snr5ckoank
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 64EFE4000C
X-HE-Tag: 1797988399-938754
X-HE-Meta: U2FsdGVkX18AF8AECu4/7SvaWpAvYS2uFvq7hzL6NX7jUayxWH4W321XmNtk6T9RGOFl6zhAdh0WzRK57Bl1yNDxRdPXB43XseoKh5qp7/ZBp9eIvUuDHcUNEWuj+OK+dsSVYHHca7kNVegfnP7QlL9FAy3G4jvlYHXf3nVVaMLiysrm5PJ3MTRGPGmLG2yx44VBkr/i7lDFx9kkD7BFZkRqOicLopGMCqxN1zXsP5zkpzEbL3WKlJid5O15QJz3cp6z5/gX1xpW9CbDcXgf6iKzOZ2GqkIC1r1K42Gm50WYfuBbHGaSHczOKqf9Uvjj51TpwHMcioYcSwa4gmEKdU00E9zbGOEA6EuvwswpYTdssR6SrjJ0brcznlVxnJRlHbWgI65cP76h1nhC/YQH9GXZHb5Zr9igyJKXNfmm+nlggiJpLbAx1nsdp9UDi5IDVTsFVmFpuPlt/UPnV2scgh+DiTOhjFNUsNibzXqkKXzx5WJBw20P2SEUAY0rqKgdQaB37cTbIh+kPTR8fdmzAScijbGS64mSYeXf5P/eC1YsDjr2qdR8+sX+ExXWR0BrbMHhXj8m5lEfjbvARwNgcLtexMmG+I+Ra9W1vtqPOKHbkhseA9FYtcg+oaQsAEh/ZCy9SDard/izd4INzyTZwoD5/eQK/wzs5yCH7BvtzTrfEEAcMMaw9lvNPbNzeRfilJrVe3ROqgQkyNVVLS4X2AfRsTZiTxkS0VHEH8x0ZsK1HdG6nKwX075IZ9O3Qye5XZeJ84Wniemf1yPxjQ9JSN4rIFeej2y4h80vfDCkXrQJmlrr5El9+OJTqVpBXjDugkFYHFFjfJ9uMcvznHSZ1i9xelZ3mrzmyhJhj1a0yxSlwviSi6at84stAl6jnOZ6/odo+Q9AAA7xqF3YDmSyf8vyW7XKjitgzO663T/OTJX6cT2z6ZUVR6zmvVDhDcrKRKBwLTYSFYgl8ewQMSX
 AzGsSMLi
 XI0LKa97yB4HzazRHlmdlOERd8bXgsxHAoLf+Mw7BDHaVcXO4s9y+53efATtwVx4fQzlt8yAO2ZRGyAkfSQN/SQSv8QWsjUhrdt9A83376AjklEZiJ1Chn5G9jzdzVZz3kU+8NWZ5del55ne2IO7M1MbLmmmwy+lMfUEcKCAh1CAscg4j+iEBAktzo3EDUceMnHSIhrXhIV2CdBUOmIumusMY6vcBpsaTwHFhIwkekLF5GFP8Afoxkruj7X6GnXPruiHb+JMjvPP1GrfN4RuawrZxOzG40lfBqDpdVaSP2RjPDM+TyVE0+GI8l1t77ndSdJ4RphZoIb8xxCw5l6J2Me2zRz7Wt9l6AZToZk2aQPZctX0IXJDJJ/BF8m8dp4dW/WSGPhjL/89JSFFYD9YVlwXTrmsTXQiYM5XnSAHNRlNwEB2Kusw4OdUO3u8jXaKoOwyeFHLkjfRvRjf5gDZPNGQTuePFdOR4ZrgfFDd1F2KW/fZJUZ7vnlygJHtJh7XxCf+7kX48Q3SATdJU4RHEVjHEwbw3ILdXuD+1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 16:47:02 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> Thanks, SJ. I'll keep the interface provisional and follow
> up once milestone 2 gives us a clearer basis for review.
> I'll drop the companion links from the next cover.

Thank you for accepting my humble suggestions and being patient.  Hopefully we
will make it on the planned timeline, owing to your patience and contributions!


Thanks,
SJ

[...]

