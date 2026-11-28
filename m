Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDAF7606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I4cM5EOj
Received: by kanga.kvack.org (Postfix)
	id C362B6B05B0; Sat, 28 Nov 2026 17:52:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE6D86B05B1; Sat, 28 Nov 2026 17:52:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD5816B05B2; Sat, 28 Nov 2026 17:52:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 85DF76B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:52:14 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 197A640791
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:52:14 +0000 (UTC)
X-FDA: 85486027788.25.EC7B6D7
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	by imf25.hostedemail.com (Postfix) with ESMTP id 464D1A000C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:52:12 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=I4cM5EOj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of rientjes@google.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=rientjes@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906332;
	b=DcnSfjj1ZmhuU3VNdE2167QNw5SXYnKg+Y4qIrwDsE4uZwMWTC8rlLyu4/LRW8KcS1ZwPb
	vgWvR6lfYrRTl2yB6mYay3REoMU3tMBijpGAbhqe0s5xg7VLk7oLLu/Pe88+5MSbiX5grH
	mI2pb+j0NrOQgIo0N4p6fKElBv4wrhA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OIiqSWEANx1pSE+AhZGIp11aaFKV2Uwywb7AafyW+xg=;
	b=ed5DIYFdEjyhZJh2vzAl2Snm1wioLw4/a1JkhDpBfRaDgbf+ZNyFrZc73oHNk+qljuCuSj
	5NXL5hKsQ56O6zI9e2lFNdkE1PJ9aTPwzHDtdEEM3w0Xbs9hsTcVm65y+3/d0ptE8SB9Ik
	se1HMSnC3CKft4S4QHyNRHF/8zSEZ1o=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=I4cM5EOj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf25.hostedemail.com: domain of rientjes@google.com designates 209.85.214.175 as permitted sender) smtp.mailfrom=rientjes@google.com
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2ee254f6eefso459865ad.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795906331; x=1796511131; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OIiqSWEANx1pSE+AhZGIp11aaFKV2Uwywb7AafyW+xg=;
        b=I4cM5EOjt56dW6iJWWk8Ns4Z9bi3NMueE/hjPC8faK6PGszFwAEiFWbBwWigu9ke0X
         PgOpBHgN9ZwihWqcxIeNHCq2mE9ZfQiEIG2zCMnhvrKK6kkp6afSvwiOY2qCOTB3IYxJ
         8zpa1oHeWnzRd5HW7RQiMbcGUsJG/YG+hufnhQ9Wp4GA593jsztoFH0eCxRCGCANwzGU
         XS4RoP9/0qefIiy798Oe3HNxumTSY8YOrtdkgeXhmFPopYsWbGdiLbRHND2uK7VG9xEX
         KcXCRsHu2qRoNa9nGXkJOeIRvjsj+dEvVNV7Y/cE4NlnJ0CZiQ7YHZiXo3tMk0q4l8Yl
         +vsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906331; x=1796511131;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OIiqSWEANx1pSE+AhZGIp11aaFKV2Uwywb7AafyW+xg=;
        b=tcikjLHd/iWUpQLh4SEIjiCMxWgKJuJKVXPUWJE5uAbmrSJmONPUkcQr5+pUpn/bak
         7Sf92rEXkaGVuzShq6De8F9j7A+bO9bHgYRoZA3AEazyln9ZxYHNjxI91Wvk+14uVIHv
         XcHtJDPJ4w2v90UP8po/YV7PGNV/ijuNdiXqjDBFLsjUZfrMninfqBjFIrdIyiNVECX3
         KWbJVv4+HVON6d6oEjra/uaZeE22sKD9Hvt3sfzFu+c3kewNm9cs9SWYDZLECIXn1TDb
         /geHnyLcb0M914DzrnhsKWRqjJSqv6rkd35xUcoh3xCidAABW3xIi85dEiKSIHXxkymy
         l+TA==
X-Forwarded-Encrypted: i=1; AL+hErF35VlGD0Y0rStJK0wLpwVO7B94TFEsyPFOHxUg4oyNR8y4yXDo6DErxrRzuIcbH5HWl9pU6WZv1Q==@kvack.org
X-Gm-Message-State: APuU4Z8xiq3m9fvEOJwnbtex0NkKzasEySOfNI+e7N7gLktIola9z2cQ
	NZNcWw3T0FhbYZBsb1hOaScrYOolzLdXhq1b/MwdlAvegjSt0EFYMA7bAVVmdIxLFg==
X-Gm-Gg: AZFdTZe7rTBYOUR4gqzDgnOrHTp0Tg0h/apus80MYe+HwTaR9u0x4qFpQbDPJwBlLiz
	u+Tynl3QUn/6ZmMUKxT5Ue8b8K8YdwuOCA2K4QpZIopShavB8/XDtdEgyBJl8RHVbIG0LiGIuzd
	pvIIpGdr43Si/40v0/hfl8PiR/429my8LqkijqJAD4rxgk8DPiClRDLdvkFr6xggg77XVDtBZDS
	OnkwNArXHieDc5l1Yls5IYPw98PoWxB75d1ut2ALsMjHyoqIrU0CcfhTX2Oyv0X03R/wuvMCafC
	4zmb7NEEAnNH5YkyYjkvToM+ne4oOSgfW92h6GqT1s96poYW8gXCdzo1uUlUnfC4m5z/pLzgb33
	9/oLoB4qR68kg01nNh3vSvKN0SecBo1qwMFCtiC0oiuuLRel7UJF9TaY/jLJc2elMOaQsmFhbkZ
	pEA9HyLlrtWC/r0Afbk+1UaXI2s4maC2WyJXFMwavCeW9za5yprVNSvNgvvIPCGeRfuxRIGPfTD
	VJtbkF/aE8kd/F0jqTaoV/p1kN0Ya8EghkcQnm+4R3HtW3o3gfdcIuRdcYTTGHpNLEhK9nlgPL3
	/Ogt3pzbmKj0fz5tz+G3Xt3sWE/H8yGcBTYSTT5NQM3aoAoBua7yMo3g6iGkFN8XjSqmz8dh21W
	7ww5sk/17SHrXHJchQlHr1qaDCeLyzAS/n4Wl0Qx0oMoZQ0em0S8Svg6892JvVeLdpUWum23MGa
	NqKXJsRIXU7rBudnyYa0cGEG3kn0gLUfsQ80AFm7HyTodojkuK6fJ4JApgN1afheqAkcM=
X-Received: by 2002:a17:903:19c5:b0:2cf:9ec1:ea6e with SMTP id d9443c01a7336-2f0665697e2mr25175015ad.8.1795906330266;
        Sat, 28 Nov 2026 14:52:10 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705] ([2a00:79e0:2eb4:9:7f3f:c867:d9c5:c705])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0742996aesm111551935ad.11.2026.11.28.14.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:52:09 -0800 (PST)
Date: Sat, 28 Nov 2026 14:52:07 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    "David Hildenbrand (Arm)" <david@kernel.org>, 
    Christoph Lameter <cl@gentwo.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch 0/2] mm: kunit: complete the 2009 mm test suite
 trifecta
In-Reply-To: <c7a2b0d5-352f-4106-bb86-f1629bf2a264@kernel.org>
Message-ID: <1a21a221-7fc5-d5cb-ad77-afb32faef014@google.com>
References: <0cf294b9-0ce1-dc6f-7cac-b589c9060271@google.com> <c7a2b0d5-352f-4106-bb86-f1629bf2a264@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Queue-Id: 464D1A000C
X-Stat-Signature: o1sjzd3uezkfthcrj3p56bujepg5in7y
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795906332-747020
X-HE-Meta: U2FsdGVkX1/d8DT8pATFBKIIOBHtoZNa1zeuXXkU/gw68LioKo/hfKEwDjPQNvxMRv9MIwzWfUSl+5suIvfs+Fkg15f2xjfigOzPT51k/11kadCsuwDSdf18V10RAJNPZSrMIQreQo3SaXkobgERc0HWNAGw7+S9ao1QZLgRzxMqgu2FehZSMcBNtJdeJS1hiULy/eNMy5prfS0w83K9JxSeFTt51c6pj9BG0NjqVMNEESvp89Kb8KyeRy/RH77eerC55uSPf1Jive3XkDoinql1QRiOQ4uAjVwJYrQA03evDXCbSkLsxiYSe9gtYWt5sDTkiC/DhQLaCGfjUYrFFV0s+ULuQ8ayxg167Q+xMPtfygf73LWc78LhxDF5wG3D0ifeOywT113GLUyIzyX5Y6k6t4oNSoxn6Hzyz722yRimwiLLY+5y7x1c+OO8WfI+Giqh7oWxaJ3YZ+1Ll9PF0A63WgwET1MdhSyhRFCMGi71fAOuFE4Fpj9lXCP+QXTMpcfbRBOBrExao7EXIVUnt4bgpka/9Bka8cCUhADnfbxWq4PUvbkSGPgG1A+LI+ChEv0mD/mobSpeH/XByWRMAB1nOHhdYkiapUknsmNVjE97+iFmQfvnzsQ0ybzoff7lJNK192zUcelNRCW/7CpRiFkO0omle6cZYvdcgxYtDsz2ukTSNRSaqcuLRtnSelAJBSWODIMw9QvCZnUzvfe+BdU75WJtym0lue4TapXHVANVkQhJ+id4Y5D6+Zq4UNy5Zpq+kN+yyo1F05BmIbrlIAaVFQU+fnMdkkqll8Qd5sk1CRN/3+RRsasoSC1PKM4M1f7VMo8iywrbAjCNcjaHfv77cp6E46/eVoqrk8jCeEQLWXutTwXLo2TFFv6yiptpx6NpggydGDPNB8Ca8fLAkXC6pQ8JCEXp0prACRGpp0yphctpQQrEZkyAGVKjg+D6xOO4b6HiGPhHZPEq6aO
 PdZZliEo
 b8bztZnWHJNUblsHKmiUIBTlP0X1GTelSZxaNMy5mzQ2pcilgWc7oPrRs3sBEVALoCCGCooilQC0fkku4j1APnUGeYXfvbIuay7kfCtZxz2Yqh4txYb2f9cOZ7kh5URWzSnEubp5vBM0WSLtRQQi4dymQxqioi70eCVcmUN0+IKhy30UNZ3NtiKY8BRns1Qz99/11iY371W6oam6OeDnTIvaYPh4Yo4OrwyRYEAjdAH7LvS7JwW6zqIjcS1sdt9yn5cP+AsiHeOmuSVpBmyYt4X2mTkWWHZ0GhUCYwtdQ6TnM8Nz8ku9qlixGK7p7GENBMXgvQDSZWVlqV9ZNI3QteNj4AaCJOxtI1C6SE+7aVBnYjZEMgJJccAC8qowEAXtpWWfbjgajoUgI8psSbns9XpR2KsXLFNCFundEjYNx8P9uMpzW1SGQeD+Ek0LKnfYErrnIfCrBGv1sN/VGNFCHsYxCDDgaskkKoZxbB4R+7t5gnjfPRXIscKH+2cCE0maBHVql7R321AZGoa1IxJaBtdKdZ9BJuVHFyBYlW6YCuFMwUClUWxw5ktFx+V2TGmW7PV4oKJWABSebeZikdz6fkHdNt8Ptlv7o3utWxyl9UTtT5ndV9/58PrYFYBJtB2SKW6Ywohub7On9C90bTPzhg207BgEFE9yC3Ryf03PnMq+djTY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 22 Nov 2026, Vlastimil Babka (SUSE) wrote:

> On 11/22/26 01:08, David Rientjes wrote:
> > Follow-up to "mm: vmstat_kunit: add synthetic benchmark for mm stats"
> > staged in mm-unstable.
> > 
> > These are two additional tests from 2009 that we've been carrying
> > internally since then.  They were converted to use KUnit just like the
> > vmstat variant.
> 
> Please send series in a way that patches have in-reply-to the cover letter
> (git, b4 does it).
> 

Sure, I'll resend with threading.

> Is the slab one current? Christoph indicated in [1] he might have an evolved
> version?
> 

This version has simply been evolved in-house since 2009 and based on the 
upstream feedback for the vmstat kunit variant.  If Christoph has a new 
version, I think that can be proposed as a follow up.

> [1] https://lore.kernel.org/all/2e88a1d0-3a36-cfd5-3e4b-79cf4c8aae0b@gentwo.org/
> 
> > ---
> >  MAINTAINERS                 |    2 
> >  mm/Kconfig                  |   26 ++++++
> >  mm/Makefile                 |    2 
> >  mm/tests/page_alloc_kunit.c |  490 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> >  mm/tests/slab_kunit.c       |  614 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
> >  5 files changed, 1134 insertions(+)
> 
> 

