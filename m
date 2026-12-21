Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0FE1606A688
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GGgkW3j2
Received: by kanga.kvack.org (Postfix)
	id F2A5F6B05B0; Mon, 21 Dec 2026 14:19:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F024D6B05B1; Mon, 21 Dec 2026 14:19:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E18D96B05B2; Mon, 21 Dec 2026 14:19:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7B9426B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:19:33 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 07F981615B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:19:33 +0000 (UTC)
X-FDA: 85568954226.29.305BA47
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf27.hostedemail.com (Postfix) with ESMTP id A8E6B40011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:19:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=GGgkW3j2;
	spf=pass (imf27.hostedemail.com: domain of luyang@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=luyang@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797880770;
	b=m0HCHYqL6riofEM605wG5ZGuA5GauT8MNRRlqipz4kozyUv3ciW1qxv2BDhlBLwpg9zFmB
	0L+ux5KYHe90WYyIx5dCLAKYe0x2rkhQE8HF+RDfpc2KQoOTfA+cL3aTsG7gfeKa1oa5yR
	1JNy0ZvrCLwkExL97mOLzOgC8JiWvQA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797880770;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=HVyddUia275OxLE5qJSvILtEBl+YgaVWvWVTDS4lhoFkR3tUWzxlgdnBjYuNk64Lyozq/c
	lmMgFNN+VC7+cai66GdY4QX1c0WuaAM21ZmoTdFHIL8mknSsk3yFkaSUYawFs6pkMhG+L8
	Wms5ZH03LKdpajMpwN0lHLepBouK9fw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=GGgkW3j2;
	spf=pass (imf27.hostedemail.com: domain of luyang@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=luyang@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797880770;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
	b=GGgkW3j2Rn0xWG07Z5DN9gfO1YlrKE/7xp6t5YlMoxU0U9i4ouLRydm/CfriR/CFc5JDKb
	ZKqgI3ZlgM1Ssk9pDNBDL8+TTX82FAHPxfQBSXCieddM5uYIexIIVZ6BbI7o2AQTY0/yJV
	o0t17lCVLsJj6AFDHusulPMnoJgO3V8=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-664-Fl-2ilvYNTmZkfmIjaUGzg-1; Mon, 21 Dec 2026 19:19:28 +0000
X-MC-Unique: Fl-2ilvYNTmZkfmIjaUGzg-1
X-Mimecast-MFC-AGG-ID: Fl-2ilvYNTmZkfmIjaUGzg_1797880768
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so988858285a.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:19:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797880768; x=1798485568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9kcnjTN2P82/9LffSnHO+YySouivuJnZjAKDyGwOqo=;
        b=wjs+khNkX6oCkhELXr5WCHnfUzwpbHea8uBTdxjbXXazWOGCmujrtwbJTCNzSnObzL
         OtSu0fuSDGXvn+CZt2vRqlkJGnKq/jrNSDdk2/+gckyGVZ7UeLgZHtFHgFqvxv9/KeZ4
         gUmoGXDgpmNwfbP6P5F8agtT/7FZ4Bq9mKPbrYA6lNCqIScb6pxVGKOqsCILaLjfNV+e
         MUZ5OpgViVifupRH1w+6vvkqudb7+gU6bkV1v74xAHITTUjEpuANAjssRz3EN316KaVW
         DgqvVB5lm0x/WlGYrB6yHXiOVN7VHfRXuwt52rjMpWJ7cbxy9ua+AE/M5iFsWqG/TbAj
         6yhg==
X-Forwarded-Encrypted: i=1; AL+hErGIxkhbNhYWxV1kIXTM0FkbM7XVe2KIOS24det73FrNRcgtd3MNpxrTXcNMYJhoPT3muYialtv/3A==@kvack.org
X-Gm-Message-State: AB4q+uFy+HyE3QrKA0I+mtzf+CZ7xqSlS3uEReUhwwV1EFNy+p48eaOQ
	UkXp6ShTaUwYZA3ascYm+NeynoNZWFtj4tWx3W2R6qjvfKRiMFwhulsLeXM690G37PBiY6XImyk
	l188IK+Gugg0I+MvFTbauR1EM4G1wCMBn3dtmO6+FKkpRpKX+RxhX
X-Gm-Gg: AZFdTZcIGhawj1CWgE0QpVwR9MjhKoVjTm2kVtoWGkoTFzNNmEByYmZoyihwlraVtrf
	KhVZn2G60hkZ+P6WpxWv7K4OGgjEDkJWzmYDMWNPAU1KhTusyBXUEJDSReBhXtddvchFccz5ZJ2
	i4g+NYlvlfGunWe2ZcPF5yt2zodBlIiDgGAe/OrHQVuvHdxl/L/Tm2NK2s+R/CLrODN9gagtmmk
	weFXQgoxI26F0Bx6pSV0RLYZC+Z+kRjp4pZJ0RmBMyGEYgkI5pLvq1ojmJW6nzZqbd+qhjfBXb9
	nfmVkm+v3dYZKl/THV8UVvFDX1Fpg5txrqlz8wMZ54WtBd5mUULWW0sbZxyut8B0y96YUpHJ6VF
	lYACdm4bhpgDJrdAjGAVcl3u0Sqx5DYVJtgV5lknsEOfJPsY488v+37euHDRGJqkMs9ZmN8aOBZ
	j2hqrIx8DDs631
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490566385a.11.1797880767731;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
X-Received: by 2002:a05:620a:440c:b0:94c:b08a:29ec with SMTP id af79cd13be357-951d99afd7emr1490559485a.11.1797880767084;
        Mon, 21 Dec 2026 11:19:27 -0800 (PST)
Received: from luyang-thinkpadp1gen7.redhat.corp ([2607:fea8:9625:7700:a169:39fb:dc89:866])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm631090785a.32.2026.12.21.11.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:19:26 -0800 (PST)
From: Luke Yang <luyang@redhat.com>
To: Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	David Hildenbrand <david@redhat.com>,
	Dave Chinner <david@fromorbit.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Kalesh Singh <kaleshsingh@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Jirka Hladky <jhladky@redhat.com>,
	Nico Pache <npache@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [RFC PATCH v4 1/5] mm/readahead: Honour new_order in page_cache_ra_order()
Date: Mon, 21 Dec 2026 14:19:24 -0500
Message-ID: <20261221191924.2189682-1-luyang@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
References: <fab67b6d-59b5-496b-a25a-5da62f2f41dd@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5w4pTHWNRNZUQ7KEwSFkQouPNmqK1ND-rEIzdl7gQqk_1797880768
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A8E6B40011
X-Rspam-User:
X-Stat-Signature: 7hznykwtcd1tgtnjgmhexdyx3fbhafbo
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797880770-682995
X-HE-Meta: U2FsdGVkX1+wbBoWfwlnL0a3zJo2mjgmwabeqMbom699RXy5kGeHanGKzF1YqRF+OgCLaxvgTBHTtadbmPha5WOmw89uyoKC72oy6oGmFDAWbzRoaqvoQwnuNfveRiVcw3uhY5jZRmsmlYup0/eEIaWHbQ7AgGrh4F9F1vPNwkcjTC6tJac1XW59keVBoUUKFr0g4pfUXNTyXLaDa2ctwlT8Hf5MIfBnydmjzX/RpJa++hxNqgsC9G2CzrQSkR1aVJxlZ5wB86Lulcmny03B1JBmLNUJkEtqs7Dzd9s4GinW1k2Jep213+3K+hXDE6gWdbYtlqsfyVjbuDqAkYRwrP9s6MhmBMs4TjXnT5KZziUtjP5RQUvLckrN8+3g14rEDvWKIOI/R+PDgsDfP72Og4x4x05QZNTv0GKJ1DPV+HFa86PkzBRLybh70yqG0Bx7LIwrqxwLhAqDRExoCN3eiGD/TJ3BpAWQ8HkkZNfHaBeyiqeVEiRU7/ZZVaBEiKd+AKgPvoUg5sPod+Ye/hIH3EZr4kWLC4UlzRQ4110VfK3gs7Ob9QtC7DWCEF4zg0ZccsLsKUlcTEJ2rgI6kKgPg7tUJyko2I53wt2LBu+CBSdq43E26/O3vHW/nT0rMpEdX75q8jkEXPkn1xA+FyHddFnTVEZHf3D7aPI83YOH4sTFjKnj0pBb9DaL7fZ+eg+eTn5nG5O0keUWJph9Kh1q5nle3GOKYHSYsMyZ6lss7ldCYmbbFrcXwdG6ZB04pJAuJxME0PMlsXu61EDg4YR85RZslbMAXCJ826PGjtjgox+IxDSPaPurJGYarF2tjis8ZezJEzsEhp4j31yiP6E2q+G+3/dNjoZ5VKkFy2VEuXZD53rSBn2sH/LCxPwBL2njrcdBmhIxTWjf3dWZlyk0c9RdpQXVohrArFRf0aWGPrZJSb19s3H/ObFnX3hwcy/U3XYJbE47Ht5yt0fAGs1
 vCvc7lPj
 JyO+62UZ4FOowcRinyTi18gBwXfcMr4kRoQWfSRvc8Q7EwUz7TBxGzyfEZ3G4oijSqv0AFQnZN3b99rB8axn+FIDcLWJ/M+nq+UmIyEJHWmigvzX8TnnOeS3z6uIR9vR70zC05cyUtIZ9zlzyvxrbOgsrwaqVF2FjxatJiAQbHLDtPF0BD0ETrAJAVMgHJ8aiE82wOL8w3XjvGTlESRaSTBtD4ZnIKMB6G0aBwqc9ganqJKSufV0aLocGlNYS1AKPN/WjyTnQ5LDG+WHr6KsfDhKXtNU8v9D/RGsJt5fsPCG80ahX6pcCEkaQeOWx0gSx+FPFcPO9inVSIcp+Yi70cqalJZUol83hy8xbykJyXA5M8unoMV2Cal0Q0srONVVmIW/5ZdDZXJo8QUQpVTSGgSGD/KG5n+HG1pbWxB4fzq5PHAyZs33uCulnLWZfPazveBflPNkfFLklSNxXXPTKNZDFYt2j8MwJV2Pm4hv8RBnrpNncQQHQ1C3TlxGElvdDskWEmz4h0Z0OpOOHCru33Jk9llSZ9Su4nfpP3uWFdlxRppLNrwm+2/VVyzQ9hk4LCNweF9QPA9mUqosskP3FV5+gUr6LfENgzXs0zU4CCM/5HvM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05/05/2025 14:00, Ryan Roberts wrote:
> On 05/05/2025 11:09, Anshuman Khandual wrote:
>> I guess performance wise this will be worse than earlier ?
>
> Maybe, maybe not. If higer order always gave better performance then we
> would always surely use the highest order? Order-0 is a bit easier to
> allocate than order-2. So if the file actually isn't being accessed
> sequentially, allocating order-0 for the cold cache case might actually
> be better over all?

Testing the pread_t100k and unmap_rt128k libmicro benchmarks reveals a
regression of 10-37% on x86_64, across five host types. Both tests
re-access the same region (under 128KB) and never reach a readahead
marker, so the page cache stays in order-0 folios.

pread_t100k, 1 thread, usecs/op (lower is better)
unmap_rt128k, 1 thread, usecs/op (lower is better)
good is the parent commit, bad is this commit

Host                    Subtest       good    bad     delta
----------------------  ------------  ------  ------  ------
AMD EPYC3 Milan-X       pread_t100k   1338    1840    +37.5%
AMD EPYC5 Turin         pread_t100k   1338    1840    +37.5%
Intel Xeon 8351N        pread_t100k   4025    4765    +18.4%
Intel Sapphire Rapids   pread_t100k   3587    4206    +17.3%
AMD EPYC3 Milan-X       unmap_rt128k  5411    6618    +22.3%
Intel 2S Xeon           unmap_rt128k  9632    10622   +10.3%

Note that these are microbenchmarks of a very specific situation, so
they amplify per-op overhead and likely overstate the impact on real
workloads.

Luke Yang
Red Hat

