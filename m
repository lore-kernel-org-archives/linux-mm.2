Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD4DF606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 23:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fZQ2FFZQ
Received: by kanga.kvack.org (Postfix)
	id 5CB6E6B00EF; Wed,  2 Dec 2026 18:16:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5552A6B05B1; Wed,  2 Dec 2026 18:16:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41C6F6B05B2; Wed,  2 Dec 2026 18:16:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id F3DA06B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:16:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8B2D51C3D0A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:16:41 +0000 (UTC)
X-FDA: 85500604602.26.7E6916C
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	by imf07.hostedemail.com (Postfix) with ESMTP id A1FB040005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:16:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=fZQ2FFZQ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796253399;
	b=H671kBpdiG+Y8T1tNCTMovhnQyZrBGJY4RuZF+EuxDaTdEj32YxZIZIPpaY3XiPhixQoj1
	MuI+MLxviO6ZVRFRd2LKrnJgeCdaFnGA8oL/NKM7TC4VhkcQRIX7H4v3i5Gq/UU0LVGcRV
	YwIXOJJ3/OZu+PKv3baYq1zGagEGU24=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796253399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rngIvyN+qlKW95l88oKJSlpFNffMJnDXB7/q8EV5yCk=;
	b=8m/FboZuTXVigxYoRBohudGiX55oWOMjxW7aRP84B63/X2u+ZkkftFZlQWMhEO3Rbg4Nac
	oqXG1nnvFgSpyglu4IKcjKR0FmZtEacY0B2Q6ZQUkQUpVJw1HINab4Z5csDztvZhmlpWe1
	+iuOKhx+61n67GEFFKh6QynE4y5mvAU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=fZQ2FFZQ;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67df3b1ca06so15321966d50.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 15:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796253399; x=1796858199; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rngIvyN+qlKW95l88oKJSlpFNffMJnDXB7/q8EV5yCk=;
        b=fZQ2FFZQOHvpFEULDfi9/l5t7LP4Dl/rYx3Epr7jpdVzGLCrWRvMGOc+aMFNqlilJ2
         bQw2jrawEKU92LTbpVMOBQBn5ad5c5uHKDU+erz0z/TU1XFD9cqEa9ao/N5Q/dytjE+D
         +qbo8hyIUWIYynO6WFrs87p0rkq0fvCHybguE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253399; x=1796858199;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rngIvyN+qlKW95l88oKJSlpFNffMJnDXB7/q8EV5yCk=;
        b=NzW9yAJzM2zxqcf46o7xGGLZgku5BUqsa1DFDcYrV0jx92Xth0JMMlLoQMo+U36AAE
         pfqexGAANjluZXEcnKqoihovS1bJZf60VBoKFOjymQWctKRui578vxc85N6rJ/qCSc9n
         LLn9u0ao1xwpl6+G2bbZ3HqOQj7V27Mal0fA+crKQJ9Uqq/UVccVwuyt79iKh/eS5+FV
         d5W3cKDqSM/FrXIlkz7kz3CdgLRuZM1ZiqlC0FLGroVZwP5olNBVDUguqKdPC9GgeKHD
         A0vlwMNikB9uqKtLK/jjNwQpkGlsyR/Jx2t08YqlE34+tAOY5QH6u5idonhq8iK3yV0q
         A3Hg==
X-Forwarded-Encrypted: i=1; AL+hErEiWmaQS7QqY/T+RsHCZfzV4OrijsJF3XvwKbL8QCjvB86cd9vaTtKod6JcGbh8nEVa6Ee+CNWztw==@kvack.org
X-Gm-Message-State: APuU4Z+s94Gd4wcL6zSfrOAbGdD7n4CwS1uzFL0wowsq/6FuXWqM4L65
	EYdUMjcfLtX3LuW2ml1tm+f8Toe0J5grmRyvBIop4gBejuio3Q9FC/H2/HWH+4fLpEs=
X-Gm-Gg: AZFdTZdrNm/LYhMqr4a0NkVEzu8CppOfPS8dOG+19zBTuTDvSw4q431VIsOoBIVIGr+
	hrGRhXnCg67k+BP0n/ZCKDpRVQVJBAWf6/Q68TKmaVmI4Pr6G2qlk82r3QBirCajVmITKMkpVUG
	cO9Q4YX9zghCsTZ95U/NQT9d7lTygYxb6EfrFuJYRs5XOH0q2UEIhTLVWTnPuzqoy8AokyDg/03
	O++CpIsR3yJHTl/76nMmYtXG0u8CyHnwgwdhTeZ55u/MtSJbu5W5LrR1ZVMNJfs1zp47QI+LZey
	p0LX9o7a6HCt8DpToI4cg1KZBJU0KO3FXFztpfR5jZzW+i2L3o2OPghhuShsZCZazgkjw04eLdp
	zZDftUhdK/YX+nvah1Ot8I8aC38Ht0vNpoDz/N7DqcaPZOfyKdOdsovNXNweI8EF0Ljfjs1PEx6
	g/0xiyK7qkzTuEhLdo75NIDcsN492AooZgaBtV4QlUusvJOwTK/4cXiyOmWzF2C22jqwI2Ph5nV
	tPDZiAgr6cZWTzDiGvKJYavXpgVMxYEWkSlc0syrsj80q5gcHjYdTpodESvM2+EPemJOxCwV5fX
	St3ZzjbUwbNLKJFgQyqmSZ/GJXEWEi/8LxAYu7SLwOh5qkXTuKbHYpZPTwx6Csrg9VL2b3/+kJr
	Cn0VFKrkuyZjqxl3WpuPv9Ook0exqQJzGmjQovNE9n7jIyF3RhAqEd8Himm/YbNmFydtL+mzUA5
	lK7hpmJQT5LeKgWGvUe5isSp9DNF/aur6ub05Xh/QxlNHiKEtxrqw3+l+RsLakdndlS+L+ps5c+
	2RZCrkafXGwZGLPpSBiMts=
X-Received: by 2002:a05:690e:43c3:b0:679:985a:3fc3 with SMTP id 956f58d0204a3-67df44829edmr12349063d50.85.1796253398742;
        Wed, 02 Dec 2026 15:16:38 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b7502sm18961596d50.20.2026.12.02.15.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:16:37 -0800 (PST)
Date: Wed, 02 Dec 2026 15:16:35 -0800
From: Chris Down <chris@chrisdown.name>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, Chris Mason <mason@kernel.org>,
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
Subject: Re: [PATCH 1/2] mm/userfaultfd: account memory allocated for unmap
	events
In-Reply-To: <20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org>
References: <20261129-fixes-uffd-fork-acct-v1-0-f39cc449d92c@kernel.org>
	<20261129-fixes-uffd-fork-acct-v1-1-f39cc449d92c@kernel.org>
Message-ID: <axCm0wXyMbYOTHys@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: A1FB040005
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: sbfhq8yxb9uhmw5k1id4wbr196ojakh1
X-HE-Tag: 1796253399-14731
X-HE-Meta: U2FsdGVkX1+jIClhzLvBtLNxFTPvrHE1xkfCbIo0dlSeZCH0QgKjDKs2+vJmGwAdh8HuvDwSaB5eAmZu1Obqmf39MH133NH/dDuxFCUP0F3Q0nyKBUtjLXPRtok8TDozfasKZ3ityAf+/yYJP4cSK3XrWWzrfoOnbHKm+l5VOHh2dp5rFSc+KrC8/w6pau1TUU2SvGcfQcZz4ErizOoal4Yulb7F4A7FE50uPV5nuVEynsZPh7ich60T0z8UhLfY9GC1lZTSgSFGdCux/CvCQRV7KnuQxJe5ol7zDeZTRO5DzfBeCLt0WW2YyeOiDZ63ZvEg0e4HWH1fQRUOCqQAWIJ6/U3qJmsLuR2H5ygT8e6DHzqf/0dSZvsZjvWDOuUVg/77Vt1bwvSbC6ausAtP9iN9mvLqq8hJp+nYD73DEoNu7rahV82JsE8v4FPp1/gSNd6yrA65lUKS3eC8PvfJBULtC5R+q112hCYLZmyEf18fbmhHlLxuv08g1/MeiSQTVebAj7eAZTl0SIq90+E1k0+eF12uM7cwSAEXhBffxba/LJwbjz8cpdDP5livz8Jm/WOtBilcAswbAXCGaWnrciXviZr7ngSwNDYKsIElQHI+82iJC/WMH30tN+16jj5yReM/RInhGGg9O4PqQqxZwGJm2/U3XFs2xQhrPaRVS38pMfmjc1F9neCc+Og7xn3UI2JtLe6EvPlbX+Nq9cipnIBE7FLETJ/RoCeM/CaNMqRbP8CD36cTuNkR5/SL0GP85qSnHvL6CM/0wL5ICjfX3Hj6gBqp9afJrdN5RHHpRJJWbqcF+QGAb8paPtnU2qzYl9sDjC5+4jPRyGQCtgA5R9FSGT9OGR996YqQegCpGuNOIxbwgTbGweWnXPxC7v9dDYj+TAvBFD3N7cuY3ELI69Wa3LQJiXBP1+QU2Vq9jJKvge4hXw/ClFlU/ot+7qdA+O7HbjxgPYRKIp/ZYhw
 +HF4QG9G
 OTwrhFz3wpu9L1GaaNszqvfMo3Ricb2479J5OpyUerr1I8c387JAqDDALyAXXTKD5p3NTobCxM8i2Np1zeK6Al8QiO53Jf1aT7amw2dpx3yenMgQkT4IO/6p/Fucrkl9ouu57vly/+qjbcNOtLiojOru1x9JARgUuB9r02pX7KY7gnKu7bYEIsNKQiGhUSM6paLTeTsCNTCi+d5kBbP8YBrHHrrdUvEiOiiAOFoM6u6PKmQKXHDtPKRZAsWX1YjCMIQOtulKkJpKT/Se2qGNlXz5AwEBHQ4FtAi9+ZuZUCWXAyxpO5Vs6LDZdSfhhOeU166Fzsroz/lrffAdCN1/x2ahgnrzClxnhE7RBDFpBT3aJQSYV42m/PfmVP7on2vSS7b9gbNcKi4buxLfQ7ra/MFrUFx+CkVYXC2jPpOCyoneQ1dWufeZHG00jZBGJT3khVyPR7xmfRlQa0hRLz0t/B9rTUjqi3lnMWLW7Si19DVAoVD3zctfRTQ9GavsybOaxdgpeWgDaqleBTnCmjvlgAALAhW74fG4bBS2ROPDICC3RvCN79rlppgZB9EMgzGrB8AchuHBXmnR15uQKESHSDugFG50W5mGJeRuOneQi4irRNUHYffNGxE8xNT9M5rHt7lWvsjXI1tp1uWB2Gg5I5SxMuiv4lHqtllx0BxCdy26n/xL/eKHbKfygsXElkQyj1fD5gbjZqW+4qLg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks, I've confirmed that with munmap()s blocked on unread unmap events,
the unmap contexts were not charged to the memcg before this patch and are
charged with it.

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

