Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1453F606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=AXMBxYdT
Received: by kanga.kvack.org (Postfix)
	id 287FE6B05B2; Mon, 21 Dec 2026 21:21:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 238B76B05B3; Mon, 21 Dec 2026 21:21:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 127216B05B4; Mon, 21 Dec 2026 21:21:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC78A6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:21:07 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 639F01A014E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:21:07 +0000 (UTC)
X-FDA: 85570016574.25.8C047D6
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf10.hostedemail.com (Postfix) with ESMTP id B743BC0004
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:21:04 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=AXMBxYdT;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf10.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797906065;
	b=sLH/hLXrYLDUsAQL8Qu8JE6lkQ7rWg3u7bSmYE89a6XxAkOylS6O/ePMXLgSNKZ1kaLo6E
	fnlodg2WVwEKOqEC/Vg+hYjtMJr+v7FpVvXSfg4DArL7EbiLFYuwYimthqc0HwPMGFQQNQ
	KSYBImRe7jDix2a+GTUtcoz29OK5nIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797906065;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RZt25VOY1xKxDDU9EYT0bv8Op462U1B9FWYGtjugKNQ=;
	b=QXIK7xDS5q2eFOAPelyx1FIXxnWyuInUEtqdiAM43tvCJ9uvfPtPEKiUaszvlYmw35eEHU
	fCImItIhDhPPJtC4KGT4b1iRG42RFs2hLNsBgIPnZuv29AU1AHUfSka5ssWZBQM5agY9t2
	AQ2Z5lVBZkZY4gOLpXkxQg6IaXX/vOo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=AXMBxYdT;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf10.hostedemail.com: domain of sunjunchao@bytedance.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=sunjunchao@bytedance.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso119152a91.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797906063; x=1798510863; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RZt25VOY1xKxDDU9EYT0bv8Op462U1B9FWYGtjugKNQ=;
        b=AXMBxYdTsk+EC7EJ0emJQPL+uX5YZgsB5Ye3Kk7KSbWk91+NvZFj+S3W+eKa553wWk
         B2Cogu+cpaS3zE2WpsvgCrnNG7hqdaXOY0jFcH3740XQRV5spLn625YkAzcSeO27Ro3f
         sihqTEjiYcc56K53sXjMDfRjkD7x47zPc61Om/w3U7JdkuPPIVSCsZcLu/O4SIHOmC2e
         NaGJxNQ/yhndMXFY6uuL7Hl3e1Adr07r724yUecyG85jjn98BMRvGoiUwGuosXV8leq1
         GSR230xNR+GcLOaJddXHU8FKOjmETphbQQ5m5UMSc90oi8cCApB2IVJ+Lh3CFeVwLByU
         fCRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906063; x=1798510863;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZt25VOY1xKxDDU9EYT0bv8Op462U1B9FWYGtjugKNQ=;
        b=Biz/AYrmESyCzjieCMPKjvBiffnMbMhQJlLO25QyfUdHnj52/gJNLbYkTzmRI8DxuR
         X6YNeE6wGvmn6ZNmSN8oBbWoFlVD+McSO8Pi4C+VjnuErFzlc5BGxThiEbWWWKksa6UO
         KOx2nrlP3knwzzVACRgWJqSY0okTRWT06X/jde2tRUHxIBxsrjk95PhfUyN1PNm8Of2i
         xxJLdRMHjYAch/Q1/61Z41vOe2rqoV9hOo616W8TNqzxW1grOCSwT7xWXCMH+arSC39f
         FPhtYhUmk0Zb5wQ1AdTbRy+20dcKC62eNjN7NvAexlBKbvVQJqdSoI1vgUJ9/mpkQEVz
         DFiA==
X-Forwarded-Encrypted: i=1; AL+hErHSg/CPNkK42SQ1EWsB/YsENgxQh2DrxM7gbTLqMjq5CTFZn4P6IKOENirYn9vqNg2SwAqa5YzqYw==@kvack.org
X-Gm-Message-State: AB4q+uGTpwkZbOpRMq1t78Q3BozGVtgG9Ct2yZJIrEq6LW5ogShGusIv
	fmguq32pBUESxVGgs+JAE+kMwC03/6gbTZaIracRbl13JJm2QwsIVNvKRGIJHyU5JrQ=
X-Gm-Gg: AZFdTZfzUdGUESDHISG+pS50nwZH+AqjwKf8TNpvVIr4nGSba0wu6VW5Qq5cw6DQG7i
	mrDcGQ+RgsA8YTLf8vNpXdhbqX6TKQl4qcn2ITUBBAwvvBOso7gjZ+i8gh2ykpJNDVebkfhqTsP
	sAOA1evcpe4DEZ6MrvgEiijx1jx0jhLFrIeciMkzMCg37uSbNUyCgP456EraGhpVPmITOLzUkS7
	uNl6aih8QB6npv2zBkk4d8tChQ7HZRHHthnSBk2tySxrJmS3as52Ns5TJJQZ4pV/43qj+7svG41
	PBywCZRBTWx546Bo7ut1THrAXwthYaHDqfuXJr/ERYLPh9yPL7WyCcZR2DI/k6d14+Rrp778aed
	2mLMrWtY0ZMJPtNyioa0cbsL1J4Yj3a1lQWVWVAHXtbsQIIlrHSxKD8uiqWpxnLJkiJbWJixzZI
	8PnKEybbOWiv1KEtw96K/cnxoXjsguefUCA7yNE6WWtLOgef7CHJ1tgMfPbP1VpZhLYlQsoUCfv
	PMzS7viXJnOuAxgFct2QE1grSf38IF7EzXZhJdDSfd0pLERiWk05NzW9df5M0j3fML0gTFD8A5o
	4jVdUgsKb0/pxGxjKkNT+TK9Lj+eJxR1YFkAkRWk5SeWc/CTuXicZ4BHnHqlnsz5LLDDqABYwe4
	sXXPA2HPRJmDPgVfSGw==
X-Received: by 2002:a17:90b:1847:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bbbbbca703mr540683a91.61.1797906063207;
        Mon, 21 Dec 2026 18:21:03 -0800 (PST)
Received: from [100.81.23.93] ([61.213.176.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08d8900sm14052872a91.11.2026.12.21.18.20.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:21:02 -0800 (PST)
Message-ID: <b6247df1-2781-458d-9324-73ace59f25f8@bytedance.com>
Date: Tue, 22 Dec 2026 10:20:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: migrate: avoid blocking on folio_lock() for writeback
 in MIGRATE_SYNC_LIGHT
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220131526.3409794-1-sunjunchao@bytedance.com>
 <e4539b3c-bd18-4b8b-ad3a-0df5783aee58@kernel.org>
From: Julian Sun <sunjunchao@bytedance.com>
In-Reply-To: <e4539b3c-bd18-4b8b-ad3a-0df5783aee58@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9tuuyjajscy69gnx4mwbjjp537nbtyef
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B743BC0004
X-Rspamd-Server: rspam07
X-HE-Tag: 1797906064-762631
X-HE-Meta: U2FsdGVkX18cdl6hXAa3jxn7Rvsl9B4T708ZqP1tansMU8eeCCmfFaM66KXybdv3l11rJAuPSAGMMYmMtnP9HieQnLxjaTVC1WeN+v3bnBXW/+8oGmE8BGLb32U9BjHrFkpXyk2owSmupglMB95dsgyKJN0YOSZ5WtqEKvLymroUBePFha62WPGOwEllrsAn+qrZ0Q9Ag5rxd3FwYO9b5OVpkoPK/jiLkPf20/fKR4GEiC+FEhujhHnmQg74qYZYRPpL9rwckBSGwuK9hLxtLqjiuzNoyEVWw8UuYQrY60vO3VKOd26KIYd7QOazkBN9s9RIpjeVvCj72LzTg819K4KpctMzclRymmndyEf9GILjQFNXmTL4C4tUESnLNmbV3xFnl9gys9rfyy1CPoEy9FzwIPjMjueGCJVhPkKxWdglF47CgG4RwvnfhPX9fAX7aDftl8itOjlZSJkDBwJ65Og/XTjtoqr3rQHjkCaxMVPMgAmsXGaFlSZyyHSrIKYGnR5jgttnTMSqbLJUOVCoZ3IuE4KrscMMtuWz3Hd/MQwQykUZZCUfoeQbgXkyrkuvC7OzKBGoERFIM3NE7BjKvqgZG8dWAEbEITN5/CXe3gv5c7NZFOJhVWILjGFyAX2pjm2XZFkWVFuXtDUWLE0wT8g/sFOV2RHiuL5peWsxoeSv5F46fAmuFlTltlLF0TyZDclpcbqllXywzW13Zn1RUfAsNUyiUJkojN5y9WrsVWHcaBvNEDFX0PU04G9xoUJBR6yRS1kOBs/sGpGGsKHVMCExC/4WbQUaG1t6KiW7pwjUZiocJxEXQHWZgfGR6KULAzqRDZW0ajKzluian2lomRSezFGSz9aJDEQ8C+e03TswwUrhiH7Xuy0OTaU2yDWGb0WmtWJSs+9XX/rjhCTsiOAmgzNxdZIT2s0mPIpNA1AwP+ZCIBN4sOQ/M9c61wP0I41eASyw+Bmuj2L7YAa
 n4vS9Thl
 TzqMLoV7cW/8Y7/N4vEYolSBtSzrsWnGRDfPUUv4ik6T2jpWSEbmT7ItL+pIaPJU/F4rCDe8k0xpaINc0ihVuX7JbUWKbno0BytbagRwIiOIYDabi3tZgRwtY5GJirjK0K9Zxsuen7CwRXcZRRGk7HAc8IhRq7JwRGivrO712s/keKYNuHH9WyM3PJ6LPWO+TqZvvV/n1UZFaB8Tss1XhFmwT2C2B4/SZ0Z4SfLeNxfL6Erja9aHE8bS/GbS/ANvMI5QQmvUo1gtfu0ScZ9QSNLTJlB475Pq2UTGQsN2gcjTEK6ksnBrPZL2ZItMRvHDrK66woKmZNv5cazjXygNHWx1DJQEx9xtZjWNu6wsrB6I67Tv446Tljo78Mj2v6KZOzFvHpQkzyyTBAy3lNRndJJ36xMYLdMJzNOVdGFp5XCTQeEvNos+2wAfj8JJP42tADWeIgzA5Zpj/AqB7m73srC0B2A/KqLW0qYjV3at2FJGvBMICRRVpylFTY/RLr6CXOJvP41hLjzHBqdeArltkFOP1hAH7xETwM0jQcSiA4XVEA0ZSADuuFMBIkG/sOc8z8KT9ZKm9S1IHxA7idg80073PKwH7M0YjIzNbwk6QiDyYNWiy8mctXd0+Z1CU5A1/pB9XVT+S4joHz14ISAXm692gX3yQZ/0F46hOlYQsllzjzvn0v7Cno5MoEHjxxQQ+6Nn6fdl8Ody46DLvKARzRxj0up90/0Ex1P13
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 2:27 AM, David Hildenbrand (Arm) wrote:
> On 12/20/26 14:15, Julian Sun wrote:
>> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
>> MIGRATE_SYNC_LIGHT") stopped MIGRATE_SYNC_LIGHT from blocking in
>> folio_lock(src) on !uptodate folios during read I/O, but it does not
>> check folio_test_writeback(src).
>>
>> In migrate_folio_unmap(), when folio_trylock(src) fails in
>> MIGRATE_SYNC_LIGHT mode, the caller can still block in folio_lock(src)
>> on a folio undergoing writeback, only to immediately return -EBUSY a few
>> lines later once the lock is acquired because MIGRATE_SYNC_LIGHT does
>> not wait for writeback.
>>
>> Check folio_test_writeback(src) before calling folio_lock(src) in
>> MIGRATE_SYNC_LIGHT mode and return -EBUSY right away.
> 
> This is clearly something for after the holiday season [1].
> 
> [1] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/
> 
Got it, thanks! I will hold off and send v2 after the holidays.
Happy holidays!

Thanks,
-- 
Julian Sun <sunjunchao@bytedance.com>

