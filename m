Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 586F6606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ofhjFJl5
Received: by kanga.kvack.org (Postfix)
	id 838186B05E1; Wed,  9 Dec 2026 20:06:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8109A6B05E3; Wed,  9 Dec 2026 20:06:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6FE6C6B05E4; Wed,  9 Dec 2026 20:06:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 43D8C6B05E1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:06:51 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7F660C03B8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:06:50 +0000 (UTC)
X-FDA: 85526283780.30.12FC12F
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9691980016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ofhjFJl5;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796864808;
	b=7aGEVrY4/1wPuR3jSGD30wjumMvrWw7sSHPiIYK/tcckg3tnBWQkpBEiY+Cj2lK7fsfWoz
	n/M5eb7ewR/UE+hLyjkhcuXRbAVC+VpHnYXsRZzMre6v/k0WV8GuW9GJMTHBe2qLup27qo
	qscbq4NrjagtCkSuEgjhRgwBaAPtq5E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796864808;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=Fb0Do4c2D4NhozptvwEVMxNaw2mWcHqAtFldoJoH/FWJBIq9VSLZFni7AQlmWwUVEHLoK1
	YnTZKVvCzexslqcv15nt1CdjxigNe2uvnoAUXPuJuJYNBeCxGRWiGzQySCwlUejFFlFmNv
	gsBm1JBFBXRlh7uSeHSIZSUnh8K7Vpg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ofhjFJl5;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf02.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.51 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67be1e468a8so1198133d50.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=ofhjFJl5hu4OA5m4Ta87co6dcmj5yoBmDewlMNwh3QhpjDF5CWzCKPxrlRk8cfxLsg
         dbIOtd1DvijYbK8P6ed/J+eN7KXNTISwfGznYRFA9/bZ1LYvI1IbycZ5yqMaZOKPqMiV
         YA2JAkb5LPJhJpl+ziKVDKnDIrvRkH4UjtQ4s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=v9HZJ+1KamZ4CG0HeKrVjuPdhkNZpOu112etKslJ3yf23b8jcwa3GXbGA0Ih7tQEJT
         vIH0vOqxH6bkeE0iboyukDWb4MsLFBlVTFUInzp20mFE75mvsaPGj6d4SgcTve0uTzOe
         DgJTnPfDL6/56BBc5PWAKbaHb0BekAcVI1P3WlMqtmCzmZtpkxDCgULRrmg6RzpfE4MM
         AcfPTgjOf0gibx6z5KnQf0849ZjKeWOD8yDKd6yRqsKbwBTOdBswrmnbCHaYvYIwpINX
         SMjiVRPuO7tKDzeE5FMHPlbJvpk1XgbFNHYuHlkckGbwLxq/EjVJygR9qQoVrn5hBdV4
         QQ6g==
X-Forwarded-Encrypted: i=1; AL+hErFO1uUwCKQrQzINqdEvA6SxWrqQ63+Gxs1+e3T9GjfmkDD4T/L3N1pGtWQe4F0W+Z9jWKodvreJbg==@kvack.org
X-Gm-Message-State: APuU4Z89R4Y8PdblYja5e/1zRadBRlcihQD/SsjiVa85JzFgOg7z/RAf
	dhfxmbwKGuxWeYd23EUUzayoKKpgq5cZdoL7dhGp+KCd1ODjpsg5+PMtKpYaq6pCcPg=
X-Gm-Gg: AZFdTZdLzXVZMVBOM/XKGluhSSmI2hXnZXXOhOf4MvcEHR0UPSJuNg7LWFbyr2scT0y
	ae6DyJjiArt9UGds6hubCW9+yxbT8xvnEP3CtbVI42hjhMnaIYYVx9AzKyKEu8R41X0U+OZoH6Z
	5qXcHpAQtwMIgj+EbvD0pyQpdQaJuWVuYhnSArVifMN0FxKi28awwK6YygnKHRx8zYSR1PPjSxK
	5llO1Cc/5VPu6Ik1KHA7bzgd9QPkDnZ6JPeCKKDCd2nq4/thwMg5mIZmbjGYeoLg+40joNEIXQR
	akc8y280oliLB8IZoSY/zXwPGFG0O6e2EJRhhVi81mX/HQDBfm2KXCfzAJD7QO11+bsBeL7+q4o
	RQJt48iqpZIy03JzGw3QNEMl4AdZLxbtUyK1FFl71uVzE4Ig++waosPb+NeBh+/HlS8xIywnC8J
	pUN5VmIM+ORUmYCGEepiouxG9w2MGE6eVHLrxwoqRPmwFzVVeG49iHBX3PWqVKXO3s5DLKYms4I
	fewfYnXc+NDeqC0SnE0mXeGSRfSCfCUWSlEDJUFc8zvfT1a/wQKLHrxp77oIOp3Ytb2ERs1UIni
	psxBfQuC22rxsgC+ShKaPJ647iO102Eedde5/GIJ8eFwDspA+YLZ+T4FK1FnJi2PzyhJEeowoaw
	mQZYKSJiANNkwsPXYNHoMjwTYxfltKyNZREFasabn117vWmi6XxZuKT7rYBPXW9aBBDrKYFBE19
	Ge6DAZNobk/Oz4iYFbVU+dP5yONbl1XhHpZJiPV5k7JKvoDOy7DmBAEiOARE0tF1Dj7FtHkvSxC
	I1ZwqTgjNhpcbysoQl6H7xNqUoXu3cNxUpWgiCg
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: jzhqonsqcqni1cn1padkx39pnt6momyi
X-Rspamd-Queue-Id: 9691980016
X-HE-Tag: 1796864808-216452
X-HE-Meta: U2FsdGVkX1+UQDKIW1Z5MK55jW31/zGsM3K7oXL6oG4TiX9OX3qAiSXW0EPIHZOeFgSHrzY9RYt2d1UJUvV2R39cI3R5kycWo4MmpkQdH4UbFE0NPOqNXDkhZIJHykjQBCR2PXf/XA0XEnOVnJ9hTQhnH89aM2bENLYhdPM02FjZlB3cSshAtJ3WCGRGQ5P9fRTdWEIw6NGgil7u/iXBvRkv9zsh2ASwQidIv1JaGRmSIEkexhJ/u+PxVY5nnNCA607wyR8Sxgxm0gTQTm5QcQIsEVbnngn4jXl5xb9Vqtuox74dc80Ctpa1/y0lIYueEwV3gnSF9AZpCOOU3TB9jNIogFK4cIq3SnNVcJ9RWzD82SfMCJp0lWUy0+G+y34AWL6xd5zCX8eU1K8c38KaqD/MHVI8F9jX5TltQjwkmMndMOLicevaRYhyQQfIAwWhV/Fd2ddR9DF3VYiLspcD87Czm5YL6drynUxKH0OZv+lZbJpwO38yDDQPVerZpzYQrhBSnbJ6GTFW8WQk+fEuiXCXtRHgPQWKjObBqko7013NzeRAMtkxm/RmMdq+od0DW4IugVsRTuJEHhXdOIyaebqXhLfLRgdZHGJgbuFEtemWKyNWG7YkrAqUxVRixynVxK+ud3QZdio4NpHoMXDVWBwVzjLVvL+DOW1XxFJlShFKLjFzdLAjZVhHzKoL9+NKlDvaGFqLEgHtrBHaFAuT/vk5yoaEzrywXXhcx3VzF5P0m/WSM8nNmgal2lvc5z++IcbgOfQhWuh8D/KdS77idqFEpN/nRD4MRz02krkES/ldQPwi2V7KaXCXIHULTOrt22lgGjMnnN5IhY7kFp5wsBO1djzDQP/t2c21zqNBr1n8q5IlVeV+DfDlS3K5xd3f2yVZz8f18B5JkJsidXDIkzDQNBnWypNcEVXBEUR6WY5mN+Anspg2xPpwiOGmVBzvSZHl6x3EAWxU83ORKWO
 s3zDPRhC
 wRqiYclMYpbIxzmas/O0Y9u9aD6Urz1vkxsQa0iZ8fE8vtsQJhLCHryxYoVaobbTMInUBXticnz19h3BDPb6VwCOWJNQlNhLfL2syyeHrFsLsvKRiPykb1BJkPlVqwapHwr3wOZWLg7hbuDqQVWdFDsA1r78E+YEwBDAcxHTZenjeyz/ISRu8Je7w0x53dHYS7RMd/C1nrCNCu54QBxPzVrqO2TclzrNcBnZv4JfM8MgnzbeRVOR/IfcrC9SHbpyi3ZuRr7Ron1b4moCok2jgFjXQkT2fy9Baucy0uTOj1Cmi9IIM6gz0JnrWiFpt384LrHhg6UfS7TPH/KdDu3glXSzo8KsTIKCJNlacxcI6jzwkOg9sZfsl6IMJgERq1Qe+sTtZjzVHjj0IVmMWj+bv4e0PG1LK+4XmO1BYFEnjqJquY3bVrRlhPx8L7HyoRdk4HJA6nU/YmDSQSxwJkTFJ1YcCX7j75jzAuC/93ZT1bcDhgWrJEjL68LKGx6tM74/5B0pqFrXMZGfbx+fnUYdDpvO/glivFFTrR8J4cqr8q3EcQ+tj6cY28Qa/HgdzmNsOz6R8srWeDVXAO8HkVnmmhovBFFIeXUXMlew32ELN3CX+gdUm4sIU6KlNl56wHZMcEzhHjLPE/StA4+zRrwZFC5JeZQxe5u+qTePBQzJtP6aeIvl7gCkzBfilPdMnm/iHAtxjeC9MBVVpO/sjWF5P0+SCZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris

