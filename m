Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F373606A6AB
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wo30+AIZ
Received: by kanga.kvack.org (Postfix)
	id 8B91C6B06B7; Fri, 11 Dec 2026 04:48:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86A0B6B06B9; Fri, 11 Dec 2026 04:48:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7800A6B06BA; Fri, 11 Dec 2026 04:48:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 56DD16B06B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:48:40 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id EAEAAA86E9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:48:39 +0000 (UTC)
X-FDA: 85531227558.05.407FA9F
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0DC1D20006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:48:37 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wo30+AIZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982518;
	b=EmTuK3EEWx3XI4LO5pKPmp1ARDJd7ozxp7dsuSrAbYwBjFE6vMkNcX2RREEUlOBC2gz8QA
	JPpwi4bvi5+IOnwYAUoN7RW1h+q9dEbmsBxMBp3u0QEgmY2TzE6MLJ2j+UIaQK8LNMd3BQ
	9qYFfq+lETx+jUvKmMgrSIrEcuw7LIs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S0etDWICGkRlFjx26ZyvgR4ygVXBjFKHfMYJ7bIlFrs=;
	b=SxB6w3MwOD2QfiHdPsDne9TyyD46czSetEuhl5CtTeN+yxzH+7bxS+GqU8b6fAVXKRG4GT
	T1pslTn1rxE5GgvDWj8sQqK2j0256o7uUJABtnyHMmslkNKFB9wNq5i0kz0GyoZel/vel+
	9xiqecUG0TXPotezwAESqNxDI8qK/xI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wo30+AIZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so6550585e9.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982517; x=1797587317; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0etDWICGkRlFjx26ZyvgR4ygVXBjFKHfMYJ7bIlFrs=;
        b=wo30+AIZvZXSvhHD4ZHYkq8bE/hapYU3kgpq9ENu4pbhSlyUHHfF0KFF9Lu1OlYJ+3
         j6IpGO7GmLxCPI4cCFTQfXN3l0Ei5soGXQaUjbb5DeCOi2/ApBO+ER03Isjc5gU91DmR
         SYMGgvQx1L4upqradtrnS7kOXSqhJcQRwmVSbU2z40Jv9ewlA8Bv+MSGW17jCLfrva8m
         I56yloNcujhsaGbEcCoh2jLkvYygZilk1Ky1HaSeTbzR+LowHxtJIF4Vi8WXytq31HPn
         rdhkmUTRsW7Qaes1hwOiKeKaHjvftyL30i9lScdGtDkrqFP/Ez/b0uLwUVNdFbMd8OKw
         /mtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982517; x=1797587317;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0etDWICGkRlFjx26ZyvgR4ygVXBjFKHfMYJ7bIlFrs=;
        b=W2OxUohPWq6wWeB5V47LExJHjKvhW71Vd8Xo4altRQPfWoHzQhTNIQWrMwaNc1W/cI
         tPs36wocmwmkiZz8Zvldtlds4aY02L5Iyvr7dkgxyuS7kYJC2oj98OcNrblw0HNRVArD
         VS4eJ90pZGdjOUWQw49NcVZulqMYuDmTZ6xaR/TzcKxf3v9gPH5o+0igCuv4KHAZSUSB
         iV7kdKr80EgytO0Fxzd0z5K2qglWf5wNVnRdxOD0wLUPiHgcl1Uj/0uDtsmem24V6f8h
         uDo+w62mAiIOsFMKfZKXZGqf0TVh2i8JEJpym/yXYQQhBFEaGmMuafGJVebBbVrLDyCq
         h5fg==
X-Forwarded-Encrypted: i=1; AL+hErGxG3zTtv5kyAunuXAdFtnbtGGFyvwl8nnlgD50lzYzC7lBhmSParfuZL4QCjLl1eR5yfBG3hqUSQ==@kvack.org
X-Gm-Message-State: APuU4Z/yE0yzFKlnHJdGs4dCcBTbT61EvkXHNQf5P0EZrQB88+P3KZL5
	tussvU6vQMtKOz6UE1c8skGvGezSUSddEmcfmM0pTpR4rSsWivAcRTwE
X-Gm-Gg: AZFdTZfn1olNWIf0bakE6mwv1991TiWRrEMyx6JGOx3vlbvRaS5aRxU401QXlrg41ob
	mn6I6UBKX30+3i4QOnwgD5hij8nHpJg6wWPHiS+3ctqJlOlcNCFZEboxymgOgY6a5JqZRrt9VQi
	MyQ+ii1zWn5qtRhnuJSkMyCC2OPRCkTlGXJjC+5dPyjzzMxySndN8lVLY7XqKh0VTVo0b5FJ1dv
	V4OH4bCwua84uTP2bSPtL8Sh22e1GT08wRFMEMRNC0VLOwDe+d43z4/3ZABUWAQxVbR5Qtb8Kp8
	0NebS7/3DB79vhcdqT1vqA48Ynsr/L/uIFSvKIuYSEziX+ogEpw00cfLGc/LrZbJZuB7vcH64v4
	9Gbwa5pIDWwioIk06rvmP4WGtts/c+UyNNq7LIZJIsfaE2/EEGW69w3BGe0TpkDJc1Q+qBNi9hD
	igYChPfKHlo22JgtJrpOFh0ryDzg4jSU9Oof73D9Mx6nrBD88L2/TVmsr3u69LpBw82T2s6cMc7
	9RkhIiIu0MH2Yrhk07Ve2U+FNDE7Qg65EtcPv399sCrwgl9aLfNA7OIZHnK8h4GNpXcQlp3SUr/
	eQ2tZDc4MXM0g9MFsVzMTTasndC/HnTXFLHsLjS3QlpunIFncBa+3wETr7hgD7z9MA9AS1buZYH
	CpA==
X-Received: by 2002:a05:600c:474e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bc27a1ffb6mr36640835e9.19.1796982516190;
        Fri, 11 Dec 2026 01:48:36 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm40010615e9.1.2026.12.11.01.48.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:48:35 -0800 (PST)
Message-ID: <1d9b70f0-4106-4a86-a613-1041c6411aa7@gmail.com>
Date: Fri, 11 Dec 2026 10:48:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
To: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>
References: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
 <20261210-infinite_mm_populate-v2-3-e895230d07d5@arm.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-infinite_mm_populate-v2-3-e895230d07d5@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 0DC1D20006
X-Stat-Signature: 57pcaz8ek8or5g56w9ctkmpasbp85ji1
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796982517-200212
X-HE-Meta: U2FsdGVkX1+6fkYtJ1PPHZYEvnCCeVoU/NMLJN+Xz0MldY1YFe83iROmVfs7bQizEDz1OMpOPUDQzEQMg8oDm9ZVLAHfmOxx6FRek9Bx1BHLkQSDpwDrEb/Xx8cbQuqZXDqiH+lUye6FGYYMhtqIqRTDSVKffveN0qp/UbvqxgrlfxqOUH0pPqLBpb0mihP7kPo20QAKv7gArllmnircS0vNLjMOoCHHBnn+KffO8JzcEeIRSBpClEqOOWNlrWuTdEPQ5Zc8pQcPkRcVR5WmqkRmQa0oUjNXjwBzW7fqfwUVDZJ3c12NRB+JIEEnXFrM7lEXocISCrmFWTpEaWRaS70sLxKZpuLBHI+nygsnm4D5P2lKCQSgnT637R1hayg6VnV7vdE5ySNMdWMM23axz93QfRarGWha+1oSSEXAHC20a6HbjJBg3hYZUA94N/M7qg19XaFb2jaemAmoRXZJjyeAtMSPlgdmaZYm/BiuWMD+vvOM3I4WdlG1+aMfgbsmrY6sKi2ctUMkOvPox39MLJsmmiUMuvZ034t2PD2iTAnyN8HOFEk5mkoV5qgdA8qrENMhCTZrxIpAjnJk+apjUYg+OJHZ5r00tIO04ImhxpR8ylC9D9TFDxddQBJktT1RJPMuyWJq3HrD6Rbr7pWkxnW76D814iWi0iWoExZrCX0hcK2az3hw7GfSCsxzgyfI4+IHaWr7TGDkajCeC+1rWHYATZmnJxUQJdZoYRch6B6cKtVuLHDjicDl+o0OYqcLy0oFP1enWa2N+zxfLAobxU6doApPg+JhD24orM36ImjOwsEn9mX35izpBnqBq5u9JNIbP+O3JSGyK75G65zWrsYOJNQSD9SII8T06PczANCAX8Dd1xGbIr8j9ZCVMKH80dQa4x/tw1ivnUjJ18UseHGUV2w37iIRzLwzQN18NjnxZj5nz3gtaq+UgZXmrD8nzsVSEQoj2tmJUc66qjm
 BA7ujgBm
 fpZm9L8G6oIiflmu6xDIU/LEBgfgtBE7L3+kmRueH6NT4r6Ys9rWmbkJJmmAqe+lHM5NT4B66G3T47FuBVrokKEPnOwnKuOGo2FO0KkBbICmSi0Cm0VYe/dYvRgkZRwpdpe2FiMFdPV5cCSOp11Z+Vfv+iAzS/SBRAGxB2ldnGXZ12wOXZ0ShpwDQ+pdnNmilMQU9GGmmMkKaStYthwgBFl9R+ZEk3CRei82Ms6GigUNbDylxLYY97awtO75KRDrl9TFR6tNPXPvJ4N644OQGG4qg6CfSOGK2NC1SSw0d2YP2vhZCwNxstUsPUtC8sM0JtL/sGG/exaWuXI3T/9unqpakwsTg+ptH3rCNc+tpOWNMOpftzQAwoGaTI6uotbdLM3ovpKhgnrOt3uYIE9ODDrJO+eV5wNt+rXJjBpewwWHtRHuV7RJha0iGRxSbanJr2uaUA/3p1q9UHITBG3s3tsADbAWuPMb1e6IKuIEWj3HOGDDLEdYSQc9PbYzZuqBMiQV1UNrzKQyP4IbGCL61UqmxnyFeCmF4AHcQhGjK79DkdzbvccjKx70T/cjCYyV9iiKiiIwcxXzZ4YQEhQOD5MTTpocXjNHErAUBdgFQGaPuZ5DXksaPyemw0FWTafbnNmyIRHE6bkaUe3qH0Pii5dfsfDoD4vX+n1V0dVz6FftSzqDyByC6p8YHA47znt+Bc4kcx2UErvJ3w9oO0iPEMFKvQXUHt2yBUaCpDJIwvciBabiABgma2K4TgQL0eOlz2UVR+8R92DPAm3uhc+884vYD/EvHVxHwOePp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:08 AM, Yeoreum Yun wrote:
> __mm_populate() acquires mmap_lock with an uninterruptible wait.
> Under contention, this can delay task termination even when a fatal
> signal is pending.
> 
> Make the lock acquisition killable so that a pending fatal signal
> can abort the wait and make the locking behavior consistent with the
> retry path.
> 
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

