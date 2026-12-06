Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06153606A335
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=q9KUG9zB
Received: by kanga.kvack.org (Postfix)
	id 050D46B00EF; Sun,  6 Dec 2026 16:35:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0014C6B05B1; Sun,  6 Dec 2026 16:35:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E81086B05B2; Sun,  6 Dec 2026 16:35:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BE7A86B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:35:11 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D1A141A012A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:10 +0000 (UTC)
X-FDA: 85514863980.01.2EE7EBC
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	by imf09.hostedemail.com (Postfix) with ESMTP id DEC3B140003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:08 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=q9KUG9zB;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.133 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796592909;
	b=w+MwOddMhlhUpXQJU5ho/YgbWcfoJ38UWb7Jm8mUK69wOIH8LbuccAQLGq4gKee9rx+DGz
	TWheAqY447bhRtlq/Ptn4oi9jmM8D8a2ZTrxUAFV7wsnDK5bLeSE0mxTABI17MUoTA08Va
	WZa9Zy7JxUqV6WsImJP4/092VYbOiJY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796592909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
	b=N47d94U615jicYMGiQKbejfrD8wumVRoOSnx1eFy0fHgXtgA0pwNX4Cgcib7bJ9N/JhDDS
	7jvvCYJs7ihdmP6VxKBDIk0Jl+hbOm0dTfwnBR8FCQXqZAGlKGFAjgddmQ54P9yYm0w/2e
	HG8nurnXRnei5ZJNS3Pd2xgtqGZludM=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=q9KUG9zB;
	spf=pass (imf09.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.133 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b4c97d6130so6699147b3.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 13:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592908; x=1797197708; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
        b=q9KUG9zBwK6oNiHvEYWD0highwmALL27yK12DX3SQ+jODuyn0MNGigUpjkeLDyStOH
         x2H7cDSvH/zA8ICrs28CVs9CPrNEYUqX2d9icv2gtwhJdzAJs3RbbF9ULBxpxjDgFKk9
         FVtgoKdd0oyGq+5Ug6K2rlQgdGMampw35B9L4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592908; x=1797197708;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
        b=IpxlyagYZr7AIxk3Ro14p9j7wpNcwJqGG+/GCj0Fvg8+Oy7t9j+pDXatOi9h0L/F02
         jIdWETNsoCVThrpXRY8YQu4URRXbNOmqYqXBU9LH5RTbbQ9+83eSSdUdiie/MQ3WZu2X
         YNpLBNzT7sN1kzw/yhUeMhHKyEkhgrd5ykP1H1A1aBSOSQnUyZXYCYl8XLCtIz/TrlFb
         oNpJSEyIATqQTma0AHDIBC7i33Qw10Dfuaq1MnsepALXfhjOFW/X3dnCwNsHmKUn33/B
         2IT2BAWIMiqkxyQZ6ccRqN7H9XxDwvE8in5XqIKZDPmbGz7oNh14WQA8FMBEgknHNieK
         GPFQ==
X-Forwarded-Encrypted: i=1; AL+hErG7aDrGZmX21WCoo0OLVjafGhCKbgjCidX9dnskSdso3Pzr8flRLuZo0VNQeNaWmVlU6cS5DXyuhA==@kvack.org
X-Gm-Message-State: AB4q+uEXANc+C42cL44J+xfh4GUs1n6WplpBNPsfbz3uUlYQSKan9HJ2
	ZwtgiR7v16cfP1EFgueM8kJM7w7+RO5Hoed173kHdccnjjuEWojmFlQ+TGeCr65wFT8=
X-Gm-Gg: AZFdTZcClgNkV7/wNQJ3LIE0+yrG++jJtPtuF8sCgrWEygk7rGvPLxCqPtKv40GJHFU
	daT8zRGnb7HOiaD+BhM9YuaEq3NF0djgItLBU3REePopMrMWrPR/jBVz8CS7tCRjIzaVa9RwcUa
	UB4Cfh99+Xk0pPmiVKZqoIafqB8KaJgPdirwJVM1qii4mPXLZTSZKU1mlGD/hb0OuEHFAPpGf3k
	salQzQQPs3QWlkM3P2dCsTcZyQg/ODLK7y6XfxAlvPOcf6nd77Ynl5B1spF61wCmBIrK/b8/1tW
	HuBpyVlv8nHIWpgkMTO8tT8NcCaaIQBYUiRl4cPHT7hJ0fRPriRw/DEgzhpSvHXiYknrkvWdcBb
	LZoPrMAHthcjy7DBvppG8WJFhfdU4bFk6JJkhkW7eW8WWvoVIIQgJHb/dMTjAm/YsgeVI+4F2Up
	HaE83mMwZTg+u1O2nR1rWYk8V9FAssByM/NiWWNTmDM3gcFXJ3saytasEITfzjAdW7Yk1m5QtSV
	GmYO/nRvgLFroqDiHDnCYN2peumGG8o6sXcKSzW8NnoxfdVJbuJN/MtH6dlt31araYsyhQvMj8C
	qUGwymeoAmVOyS7aDYkQoG+yHYpRAus7P6kAsUA2yWlt06jyPXXpSvVYiWJk+ZmL5SAUY1yCf2U
	k8zHgIio+kG3Go2bo1g9YN6iNO19MxypWdp2kb95T8ocE/4YjIYR4/oxwY/fSQmNiBMUSCISRkE
	5XIRJa5Yyctg/FQ4jyOy35DgGGsB/VCAsRLWjrWemyzbNZLohuwypxZi2yqV9hxsjX4LI5ku0Qd
	gkAs3TePv2bhUw8e1hQgB8=
X-Received: by 2002:a05:690c:c:b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b660dc6a7fmr27520487b3.63.1796592907679;
        Sun, 06 Dec 2026 13:35:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f6990b16sm21009807b3.35.2026.12.06.13.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:06 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:03 -0800
Message-ID: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 0/3] kho: exclude hugetlb_cma areas from bootmem size
	calculation
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 5d3cd7bj17y5p4ppj3qady8esk8tdmxe
X-Rspam-User:
X-Rspamd-Queue-Id: DEC3B140003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796592908-593655
X-HE-Meta: U2FsdGVkX19rKkzyonntqmygCgP/Anf1wPcUFTvKDJYIYx4bmyljvuCXLjuSFIO5z8tyZUkGJ4DArSHAyfEc32fNWvrdLxhB3aSpsXYsh4shkXP/AX3YshaQlki6lu8qD857zrAfbtskAQrja96Q/wgHnaIevg6MTWQjmmvDx+Xpf67KI5VVDX9/pwNJUnKwG3nkOGrJTvs6ftNwIwhjLfgSgnvNtRfMwjnDCaMsSVaf+2lgO+mmww8eVgz8fY9PxOMKXslhu8KhR67w6u6QY1Otz26gchn7+YEnhFaZhQieoSKhsQt3rrzoW7pf7PEt9YDecw81Fzo1AmS3K/r53mVJnWi0LT9L00BW36zZrM4g+1/IEs1jolTcVOXYblhDWBCAz03ORV5u2AHq5N6iWaqtd9VIBIYJJvPtmDvCzuAvptSUseOGx+Vmwh3k+O3vCSGZ56NGUyuo4UgWpoRLk1LpsZyEqtHBZfE3poL5nTDSYXi/bdG9Tf0DSj6SOZmZsiiDusF4JOvNa6DgLR5CZDkEdzHLorzd/yoIGJcnaLUCKxlQOeozbMTe59ngPW+n8t8znT2r+//yF8USWPuUeuD2vEjzsR4bCbiSMH0cvnyn2EokI+gzn5vZRH4aIskpU5Ftrgzlj9Q/EXnsthAqMFEa+BOIYmNnM/m2rOxdLpcHtDVDecV8HaA+Na5HSqDop7zjIP2NgbNeL3v0LWnFvDXcDqZnssCxT/naVqBW4vok9ZzXaTRoArhlA62CMFnEgSy4K0DYr0RnbNZ9KQXHTDxqXCyYF1IuCR0CqE8tHZKtuQ0v9D9T2+f5UoSx6puwfUBXNUPpVtn6M0rL9+evw93mjN7QDIgFUXzJ23niaIFRR4EjgpF6v/jA1LTho8OadZYR8ub+A4roPD8ziSrtPvolDFprhZ4IPZCBKbKDl0V3H20rRu574vtL1s4mYB4z75INALylIiSoQNf+pCk
 phkBWdF3
 9PLlKtt7/5iaXgFaVqTwI7FHYVSTzLMfRSWUxRJafRyTq6pGGavDcKtObb3f4W9YO7y3redKG+UTm53839cNShvTvso5JalBqnGBsUWtNGQyJCDuNq7x/+NS6EdNbPGJLUMfVY6mDj/trq24vp8sn7CZKI6rAqzPCB/wa+P8nDzd3Wzgh1X0TDTzXUV85yNXF34eJ4PM/7+wsHT+x3lTYu3pQBnLP6byOKprtI6nlEIzBgo+n9AMVuawmjj97WLFNpQ8TbGuWrtmUbhFzjBvWgNvPfidLJ2tnG70karXfaU2r9Hqw3+AMFf45gv5phwL87kTW4+dl8aF3MAKmPu1wP7HaOhkx9ECJRCBmO0j3TGMGyaYubj6iN3p+n44nB5D8LtVPH9qqN64r6fDwkHeAcf8aXmcoERow6VAhKOEN7a4kCoEFUWolPsyAUxmWa6G1jibxslv8Y/kOCELJWS6qxKdj/9eneql4Nvv2DqS2cW0T5jTYJeFgmi5KO1MU6+qxMjAszQsEYzIBDqMvFAuH62EOPhIvtqzL8IIMcOkkEJepMqBQnX4NHBy21p+8g2oKe5KVlma0fLlAvhZZLC3oz+Olwp15gyZDpT4pZ0YcikewQx380i6HubwLGRPDCoHDuAfzbPtfLx1USv4KgGi810qQmpA/6Kd1Dcv8QbYu6hJxMWaTVKTAhqn+OMmstUQXWHpNcrSs2EyBYZdIjbnCuq5jvNWrP0r8j+brk5CIzud1QYM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Suseendran, if you'd prefer not to be credited for patch 1 or would like
to resend it yourself, please let me know.)

KHO sizes bootmem from what the kernel has allocated from memblock.
Importantly right now hugetlb_cma areas count towards that. With "kho: fix
bootmem sizing" from linux-next, every GiB of hugetlb_cma adds 2 GiB of
bootmem, which can only be used for movable allocations. In Meta production
the hosts we want KHO on all boot with hugetlb_cma=6G or more, and on such
hosts that is about 12 GiB of bootmem.

Boot time HugeTLB pages has had similar issues until fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation"), and this does
materially the same for hugetlb_cma. Patch 2 adds
memblock_phys_alloc_hugetlb(), which takes an alignment and a range and
returns a physical address, with memblock_alloc_hugetlb() as a wrapper
around it. Patch 3 makes CMA allocate the hugetlb_cma area with it. KHO
already subtracts such memory, so the end result is that the next kernel's
area stays out of bootmem.

Patch 1 is a partial extraction of Suseendran's patch [0] which is needed
by the rest of the series. It is needed because, after a KHO kexec, the
multi-range fallback can build the area over preserved memory, and with
patch 3 more next kernels get to that fallback. The 4G part of his patch
was fixed separately in mm-new [1].

This is based on mm-new for "mm/cma: simplify
cma_declare_contiguous_multi()". The numbers in patch 3 are with the
liveupdate tree's next branch merged in, since they need "kho: fix bootmem
sizing".

[0]: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com
[1]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

Chris Down (2):
  memblock: add memblock_phys_alloc_hugetlb()
  mm/cma: keep hugetlb_cma areas out of KHO bootmem

Suseendran Bhaskaran (1):
  mm/cma: honour memblock flags in multi-range search

 include/linux/memblock.h |  4 +++
 mm/cma.c                 | 57 +++++++++++++++++++++++-------
 mm/memblock.c            | 75 +++++++++++++++++++++++++++++-----------
 mm/mm_init.h             |  2 ++
 4 files changed, 105 insertions(+), 33 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.56.1


