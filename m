Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E5B7606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j2Bl0loR
Received: by kanga.kvack.org (Postfix)
	id 4CBB56B05B3; Mon, 21 Dec 2026 10:01:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A2E66B05B4; Mon, 21 Dec 2026 10:01:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B89E6B05B6; Mon, 21 Dec 2026 10:01:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0E8B16B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:01:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 788C91A1533
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:01:05 +0000 (UTC)
X-FDA: 85568302890.23.1E75A87
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	by imf07.hostedemail.com (Postfix) with ESMTP id 21F634003C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:01:02 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=j2Bl0loR;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797865263;
	b=ysGNTHpJR00f70HPSndhlI0GtqbnBjZTJBuHGBXX+LpgSPb3X06SQa6cXCYLlvlD/5IT9T
	QznONzFo/fHqNmlFremNOcZFEJzSJ37S9+Zs7w+CoHy3xrG56ZjOaBKYxaqoo5n81SOaZ2
	Wu5oMzislvKxZnXwrZiYGQg4dFw72C8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797865263;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CdTni9D+c/dL8W5jTdJsBHdSv0Qvm4goJV6qROJPpfI=;
	b=nD1NcYdcisAq7g0w9H3mUFJutOQuFXTIhtpEAiJYl124X0t6v5yiXpnqSeE5+lfZRICNu3
	D8UvN8rPa1b2ByDifdX2psoNNon6GA6cRgd+D/N76abiwqGF79KAskEJYEMPlwKoszW6fP
	Q2dB4oB9JHj29AgftlbxJ4BTpMwoYfA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=j2Bl0loR;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so1391201f8f.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865262; x=1798470062; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CdTni9D+c/dL8W5jTdJsBHdSv0Qvm4goJV6qROJPpfI=;
        b=j2Bl0loRllSoRrPEqKJWAbKCwFm4yYIKF46KQT1JxQqirHfamg2Fz3kpm130QFHN7j
         oYDkqIq+U8CSj4gP0CtvHzBfqX140C3ITdWZFhlYffOCKiyIsJtdnz+0u4HK/gp5eDzB
         Of5c1EhDQDQ65SJVJHJrmWZTkFZ/vCkeETwSU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865262; x=1798470062;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdTni9D+c/dL8W5jTdJsBHdSv0Qvm4goJV6qROJPpfI=;
        b=bcY61qB+GUsnRHPaprBdFAau+YDfrGbfJ65ELObn5uZOIXLSJ21OV9QlU/3EsvwuHk
         bfq4bCT5juID/su5aeKkcFtZgw+w6XDCdLJLPMJSxLVOLN4fBKy8HtzR42ky+99YoH7c
         s9K0V6Ow2ZYwuBbksspAetE0A+2YEU27CuKuvz6Z24vOTQGlkyv2WrH9mGvdhPewcbiP
         VYfGo9LgR2JOIbcZKYpgaxDva5aXL5BNEJ6/GDlaV6zViT9h+NIxiX0WRKj0g04BbuTI
         5/P5T964yzB/nQDo9hcQWe4wrihIQ0Ck7l69Sh/yvQ+VZRyIONoFf0hgGqJqEqwA638d
         jzQw==
X-Forwarded-Encrypted: i=1; AL+hErE/pc+nFcAbe73VGr3IAnNU8s57EbRFHQXX83G6R+CFkpkmObCLMyRfRJkPGQEglv1xxk2g4ITM3g==@kvack.org
X-Gm-Message-State: AB4q+uG3k9GtuTd650GWg+HCO1JgXjCN+hX8jRc7qDEyCyX/vgew36RY
	605U0JFjOnFeqPb/ksb72UCIk4BdNmUqolxdxipfnHuLf09jkiblUu4KiXF6zixZB1M=
X-Gm-Gg: AZFdTZeHzZtx/fMTXvR3atvBwADWUAvyXsvzcvEMoVioUAbTWDjJvAwhuE67xDNb+de
	mbmrrMoSVEliqJqdgpDK0xy7df1yeLHIWvFG3kajhdi2UQhpSTywgybXbUk2bQQYgwX2xS0cLmB
	YX/YlvizP9SdO0XmF4BNU1iOP/WSOpY8JsAocAr4aDZ21VJ41JMMqqbYuOunEaLPo28omkuDVT4
	CalMjZnoGK+5wzH/MG7mb2QGTNOIHMij7g/drfOm+2iYL8b7m414wNRA8pjK53yB7OP6nSogdZJ
	L7qdqtBIxnzork3YrCBmRn6MQiBm8Wnma584eZnV8jIlGuVO7/MA6pUjTVcjLOo2xpyctU/pTCo
	V6rAinHLWu25IUT6u3nQpkSvJcwABggaQ0oXJI8PH4K3f3ktD+UA+blMITL88JmxfBXsGLyEWmg
	jXwW6NOchyV4RTKwJeuX/glWDSsOtVDwFb283xlAIJBqltxR+FmHpQVIbXMqzeuZnXKJRkw4ivI
	cEhtxZdq9soKL0E2bPoDQPehIRLzyz+4b/7B6dMc2YEYTeMVIwLXVMNyElITgLxVriNkA6XoCiW
	Efj16tqB3MKZjEj3tmBcZLkhh2gS7JrQcHCBs+o4+N5wIzhuDDz7NbOQvoao6wBmsobDQb/VTPt
	h4vbl7C3+/ViIziPqNV/qKIjO0+Gm+CgIxk4SEbqazo4u6cohUZN68gpJm6UtHc3vqT041CK7As
	HqeJFwrxGrfmEQROrf/5bETeM+0EJ7VQeGTtdyY8Nnus2RH1QDOpENc9xmMH8i5+qlpmjR6f0bw
	lm0r4N6gQ==
X-Received: by 2002:a05:6000:460f:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4eff30f31acmr2768737f8f.26.1797865261597;
        Mon, 21 Dec 2026 07:01:01 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460e1sm17790393f8f.16.2026.12.21.07.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:00:59 -0800 (PST)
Date: Mon, 21 Dec 2026 15:00:56 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-mm@kvack.org,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
Message-ID: <ayk_KB8stwHjFyfg@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
 <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
 <sashiko-outbox-257841@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-257841@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 21F634003C
X-Stat-Signature: uoxjd6k5m1op1shhq9uw1u8w8pxax9bq
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797865262-994903
X-HE-Meta: U2FsdGVkX19e99GcBIeZr4e03FsN82NokU6Yoe0yG/mMfNm38T+lnLj/LB4GesKVLB08CKK50elCvRsAEC07cZSEjLRH/mqGazYiwA+seH8prv8+i88NbQX8ad6lRN4hiZfiHBqlqzRyyRuNVoiDg+X00tAeh4s0KGdUOoK/kpVW+rYdl1DRrzZQcAqgp1qb2NxreDGhdu9zGJBC8jQgQMZcBsmIdWsbvUZ25CUvUK4TK1XBGepyNE4VYqb+UKjl+itmTUqk85Ax/iLWc8rQ2/5bczKTxtMfrFHsF3EWDgYWkPAczjhHSRSv2Vb/LDv3ip4eXzy2kvYwIc8mZr6x/OD+7Fct3l1ln+NLHT7xf93DbPoM+Gq4XnTQPVrq1Hgxt9d5aIZuU8Qhqbfa91nHaSRLMiW8/i6qlW2zkFT9BhCU9kJ+8zecXX0eUeoghMcF+zRWn8NlhB/G35nzBt/RbJiABziyRiqh1l/WyfpLB6z8gIOm3CSLso/K/V2LZtNhHpWaWbBlW5G1jwSMhxD9GtKlT2Piw7Zp/qdgqhxS5eFgYQWBrxKPj80+YDEmQXVc77g44NsXzyf1iwSUCVcNZ9MaEH0jXozYxiTH5RSUvPlnDLAvJc8JL2cjPRmAdVJiasiktg30mlEFYzEr6deRiPCqrxFyv1M1374iB2ThukUvFD8JP10042zePDs3uOo613MPeKCg9Tlqelfb9HLlfUQUGaQkFoa/k4wYvE46My2Li60et73rEp9eE0hv/KGU7uZ1wMTPyMPSbK5pThxGh5as9eKLBGFCWE4ivUQVBUTOkLZa0WDfQoTyvyPWzXMoV2XG2G+Y0sAWKlsWIrhU9bhrxmsYNbPj7h/JNOB77SykAF94O6gdcAPSsDZXIIBbnFti/yraODUu99pMofKmF7ndgGGRUFzlvqLCxPiENegaPJIsdifidlbi42uPkHNCItHVP8WJzhbmKOnAsY/
 OipWGIjO
 5d82j3abKh4aeghghh9e2ab+LLkRz3pCAM6VNraqij65nk7bhjvzoCVVSHTdHJCnR7PYiiYyfd9XfYA12EmXzG1p6RCSe+gfmhYhNW1KOj4IL583QHFIc1ilW1VCdNishtXgGc7N4MviYlwix3s7CZ7gblv96cgNsNiulQuZtHGjo8ME8KJw8rVTmhTZlQHYmY/zv3Cc7BzDkCfg4nf4Thhy3GZObc3eDvNDBQEkbG8nyUSqxTCebbY4To1tsAgjtd1sBVa+9hh3W9LN6qhnL2v9miEY1HnLcc/QzlhMSZbizvkaUOBbN2fjbGeXH1JH9mYT+dLvcXRMvjf7umHo238yZEOKSTniTVLXqu1PO82o9W5LYu4J+jrZ2R21oafr0/+KphJb3qcQ73ygoRf5BgwhzoTi08OgqciIijYCRqb4CbdPckHXfCjTxqzfM8CMOY1JPEefKJH7wh8y33efs74pC/POba7s9asV4hXOx4oIb8GMMQbZCTGE6DPDPkTYMvGTpVEcmKitYHKwbm6CRbcuzg8ai/jNyE3Z6+iPP4y7SNcpN9Ow0cNigx9dgLBKqa9EC+xAe2I70UUUc+y47KFEBo1ihIbCmDDDB5q+ztiJIWb553u+XiEvv379Mv50df6LuNIeO35ycc9cgcGWzo7DF6yxsd5Y2WE550k3emXNrcW7DddsvsxUcbSW+Ml8h4i9LNg9h9fH/L8hnhVKXZWZhCcMWgfbg5MOtvrhyaCBN1u1tigg5t694gSjjT+TNm0V34MKBM0OHF6qRtn1fdEGIS9B+n1jCj9/a
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Can this deadlock in NMI context when called from free_pages_nolock()?

This and others are the same reports as on v1, and it still isn't new with
this series, see [0].

Perhaps I will indeed start preempting Sashiko in commit messages as
Shakeel suggested...

>Should __memcg_kmem_uncharge_page() bypass obj_cgroup_uncharge() when
>percpu_ref_is_dying(&objcg->refcnt) is true?

kfree() already puts the objcg of an offline cgroup into a slot, so this
isn't new. obj_stock_flush_required() doesn't skip such a slot either,
since with no pages in it the scan goes on to the memcg check as before. I
don't think that's worth a branch in the uncharge path tbh.

[0]: https://lore.kernel.org/r/axiqdCa5_GN-jlMz@chrisdown.name

