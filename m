Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6172A606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PlsyLEOt
Received: by kanga.kvack.org (Postfix)
	id 419856B05B7; Wed,  9 Dec 2026 18:22:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A9A26B05B8; Wed,  9 Dec 2026 18:22:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B9BC6B05B9; Wed,  9 Dec 2026 18:22:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F1E8D6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:22:17 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4F78B40505
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:22:17 +0000 (UTC)
X-FDA: 85526020314.08.1127B64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7055A1C0004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:22:15 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PlsyLEOt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796858535;
	b=TtprlqAXuEPJzYS9trXMMruSDheo3tWLSaIazv6YithmLZQPxsY/KjbJLZ4WbczPMwNp8M
	hOB0KHWcZf9nyYCG8/Q7osmxyqRQXkTvPFm66uFWa2SCYSBnbOq4ztPY7OBMiIF6oTHRqi
	M98KQHWt00grn2z9vfQAOfAy0o6Z8Eo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796858535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgrnEHtcM4l2fY45KtHXEEVS7cbqJOY093qWBRjAk5s=;
	b=Nwo3TGPVYTkZJ9w2JXC8nXvyJ1e6pXxKEPqf1AbCtSM/bPFrHx8GL8E8CWntUbB4M67jFJ
	zx3E3au76Wd5Qn3VR8H0rYJwMQecGLqEEj8VVxuyfieUFHwNdba2CaYjfz+bW/l/FFwUHG
	iMEx/cCLCWjt9IfAs/38HOtfYRSAdMk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PlsyLEOt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5690A455EC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:22:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5E71F00A1B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796858534;
	bh=rgrnEHtcM4l2fY45KtHXEEVS7cbqJOY093qWBRjAk5s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PlsyLEOtfEkF8ucOL5+NPaUOUTFPHfUGU+FM7VJ6bm7ZJLFMQ+rbjCvv6KW8dn0UW
	 Lz1SRhgQSuaM6KUmiGHwZsFUBdBukPit6AtYo0DLpZqxaM64cEajhaiRdSBV/bNz1c
	 v0EzzKwGG2O9NeyjNSkgSsmsbZ/Nqm1zxPFZ0CVohg1V/7/den8Lyd6/zBaLqbbudV
	 VsFHV6vbZzOecpoYmE/AdtEka9dCtf/EiDkNdp2aP8+2Y2GJcjhoDkcNwQN+FFnm58
	 LVwSwatQC+4BIbVhyZNE+ID2noMXwUV7PPt5IqDtScpiqasJQJzuyxg1KjaKpSPJ7y
	 vp0014PadWADw==
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949664ee41cso185003085a.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:22:14 -0800 (PST)
X-Gm-Message-State: APuU4Z8dmZ75W4WW1KzYk3U2WIWvPfq1m508Y3JvfauEQQTT15NwMBNv
	oVQJL4R6n90SSe9Kv5Nlj8tQ/VqAtrnZInXRYaS2Z8GtrrwG7ZTHzw/2YeecM6uCn4QKNBrnOh7
	MBEC3qF0f6BwF+iaqEZKhZ6VDFsMDZBs=
X-Received: by 2002:a05:620a:400e:b0:93e:5eaf:dd87 with SMTP id
 af79cd13be357-94ac2e4560cmr784818785a.62.1796858533338; Wed, 09 Dec 2026
 15:22:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127061630.11290-1-baoquan.he@linux.dev> <20261127061630.11290-3-baoquan.he@linux.dev>
In-Reply-To: <20261127061630.11290-3-baoquan.he@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 07:22:02 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
X-Gm-Features: Aa3M54rjc4u6n8yQqvWLu9mYNWJCSNSnfm1mw_hAegrf94mo6sxuRGLFwNL4FDs
Message-ID: <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] mm/mglru: add PUD-level Bloom filter state and
 generic helpers
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org, 
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baolin.wang@linux.alibaba.com, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, riel@surriel.com, 
	harry@kernel.org, jannh@google.com, lance.yang@linux.dev, hannes@cmpxchg.org, 
	Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: j3aodadt3ub3pis1ft3zjmqxikq8kwjd
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7055A1C0004
X-HE-Tag: 1796858535-678590
X-HE-Meta: U2FsdGVkX18qJI0djPuoU0hCf1ShOR8zh6vDd/ZdgJ7Ve5XeP2hQtLx9GXgLbieBq14Yymbx2g5QnCd3DbfJfYmqpDH+YqyTWLN1ZqF02a/yy84cHkkMFNAZ6BH5D+WbYUqw3Quec32WxzxaSfrV+UlBxrbvmdJQ0FHFE978NJ6XGIWBiqXNILNLls7ngzRSVFKISme/uNJqjXqnRqpD1tTR27w5vjY6nfcGg1vFAp+uQZiQWamjPjhsnad0M5ccOwEv7pJkEKuheHAzf5vgF4KoCwDKTKeJhFOnWVKBCZVB8qCFPub8rV1OKLd0s/loyPz1+uyyqSypSDdNcw+se74iTwu8pEe0z81w9kMhXuwsJOYjo8/Y4hQpmrJip3n5qwAoY18noPROAeNteXDIVqDQOtUtE4hut5a+CbjhFmbp4zbr1n+IUs21nJwqSLbYzJZWlprNgEN1IPtCPGlIwABreuRBLrAP/EFrRMjsJmtpb9cP1Cc26s+Jy/tkEUUot9K+UiYTGs+2A9LzNbCFMlDnQyp1uGol/UJB8hg5UzfjpFa4aKPCQGVMuNVTwcY9WN85dWAAvOllKq7sJz35jEQhPPvBU3yqg2pFUkZpEAuQWe5lVwhubF1S42btg1arycg5pD87ukYw4K4A2DJ6qWlfZZB/Fm+WonEEHcnOKVFtQ7yvGTWMVy2vypnudbaaaQxSdxnkg3zyAmRoa2oDgZVNcOgQfILI8nJIzGYf+lapyur0JD/LESl8epMnXFsS+VEYudAKX1SjlEase8/aVaqp9owsGBzghWinwBDv4vuH9DcTM7XlqxWSTmxtvTX4sLvzXGVg1yHnEOGJCuuyMh1TmANVda0EFPv365n63RRhuU3UmtPG+Fxmx4o4lHJ6X3fXydBHYjeYN9HWaNO+WarwRWTiFKViLuA2YukAvM4zwOTMG0cmGBVN973f1WOP7IAS5WiNeyZFZXempgE
 iC41losr
 bMUsbPQ2BKChgMmtSwzdjOGcNhB4X1QFVqc2mR9dw+TKfHzGTo7O6GmJej3y+cQ4ZyOTPLqGOtBa7sjkkSjYa2oc6biZavmMmS6WXqUzZvoNh6LmCCf0sdB4eHK6hNPCTmsPYhSIp/KiiS+7zBDQBstTbMDz5sCzVkC1YdAMTYh4Egv/eM7SegcPlqiOpxX/8yo0e92wgLtarasEjU6GLrsEplAQwYu07u0XafLO8QPxShHLL/1wd85tYjvYw+oUrA/MK4SN9juUfTfLmhMQJ9/Hn5WK2x4kLWqpufsMOG/lbXEqsgKP4ucC199P3yo10lgiMJwg639vZ0OiKHKJfnVhTzMfuqttUGRxwOVjaDznxT+y1eiOq2sTi0uO/5HbtlN/8ykjVEgrcWkHUjri7wswHwwkfJQ+JZb+rgR8pOfb4bKMAmv2UD+kbMsEMx0wWiilSXMXalbyWLf8SjCxp7EUaNzbc/BiwQ8LpIM70t9M/ExJjK+XFh5okwa0FdiSW3od7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 2:17=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> From: Baoquan He <hebaoquan@kylinos.cn>

[...]

>
> -static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsign=
ed long seq)
> +static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, int le=
vel,
> +                              unsigned long seq)
>  {
>         unsigned long *filter;
>         int gen =3D filter_gen_from_seq(seq);
>
> -       filter =3D mm_state->filters[gen];
> +       filter =3D mm_state->filters[level][gen];
>         if (filter) {
>                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>                 return;
> @@ -3116,7 +3117,7 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>
>         filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWA=
RN);

Hi Baoquan,

Would it be possible to use different Bloom filter shifts for PUD
and PMD?

Memory is quite expensive these days, and Android is moving towards
per-PID memcgs. This means we could easily have 1,000 memcgs on a
phone with only 4, 6, or 8GB of RAM. With double buffering, the PUD
Bloom filters alone could add roughly 8MB of memory overhead.

Given that the number of distinct PUD keys is likely to be much
smaller than that of PMD keys, I wonder if we could use a much
smaller bitmap for PUD, say 256 bytes instead of 4KB.

For example:

#define PMD_BLOOM_FILTER_SHIFT 15
#define PUD_BLOOM_FILTER_SHIFT 11

This would reduce the additional memory overhead to roughly 500KB
for 1,000 memcgs.

Thanks,
Barry

