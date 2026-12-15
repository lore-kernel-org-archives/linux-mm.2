Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7606B606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUFiKEEW
Received: by kanga.kvack.org (Postfix)
	id 762D56B05B6; Tue, 15 Dec 2026 02:58:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 714606B05B7; Tue, 15 Dec 2026 02:58:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6032F6B05B8; Tue, 15 Dec 2026 02:58:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 394FF6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:58:26 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BBD2CA8F07
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:58:25 +0000 (UTC)
X-FDA: 85545464970.30.92818AA
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf22.hostedemail.com (Postfix) with ESMTP id DF15EC0007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:58:23 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dUFiKEEW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797321504;
	b=TWoCC0InZQqAKQ/NCYTVz9cL7IiO4U0uRvTCd4czpXbKUXBKRok9A58TQRGaJgvoXYyPKU
	P2fnoUSqoINmQQMLz/L8MRKTxDobThzxVP2dQ64ondNxQvDYvec13xfa0/LNpzwaqcX4HX
	t/t82W9Ni52IaNG9ZysnjG7wz20Eu3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797321504;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PxR+Y0iNEY45uBDbvNbh2iUBonyobs0kVe8BRtcCBS0=;
	b=sE2vW6exKR6e7HQlzD+DPN/KlGBnQcBrr9a+WByK+8NsBHG13O7BBcmt9Yz0kVerbeilCb
	G7Vc5C0gP6DleT4bOra8NAz5ry3CXsVJKCAujhrlqb175ttZqQnSKqC+pcpy9FX8cvO6eF
	KfnYLVoWm68fUdwDCJ70LvdapkO01Ng=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dUFiKEEW;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so2143205e9.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321502; x=1797926302; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxR+Y0iNEY45uBDbvNbh2iUBonyobs0kVe8BRtcCBS0=;
        b=dUFiKEEWkNPTRdRoVGSmWXxeCQS6JhEVswOSm7sgURDmyD14DSQo+0ryh+ANfOPPnB
         z4eP0RNHkslhk5wOEi/GrwEG4iVWyfTVGAt/wo/lOtRO0M0wSqicmHSnVHzVmw+or5+f
         iobRy55bIBfUUmj0LOjfSB6McDfrv5DnxPcYxmPv8xGj1/4DJWrTRyLEm7rdp6D4LZQI
         jgW/ziXlWZ2yTN3D+a99ft9O1FgmQq59W0OCZgD036rvcaxeZe+Wr4zYxmcPn7x7pe8I
         xhKTIokRiGJ65TTveArp6CB3Af2n0HBFsGXfUwRg4sYUQRzaRbOqge+KVVPGAs3Dli6D
         syYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321502; x=1797926302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PxR+Y0iNEY45uBDbvNbh2iUBonyobs0kVe8BRtcCBS0=;
        b=1btJMNp9x3cwbK9C370nmNx3CRLCw9apr4A5LSWD63QQvg8QSXmNs78nJupa4Mc4R0
         6P62P9F6+T6Zjhb6Cf6sR2EVd9YviHpSnrVKrMWvxJmTYPPe7MG7ciDLfqO2RnS4mfWf
         Y0H0Ej7sy16DU1MKIlv0ZzPFV5+EWRE1YaaJEq1uF6HcSyD8yLXEbAlUzYVQLDau9JJi
         MmswWdKZ3dsgmMhfyWcf5p2CgzJxeMXOjlrHTh9vhruQ2Ora8+3w036Mxv4h6K/DZM92
         +oz2TmIXpQZAfjcCRwjAc94ApnKwUWcZdBxgpazic2CHVES6RFLemiQrg0XcjTi/MYPa
         hKEg==
X-Gm-Message-State: APuU4Z8Fi3/a+ilO2SSUslyDw7nTYUekAWyEsKYswcnqw5oFCw4w5059
	GD9VM49KlUImKQeXCw2yUIT4xy12hQKdgNtE1UajXUDBBhGg8o7ssTEm
X-Gm-Gg: AZFdTZfmCoAJ49MW0KWdQqvtLJeLmoJ5Vt/aLxRgsDXjqAvl+dRDMNxcWW2/XtzUVjx
	zVGhNEodk9/KBFmAvWDpJ5ty5XQjKlAcQOMgvu6SSz4p1JssQBsrcz8g370Q6a9Qh50DP4w4JgY
	Zq3roSVlQqgJXGFEZuIMzjFDCZxFYzUYRdLFwHr2E+uMZ9QSwPD5cGUjUM2npzNRWOkrRs/PYPd
	nnRAfNrSyNtY22BNtLf5/huhaTPSt/lTualIlirIIscLDLBrKaxnzbl4oyRk+3aj+k4cg2uu1YE
	s2JiQnlb8weEDuz/RhEn1UjhsnEIEQhK8+hmx9mYxfRPmoupswXTpEZE3PszqQJL/SXZdBiFyUV
	gYwMtJN7Y+gd8TehgFG07XZ7Wau5cQu70NPMkxDEp2ngJ0pzmfxk+x7UIxHwHd+hzKTMt1u5Aj0
	L2Drb5oLUjn0BzFXL50KqPGDZRPSNym9IUdlR/gg9aDE9sE0Iwtz+fK8GHPWfB5nodEyRfaSgtr
	D0eETKSD4qqtIEY/6hlOdu45CDAakNBQPQH7cFbaLHqvIyC2BJN3ZWx0V4SbBhzrLR/2jJzOu0h
	zf8Z1YH71TyqI3OePKHN69S0vfZ7EWCUqpRXOGQQ1P15fBvLdyQs9mYB
X-Received: by 2002:a05:600c:8b72:b0:4bc:8888:bee6 with SMTP id 5b1f17b1804b1-4bc88d50bb9mr124042795e9.30.1797321501493;
        Mon, 14 Dec 2026 23:58:21 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aebf83sm303044255e9.4.2026.12.14.23.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:58:21 -0800 (PST)
Message-ID: <7d5d9391-6685-4550-8c7f-3a6acd9a8b1d@gmail.com>
Date: Tue, 15 Dec 2026 08:58:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] mm/hugetlb: fix truncation of private mappings
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org, Chris Mason <mason@kernel.org>,
 David Carlier <devnexen@gmail.com>, Jin Huang <studyjinhuang@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261214-hugetlb_private_truncate-v1-0-15536421e57f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: i1w3x574x7e6sg6taspijqtjfa6418xo
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: DF15EC0007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797321503-760771
X-HE-Meta: U2FsdGVkX19GZmAbdq2dJtSw/pBHwwdT6jo01gLIE7xvbqLYCIgma8MCgJDioGx8wpj2ibet15KTcs85GA5W1IE7xFaMC+6ClbA8ffcizaiThIsp60ED6gHpw1nKYKJEopCOYagWJR5IQrTvC3BkmF2rh6OIaStlf+66mATPDbdSnsLWRRnL259pN7Z3mvvwcFh2yh9j7iajzNbp04QPQArpQjDiuvRA5dEp44lHEjqzTIK/ByVhWz2/ByOoO2RAU5bxXxjW5yrLlgCOBD4usVXaMIPpleaQlpLlDbirrDxps8QiKNNk7gYaQGK9tdPPGC5f8mt628x/pf8k3SDFGuBYPohBo3FRIPaaoW0KgGZc1WTndqK4VTlIjECoF8RpceHM4F2/eFGU6a/19UqHYRIrsSOWpRVun7q8W64HVyNUaTtD0NXF0U8JZYe4lyGzTd8JNsCNkp+GD/ZSWFKgwAwKPPBTveoCQNozVvNl5Qqarkn2TjVarMlDKsgF2hCaex0YCRLx7p3DDIo9xcVveqDC0avS7q0dNU/dn4s7G7NTJkdYD6Fr6EgJmnQh7kzRZJ4fZLxIXSJX+02FkmwkyhxGGZfbmoKyJDqCMFSz+qw2fo5hfnXt67xYLzwI5XMf3G0wG4jmEqg3dOlbmL99xwFC3+/mgYE40psbqMGdf3jQM9OP1PQgypWPy1RWkYC7l29xcJVYqPFg0FbCas/U3BSmbuxLUJiz/leBsUy+1ktw4YkaNt+lAh8n3j9mjCVweNG2mu1QSWYefA0BkxXqIat7IQmY/K9TvzbZAKrYD3hVY8UDh+Qt0mdzsZGwUIMMiqjnj282i61fzrKEXoLHIzVQYMXNUDo2hqW+BNKOXIb7ij18w1cc04uM2guwgBFhy7Jmqr6ngUPsvXXrGohK1XUxZyb1fi0SCJHaOJBs8wpP18hkLpbGPsmNqUrG/2Pt5XycF21e1iPoaqNRr2h
 5qohNWEk
 61dWSGrv8kfR4a05sRwaQlqKsg5yAU9tiCwW/gJJGwtv5hyJOlUYKoEDNP0oqKcqtzlAvp8vqViAPjfKy1ZZVp3ZcPG259jHSQAzKULbW3d6hAvYJt/5B94aA65bpBTdJOaXj5yLykc1r9ttGvPgFlwaPHNIX+gFwSe1U/X06uBh4UI3lbx5b5MATE9YDX8XATb1ik+Sm5pB6R0VigDEBVejy9nSvzw3CQl4CjRI5ftWyLvZCq+FIK1xCyAa41liMxOzgWohv9XkidyoTBsglY2/0YwH9H+KJCQuxL437cyiGLYEVkjMJ5l2luHpZ1eX3EyULKl72nDZ6ZgVSIYPC8WqqPrRjFngCTl9B7DtMm6lcDTebQIBjIch8JSXTp/SFSueCTMLwt80/gGhy4+pjvVbD7Iksbi5O0LL2ubv9Ya4FdRtpWOE24WKuKmhGXLjcKqUplUeX+coHnRw6LNu3uJUMWD8QKvjRv1epi42WzonWdxFE8oCaXMhQ4rfMle7Zfd61LIQdYtbtT4meGbhzxCdGOKydRMOxBqLOF6NrW589otG24i5wQecA7FuMf3D69E4X7whZJyQEmgyVhduwSKWNqLMXs0nuVYc15cT/9mTtZrRQA65jm+rNdwVIqhbQixKusYo1oK+TxD7zVHWvJaqRql2fqwNL6s8xUjBQaKcL6qXd8j9l7PV41hgrgd7bkn4GhA7B0Bv7/iQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 9:16 PM, David Hildenbrand (Arm) wrote:
> Hi,
> 
> truncating a hugetlb file can leave folios mapped beyond EOF in MAP_PRIVATE
> mappings: faults and UFFDIO_CONTINUE can race with truncation and map
> folios after truncation unmapped the range, and truncation can skip
> private VMAs if their VMA lock is contended. Further, faults and
> UFFDIO_CONTINUE map page cache folios beyond EOF that fallocate() left
> behind.
> 
> Let's fix it by serializing faults in private mappings with truncation
> through the invalidate lock that we recently enabled for hugetlb, no
> longer skipping private VMAs, and by checking EOF for page cache folios.
> 
> This is reworked patch #21 and #22 from my "mm/hugetlb: various fixes (2)"
> series [1], which I dropped from v3 to rework them based on the
> invalidate lock.
> 
> This series supersedes Jin's "hugetlbfs: unmap private CoW copies that
> race with truncation" [2], which unmapped the range a second time after
> removing the page cache folios. With my proposed changes, we don't need the
> second unmap.
> 
> After staring at the whole thing for way too long, I threw AI review and
> tests at it, but I am sure something is still off. This stuff is just too
> complicated ...
> 
> I don't think we want to CC stable any of these.
> 
> [1] https://lore.kernel.org/r/20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org
> [2] https://lore.kernel.org/r/20261208144146.611017-1-studyjinhuang@gmail.com
> 
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

