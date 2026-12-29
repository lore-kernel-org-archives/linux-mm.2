Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 336A2606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 05:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=obUcHKF2
Received: by kanga.kvack.org (Postfix)
	id F3C5A6B05B6; Tue, 29 Dec 2026 00:43:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F13F26B05B7; Tue, 29 Dec 2026 00:43:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E57DA6B05B8; Tue, 29 Dec 2026 00:43:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 83B5E6B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 00:43:10 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16752A85BC
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:43:10 +0000 (UTC)
X-FDA: 85595927340.15.506BB89
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf16.hostedemail.com (Postfix) with ESMTP id 550D6180007
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:43:08 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=obUcHKF2;
	spf=pass (imf16.hostedemail.com: domain of rientjes@google.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798522988;
	b=ocAT89j5yyWxyYS0D0MldJ35mORvdnzON9jvOn7D0BdY5RFka+iGMcc7sRJNokPFR87O+s
	c7p3BdiwVaAHTg8oBbq/gAJ0KXIzrg57ANPcFw5NKQIH7OZqgbt3lfHFWht6R9HIVh+iIF
	xLKc8KoPeA0hXUcRW9gXlOT80JP9ne0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798522988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OoLGPWsmhUfAmCthoghlilwH+GHQs1lXPX2znj6FTmg=;
	b=awuG3jEA3NmKO/MRqY4vO/9Ts26v8N7ztZVH5L+B1RCC10cUzGRq9Tp6nd96/Agh+s8MlF
	3OSNvY8kyYgKxvhrgWy6eMpa3n1wgbsecSYUFY2XHs2py98kAXAsJJpM+ipl6dg5AKiPcZ
	DwGcy049ZiyQHh9y0eTdYyAdJaubhvc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=obUcHKF2;
	spf=pass (imf16.hostedemail.com: domain of rientjes@google.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f75a56b914so336505ad.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 21:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798522987; x=1799127787; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoLGPWsmhUfAmCthoghlilwH+GHQs1lXPX2znj6FTmg=;
        b=obUcHKF2O2XDV1e5bMCraOJ5yEn1EZeSzXicE+7detNL/y9XOoyWGVWbxsdQ3gwZdq
         T61loAL/fveu8IIgdV9NIqzqGL2ph/pb3SMbgwEqS7HM/kXu+cCtcwoANlqRN3h/YaR8
         KxZNjMIcAwr25DPLx4zFJPc9y/uAP898ss8pjqaX/Kjf3nlExzY35RzlFIDm9r9tnfFM
         B47hZ6a/VS2YEpCuBi93Elty//AUHNgYr59kvzNJHknhheJdTB56B9oELJY1CN1MCI5j
         RgcJg5TCG4bV481sdQA3zfwQNAr2OAdOYu/Gh3SlpHQ49coJJzs7JqiScak95dfhLC8Z
         ogPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522987; x=1799127787;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OoLGPWsmhUfAmCthoghlilwH+GHQs1lXPX2znj6FTmg=;
        b=dbtsUEImbhRr0+kBEPENlyLTG9l3W1OiglRKaYDTWUyOm5+f1k3q9nebeRzXnkBfm+
         nzQWoatHSEbloQT8HWdvZeVC7JWIjY2qBGVAajtJb6rDhX80DqObQC6qOYTUyHHv5pTQ
         F8XYt7GKghNozyCD3ZfWZdnRphcSUN/znGPZvY/RIf9TXAVFlEeTz9m/W9Kqo/yzFakn
         nanMtik9bxSqfFcfWKgTmSb/KA83G7bJrhph6Iv9a+jltDAiFMDQy8J3UhRyYg6F1338
         7Sepbv2vw37ML3idUrtPrlhPvNAUMfqPdSiuA+8lVbpRYvVhKB7Wirl5sgAIIVLqjZVc
         Qcmw==
X-Forwarded-Encrypted: i=1; AL+hErGqi09a88kPz6a/Cc2PSwLFWgtf4jTBbyuWC5/2AsRFxpr2+WWUgxjElv/h0i8sKgY0Gik56Ddk2Q==@kvack.org
X-Gm-Message-State: AB4q+uE7oG4ZvnWHkrQ/Sv8xSTs86Awx7sBYb6GjO0DA981IOLnVRrNK
	jpiSOueo4DLSen85p2QNJSPoMFTskQyFBX/y9mtv/PqqfX5xh/mAgXdNq7Qk61HTVw==
X-Gm-Gg: AZFdTZd2apSlzRbtNTO27ylu/nw3ODjA050klNg37iKFmkgXDs1K43hUuJLvo2x6LfE
	EeYjVJggB/W4kPQSr1ncKqfl/y3SBKj3wo6vOwGBmeg2FxRewbIwAjWhhlWYqykZ9X4NNTnzOh4
	f0ORLsLw6/ohrL1vtWQkyvEFnl84NuXBVcIh+Ft4atmq+dHjyaEoAglRZYFx4uWh/DZksPc/PVC
	HW1rgnM23so1xriHsVgfeR8yqmvV4oH+vAhDD9Kbyg/bpR2Z/Oxx80IdH1gxIVsLoQO0Qu08XNR
	7E/QMOqfX6b8/0yUwg9EFtt2nzeNqJvxrvgyVB8twBKczKf/ShdAUsmUg7hivbGgB8ALn9bfx+1
	bEkG1ulruwlC4v+tgxfGzWOFNeIEQJH4lLbkydzZ8nSj8+O6FdTwrIO1gY+rwsXJFIAKx/QqA+U
	o3JnCqfNxVYxmb/XgJDjjzYAKa2HzUjL5tDXegMsijF6eiiHQgIFvlNQMYYKe9Hquc6dIKRi2mM
	DgEfE7a9YF9GQczjYexRKFlU+6q7LJs7pPC04Vrfyv0a3Kgu9IzLhPtodj2dMtLqaxlVcJCt4yv
	p7LdDD/wSZtNKF1Fn/smQWz0N/B8WRKsHcnXnlPnRccYmTfdVnVi0eYqoShVwCxt3qK6vvwTk4i
	tddLhu63jvwV7rldWT38V4sqI9ZMvMTjsTV9UVrd/ZKaxj1fQe8AoJ0ZDaRAOdvYxNG1o3FnvIH
	NRlkxH7tEH+ohbC9GPL9mKOxQ2Z4ly0kw1h0VMZO/zw4SfFYnyfsU9biY6GcLNm/2j6wc=
X-Received: by 2002:a17:903:22c2:b0:2f7:2f5f:a04b with SMTP id d9443c01a7336-2f767efa327mr16717675ad.12.1798522986606;
        Mon, 28 Dec 2026 21:43:06 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:90c9:6773:5257:fd9d] ([2a00:79e0:2eb4:9:90c9:6773:5257:fd9d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm21587768b3a.12.2026.12.28.21.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:43:06 -0800 (PST)
Date: Mon, 28 Dec 2026 21:43:05 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
    Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
In-Reply-To: <ba39db82-258d-4257-b37a-90ea96b21909@efficios.com>
Message-ID: <a72fe4ad-8a7d-4b90-9d49-1dec838d29cb@google.com>
References: <20261129212551.1812084-1-rientjes@google.com> <20261129212551.1812084-3-rientjes@google.com> <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org> <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
 <ba39db82-258d-4257-b37a-90ea96b21909@efficios.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspam-User:
X-Rspamd-Queue-Id: 550D6180007
X-Rspamd-Server: rspam03
X-Stat-Signature: fei4a4oo9brgtpfhtawyj83ta8icx8qi
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798522988-360530
X-HE-Meta: U2FsdGVkX1+3ez6phNAvumpg5X8bpTngSRYUvTDRwhkhORl8pBjTpEWETTlP/myf5u1X9Lj4NSgTqEp9ztjoe7zUA0+NZpyX26fElhMFRJVNKGekdGBvN/MXSVwpYPXv3r0SB6mFWmQC5TsCCcsavCIO+3Xhss7CBke1tLlJvG1bi/VWIP89J1jTYuxKYm5ssVzueftE7oWvWifyDBRB1gOqri78DzTfmzkh6f8tJ7Q5NxW7+5mQw3nPhNTIydSfLgM9xjZDCsXiMs/3AR4ZbxgLHDIcucGa94BR1P/p2SivD8kQA2PWaxsc6GGk9in1pYFXwD999GP3XInqI5VD3uVYY0J3+ZIl+GbxwNw+tGoNvJ/bdE6ugCUyyqsOLYeJGhxzUcFDEi4jMMXPX97cjlXLexP9u//wV0bfCN2D8ACrX1nzxCaa1EKZOTKEKTO8Wvr17ZygIG4GG4LbEw5fjsdn9XhlZNNmXC0hQwekqu0mOJukjEKl5NcWugSFW1oIewBVZcaosEcDdPGItSFDeO2L351Dyz60KcBKHpUVJ6p+98Bm3QuFzAWD6uU+bs9hQlyoXN40ftsLZqq1oTz6CA/MrcjbRYCmgPABAlfWg6Wm8S0LwI9BE5QpNAlSuxOSqw+SdYPASAIlEkDOzbuBMvwPLaIOJ2YNu4CBqqmkpvGRpVz2WxIV36vg3/1as1UDHNzAcc6SMaDTXw/liK8kpCrWNgsSaUyMULDOjz7DFSRk1XaPeRi8LjH3SkU5pO1zf6cO1zDhyE2QX18Hr5hspBO4cp2rgsRjXkunk/nJV3/XImTAnwJPs1mI3dkkH0WGKxJyzqPYUl4dabTpv6Yz1rLM+7QGNeWkUk03Z5BCPnI23OYPzmqiToM8ZLotIQ8toAWokoyj+chAgoEyoW19Zp/TReZBJRVrJadTWLDTyk9bcFIaccQkErgSS3kQ3vey6/BBiVE0DX34ZhVMziG
 jVqppvLz
 S8fsiwnD+TwNsBF4sHb0A4rn6P5SLqDU2CH0qBArkuj3t9lJ/tMKUdWyJUMVxfhh0N2b/HOcOwvEaC2V9yZUX2a4cShEZPz0DiMu0ujGSGDI36jQl7+VmeNcDiHHUKAWY6FAkJaxPEXY6HwfhWsiDggLyOUuUbO1h6HWP7vYAfYIqyxR3lwi5MsB/Us1eQrkNnCHBNi2Fsa7LVFqT9pAr4BTaRxJ3JnP11oUWqYr1Ao++0Wc9UOPltdqeMyn7Z7WSim4TGxaFuFxsGGSjzJSk7lFeDfA50x6fcsecpv/fbgtUMgdDu3olssmujNhSLpuusc4eHE3YJElqqZj6YIc3z58aGrBJsBATHEii3PAHMadZF66QMkf44KTFHLK1SEh+koD03uwukNTfV4MxOZ4vKqPrx3q0LvhLTjK6RP48EjZGDT6tPWVQ5tBe+j5ZTwJsIdZFIu52aIMXFcos1bS9gMuc1597bLVczWBpF65jC0cRNjyu6z3gr+paaBKzNkxcMGC66ZinzgkV4/v0t3Z6rgMEE9urbuf+ovD2Eg65ruo4SPAbDlM9x9rPZZHrY+DzF9zGBwbqWis7mb9pFIwBDdiN4c/TIdHjiW9nNFVTOxIGfj/7xMwt+79NjxfkCX1ue0MNg14SnWUGeF2JHe+3mp97AH7U3BEm+jvQnJ4GDZgLHbfxKfgGwnuRVHUoN8XtxwTe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026, Mathieu Desnoyers wrote:

> On 2026-12-05 21:06, David Rientjes wrote:
> > On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:
> > 
> >>> Signed-off-by: Christoph Lameter <cl@gentwo.org>
> >>> Signed-off-by: David Rientjes <rientjes@google.com>
> >>
> >> In this case the co-developed-by should include Mathieu as well? And then
> >> also S-o-b to be according to the rules?
> >>
> > 
> > Good question.  Will include the co-developed-by.
> > 
> > Mathieu, can I add your Signed-off-by?
> 
> Sorry, I have no recollection of this code. Maybe it started
> from some very old benchmark I did in the 2005-2010 era, and
> evolved into this.
> 
> Either way, I don't feel any strong attachment to authorship of
> that code. Feel free to add my signed-off-by if needed, or just
> remove my module author line if it makes things easier.
> 

Ack, thanks Mathieu.  Yeah, we picked this up from a 2009 posting from 
Christoph and have maintained it internally since then.  I believe your 
name was picked up from one of Christoph's final postings of the series.

Given you don't have any recollection of it, I'll just remove your name 
from it.  Thanks for checking it out!

