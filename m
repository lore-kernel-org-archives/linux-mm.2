Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25B5E606A337
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Pc9AO0Tu
Received: by kanga.kvack.org (Postfix)
	id 47C9C6B05B6; Thu,  3 Dec 2026 03:17:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 453D36B05B7; Thu,  3 Dec 2026 03:17:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 369F16B05B8; Thu,  3 Dec 2026 03:17:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 18BDD6B05B6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:17:01 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A908A1A0167
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:17:00 +0000 (UTC)
X-FDA: 85501966200.07.63C6206
Received: from mta0.migadu.com (out-4.mta0.migadu.com [91.218.175.4])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5F5FE1C000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:16:58 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Pc9AO0Tu;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796285818;
	b=NYwapFFnWiCrEnfrI1Nm8fV28bhRO2dVZUx4rsV4FKzNtnBraLj1PS9r8SGIwCmdQNN8Sn
	aYUJ0duAebGoEopge/uok4iMzzWY1Trf7jLBm5/eJu0/BANemIosfTe8HXxhoNEeZe+jRh
	RgQa6ZGFkCOgtq9qufTdQlJ1WEOhIzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796285818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0mkaR2yD3BbjGQQ+sOHhELK5tv4137+UU16sck/Yruc=;
	b=08zfPL7oY7msWGcX/l4gZzsoBuR6dUNf5s3PH9Aaep4U3oVZz90lulTUVu34kyhdPBxtgy
	dtTtudcAdlvtM3xSaQHpWlMgEof6qb5k0r4O09BmLczhk6oKtE7qyg9p20AAJKDTmyGNdU
	KFisILihOS/BwybkwSZleD3oC9CMduY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Pc9AO0Tu;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.4 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=jBEaEzV8cb723ku+mUrxCHLIjuQWY3Nhg5B/iHrd5VI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796285816; v=1; x=1796890616;
 b=Pc9AO0Tuvnmqw5C3zrdbgl6h4jRhZRLPt6a0ylgKlp0soWBYGCuYsbpYHm2Nrl/VDI2nPC4G
 YgNFu4HwnbIUPcveCOFAu/mEm3NScn2SCNiq+4KdmSRtMVacf53U5gU8Kgaj+KUmozw2Azuw/xD
 NPmBJm90x/Aaw31m6evUr4K8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id 2f9ec2dcaf56dc86;
	Thu, 03 Dec 2026 08:16:56 +0000
X-Mizu-Trace-ID: 2f9ec2dcaf56dc86
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 16:16:50 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com,
	qi.zheng@linux.dev, shakeel.butt@linux.dev,
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org,
	mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Subject: Re: [PATCH 3/4] mm/mglru: split reset_ctrl_pos() into _update and
 _reset
Message-ID: <axElcv9BH_GEKXP-@fedora>
References: <20261202061720.284064-1-baoquan.he@linux.dev>
 <20261202061720.284064-4-baoquan.he@linux.dev>
 <CAGsJ_4wvY4eL1xJhZFrSS8+0iU-u_WZyxyad-_ZbKjdA30BJtw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wvY4eL1xJhZFrSS8+0iU-u_WZyxyad-_ZbKjdA30BJtw@mail.gmail.com>
X-Stat-Signature: ao1j5xuamt7xz6strfgmwjte571nmrpa
X-Rspamd-Queue-Id: 5F5FE1C000B
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796285818-87187
X-HE-Meta: U2FsdGVkX1/Vd4R+gTukt3EYpxnw2HvTjAoh5wz82EjlM6rOL6hiX/AVevIriLAZGnhLHEifup3DgNs5qMzYNZRz7m+6erpJW5PDz18qAHCl4pj9+bG7soeRrHp9CHAad6GAS7ei/jve7iBclRBuwXsYUmYIDfZaFwAeMZI2WBwk4Xq9fAzmVlt/HLSMN3bjZEfY1MLSyOQ1YdyMz2s2JVCm76vG07mpk4nYgrPSDWRue3nhJrHDVtDwOP3o0TRj3tgag7dz9JLoVq9iamAFCsONaRakmNw4g/XWegQGnLn3KmvT0Itz0wyC5ddTi+VsNFLthnTXaxhIfjyRG0tGh2AqpVA5OROmUsgX10PXnCVvGnKuzKPRtNDWhcg7CFGNCMOXgLJ7WQzVJfcJQ7SKgpAFZhKny8afZZpq8jN2lI/66TPXSABKNmnQRdQqSdWUsJOrDgbfEBlpDGjkSmIyOzch019SlwUGyCis2q4ybe99YsjLUUgPmae5yYmFXCM+b+bKEh6Oaui67dNknLMsGNkzpxyfJxDVNXyKK1EPmVLhEwpL/p+LRm9vZ1E0tUHuU+afFIeja5oe1MqzOSmpup+/bf4vKj7xTeUvvyuhRvUzMP8D+CfFrKOQ3NqxdQPYRjjraCRYmfEWKohypo/C8yjoO39ymmXeHCG967n7hWXUHSOx0zvu7E/IU3PIwL4rvKPfYB5k8U53QE8H+VxUkAT5PKCFPujN9hA0bLbo7WfWpkHb3apcno1nHzwK4yvsNITPnYUPtfiX9Kh7jinqLF4EdYHOiSvh71zQwshV2/JE2in1YKB+WLXd2mY2hGQhjZNJFvcyhZRVoYr5Eoj0pZO+9USF7jvZCag7E6nTGvywL6Ggrvf9z9n4MRwjJ+PSdF66jzswEbfjGrH7xaZH/UjeCbHOGPRLmJ330oHwWiD9XokND+VQc4+3+QphYceBxhusFNPNesNZAAO1x7F
 8iZnCAMI
 0NdJylzAcvSBuDp08JxLe55BAngjLg+PbuBWQKkcEWzVp45gUYc5NDTWJgir+edibwOc/2EL6Wriohv1t8dsHNMoWOs8d/ZOsK2l+vFUf6YIEHW+WdfryxlEnX8wblb8iYZ3fJJvm5vYfJEXJMSFw9lkNUo8TFtI7ZaxqWcWOLtW5Symy25OKFIO+Wuq9auJD8BOevwyt/e1gxvcucHt2vfm0mH3svjiMgiATjRxPFHqS3C3pMnMWr1her6avVc7m9B0dm3uWK8Va7dAKybHstO5EtQvk3WTIv1FQiu3lm+xk7MSMXElG4xwPX1cF/6g19/XSpIfrYmlKsSlr5KHz7szSWqpiJih3VerpDDWiXlVweDmvjuv8ZWHKVYnalU31CZHmQIxEn7axWUdLjLlEUqjb8oske/P9KZJ/V+Lp3L+Z4cDWL7QP4rU+NVEDMyGV687TOYpgWWF/CI8kCEo+kBdmYXuQ50OqoedemC5VjhDcY1nW+tMF9iX9uHd6yXCUWAdgv61H6n6RTaIM7utgsNRh06e9ANDUD4QTaPaOt0V2jhCfEBvqtnC/2KqBxZUFBWDew/AZeqe89kg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/02/26 at 06:12pm, Barry Song wrote:
> On Wed, Dec 2, 2026 at 2:17 PM Baoquan He <baoquan.he@linux.dev> wrote:
> >
> > From: Baoquan He <hebaoquan@kylinos.cn>
> >
> > The single function reset_ctrl_pos() handled two opposite operations
> > controlled by a boolean 'carryover' flag:
> >
> > - carryover=true: fold retiring generation stats into the EMA,
> >   and optionally clear the slot (from inc_min_seq)
> > - carryover=false: clear the slot for a new generation
> >   (from inc_max_seq)
> >
> > The boolean also controlled which seq to use (min_seq or max_seq+1)
> > and whether to early-return. This made the logic unnecessarily twisted.
> >
> > Split it into two self-explanatory functions:
> >
> > - lru_gen_update_ctrl(): fold stats into EMA when retiring an
> >   old generation; also clears the single history slot when
> >   NR_HIST_GENS==1.
> >
> > - lru_gen_reset_ctrl(): clear the slot for the upcoming new
> >   generation; no-op when NR_HIST_GENS==1 since _update already
> >   handled it.
> >
> 
> If we revise patch 2 along the lines of:
> 
> https://lore.kernel.org/linux-mm/20261202095957.52379-1-baohua@kernel.org/
> 
> we would end up with the following names here:
> 
>         update_refault_stats()
>         reset_refault_stats()
> 
> Let's try to hide all the control-theory details inside the helpers.
> LRU callers shouldn't need to know anything about "ctrl". The
> interfaces should expose only LRU-related semantics.

Yes, that sounds great. Let me consider this. Honestly, I am not sure if
'_stats' naming accurate, will think more about it. Maybe I will change
to another one, or take the one you suggested directly. Thanks.


