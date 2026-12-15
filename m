Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C8DF606A684
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=d6Gasrlj
Received: by kanga.kvack.org (Postfix)
	id 50D2D6B00EF; Tue, 15 Dec 2026 16:49:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E5046B05B2; Tue, 15 Dec 2026 16:49:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FB206B05B3; Tue, 15 Dec 2026 16:49:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0E3DF6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:49:21 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 84A7B1607C4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:49:20 +0000 (UTC)
X-FDA: 85547558880.27.51BAB9C
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf01.hostedemail.com (Postfix) with ESMTP id 9464740009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:49:18 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=d6Gasrlj;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371358;
	b=Y099yGh2+h8vKITT2W/bg6VjqYrhymEdX3agJ+AlItjIuMRgvj9cHCDszDfOIXgjTV3JzJ
	jCweyj+AofpyWB7GyJIXQqqlMwsgl2GWJFi5vvzgeAjOIKXlOol3RsdoLz3vE71/WSwHku
	tptQkDYQQ07rHVIJGZIpYBv12AxY9Sw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371358;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
	b=nDxnbAVmzjUpP7AZ9GlIeN2JHnnNDP717eRkavRz0AkDrPQH40nGUSKqZw/0ZC+2ByEmtZ
	A3Ca1qkL/hABU+sikQ2Nh0u8PTZXYZzGQrlvb2ohnAvs3ffFt5u1uyHMzEsYzq0pmIoDPS
	BqW8WYW2IARdzrNnerhTx3/e//XDgqw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=d6Gasrlj;
	dmarc=none;
	spf=pass (imf01.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f2f2edb19so115972885a.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797371358; x=1797976158; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
        b=d6GasrljiwEsaBCnNyKT9KTt4Kdzhg8BF3fLpOtoqAG635kRYwqOcwWGGu/Pgfwvks
         RRznnJD1eP9LQTcgzcN5H77ejbl0VcbVrIOOIhRKiyT0tWKUnKfHUL7aDXmPpvgOGx0A
         X5P4agi5/iOIL3XRi02ULG1jg4/CvinDqjyXQRl7OQ4VlmjF/pP924JqCUd8pEzqiE1v
         kg7EMNdYb3qpuwgPHJJnubsjOhhbw7lTEIF8EEHlUVKApU+/4cQfdS+324a61E4CijeH
         m8d0OEagbmmVBD19IkZ7owAAXtO7e3GuN20uX0NAda7HYywlMyLS4hQhjZu/gQp2glrj
         BEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371358; x=1797976158;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQWBNqnxD2kvXmdQkvZ2ZgynBD9ukKc0xQBXk8PVrNE=;
        b=1AptQW/VEuffAN5iAye/Y/Z4EWqe57ssy/QxueXhDUFIYDYrc5a4ZNtXFMFaXLj8ka
         F+yvyX8oXq5hwA1y6Ejh2wwLjN2JkeNB8LRumhnnxvfcjKhmZpvuCAQzekkpk2qurtMU
         0LbUJiEegcSe3FQ5LinE9Uc+OyScu8PeqPEVRsqPGQjEYDs9xZOqf5fm5mIJ2d1vTNiF
         CkL7fqLaAowxab+ZTHL3MWLfXqSwMmJ9gWBCBv3V5wo0ICqg3V/sXasyuF1/LkpS4/5+
         nf70k+1vVPsXEG/Gf2oAfHZl+W3OzmR11moe4bZJbGkydsItWlqDomjMWR2mLqDkLhfc
         2XEQ==
X-Forwarded-Encrypted: i=1; AL+hErFPx3Ps7ZLRjoqZw87GNSDTiNvuDH3XgFlmasvB6SHnNrWc1k1q9G6TgIVfCTYqMhJQd7ils5W8mQ==@kvack.org
X-Gm-Message-State: AB4q+uGmcGe+cjLTQow6oxlDKt3H0voegQGojOC36PQS5xjdEOKDBPBH
	MkvsLAkbqeWGcWgq40BNHqC1GzBzUKhV6vHLDufR625o6FNpbYz59yiu+stml7kjyM4=
X-Gm-Gg: AZFdTZdoxXdfBlBY8iJE78SJxw7jwyTQMo6RAAnQWLWD/pYhSTzwnP6Zs2E3KJvhskr
	7YT6o6gifWSYxFfVg+GHddWpQa5M2fwjKqnbylsrkiqSG0Q0X8/TMBdYbdNp5NgAomLLDvkwLjD
	mZ+Dej2dBcoU/N0RXwxr476n9PTgZQkc0j0GIKwbuWnmcVMUIB5580twojWzLGsdsU6e0scyl0a
	M0Z2FjkHQTYUPishtQK6zTdKQOYNRwIFduQ4bJPi2CTr6OfZ+MUgBPKUntp02QGbqYwE0eFFwJ1
	QiYZqIgwPDsTVeRznpC4XLGYeAdq6iJCzykIvBtOx5LaJtlTc32RVh9aBCSBnGaJS8QuxTtWvdS
	gphfDsoPy4sU2kOEXuGtGlbj/BHHJbBW7SKl86q2Uto8o4gwQSjgPtykgcOs4JgJu+S32kpm/5L
	nF3HI8yF9Dy2WqrjmNPPCTqsSioCiGc1pU08rRA3+pLX/i50aeClGXERBgfGhpoxmlSIBH+76PN
	WRtklB6NroZRa7VeEQni4+FXgXYoQTljqaP1pk235/oA0sT4ByOJ9c1PmQtAt+l6gRmPlzA3mO9
	RSZJ1pXGb1AxV5Mbk9pBzwSoY8s1a478ubP8OdO8uNZ6gZa0tAlLrVRCmLSRgFyjYYBzE/JD7T1
	n1Bm/7K8=
X-Received: by 2002:a05:620a:25cd:b0:947:b201:fabb with SMTP id af79cd13be357-94d49343fe9mr94487785a.58.1797371357494;
        Tue, 15 Dec 2026 13:49:17 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554c0dsm42034385a.20.2026.12.15.13.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:49:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/mprotect: do not add error to page count on
 page table alloc failure
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-2-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 16:49:16 -0500
Message-Id: <179737135641.1830275.10699053583235927448.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: 9464740009
X-Stat-Signature: 15kbpnmy37yje4ttafibunbmuca5at6c
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797371358-761638
X-HE-Meta: U2FsdGVkX18BzQmc8c1rI3HpBhUrP222NBr4yxKAyT3mUHy9agO1Wla/oxNUV2Hrjel6YatKp+MhzX3amTBaPxlsgdx7deAe6fsLOxaeg5uohPS8F95og9F3j7Ip5oG4qtWx5hHs1C5InK7u3D2pqYR7nuHnZhyccJ2gHXvb8chi9PCkRAO7XF/rH7y/UxOAj7abIpZoqjlYk1uUfU8fpCKuqDfI7VOX0S7RqRClIrWVjFs6nm0lA2Dlk6mFR/+9HH8swVCIp8zM9HVITD+VpKoWpqnwTL7lSVbZkKjd6jOB4/IsPB1Gb8MD5BVcV1A2z3K9L1nvs2l8fz2Keq6v4D0h4PCRk1oBeGdnLH7y4cN9dO3ztKD57YNf1ad/Rd0+UxOpfgNplnpD2UBtmaYdvj6aGHwvZm0ORmQN/Fg9W1UEuco0aaflOuNO7Atm59d0g/7glDveJZUduXWN5dRFBIiZ+qI2WQLiIN2umnBoXPmNypvKiDonu7tEuzfSvza6UrXa0GRVYteUvCddxNrN31BHAfVgYpakH2Dt9+JqRme19W4FJh0gW8tAb+h+7eeuKP3GRiu82il6Clfx/F+EA8EWijT2ajtE7HS7QmqHYb1WfNzc3b898RZh0vnsWzoyY97zeP5ApWM7+EJ5S0eG2TtMA9OP1M2JfWumjHIsCIXTuo3di0uhPTyATEK7LCF5sNWcrmkpQM/g90I3qAHfHZHrck9/Axs6hgeKvdE55AhMTRSpuA1vC9m1ccKa/Q61j0ll9qf5yqNKFMgyZQ6Qr4ctAHd9GJXUdUPUy7fYcdDitTo478LhJ4MxE/jEiSrpoNy+ahjlgtwq/CqDsMNhf36e6pBhYYqu3t7QwnpRKDHJ6llgl4wcgxyMOWLJgDn0BzTKzXp6h1lgeTt+esoCzGGIiG2wrNrBLQcwiO7mbY+HJDk/7jy7Bxtzy03/Q2pHHJ+r0LBUP/YjdLiB/vF
 DDK0iZCs
 pLU6uFmTvXls9E61U0/jgU22Ii+e8EWEtGL/yKvnzRkk1m//Sg2jICKRKD8Vwl/BuPWc7RcJP9onxpc1HgDD8zgXrqXcX/GS4a3InSYsFIX5lQ27TH0XNGckPUCLrT/9H3Neq0gdNo4/FYXKX5D5ZCprvcEMEWJ8Goq58BznJ/l79DWHFDSWaAioBwI644FI/hfWFhe372m+Yqr47onXecDtb5SXW6XYP9oeR7iEbTv5lN0mUjbJkFs/s11Woal4pX55wkjeGWih9kvmnJA87BVe5rJw1yY/t/0Ul+QAQeykwGNzBrT0/c+f0jHHX0jxoT0DDWkygCW8TS+jO2XEIdXxNF2fLVDBglMCsRKvIIp+aDONbH+ppVvWlymJKENDE0aQCxCV+2tPKjMv0i8aSMgV6ENPPX8Gq2Je18kPeGHdK7uTqPwPEg1qzOHDTwKFXe0Q/AaVnP79H6Jo9kRLQ3oI8pzNtvIR+tCD8GSEWzL7brS5O/n91QNaZk1m97a4UQAck2siN/NY2MigrpX4R2iuy+PJnTONLQkWRtCKYDuq0DqBUWBVsUE8faXMgslFfXdkXjXa4McING8DjbuUJtPrNwg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Since commit d1751118c886 ("mm/uffd: detect pgtable allocation failures"),
> change_pmd_range(), change_pud_range() and change_p4d_range() can return
> -ENOMEM if a page table allocation fails when populating uffd-wp markers.
> 
> However their callers add the returned value to the running page count and
> continue the walk.
> 
> This means that the error is either reported to userspace as a bogus error
> code or, if enough pages were otherwise updated for the sum to be
> non-negative, not reported at all, leaving part of the range without
> uffd-wp markers on apparent success.
> 
> Fix this by checking for an error at each level and propagating it.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: d1751118c886 ("mm/uffd: detect pgtable allocation failures")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

