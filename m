Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CF7B606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=l4z4NNL1
Received: by kanga.kvack.org (Postfix)
	id 8F97F6B00EF; Wed,  2 Dec 2026 17:56:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AA986B05B1; Wed,  2 Dec 2026 17:56:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7990A6B05B2; Wed,  2 Dec 2026 17:56:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4F66D6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:56:15 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A1A23404BE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:56:14 +0000 (UTC)
X-FDA: 85500553068.23.331E4B3
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf24.hostedemail.com (Postfix) with ESMTP id B4EF1180005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:56:12 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=l4z4NNL1;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796252172;
	b=dH4+hzT6lwvACYiXD/mEI6KdzJl7ykKZHxYgOF1tIQ2VfaFJudFMnEfq8Q9Bogm4qUWD6E
	H7wqNtP5ZYd2qfxyd9c0kRZXBjXyvtUsfkzChQHkoIui5FYBfXqN/PVfKccnogDv+LPtVG
	ZzDGCBzoct08xzFtDWtf6B8TvAQ30b0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796252172;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tsl004kwsiJ8EO0LziJU59SXRMo7TcGy0LX0jhIyEKI=;
	b=s7yZyM/USvwxj3GNpdEt1Q72T8m0GIxjEDKgtWRv5zbP7i7jM2sVWs5u26eGF7ceoxtVkV
	POzSAWeXcdk8DxsMcQPR2mtSCuom9iZe23CIIjjDKSPzjgGUZ/475Zpq88zzWEvTXyEzH+
	aZoRkJd/jj08z0a0JkoIyOmgK8ukMVg=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=l4z4NNL1;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.46 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dabd38cdfso14506155d50.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 14:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796252172; x=1796856972; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsl004kwsiJ8EO0LziJU59SXRMo7TcGy0LX0jhIyEKI=;
        b=l4z4NNL1cMFBecgscOLda4OV1eBP3LI5iGwqfcQbUzQdgreJfUNxu5IOaGwD/Zxclv
         1iYqujWVdD9Fulhov+546ahkya4eFa1hpkh3KHBZh06nK8BajBwdPvxk4TeXSG5F3Jbc
         xRr7ev472A8zk3bxYptkiUVvjjrTqGm8VZ70Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252172; x=1796856972;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsl004kwsiJ8EO0LziJU59SXRMo7TcGy0LX0jhIyEKI=;
        b=G9bfzAFC56UAUbjysU3JvhR5jrpfL3l+UNFEcT6i5pF8AeW5npE9GbNACYn36Z7DSV
         yWO5U+C1V2wTgKPzVxXk41yvLgCS83pAIZ+3Q+H2q7vuFJn/SDb1gA/QMVAMyGiyWnQP
         stOV6NUEjMNZTyL8tPZOrGOxMF4dP0H3wwrNZRIk6IblfLTrs/zVpmCbveqyDRoY7AIE
         aHG9xmXd44sS5pjDagVQvbfq6FOrpfUNXdXC0QKGf9M2QVyXPWynHGhbe8zsbZ4LlPNJ
         W0N7LQDgqLJ5sFbZIBbtYKKS4paS+kyTo8Dem5f5hor2XFh2N5flsRWN0taByvYg4px3
         pDyA==
X-Forwarded-Encrypted: i=1; AL+hErEYJKSz519mDt0Ft7SkKiR0KMn/O/PbvBdijMjHK4rI3PX2HaZjpxW/Vr/QMo2mEcySUpJETVHasQ==@kvack.org
X-Gm-Message-State: APuU4Z92rz113kRW2rQ+ZEmymB2sOvbXXbCtaT5kX8NyQ+vOKOtjwD8Z
	r+SFGkcayJWlj5X1kBdxsjpWxgOcpGPzNiHioSMY71161AkoyoutoZ76KXmGUQcGaXQ=
X-Gm-Gg: AZFdTZeQ6tTvaFigsFTNyINTEowpzS0ae7xWaYGB9VebWG4yO4G/5ok7wksdQGv9smS
	Ms6HKfius+Jr9vhGvsmI4tyLYBkqQ5l8pSqRCLIN4Lv9MallkTNp7nDzmOD77srmsS3wK0ewWtz
	nvXFJMYyF63SXl3Ib0L+pG23DrbePuOR4KLON8U18n6d/3uGycnC6mHpBiJ9b+VdX2SUVVavnak
	a58IJHF2sy6PK3QiidQxllVknSrHS4FJN7uV1t3xVO8r7OKyqu4dyghrvWm+BGvgkQWgjRg/KMK
	khkkJYAxwe99+w9X5rM91oI6vCxxAbF3SToYorfBoCx821L7qE2jScU55oFCTotEBeNEz+R0kVB
	y5DbWzMkPndvgPXItgyGR4oKPwgpJCQ0hSfmdrUZhB8woJZbRNRcYY1GoqQvcI4oUE/Ot4UtBYV
	V9JTH2tH8XCfFzUjlcYZs837pbr6hiqiX6iadeCEbgfkvbMAfA+rgfGu49cKuYKObpXqQ57yP9M
	THW4xagOastanwRK+RfVag5VFTOkgVnYtqw5azUcbKxxhQ+GBapizFpST2lhCWmfp6KUYJ1jQuw
	EoP00ODakyoCtSFNk2Xv3lkdYNQfaMygn6sQVLcdaOyWYrzoIWQcuYnPlYn0rEKJRgQf8/eAqLd
	uFb5pYo2qux5PL3/b6zIMbnk0FVFiUYCZpzy8K1sBZ38Y8JnWjSJGr6HD26k0ykEaHwU7Qne+IZ
	ZUsXbak6XRJ7n0gOdoDXytfugKMv5uyATLa2oqn+3pLhNBuPbJv1KUl599saKmbTpqBDvmiord1
	vAFPlktmXHOW/ga+LH3jtE=
X-Received: by 2002:a05:690c:9b01:b0:8b4:e2dc:3f18 with SMTP id 00721157ae682-8b5203294d4mr203174277b3.3.1796252171603;
        Wed, 02 Dec 2026 14:56:11 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm18027015d50.14.2026.12.02.14.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:09 -0800 (PST)
Date: Wed, 02 Dec 2026 14:56:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
	Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
Message-ID: <axCiBtE_UXTe4_Mb@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 8inuw3kg1e4go8jibt1mwcpe8n7j6qnu
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B4EF1180005
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796252172-227903
X-HE-Meta: U2FsdGVkX18XOkAU+k8N45H1d0hXODn4HPaSwEsxBUoj1FDMGPjPYtQp9kPQ9c70bpdM9lvU2r8LCgGPHY140IRUNjiAoj4ax5JtFCpLnoGyt69eLvs74jQ8zXjDZShcnHJ+slij2aO4yYkqfKalwFytg6PFUX5YuHqfb20NCXf+Os2NitSqeAb1YF6InuoxRiyUScSlSN/QbPICBPkIekxRVJKMYcdV4V+KncdTIdN7ahdfnqrI6cvLVE+KtQBwM/eRdgbJdq1ypaUXdyiMHK/9QiOr6cwNwQYi8TA3oVHIEn01X53D/xu0mmtj+mRRSn96M16WdLJbGe+S9Kf1yoADLB6Q8Y/qdLWGfzuv3y5UJZWn1ODCjHFjMPBsBEKySgav/++rXLzWbBzIPcs7qbVLOicSksnXhMIF89/A31eRz0HFh+EcstngsPcdKz05piWPhKQXc/ixoi2QXzzpes2PgyWwZEf/6BrQtzy284ldsW76Ugrxal/Y7PHPZbqH1x8avjfuTiqPsZFYdVtRbM5Us+f5qym5giy+U0a+NhAHFtNgva7P2GzpQGc1ZQWfuMlzRTB0x9mThppNucXPyaC274yzEm58QSyRhQU6g43xJvrQZzyyMPgk+vOIQuWX3ajt56zvV0RIyHBiClDd1/4GuG1eHlTfMCmv5xSbgK5tXya5dvitCLlyW1l1g2jVfTARTc3VKxtmHPM/F41uCRHpLgOzOYIKrR5SxoWYxoD6K02caoWaehfPUm+qe7UBXgdiUeykez/QErsRCkWdXWmHPTcxwMWimM8BQwlrs4MCo1XwXx63f4bqytZPK/BUCZe8pT773bO9GOmOtq/NHLZGcmcXJuTyWuj5UlnCiH4pPGQHB3cssPC7fo6WzOfV7qaVWqhIjpUUkmVNlF0jzBPOmJcRD6Jy8Jz2egF5vzXu1piraP9KvJPKxfIs1hUb2xTEXBrNN+YgreKbvFJ
 Viq61o8V
 N08a/5FwJsVBj1v1AFU3tv98PFzZ8X2P4VvlNHxps8WnRzfEOOpScY+hp3RHRR/PHAbyilD/mPiBdwZIkUoyIwPDqWMCXBhlbaTbIv2+J2ARah3KY2MDnqa3R5WCImjoLMyqzhUXrGcQJIduDECP6oJ29dBA0WlFqDN3NRr7OrhYCiRNuKGXzSRRedkfG1w/JwDldgaNtRMPo1HWOJ+w+Rk9eBy2sc3kII1joTj8aLlQCOntBVS8mUCiAqg1f9zG7Q5JCtUX2rf+iwDKmRZQmclO8X10MKY1ONGSBSov5kw0DMKDqTDetRMy+h5SqQ357s5OjGbUIdedaFf6Ty+ZXxsTILFK6A2fYnVPjFS1rKZp5aA0t24Dm/vC1nJNb2Ujayn6P4v3/HZ1ZP7PZDK9ZTyR3IcOLNMxn2BVabC3dk058/hWM5sgg6SBpsbmBjtJqCIqmDjaHM4OwQZQaRoOifIXBOVpvC93MxvO11x15poMdmOnTE/cnSZbebW0+jevOqTwUPLcCisqI8lYAGgYuNKmLvUWglORARfnrIvqjDKbVsDVBfbDa/MooHVuWkKyK532GryzWpbfVaDB/hP/4Xg+T2gBayR4rqDe4/weRLl8V+vyZZGypIU0hAB1wiao+HfzCi2SrMCLf/4V4GU0VfygFpCBSf+nQUlugtazY4M97hlFXhvZwsLD/YhBnmfsA5IuK7e1pGcYJsFwTEwdgkuJeOA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Muchun,

Thanks, this looks good, and it's nice to see the powerpc copy of the HVO
walk go away.

I ran the series on x86 with device DAX at 2M and 1G alignment and with a
boot-time 1G hugetlb page using HVO. The runtime vmemmap PTE tables are
now constructed page tables, they are all freed again when the namespace
is reconfigured, and KASAN and DEBUG_VM didn't show anything amiss.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1-3:

Tested-by: Chris Down <chris@chrisdown.name>

Chris

