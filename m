Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33955606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YuWlK9Pq
Received: by kanga.kvack.org (Postfix)
	id 456B86B05B1; Mon, 14 Dec 2026 21:09:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3FDD46B05B2; Mon, 14 Dec 2026 21:09:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3158C6B05BA; Mon, 14 Dec 2026 21:09:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 10C236B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:09:35 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0DF74140579
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:09:33 +0000 (UTC)
X-FDA: 85544585826.24.C8D0A39
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6DFC78000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:09:31 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YuWlK9Pq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797300571;
	b=b8sQMo7X5105hvUotXRw9IHwoiQmue90qqycTkYOhI5BZZ69F3LQtjbMmdcrBrZDIeN382
	73fK1Xc4ApLaRSNOe0qpAPocRoQGO/VAziWp6RafAMMr6EQop8wt8obd/P3sgX1zLFtiM1
	h0ygp5VCrkodmvVrgnR3OL5Pt6GKq24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300571;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VYkyiPrnzuaNEIO6mNp23Zu9QHG9CunxH4ygfxh8flw=;
	b=Ifzkiq+c/6qe+44D0XV73hS2CpO+4Rn/LeHQCxYDcyQ6YSA8lccxHPwoL2llXpWf+MzBAU
	1NKVpr2gZFo0vQ6MgE2NNQEeBFw9qwcIGOhxg0NbAS5/goeNJqFgOkSLG1HnJuc1P0M4lO
	vFuEDkVqpcY3X58rL5mJDbqP50ZedLE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YuWlK9Pq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1B98560A7C;
	Tue, 15 Dec 2026 02:09:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0AB1F00936;
	Tue, 15 Dec 2026 02:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300569;
	bh=VYkyiPrnzuaNEIO6mNp23Zu9QHG9CunxH4ygfxh8flw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YuWlK9Pqdddn5JCiiJw5w91fdKAEzWAhGwQoyi9ej8IQBmuvRklxSLYRARAluJCuq
	 0DgFHEXu+dRD2Kq5cgmEJw5KZk9c8Rc6Gdhgm5YakJ0yZfuHkAMAwTZqDJnRewLeBa
	 Kf9S/F2y+IqKO39aoNkFPtTG9xRESwY0aLIXoOZjbdWOnWCyjG8x/tG12g4p9ztC2c
	 8fALTtlrxrPgSj5dHH5NdvlxiRS0xUR0gEzQZltbeb4YTbNRJMdCTSacjopsx7VESc
	 qITAALz476uNr/FlUP1P9UXawtmUW+mtQRe6YVkiaqpWSK+tugIWKH0E8ccDnwchGl
	 WsIseTEKZQHiw==
From: SJ Park <sj@kernel.org>
To: liujinlong <liujinlong176@163.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	Enze Li <enze.li@linux.dev>,
	Aveline Noir <jm5905938@gmail.com>
Subject: Re: [PATCH v4 0/5] mm/damon/core: fix 32-bit overflow in monitoring calculations
Date: Mon, 14 Dec 2026 18:09:22 -0800
Message-ID: <20261215020922.88065-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215013937.215619-1-liujinlong176@163.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 6DFC78000F
X-Stat-Signature: uzgog768ycudqc3hiy6e6pxiqmpjjy9z
X-Rspam-User:
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797300571-451497
X-HE-Meta: U2FsdGVkX19k7z6RTCtsto7lOaMKBB1Xn4Kx2QLXIwP6IA3VeGwmLfBTRnW1aq94WHiNGoVwwSnSulFRBaJ6kB9QG/VZAZ6ntgZG4afdyXh5A5fmTbokRUOSwTNRDkeeBMxXhXiDyHzoB9Z56/GOpkbJwedU9S7I8T3ZUdwQR1rOWwz710AsUgx1kjAGVMRqirbbyJGh+Iz/7RbUyufitHhqqffv2b37/wvErd668g5Rzw9FUsWy5z6pN4HYrRV2DkZWDRLJWH0A+ck3QUNIKUR03Q+zb7vy2aqUwALafAIcVMHGqJKmJXZficdEJMEYkL2e9n7LnJ8jl8dYWJgwZmRZwo45NIuJqXuj5v+3UUVBP81/BZ2ebqMC3rJrrsHryQMX+VFp86pd+7BepLnLr2Kk7TkaUlASlj44tiLo9UuU69Z3IlfWiI8qvguRW03sJrDEIuuMvg6tpQsZjpd/oyEKrq/5BwHJCGx9RGh7552wUvjZmP/ca70Cz0Rv6KHL1FNG46G1J4w9KiRqGYwgxkPHh2lt1Hra6fFM/aWs3Z2ZCn19iGw20zebYYjh2kwRCf7CIQF3vqPkMQ9jr04VE4V0+4SxU/g6P+3eqXtcBJDA7/WzZmW5TM2Tl8McAKmfqXzyVyozBiF/B9bUV5ItCWecl8ohKBGpOmVT8G57Rlf8ctKbozkuoxAH6mIPyu5J1S5N8pv1ssfnGTA0ZRr5006sNY6YcSonJ1UqEw8FDEzgtCXCznLUHhtEJte92mXXArkSK1AEes7I+t+xlRIeu8HXzQQbdD75pr5pFLptgZwQxXzhSkECnaMs5EHjnYlDVpHQhkqauHD/aj5lYLJ4NtS4/YQoQU7SHWhKH/kK5tCuUcpTjCk3F4f+dVbzvF45sEji47JHIa5pIML1NdmHefbg7ka7M2GdyJwEh5ru9+1nwABsSd/7YyjeVyV9JEpefWAzVLE/meuLt1LKhDH
 7jPWXV2K
 fFS9be0WovQQ2TQyb5YdxbpFA4UrKkyqw4Vb4qo1FN9fRi7+yuOWxmsipcpT6bvNUkogClMaTVTxfH0GYO7/KshgKIMEXhSzG7AqkgcgRH2c2ub1WuV3J69YL9CBPgkWKgPjAR0oo1+mskr6ar3iNof2L3sqa+8XrlLzG5FTiEycdG01dhk/LViwWbpKw8HERXtLlNtUJVbcm0CBdq+hj9golFh5+nUf2R9PXCbK5o+DVlvPM8jL84lmXfj8SgsYArgn34ti6Z1Owfv2U+4d0q7ZmxD2TRCwp5GrioYGbtSXg9Kg13hf3ZNgqftQMjcFd2OImqSEmzQrmGY/Eoj3D7vUnQT5DFtsU3BgW17E79s5p2ErqZqoyz/zv3tfxwY84NuVawuQEsZwUAiBdHCTC4mNa1C6zfAxm/uPCPKyw8XC7j4dTTgWF8/HYUjlnDCqmu3QsgUr2c5Y+pzee9yfHxQ/+MAfGBp1eCgudRVcA1+SFgI8VkZrMYL4YOzwxq7gpU/u8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello liujinlong,

On Tue, 15 Dec 2026 09:39:37 +0800 liujinlong <liujinlong176@163.com> wrote:

[...]
> This was entirely my mistake.

No worry, everyone makes mistakes and learns from those.  Thank you for
accepting my humble suggestions.

Let me give you one more suggestion, though.  Please do not [1] "top-post" when
replying.

[...]
> Regarding the Sashiko finding on damon_get_intervals_score() (overflow
> when target_access_events is 1 and score * 10000 wraps), I agree with
> your assessment that it is not a blocker for this patch.  I will send a
> follow-up patch that returns 20000 early once score >= 2, as you and
> Sashiko suggested.

Sounds good.

> 
> Thank you again for your time, guidance, and patience.  I truly
> appreciate it.

You're welcome.  Looking forward to your next patches.

[1] https://subspace.kernel.org/etiquette.html#do-not-top-post-when-replying


Thanks,
SJ

[...]

