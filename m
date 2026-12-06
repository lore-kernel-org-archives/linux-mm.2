Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D632D606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LDOXuRMM
Received: by kanga.kvack.org (Postfix)
	id C39A26B00EF; Sun,  6 Dec 2026 16:53:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C10CE6B05B2; Sun,  6 Dec 2026 16:53:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFF986B05B6; Sun,  6 Dec 2026 16:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 806BF6B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:53:01 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id ECC14C0829
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:53:00 +0000 (UTC)
X-FDA: 85514908920.14.AF63696
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	by imf30.hostedemail.com (Postfix) with ESMTP id 17E1180002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:52:58 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LDOXuRMM;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.135 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796593979;
	b=gmLzV29mkIDSeaXWhEB56ZibKJrpC/ezNTL9lj7iifppTiAtDQCKxFAuZ6pZlC/9uw4GLF
	EmtQ7K9tViuMjyXvjCQivVHcoLwGwzq+R4rC7VVUaxc+qGeoHuZGxUVelkAx5ygPtzonxG
	O0XmNKzLedfiQSKYAWZ6KmqMWYGjouE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796593979;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
	b=3bvGktqB61qyzbAv8kj/2NR6/fhgIUO4DlzhaMvkVw9HJbeO8AUIB0W2cJC1UhbXPxbZyL
	oh+mfldTD7oFsKmcThT07poqMMNuLo4fvVEi94KGs3MBbc+oIbI1zoDLzFI/spc6/DjYvC
	7TcIBU936JJMe80nXBuhmwRF9+E36g0=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LDOXuRMM;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.135 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx2-f7.google.com with SMTP id 956f58d0204a3-67a3d39e406so1219358d50.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 13:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796593978; x=1797198778; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
        b=LDOXuRMMeBl3qLC5/Cx7qmWD4WBshl2FwvUxIczaWLgaUokvkccbZ7NZrBGYzdP/kR
         h6rHmcGNmFXOID/gzoWBazqXkSulIohB4MFbQl9qYVo1g6jmFFiwrIK6Z6UlkfqbooFB
         FwdrRSfCuFH6/1D798xycMyNtQ0/BI7m1KmMs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593978; x=1797198778;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAIZlGrt7r6aEp7gVlAEvEWkgMx7AM87xcd1h4khmUY=;
        b=MjkItweEPdOKpccvaHjnQM5VX6o1PAqf+b2Qtzdw9Az/RLjd5AVVXYVi/9U4Ra15Bl
         g8iFRpSAaXr2LFQ0WBqMKzgv84QHm71RMk2gFzstEr9Ben3uKdgsKO1S17vX0+St1e3M
         S+ghlZOcLyjosFedzWI5FCilL/yEFnXrwUd/8270mQjh0lkrv+XD+ySncCtNhUy4i4Id
         HtNM70M/8cnXFwD3ecisyB4lMGqErpkW3yWlRm8Lb6BwFQ0d4XUtxdJJwTZMC47+f55M
         mOQNgOzgIN3/Jd3BvDVp9mENCaPz3aJ4TKsi7Fm+hosA7Dv8jwVYFsnm3Jvkh57FVAAz
         j+aw==
X-Forwarded-Encrypted: i=1; AL+hErF6S6nQm3UfpS3qztzeeSEBG4jLLEF9i7URffMq2hJt+uhHzqfin0Sspp85uKBFbgmABMHklYxwBw==@kvack.org
X-Gm-Message-State: AB4q+uFPYg0rgDBghrZfDZapNEuW/3/1O5V9HTAKn1z93y8vJMZbp3ut
	3UbfZNsLMblSGaKKT3cilQxHNjnxulLKN1QMTx0/aExntNl9nbnqRq0po3lYOIkHms8=
X-Gm-Gg: AZFdTZeWU4TlsEEoBX2YKwi2gotjPofLaGvc7qb5v+WFP9QJYhXGyobmabMYk+OJ8bq
	GkIWVtcMtqNwKPMnImh+PYeLTDbY7wiDLIPa7sFTSmqY67NervWGgkCe95qgzWQ3bRqLYDPySVw
	KZ10j/fBrc628nHCcIU6Yyzd9DMAyyN+ECvXjaLUrT8SQv0qLfCM0eSf5MvZwJUTphYL2Zj7f9H
	4CPs9tR4uKYxOhxHkH55tiFNn/KrA2ex87po6/NA025Yg5LtEqkULhpgwn2TrN5t4sDOTJlCjZA
	4FeYctA6KT1eHt68qr2z5a1npaR4d6FDXQr27GIxeoiv6K4O/Eikq+aQU3vJojyPlG+xTnUx0RM
	9OI448ahLnfnr0ixSe7GQNalAI7wMrLkKmvbk/36Yi999GXFimDVKqFj8/1thWs+NpsHvTXW5Mu
	LNK+TZhuRdCxQ9Dl2OrBBiQv/5PwyXEu7/RbPPRoDl5eUhswqioP3VkhX0X7yVs5bCfsr1WhjU4
	zvGRWGvKOIxlQqrUzDF3ec3GaFJnJUTL+LjQtBdldxuaTzhjTx83d0zNBQl1P8dZLOlvJ61Wlwu
	M4qdrUAagGYRpVElMKO5yx8zalCQfgnMU1JbfFSzlqIigKoOmn5qJFX50x5GHZiA5IjQ/0j4dbE
	vDjZ45qEL0Pxhmipsr9iGrq1CHevuAfGPjoJqwQgmVXq1Dji+kEpY+/gMTtRjPUWrnk7pML+T3l
	A35NLX48+4ze6Fyk8zM9EHxUxF7m1TWmyH6OEvYYc30xQ9PzPxGi8a9CHuv9vr8uUrx5h3GuvBe
	uBmFlsxFxl6b6gB+2m9+jM=
X-Received: by 2002:a05:690c:e3ca:b0:8b4:ccfc:e38a with SMTP id 00721157ae682-8b660d50c89mr44423567b3.25.1796593978180;
        Sun, 06 Dec 2026 13:52:58 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm36968077b3.11.2026.12.06.13.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:52:56 -0800 (PST)
Date: Sun, 06 Dec 2026 13:52:54 -0800
From: Chris Down <chris@chrisdown.name>
To: tarunsahu@google.com
Cc: Samiullah Khawaja <skhawaja@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>, "Andersen, Tycho" <Tycho.Andersen@amd.com>,
	Anthony Yznaga <anthony.yznaga@oracle.com>,
	Baolu Lu <baolu.lu@linux.intel.com>, David Hildenbrand <david@kernel.org>,
	David Matlack <dmatlack@google.com>, "Heyne, Maximillian" <mheyne@amazon.de>,
	James Gowans <jgowans@amazon.com>, Jason Gunthorpe <jgg@nvidia.com>,
	Pankaj Gupta <pankaj.gupta.linux@gmail.com>,
	Praveen Kumar <kpraveen.lkml@gmail.com>, Sagi Shahar <sagis@google.com>,
	Vipin Sharma <vipinsh@google.com>, Vishal Annapurve <vannapurve@google.com>,
	"Woodhouse, David" <dwmw@amazon.co.uk>,
	Luca Boccassi <luca.boccassi@gmail.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Chenghao Duan <duanchenghao@kylinos.cn>, Zhu Yanjun <yanjun.zhu@linux.dev>,
	Sourabh Jain <sourabhjain@linux.ibm.com>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: KHO bootmem without pre-reservation (was: Re: [Hypervisor Live
	Update] Notes from November 16, 2026)
In-Reply-To: <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
References: <20261124205808.4097419-1-pasha.tatashin@soleen.com>
	<axB_E-nx98Y57s8q@chrisdown.name> <9huzcxrinsu4.fsf@tarunix.c.googlers.com>
Message-ID: <axXZNnaCJGSmC4aK@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: wph3r3mz58cumn4hpgo4hfmnpn13pnq4
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 17E1180002
X-HE-Tag: 1796593978-502011
X-HE-Meta: U2FsdGVkX19PZc5MVMfttGDpp6eQsOMeYVGyNg4LQEEzFc73Cslv5XHjTAEEZAIb2uYrK/zNXi0tk25/hsb23dvS2RxrXj7bV40yHvKxUj+Eh2aYyfShYReHAyM2nIg5ukQSupvOKiLhiFDCQuE0ERoDyxQKxhOmBcE2A2FL1Wp1Uw/sihf5NRkICDTsbI5SZaOp6AgN0wygtSe97FrdGi4gk7L4xjgveM9XaAILm5esYxRRDxG54xvMfQi5Pg0AJPSiC1eQaxztbpnmtMVQlEjmQ2LiKwpWm3ruTsiga21GFnaSw6f6zfnboJXAe8VmVcEecKhZaGDNKSB3+DAfpgg9NuWj9T6TCS0U95Q9iLPtUIuelJ28Em8Gn/Mj+KvPzldDgo6MfQBq1/tzAZrAqG0qXlyum9DJir9092z+1XHwvLEMrzDnrB0EyvL8goINqzFu+aVMHrKq7CyyG7QeoK/3WzcFW/ZjpVK+TvvEsdTonBl83rVh8IFTZyc8IR3SYnhBZ1cJixVWqZRvF4+7F1jS41J6Mbb7uFbVeV8549JK8sbNBs7mOKyfo+M/kxC2bggByk9YofxjQNQeN5O0iJPlHwkpmfXopeIqH06pot6UGod2P04bpwWSw1FzRkMmvqaCFqHHxyFVhm3uT6D3FV//Rn1WknzxDV7gC6yQW6BuKpXU1KJ6+boigI7+RjCjXvi/lJ0PDmm+vZOA8dmcGoXMibgp7f5vtvGS9YxXCRZieKfscj0/Uq7xdnQ5ni7kiMo7npmqf4skTD3CC5v0uyxv2RGKUkOqB0fmlf02tUnPkIizzyU+ohFiBw6VTfgwmgSmqIq5ajluDDroNZdhoIbpmZ/ewGWxMBXupzcttqmHUEwckDsEn8N8jLEAbi0wU6hKoRcJYXuPu0/bjwnvWZVWEwAzgubtJSaNANJlCAFQG9cOdpOBRNczRwEQoo0HHsZUksboAbHXDUB7u+E
 fQFHR33+
 aXEyueWC2XWwUYSTq36HJgscTZ6my5Wuf7Nv3XdekVv+1thHZl82dj2czHuJO26ykIFjZS+aU/x8GeAhfd7Cfm+Y2If3gGU16bPUjmOKotJz3qzkBwlaroiTjkDjB2cAKypxmz1Sqf7UmG+cvUIocH/rDWy50hWiLgnjmdfb/YVjCzbHqv0p7tF8U3iR5Of9xvGoRydNT6fOc7zwF8sAdIhnv8eZMu1SNqc73W9I2NyM9OWR/gQI4YInMMl1NcHIVQ0kXBQ5IQHD3eGm9IM7IVtdcMJBxhGD/+9HDMSfNLYYOfQu3WSRyixOsSyYjnIiG3AzddJQIFN0y1G+QxgPqp/WmhxxkVHRA6+QrF84RMYnflvn7KbnBJ/M44BP2+EPO/1Jk5vBE1NmXRdjopQOrJF41vmk1tPljMSf+k2rXLgZkei0xiTLbaqY9mSQS8o83EDtiA9clNE38c3oBMmDBHWhOgEb4kZOlhD/bR4qhqpvs8siDDk1U3vx1rOiKpqVFiG5//4Jo5y+oyV34G0WpVR3USiUR4gL2O3074jROrxD3mYdBteSjwH7gLCmlowpcEVlQAuP5SRSxFUEtKabNccuXYEI3PzMyFc9Ryu/oqhfrvWHjAvisvbRusMo00CZwJ6VUzNWFQnEkX5saJMVQTW1Bta/LwsyF8+t5txTgtpWttEE0vxBX+nhGiyu8Hw3rmGChF2Q+JSXHrt8zIUeV3iWMEukpmRB0oSsLUbwYPtl7Fh9/e0pkD24sECpSQ8wjl/A17ILwbVNM3YI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tarun,

Thanks for getting back!

tarunsahu@google.com writes:
>I am not sure if CMA migration work will solve the problems with KHO
>having large CMA size, but certainly it will improve how kernel manage
>memory. I have posted a discussion thread here [1]. I would be keen to
>know what problems specificaly you are seeing that stops the KHO from
>enabling.

Apologies for replying to these a little out of order :-) This week has
been chaos.

So, I went a little into what we saw in my reply to Yanjun [0], and I've
just posted an RFC to leave hugetlb_cma out of the bootmem sizing [1].

I more or less agree that the migration work wouldn't solve this on its
own, but I think based on what I'm seeing in prod, both are needed.

Fundamentally, even with Mike's fixes and the RFC bootmem is still twice
what the kernel reserves at boot by default, and all of it is MIGRATE_CMA.
A number of the reports I looked at had memory stranded free in CMA and
from my testing it looks like this would still significantly help on hosts
with KHO enabled.

I'll also reply about the rest in your RFC thread.

Thanks!

Chris

[0]: https://lore.kernel.org/r/axTNg2I4HQ0QUmOm@chrisdown.name
[1]: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

