Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CBF7606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWaB3hr1
Received: by kanga.kvack.org (Postfix)
	id 42F0C6B05B8; Wed, 30 Dec 2026 14:11:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DEF76B05B9; Wed, 30 Dec 2026 14:11:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31CCB6B05BA; Wed, 30 Dec 2026 14:11:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 144E36B05B8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:11:29 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8AF4E1C46C8
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:11:28 +0000 (UTC)
X-FDA: 85601593056.20.3441264
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf16.hostedemail.com (Postfix) with ESMTP id C6BE718000E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:11:26 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AWaB3hr1;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798657886;
	b=aiMUcOxBeSXwh7gZ+Z48ifbV8ueaolAPx6NpnqFVPl0BcekRrMxqPpT6rpdj+3rfhFcIcX
	Mk3tkm420bR2LCdSnnknsBLhbFCQEBf1PIeEeG3RYMmPodw5Y8is9UwqOLGkiw59sIjt5X
	kwU76c13btP6MO1p0LNEa1Y1p6vPhRY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798657886;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gcLlzGRx2O1Zn86q6rvw+jFBlsPRv0JNoEWtaxADa5c=;
	b=eV291lUYttANHcx0Y2ZEdt9GAbH/oBkK9ZCumYaGl9tcAthSMkZBuG4XF3uI4z5tmdu6/7
	2eDU/UOQ3w0V7orgt/Odl2b8PEozsH4yUiL4b7yK+VqCkwuFHyOWxilZr+OdZdq2xxGTQi
	OBdO35kJ6YA05/ka4/psaQcYlp+KOFg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AWaB3hr1;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf16.hostedemail.com: domain of rientjes@google.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f761231c6cso382775ad.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798657886; x=1799262686; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcLlzGRx2O1Zn86q6rvw+jFBlsPRv0JNoEWtaxADa5c=;
        b=AWaB3hr1Nx8fyOvP/FO8SftUEgjY9CBPldkjt0YIdVEMDOokMQM+W9Be/RBtBU8dJV
         HQ8hk0aOHQ6Gim2DAEotTkEN334PfKtkZdzvSsJi9eJX+YadMUmWXFIRHgK5B9+TO+Ef
         6j63o0gy1WjQEcUD+khLKPaomBNycgQZBox3hNmLf4CiY9MpSgnUiRR8srPY0Cyt78o5
         8Agh4msT1NNkq5Bg6PFsythTLNxex2h1iweaxdSUgcj4ruiOnqpQrIopztk6tnhIDtM/
         RooqGtJQInUmOvtoFc4nmBtSXDUp/Gq6bgpUlBI8Gh8sfqbfBkPxIi6mowvoXhKqGh0Y
         n0rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657886; x=1799262686;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcLlzGRx2O1Zn86q6rvw+jFBlsPRv0JNoEWtaxADa5c=;
        b=N5OrHlt25x4woQd9MTBa44p7iTLUVfGcv31hfq71PvjckYBWCUU1KlLTCAn+VVXUpX
         1JG3uNO6u0fGGf5wQDT4uERIeXzCX7j5TQOdF9GnJtE/o1DrKuuuS98L+SMhjT72NCKH
         HNtar7nvs5EDhPRz/ZE6qSebcgSUzgEgaWNvL2JpX2vCRI8HDKeLrHYkADtN6usNm6w0
         GfBtON0V6+OUgWnqhyW/kp9Hzp4qjSRpYQass9+rFu37HHkJPiwEeOLMchw/F6EmgSiI
         QdxOcYRqmkvNHrfrn0IQPSgsA//7aXdHTtFKOpfuXM1sGoZPDXe4OL0o/M8uh8jv1gPY
         z3tQ==
X-Forwarded-Encrypted: i=1; AL+hErHuFmwwXK5HKg85YQNqLmHrxdQx/EOe1/IDcbyJ6WyJe+qqG0CN1VVUtann50HdmB1NC7rVH9LXLw==@kvack.org
X-Gm-Message-State: AB4q+uF8OOdTynrFXgJc0PRt9XMDR4oQedP5+DPmuBbJyh3OQK+RGQf4
	gHkvvzzeJqdvodMiLZYCb0A83m9VasLlcWn8u4r5ViBjVjAsQHAhUqFcIfEItRZMwQ==
X-Gm-Gg: AZFdTZflAk0g+K58fB60pXxdKazX1S3ObkuBpA/XCT0IWvq0+gtYjdWFB45AxTtU+Mb
	7zmbOfQpBUqcMEtVkZ7VyZjD9myVox9eqSMJYHjmPdUNR80WgUN2TBVMtekZAj7VTnWB/0d0Ur1
	QGXRSr7X3wInroCbYO3LaWusiPxzNeBPZGr+fkKbHLp0llvfuIHQZzFmBYl7gw5/VhANoU339Yd
	atSIOD3gMhGWU23xoXEPrJcwmYT6CXbHfP0DZJ2IkVOFU3qlSX2YkBm7p2yk6tOdYfFRDdZL2da
	8c9FCYTC+hxDiNTVTTlEnIm1I8mNZ5hz5csf6e4E4+MudCUazUbWg0SKh7o1O61R0O3unvqoP9H
	5lph6E7f0wngR8iQxaKwwi0o+4GG5liVXrT2RmeC+mhPmWIKeeH2G3yWfskwn331i5XZMS0ZAhy
	CPe+u9gMaBXo5BgYZNUpnmIWRGTNTtcU+dQK1vKIWjeANFvzTU0RiJ8pWYvhJokLuSi2GAsHhSO
	Wvg88S5aUGDWOS2IftxMSmkf1LTcLrPFIYwpiHBVVu3LrZ5exaMzS9VTXq9C77mQoYI59JkV7eq
	bx5kZozFRCatFVfxTAlFCcB85zWoS9ERY65SLjdMyYE7eADWQPnJZwdnUxI2dapKG3kfUB4U1Bl
	O5pQp+mZmsqGT2pLFbf0kFM436GdS3rCtpbElbCOHHV2zLrPplxffG+nbXQKPla4DOXFB6FMBD0
	LUnMppT5sB6sUYTUFMq36iyXGMjEcoBd4HdjXbdXDI8C+lZfBqdC7iQyyMkXQNyoKDfnc=
X-Received: by 2002:a17:903:b06:b0:2f5:36a1:5c32 with SMTP id d9443c01a7336-2f767e4212dmr22308565ad.5.1798657884971;
        Wed, 30 Dec 2026 11:11:24 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea] ([2a00:79e0:2eb4:9:eccc:76b3:90b5:cbea])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm200901265ad.34.2026.12.30.11.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:11:24 -0800 (PST)
Date: Wed, 30 Dec 2026 11:11:23 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: sashiko-reviews@lists.linux.dev
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
    Christoph Lameter <christoph.lameter@sifive.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org
Subject: Re: [patch v5 1/2] mm: page_alloc_bench: add synthetic benchmark
 for the page allocator
In-Reply-To: <sashiko-outbox-292333@kernel.org>
Message-ID: <26a192be-9a88-5af1-bc9d-7ffc64bdc0ff@google.com>
References: <20261229060111.4114083-1-rientjes@google.com> <20261229060111.4114083-2-rientjes@google.com> <sashiko-outbox-292333@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Stat-Signature: z68is81qt87f5njizhnyiufa858mdg6o
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C6BE718000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1798657886-459031
X-HE-Meta: U2FsdGVkX18J7NgDN2HEhtu7Wh2KuCt+ucW5MIADEfglpE3j8Ufa6S2x0KrgYrFkYT1T6dHK1EcHMwHiYNxH3ltdYfAO8GJUDA3Xhm7ZS12C39kvODA02ZjNywMCBKMJ3S3p+FcuViKkvrrmM9vM24E85LLpbXLNV4D4wtQJHojXBbqpMj7/fjk5U9dSCWwAFoDPh5VbbXAgGitg7MAgVDNxUF6GzowzICUg+BEjpHXQAL0JFNVNlZeazJCu+UDocCfabNDKcuTZxIwm36mNkRdcm4Vm50aqcKZ37VcGC+reB3yU90xAB33qCsqUJtVMtvulBphe4GEgV/di8oCfKe/B575Q56fEHrytB8D5ZZZPS/wmR5PIjtXDi0My92NYn26ejV6TQ/QTxjipQYxeOoh+oJy7jvpseE2uIw1pMo4ggLj86GAw7/mTeu9ulUbzOgcN0y72BtHtpmxfJAd+y91o6dh8Aai/tFaAaEatcySFlhjNLohkdtPKxchQYSYt88kh+LFlTnuMSnYJV7L7wrHrqj+1E/5WM43eyX40TsAuLNiLqlY1mYEXOGYp3RCP0dwJSUElTAGAFA6cycqtSl2oluHQ0cqlst7pcxc8L9QWT6o8uJryVZPsgW/MEhPC03Itk/LzHo7LewWBC5CSXZsHViCvBiaCwyY9wcHCWZ+zQOAEtlWcGNJOuSp9UYRR8Z155lt5kk6Lufz5YrwqhyKP3//wYE4WZ9qeYRMC+DQO5rSvdimQ/QmecR1Bfs6JMXpCoVTEshqBPD0PrvVUxUOcPOUWJFbA8h/lIKUM6CzxX/qmBLWNYuoVSuUQgSSpug+rTuIj86ZQKUJEcJ7u2ABFmJqOjhFtg597CewxXzUWwEOGlc7E5V4ei1F9KGSK2F2AOAgb/LZFMehCFo7mynWOsrIRrP/Afd0vedTIAFyleEl9ATOx0k7nRYZRp18EbRa+OnpU+KX2jggS4nC
 75SMP1et
 wEw0FrjEweXC/+AehDRY5SgCDF3SAVvidEWyYIByEgDiojaH4IWL9nxU9XuFO/wDjoWg2M9hZJVI66DfYRKJUjlebm3+3nKuWG5wdKXfhul6LUDioZKQI8BSbHCG7dczU93B+EYS7ImLJkLxQNcVr4EZh1plbJCZQU0Ya2LLX50SZarsmpgUj/SAjFJI5nNrbFFUmL76KJBQ/7YdfNfVbOK8/JPlJ0xIxn01fXArU9ThJ7Tv3Ua4koXxToJvEERfyUm9AkdvuW+r+wYriCv5dU9PPl10sS4R7GJbJaBsb2TrhAm1xv4LFa6HfBSGCv9DBqah4jZUo/TeGyh6B81uf8cTlauTn+tb9XRRsr5ON0C5CTjHiAlWD982jItYvJ3Il4a6+aVOMctkKiH0ptToIdDkDY2+VM+FFCQA4o+VY0fYmVdGusMpp2+RXIfQH+jjvBH8GU/LjbEXMhmpiyFNRL0u6AGY/XFqeGwIr61xncdvdWo72wf8UW3ViBWLeIOu22NYOLmPFkcZylL4an+JG6kdPWmlztG19aL+nKnkrHvLPqcMAVZq138MkBMIrHVJGu7cB4p/Rxg+sNFBjyM82NWclbAsUJlRBDNG4b4Tt6I2VMVXEdEHqqBz8jOGJhesrJCzkx4dd/B+/WgSjIoJdii3lhw8vBUjw75eH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: missing phase-2 barrier in page_alloc_run_concurrent()
>   overlaps teardown

This isn't absolutely required, but is easy enough to include so will 
update in a v6 to be posted shortly.  Thanks!

