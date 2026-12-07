Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CD45606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 16:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XUVTOx4O
Received: by kanga.kvack.org (Postfix)
	id E63BC6B05BE; Mon,  7 Dec 2026 11:47:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E14D16B05E2; Mon,  7 Dec 2026 11:47:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D03B36B05E3; Mon,  7 Dec 2026 11:47:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A40266B05BE
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:47:26 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E4DAAC09FF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:25 +0000 (UTC)
X-FDA: 85517767650.16.B52012E
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf12.hostedemail.com (Postfix) with ESMTP id 31A474000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:47:24 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XUVTOx4O;
	spf=pass (imf12.hostedemail.com: domain of 3GOMWawkKCJkM3KNGL3AN9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3GOMWawkKCJkM3KNGL3AN9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796662044;
	b=k5fmhWh2j1mi6mKfH3rVnpB3UVgdJWjWkSGAAmqtkapkvGU4I0EzZD2y2wJCX8TeYckAH/
	j54v3hnTYoWUFYl77F8aKuMjjXzxkQHNi9uAReEEj3/MtPk46oOaG8Tj6jTC3qBII8tWzA
	cA0wCoO9I20/iHilZI0QgTIYpnzdKR4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796662044;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
	b=YmqHdc0Pr4NVTY8uX+GrlShJWpZ7F4FsL3+HAYmF9aWTRJZB0c3/YNHvqlO46OUkzRkFRG
	xU1U+BSklyS6tGoHtdkmNkX0ptC4lfGr4rdFMKnQ6nB9VDJHiNHaVofsb0sUb5k42btg4U
	kdS+tJ9RNwuKeZg+mPSLLn3auE0vpd8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XUVTOx4O;
	spf=pass (imf12.hostedemail.com: domain of 3GOMWawkKCJkM3KNGL3AN9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--tarunsahu.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3GOMWawkKCJkM3KNGL3AN9HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--tarunsahu.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c554240d84dso144551266b.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 08:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796662042; x=1797266842; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
        b=XUVTOx4OrO6FakmfBSsA5Bz5gIpdqn37nru9ictKDa7sbFZOXDyHndKpbYyZD8OZFR
         QrWrcMCmAuWTnavuEjCRSfBcVocGSKNS16pjZWDGr6uVuk7MDnXzJuzS/wbCj82Ebpg4
         f/3Ui8hti8mS4aRWqiuhsVuGaaQgM1pZKaIBf0Y6UmFxGCgGwzPoUMFPYLZf3NFzrItx
         iSa5pnAHs85lOWpuiarRyRpHd5xr1NvFOxtTDnX3qm5chyDguEStou6C0pivDebWv79H
         e8B3vxLmK9Pfc6ErohAf37DdJLq63skrfG1q3i1mzZOg1MOGy2QS8XOiNUR9rxZ8lsqD
         YdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662042; x=1797266842;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXb/ghFI2yWvRP7suGQo5tFNJtsNvVjHjZ9pkoBk35M=;
        b=a5O7a9AGcSYckbLQffK3SPadTMhf8LL3hxzpuf5jxPY1ZjT+WIFSvAcdWpotaAQKtn
         518VU4NpuD1K0PXZ16rkT8mhwufR1vq2UTukkEhDXJyPxaVGz4QzyrCgOUxLn9Tl6qPB
         ZOMKKLhNO7cOs6mrDmAbCRpgSTZ+Kea+HVEpyVet/3Ay5tFBjMckaHCyep2RmV9eFMB/
         SOAoiWYYJZhOpSxvBJuWCrquKyq2iyZRjYPoN0zHoGvrLgPdLTEayH/8YkZ8tVsBEmHC
         Llj8qmEta1HjmYuaOfQnSHY4htT4cISuJJQoEx2G29GAaT8Fdm/HVix1Vk8I8EojyFjs
         l3tQ==
X-Forwarded-Encrypted: i=1; AL+hErGLCluZNQRqz6WtxQvQHhfB+Tk9svTvMMrhp5g4PbJYCx7Xo+CbVMbG5Ua1j/ufnP/nJsquDB2rXQ==@kvack.org
X-Gm-Message-State: AB4q+uERoAgNvIsrbahT+byHZl5qpPMWEJ47XHB1k1tMFbNcfRJIuxZW
	q7o2DSHyVneR1nTa+JynOiD2m18zm7ss18hWLzn9djcm0nXJEd9f4mATiYfYuYDv6m5B2+E1F3G
	UTsSxszFi/Cggdq3ZPQ==
X-Received: from edb21.prod.google.com ([2002:a05:6402:2395:b0:6ba:b4a:84b1])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1d4b:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6bcc192d521mr5752492a12.24.1796662040706;
 Mon, 07 Dec 2026 08:47:20 -0800 (PST)
Date: Mon, 07 Dec 2026 16:47:19 +0000
In-Reply-To: <axXZNnaCJGSmC4aK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
 <axB_E-nx98Y57s8q@chrisdown.name> <9huzcxrinsu4.fsf@tarunix.c.googlers.com> <axXZNnaCJGSmC4aK@chrisdown.name>
Message-ID: <9huzv7559gx4.fsf@tarunix.c.googlers.com>
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
 Update] Notes from November 16, 2026)
From: tarunsahu@google.com
To: Chris Down <chris@chrisdown.name>
Cc: Samiullah Khawaja <skhawaja@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>, 
	Anthony Yznaga <anthony.yznaga@oracle.com>, Baolu Lu <baolu.lu@linux.intel.com>, 
	David Hildenbrand <david@kernel.org>, David Matlack <dmatlack@google.com>, 
	"Heyne, Maximillian" <mheyne@amazon.de>, James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>, Praveen Kumar <kpraveen.lkml@gmail.com>, 
	Sagi Shahar <sagis@google.com>, Vipin Sharma <vipinsh@google.com>, 
	Vishal Annapurve <vannapurve@google.com>, "Woodhouse, David" <dwmw@amazon.co.uk>, 
	Luca Boccassi <luca.boccassi@gmail.com>, Jork Loeser <jloeser@linux.microsoft.com>, 
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 31A474000F
X-Rspam-User:
X-Stat-Signature: 3figniezx5fx35db966sanaaie879ts6
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796662044-104728
X-HE-Meta: U2FsdGVkX19BG3jgxgDnmvythFuq21fk8orASLNNaEMSc4vCKBZAoC59jh2sPQErEHG61shMfz1MrkSur6SHe5yQrb8B62CjeZMVK01k++4je2ARxJSqHd4f7f9hnl+sPhEuXU8DjUe/KyErlW3EcYHX9KMmwnTmtOK6DnW5hEh3ttG/IaQE8zKV9UaUVf8TSDyLHqO6FC2aKesscwrE+PaYy06f0MjWryQJUKDdQKlz6o90ESqnEW9nqWJ5D4pOjXRdHc4mVITxlEVzhtB3oLcrv/X+zUSqXXggRJVt9C0GcdQIV0lyl7O7i68yO8kk1atTt2u621ZvSYB++8EafMWbsOV6/1fRp16KjsvNcbkavSYX76m/l0o2HNstRAyT9f/Cwb4sfrTNUA3+O4GTGpAAQ/t+YszE8bVfenh5yuORwfEgGTkr4s+vX0wk0h9z0IipEA2XfFI/RL9yOjT4X2Bxyn6yONJKM0zpR+lzIBrHC8G4fDzOZo9MdKO+eHOvqPVLISvUxb/erZaSEFwt/pjK9UqlGmjOJORxZdNQFJTh3psnkDjp+r7JfuC68Dsz/g9dJefCQue1hU9g1Gu3HWV5R/CnkE5GnICZdmTTvltvHwj0bwwlX0VIs0UFjnewsGU9wm+A65UwgxYv6rRyvu3NWLpadU21+dOYSbLHyRvoJ2HHokQBQDs0U96NmE9iLmiyWJA8FYZgiX0sroAPFT2Os6HfIDV44B1eWPOQFiGKQgdSAoC759WhMLcKKjyAm8AQ21zaECHIxsUoupm7/IcksxdZ2pCym/urTfWqd3soQY1eVpWkZIC0Z+KcxUHyokk6LlNwWilWtXwtd995fcgQYL1AP+I/dB+k9Ip3IMK4cy1XPQ9w1Df9MMMhm4xIePQg/ar2E60wRhLPky+Bv11V/Up3/At7VYu8rZLna/n9EJIllFqWOeBG7tuQ3hnajdtmqoNINLY8Yt3yxI5
 f1w/T8mx
 D969v7EKRBC8fbYBYDrjdSEc3t4LSeg6IgS/s4F4IpvLFo1q1EKItD21+PtXB01f7q/CTOBy4RtHwa1wCZJtLFUduhXySwYYPLszzV753R46oewd/S0dMK1QHT3zdgLiErvgp/48/1uv6tMypLFvS2Ofhsg7qu0Wwm2haZnLpigizctDxNdnI7EVst5DH4/Jq62dJoi9LdxZXMjHMgi0IQInjDlswaOE5E3FO2U1J/VKPJoupAF2U09WBp13GaDjCaXvHNCLa2AwiQEUr41Meyz13mlNj20XtlvrO7YtHzSXitdM+uyGq7EEMzPhWOjMAbWianZOyCWHUv6pxStUThU6wwpu2g0ygEowHyQoX4/rQElVXL1U8UERteZuTb6oni+RB8xsBW2l8/oHqyV72x6rtIEi3vNQIwD8fZaEpfKRPPc90tJC0E2qxO39DvprjT0VP01cxEI798h4soRVi/JBtX4Fs6q+hHAU+ZHrqSoZ/ea9X6iuem7yBAFotddk/Q+TPbEhPDlA30nBAYy0Cas5G7UO178WIGWpvsZGxcAnqY9h7L7HrSbJjcGmK5foJ/I9Hv6/N6QRjJeYMbpdK3No2W0lABOkAWVxgfz+sVBWS7Cpd96ARiIjiksVfwae+0BSCmN5uKca38+CxiizoKMAeLpRLLavtG0MdzV/ldkgsZwvJiRegndkIz74HP0OajNJgcKq2+2q+wvRsWWe2AYZ1psXWwX8qurnxHzgpQ9AZ8K7y4cPbtMRo+hWSlZAB+GyObbrEBELO7hYDKF9+AXVYvgeQdgryF4rf/od1BCT1UlO7zZrPK+fb5Iqd/mb9pQ2TudE+BDXioJYHa3kDZkaDyue7UUoBr/fenJa4fzKnaDGT/Mdf827exw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Chris Down <chris@chrisdown.name> writes:

> Hi Tarun,
>
> Thanks for getting back!
>
> tarunsahu@google.com writes:
>>I am not sure if CMA migration work will solve the problems with KHO
>>having large CMA size, but certainly it will improve how kernel manage
>>memory. I have posted a discussion thread here [1]. I would be keen to
>>know what problems specificaly you are seeing that stops the KHO from
>>enabling.
>
> Apologies for replying to these a little out of order :-) This week has
> been chaos.
>
> So, I went a little into what we saw in my reply to Yanjun [0], and I've
> just posted an RFC to leave hugetlb_cma out of the bootmem sizing [1].
>
> I more or less agree that the migration work wouldn't solve this on its
> own, but I think based on what I'm seeing in prod, both are needed.

I agree.
>
> Fundamentally, even with Mike's fixes and the RFC bootmem is still twice
> what the kernel reserves at boot by default, and all of it is MIGRATE_CMA.
> A number of the reports I looked at had memory stranded free in CMA and
> from my testing it looks like this would still significantly help on hosts
> with KHO enabled.
>
Yes, Agree, I have also replied to the RFC about how KHO can benefit
with movable pages migration to CMA.

~Tarun

> I'll also reply about the rest in your RFC thread.
>
> Thanks!
>
> Chris
>
> [0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
> [1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

