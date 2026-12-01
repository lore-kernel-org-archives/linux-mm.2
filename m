Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A431606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 19:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ty43RUN7
Received: by kanga.kvack.org (Postfix)
	id 483586B05B9; Tue,  1 Dec 2026 14:17:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 434BE6B060D; Tue,  1 Dec 2026 14:17:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 371046B05E6; Tue,  1 Dec 2026 14:17:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1339F6B06A2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 14:17:16 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4FADAA0FD6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:17:15 +0000 (UTC)
X-FDA: 85496372430.02.5626E23
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf21.hostedemail.com (Postfix) with ESMTP id 504771C0015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:17:13 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ty43RUN7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796152633;
	b=7N+UrckzCNu7yylzS68CuoXs0w300GFWC3tRJwH9NBeQIw0D9yuKzmgZ7KNuemGCpJogph
	iiRPAhMSyOup2M/4j5xsCCPtkteB0/+6NBr3/9bxYHSpXdrtLY9pZxH9CxCe0hl2pcBron
	rppU6Fk4fvNZwHUxWteX7akX9g1lxYU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796152633;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
	b=eo21YAhQvlZwUZO5BzAVX7YcBfr9jhmR8csWw7RN90gKos9yWBaDhnA1bSCxl48oczfscM
	t/HTJfdN55w9BM7uhpWz2mfcY5fXifqycDnrK3rgDWDhAWkXJmF88cYddh/AolIaAqD5F/
	ky6+b62KL/kIVEfWHUXXPjgJlbjWLdU=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Ty43RUN7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5430f70c827so141376301cf.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 11:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796152632; x=1796757432; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
        b=Ty43RUN7+QAYrkhjcaEZNQ+ij7Bz0cbHNXnoNZrnYwHK8n2foZhd2NQupU/dQAj/N7
         LfhOSf4pykeTLKdj/PgOTpjPvwtLwxHxy/wTD8Ryp83LYnDDb5hOVBZzLoaRBV2wbre4
         NGQmaBvzH8shjmQ9ufLMxPhwkSo5jviKEElVH9JzHQGvmXG3UAN938zRvlv5zi51VmSo
         nknMvAE/1SJH0Wa39WBWkwdvmqRHCMZr/l847+JPKZrua5bXO8qlKF0al+GgHTPp8MXO
         WPczXogtFlDtEZzpuvP49tlSJ1dUyE2QBzi5NkA2VUWio/f0lAT0SGduEGcUozC5d/S3
         olfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796152632; x=1796757432;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5j8jQ4LXb7OhDzIcIlNVXFwe/xn0FGZYy+kvDGMAQw=;
        b=qMqoeXgt60KcZwI/ubF9OS1gMak2/7cG2+Z9onOHjwbRW8NsEmnynnKqkpdE7Fza5m
         lvujLSm997j0Sc2rhPzLoZeYndNk+WKZijY+9iofR5byYFon/lU4hMvfpkmHWUPXk45K
         IqRQmWz66nGbkGuzWuqXh3UjxPdbKawdviIjHpxxY8uyIKM4xtOP9cCPdZLUplgMav+2
         VnLjMLFwOzhu1tcDX7FYOtHFA55PXBTZBlwn/Ih4Z/tS2mYWOfsZCWaSmICxyLcqnQn5
         GYsvLd33zs9GzclkttoHShQx2RTpFGJiDEd5QkSklSarwgZecfGHo1jzu1fF0a5kb8C6
         e12w==
X-Forwarded-Encrypted: i=1; AL+hErFHLTKYZFbJt7chcU1BueqEhAe9Cy9y8RT0cwjVi8GZHwJwoS+wFFC6yQlMny/z6mqjcBKtWl1eeg==@kvack.org
X-Gm-Message-State: APuU4Z+lqxFHU8y/EDejWokby+9ZNdtOx04aSVLVx9Nx1l6d1rnObQou
	ZCbP1cmruQAvAqQ4Fowxs2hE1/Fc3ThHIUucVUsybla7QSvBI+KaVW/k
X-Gm-Gg: AZFdTZcacY/4WLwf35/5D+j9swwHeYbLpokuLXI4gjcGe7n6k7y5VtZSKuJcoDfyaYP
	m2xb/48tAe19IqMeX2AeZHxhKbJNjNTf44SczfyGVAf8DuOtdA4paGc4no8JE75ikcr6QpQRT96
	Um53koUgt+QVwFEPVV/lqTw8dcwa2KrAGbKItvzBGJwTtqJrRRdY8boeyTz8uuhVnE1ZDGO5Ydw
	heVB6uvAc9+axhJ0JGAT77WevHh6j3JtdVI2QiGDFmETbL4Cxo2KPK2qwYXODlUOVrio5rqO18a
	Uw/QOOuDMwvwH+M8Rd4WsM/YG/MVLqZxEd+rAZo/SZyJLdnOU8FR3xTJEmREAQP5zh43Z/JUBwg
	mWalNb0ArQ8pzr1Z1nhxhnEe2hEVrF1FSnW6ZFUIRA0a21hrvhJZH6xwa8oK+xEmeMGoigfRtMf
	Upe96PLMERsfcPO8jaLsN7JDAcXoRNWz7qFzFhVxzZAWo1vO2kn7WHHr+/0bnvrJngQrL/F2GWs
	t7iTdGhhjeLe251gfw8OufgAKqJ9Xs5xwTmqsAtxMWBKnetOm/JByJt0nCd+sw1n4PxZoEj98rv
	po7/mJPnIJGWoGBLOWlc8NJ7ZQpBX+JXxtRJGlaWL175zFj/bepqGigR6IGu7BZ64yst0Lte9T1
	MtqKx
X-Received: by 2002:ac8:6906:0:b0:535:2283:20a3 with SMTP id d75a77b69052e-55d76a1f731mr665960111cf.33.1796152632245;
        Tue, 01 Dec 2026 11:17:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882e2d1sm316147081cf.14.2026.12.01.11.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:17:11 -0800 (PST)
Date: Tue, 01 Dec 2026 22:17:09 +0300
Message-ID: <a899d2a344a82c437a1aadb81f2bfe96.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Xu Xin <xu.xin@linux.dev>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
In-Reply-To: <20261201071530.523346-1-xu.xin@linux.dev>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
 <20261201071530.523346-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: nojr9oxuhpqqb33egwht8rmrpog7ou9z
X-Rspamd-Queue-Id: 504771C0015
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-1.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796152633-568986
X-HE-Meta: U2FsdGVkX18hhHJje24cnHBu4PqOF7nTDWQt1mbuYCxQM8G2SmUygeXyxY+Q2fIoqaaqJAf0AoluLDnlfoYIgt4dMwln6abMp/KhuImMrCnrINi7qqzxv3uM+PlB5m2OHcLKcJOc5mPvVLRXjVtU2Dyh8NxlL3SIM/xd9THraXaDbaTSu7vGpKjtGKz3zyuvR+Uvubjbhd/pvMQQa8cJZ/CDEhshMj8KGff/XRHRG+oTnULpKhCl5hFEneNcTrm30ePqQyN8pm7k6DsPxw91Zc6LVCggmGDrJLXA3cuSlaKn5pzHwfGP2kG2a67gKXg+jpoWTpgZWlmOGSrDYOuUBhpC0haPcxqUmxZmzvXs+8pvOtmcXrFskqnhqU1+VlOrB+HT8frNtNXVn3cRLumN6GpWs9z9fNlYYIDQWwwUruGDzswmBKc8nGCJjMR/3kNHEorjZCKvV6nnFqwRPo5sjqvKhSnItIiD6nNSKSGGwK/iM9Gxbkp2tcLp4NTSYqNz43O/6BzPQkX5ZEO9bPrQCnSwL+pJBBeR89/pv1uJyw6OYXkkzZPKhHastoKUZ2sKkKZtYwUn7DePGZ22KzoDVDyO2GB0Yo8OObX8IImfF8CX32v6KKu1eyTGELGvL3biPzSrwj7cKtz5wKRp6PtcpFbLSvi2Pk6Rg/Haj/M0YX3TN11qxSGREJoXadxk7YloJD2FHl1JzcBn+ki/ZQABmzeRVwKPHdCMViU/MaS9y6skuqiodjTP9GO+5xa6M8gilcVTtYgkcuvOtmSldEJK69J6me1qJzq4eYJ1QMc4QgMLRBtkg9TOzuLNNZQFHvGfoQdYECuvM7T6BPouC+ZdhUazVwuEFXRg3fOiUIVmFzjViD5kIJ+WpeHX8GWKq9ntrqa0yWOI/knMCbtTfH4vvf3kzIdnJqXeT1grqYzT8WjLKY0fze1Q2bZg/RwrEF0/kGM1EYo49AsQ4ZCGgKK
 +JE2lzeD
 HRUmMXoqSeaazsbs/jcdIJwItQErBF+HJJTNEaqQ39xc3OxsD69wjX9QFPueMlLZE67/vtFFHJkhlTiPy1WC/f2ceWdeRGhyrfzMsUh3QoJnhbfXPLcF714njsHlCFq2eJuR59T/iqVItCyxXL9WsGO6BkYZ7XGijDT03k10QZtoD6LOQ3Nc2OzaxzTP4kAJG3Oo+oQOr4kb7HI9au28DsvRiu/K/we8G1bM1u5suXTyvyuVnQDuEjj+G4aoPTmeJfQaQrIzOybRdDmV92zFYMvU5RRvlBdQf1CxHwRxhlsyreHEJLztZw6fGkV5ZqsQTa+35q8y8AvpMttg2EzetLkSf2aM5vEhG7YmowypJ4CI91WlLoL+neuyGyhWGDNvMphXmz0ItIFbdrfN0MBgDNRlAZ5MUlmVUExFEVBvpSCgw2uLvS/Ki3C0zyoTrY4AjotVHEuUEuU5CjI2gtGZMT8bZNBPOQ2cIS9ho4JGhF9jry2DcBTswh2qmnyzGcZxtTCgXQ7kvARnqzeRXfKBDoQWk8NBC5ob+iJQmS9X24Nc6IqTeCOM+CBryP8eTXQxQ9IXZ2z2Ovgn/EVhm0ulBaetgfoqAZl6IpiDHTzpCQEcbwDL+rEy3BZIOSXKrJrd4GgPk0yrV+I7wAVHv0BUmfm9eVT0U61vLsmiYiPuR0Bg/1jgD8Vy/Y4pGk1lrVnE+U7zryQfm3UZtTfOakJD3gBfFQPocpthPIWBcxQ6+O0xvNOaDspkthxlWSsd4H1ofu406MbYpjYgqjHjcV62cDaGMhKC+H0vq7gRtEg2Rss6hMAlOCbArH4H4qXGVuHUz4ZBc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks.  v5 goes with the shorter message David proposed, "FOLL_FORCE write
not available", so the CONFIG hint is dropped:

https://lore.kernel.org/all/20261201191644.44219-1-ndokutovich@gmail.com/

