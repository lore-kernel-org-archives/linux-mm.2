Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D518606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bzqrOtD+
Received: by kanga.kvack.org (Postfix)
	id C37BF6B0608; Wed,  2 Dec 2026 04:40:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC1C56B0628; Wed,  2 Dec 2026 04:40:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A89C36B0650; Wed,  2 Dec 2026 04:40:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 849D16B0608
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:40:52 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0F85280205
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:40:52 +0000 (UTC)
X-FDA: 85498548744.14.2BE0989
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf29.hostedemail.com (Postfix) with ESMTP id 65086120003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:40:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bzqrOtD+;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204450;
	b=4e4AOU6q2+epyo6ECATAkNyklo/y9es4UFqJtJT1uHCst2gQuitru4Ccr2NrZ2Oc8oM2Am
	r3XoBQRtvtJBY6aQDo+iGpZ5T4ZjQzv0WcSxLlpKuOSWbslzModeSgO4dmaYKgxdN2togz
	m5kHDLxDUVi/agNoSShHQzd5EUCanzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hFKtklvO3gMEr2387brhn4HEprR5wTO3Dp/nHIKwPMg=;
	b=2MdryBZ2i9xEnH9DbRy57Pz/UtXhHEewyzKwuRCZqk+bA8wKTLGidFBzQ4yeBOfS/F760O
	UXlKCP4SiVYdqDO4utfIrSZzn4L1xPrXJxYngLf3WXtMbVq4nVljKPJFMF6mFg7+MW6S4o
	J5luKZy22xoTp282i1ZWJCyLtg+xOeU=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bzqrOtD+;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf29.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9D2AB1570;
	Wed,  2 Dec 2026 01:40:46 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D1DF13F7D8;
	Wed,  2 Dec 2026 01:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796204449; bh=Z4uRti8b1aMM9xBK8RW6995u+jJnEuxwQCc83rXR8EU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bzqrOtD+wvn0TiuIm4PGl4wpHj373Pz5/WyebrvFjofymGEb5D53o+s5z7ZxbCwrf
	 j/JEe/afVJgmp7xV5gSmevFz3GqazxNOxHhw3Bazjai1XkEZY47yrr27EvaFKrpK7u
	 Yt/XYszmTU30Ay5+hXwPkvM0J+wWtXZ6DoVa12tU=
Date: Wed, 2 Dec 2026 09:40:40 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Yeoreum Yun <yeoreum.yun@arm.com>,
	Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>, linux-mm@kvack.org,
	kvm@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Subject: Re: [PATCH v4 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw_nmLwQQlnuKVWr@e129823.arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
 <20261201-dummy_ptxp3-v4-1-9dec1da6a49a@arm.com>
 <sashiko-outbox-243885@kernel.org>
 <fb2de06f-67d5-44c3-8a6c-c9af571765c3@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb2de06f-67d5-44c3-8a6c-c9af571765c3@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 65086120003
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: bkx4ebep6ub1q1c1zdyhtgwqf5x1uts1
X-HE-Tag: 1796204450-546033
X-HE-Meta: U2FsdGVkX18KyKBYNTzYhFtG3IpFMhx9gdZocP9DlWRH79GXu4X2MZkaN5yp5Q8k46cBh4TkVU7O8AwLRfIIVfpBY6rW/Z++gpSTNaEG37VQ1NuAlFb19Oy+u+/p7zEFljNhH+iOZXARpuKPei+HifCS2JyCg7rsvQPbatqtaHrvzz9QGNbirB19jJgaPJVJY4A594NkLzzbeSgQCt8+I7OwLe4qIM4V+en4qAi6ymwStPykQFkoZZcqebjFOxtC1HSNmgJhszYHnjQLtsWKhTJEp2CIeQ8DfLhEe2IlQd6Y9BwAuNhG5ME85QbsCo4g3drox0xEml43hDTTDee27SfW6T6lnK56CWa38/H3Y8h6hMxv+wtKJkuPlLtXf6emPvUYbGH/FHJF6h/XDoY7PDIlC+JE1isYXXwENblaOH/6STD9Ny2AGzOTOFIJ3DQxbn1EuyZcTNDw/cA893E87u714SyQipNnvDgEm83k8siMS1OEIZqjFcHmvpjhmRPuPZhkt4TOlJoVigbfDuz+w0pjmXpvkda4FQXMrCKhn2hBzmuRYzYAx0NrXYLuBY7pKfVFuky5HQvqGAH4yOVEv4ENpl0paH+Gt2H3z8gpN+WJFAtDyC6yOe09rIj8JaI93Ej4Wsnm2tLD5Bin9AwpyIo+rcGi0qP6d7ZZJxpUsUqa4zcT5YuRmGbMCfldwQ9VCvczn4OF/W8v2aIBdfFDgpF+PEEaSbJZGVFPzpyVhGSLz9QiSqV4mVWCIm+MGWyJZynHNv/hBHznJGaH9lzdxpoU5NpqmpoPTGmbybKUluQUEdpdlFE2OVfWP1FwXnA2gVEjLAGs/R/qPDpK+q9rCuRNJMtvWVtm4tR0J759kUh+re5E1nTAf1W6efhJzl8IXRnCvx9+MmmLe2ccPjIzQ8i0U3s3yjkX8twXBXzfUijIlcdBz38y9iK1dZeOgME30YztQ/9rKdbh4pNS2rQ
 7yIvX9pz
 xC7vBwNQCSlRl5yXXnXBMpIIGCc1P2jeAkXPbAp7LYEm5rxFKmac1dc3ZSXGdrq+/pSRwX9bEZskGVTEaoP59txR6JlGO7vZdmc0Kzq5ZxqqJMmfxrnyGJ6tzFL1jYoSJY49f7sHkSVsuUEo1xwPwgVkCiwcMO4A07lReBrQhPbTtbIIc/IdB2qG/w/vgymTLDJHIknSjWxrrfeSMrhjfeX7s2mEq//f44p0VPBkj5q4+cOHIArwfggIkzyy+J5I0U/dLbD9oQK7KRQBC2aezn5rB0Kx/7WYlvf7og1QRibkc9mD6ajFtU7r255HAzNBjVLg/8kOVMiqF5Cw8xBmcAZPeGECArvVCAn83FEIDuQh9cH2Zs2crX9Q0A9kl1IvYRcUo0l17gX9G525Uf8Ma77UaN+6uVnvurHHD1LDyuPfljja5SWPeZgnS7qzojuXk6Y0nnz7pweKNHjZXrGdDjbwn0RZRFgknaC76S0CQt65upNI1tig6WSSL9Lrw7mE4ucXnQRujOIfzCkBcZyu0IhNVnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:51:33PM +0100, David Hildenbrand (Arm) wrote:
> On 12/1/26 18:49, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [Low] mm/pgtable: malformed Fixes trailer and invalid SHA in commit
> >   message
> 
> Yes, that needs a fixup.
> 
> > - [Low] mm/pgtable: commit subject names pgd instead of pmd in
> >   offset_lockless list
> 
> That as well, I fixed that up on the patches I picked earlier.

Sorry for typo for last hash. and thanks.

-- 
Sincerely,
Yeoreum Yun

