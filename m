Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F125606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 18:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=WNptGekW
Received: by kanga.kvack.org (Postfix)
	id 82A906B05B1; Tue,  8 Dec 2026 13:17:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DB376B05BB; Tue,  8 Dec 2026 13:17:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F19F6B05BC; Tue,  8 Dec 2026 13:17:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4FD5D6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:17:01 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 75C0E120199
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:17:00 +0000 (UTC)
X-FDA: 85521622200.20.F2E27E7
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4E30B80007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:16:58 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WNptGekW;
	spf=pass (imf02.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796753819;
	b=fyz5ktM7i3+O5i3+T53xK/xRxDmNosFxaLX3cQzoyI5hiZUOt6tls+kA9+ub6oT8YGOwm5
	9omlDRlXkdDYZYzQD+hzskK3JSdnbhYBEeqZO9CQRhSp/VM5jIhqnFLPnuZnx0CzxO39AA
	/REq1S6OPHkTTodaAlvV98FRoIXxEj0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796753819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=egTV/u0sj0GyDV54Y5AwPkDSNnquPUUfImIUzBJf/qI=;
	b=8TTrXD/o+2wKRTn3Ty2fgl5Ah51HrI9kldqhqnLQO4aGJxD4HM6C0rgqvy9ymSqK1LGFMN
	WgOgj46fMgVyh561NQ+70xRguDT7R2IzACcvwksc/+4BbwFK4dA05uJLIB0YYaPCXnx9jv
	sgJQ6RLm4RFNFjKkClrCsOCsCcp3mUg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=WNptGekW;
	spf=pass (imf02.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5B7BB1476;
	Tue,  8 Dec 2026 10:16:54 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 34D453F86F;
	Tue,  8 Dec 2026 10:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796753817; bh=GCWoB48ubfrrs4O1CLohmNF+tGRmKBRee/mK+gsknMs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=WNptGekW7jZIOXVj/QgrCA15fSPV1q3GGMu5WjW4XdaKxOZK4pqQSh0HxzyOUZ4Jz
	 YHTykSgz2qoPxgIX+oj2xOPh0qhAvPmFSn98KHLsP1YhdRWg8fQvP3FbvzimiOrOBC
	 O6NOTh4cfrM6sbirZ/LLVSho1l3I5LMsmlwUfjOE=
Date: Tue, 8 Dec 2026 18:16:53 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: sashiko-reviews@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH] mm: kmemleak: Keep full physical address for OBJECT_PHYS
 objects
Message-ID: <axhJlezd0M06BvR-@arm.com>
References: <20261203115429.2383861-1-stefan.wiehler@nokia.com>
 <sashiko-outbox-249738@kernel.org>
 <3b70b677-cc33-4b18-9e4c-725d4d87ddeb@nokia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3b70b677-cc33-4b18-9e4c-725d4d87ddeb@nokia.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4E30B80007
X-Rspam-User:
X-Stat-Signature: xqackwnhdffitftmywedsrqoeei814yp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796753818-74889
X-HE-Meta: U2FsdGVkX18K815dlHcHK0ko91gyZV0B2wlYhcwtEss0TAe35AgUiUZVbUbIxM5Ox8LUI8QY4l25KsrAy/2NbVNfB5T84mBdw0+Gwh37slEutaWxy3Up3VMwQil7oIUZupG+h5OhKtLzE7nLn68djCsBHoeOC50olnamkFA5y4rxBV4/zprApNcFJs5170XlwiBzmeuMkTIubm3+myCLUmqKim64tmgJIL0dUlHw6DTOi6Ar8UjnBluENhZj1/YJAE/YBMBPsHmTicvrZnPML7w8D6828ZJgK8Jk4YkMkdRjrV7O1wMM8Jd0Z8Gpm2JOh4HpqWHnx2GX3rZh7M5LiHGrSV+baC/Sp2O5MhhmzDi+RdLJ+hQTnLYWDvekv/0HZYCv9sWHucY0LiVafz9p/vG+1ilTGX4zI/tuNIxEamz7afTeQhCQCXAJQnlIhcnT1LaBRHH7qlesLvaIppHcaaOyVstlZBVPL4TBgLM9oxlap5DWg25Hy1VT4z5EtcjVpHcvHPxzWaEXnr4qybojwCu19kQUe0rtuKuuA0tk2ry0faHgWP4r5bI7ez0ALETlhRcKAs2HMhg1D7xULdlIKWeiHjw/km8ThiY5u7LFsJLyyEwzh2oGXot8TCdivZoqQj9cq49TDes89aA2YpdU8MpwHGl/BKTH2WUJ2bbRq8sE0zYzv0H7febjc7FyTmLCWX1wPjWpEh8opI+PVOR1oEsfCC5kgMSJDXGvGmdsDT3cgARHWiN46ed3MnnT4qgtmJKAiB0iEaZVtt4JXBTR9DRSi6K49Hl0HimhPpKLZgW00AqsiMBXzc+KOrqSq4LEkKo2a67ipnoyI9G/OwwQDZR2nCgTsF1RbuxnDgN5j1doeQ/2xyG+3YD0jndJ7mhErrrDhkhUxL//OTE1UICjJRpKwmoKMYvTmE/J7jf4FgcdXB10gjM8nI+YEHd/YxJayOW9qE9XFPYWkG44CI/
 4mk6tDjq
 zM/FyoLUkHzOzc6pW/Rx/RgBaHBGUeoAl3ZP7hHE8VwuiqqCMvubYJ9kYJyEmrGwE/4mDNFNzFXpNx98V8tOEITZBEJ4EgfyDQAe7fxehBqO1yyZIuyqsaoF7sfcJCKukMQI/PzFNmm7wsynHuFhcMC0QcmMtSJTMg4PctideJHSYWN4M3Fxo0f8lzz/VjQ7V2GXWlf9nkjDJVJrfG/yrL+Tx61nXG86lafEXkqrrcvZDpu+hf6cANgIB/VgUws6kOOLsIkBzJw1QoSjfnSf5XMGBG2e5g5FBvTv0v9FPbD+8txIlyP2JJir8hEtlJt56Pd2TLCoBr/euMHqBZGatluiKhkPgzdTN+EcrSgm4h2Av4sMcUMKIWC91HSvHsCJFFho3GpkKCyj91Tt209SOwwvleG+5y7bp/IVF/tO6hLf+55PcOZIhNTZV4Rsmyjl+I6cZ6edqNos4jn2TOt/eegFsy4EiqJKx85Xt9EmlaWSWNXwFBpCHjobh48DUInl+BZeXpcn5QktS6kkttxhx9UNQHHy5Ly0DVruc1qW2DjAkVA3zgoEma+EO/zI/cZHTCAtlGHXQzvaBdMzzwlST2ArmDOx4Fgftm39r
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On Mon, Dec 07, 2026 at 02:05:46PM +0100, Stefan Wiehler wrote:
> >> mm: kmemleak: Keep full physical address for OBJECT_PHYS objects
> >>
> >> On 32-bit kernels with CONFIG_ARM_LPAE, kmemleak_alloc_phys() and the
> >> other *_phys() helpers pass a phys_addr_t, but kmemleak stored the
> >> address in an unsigned long. Memory above 4GB therefore lost its upper
> >> bits. At scan time the lowmem check then compared the truncated page
> >> frame against min_low_pfn/max_low_pfn, painted the object black, and
> >> skipped scanning it.
> >>
> >> On our KeyStone II setup, the unflattened device tree lives in a
> >> memblock above 4GB. Every pointer that only exists in that tree, such as
> >> kobject names, property names and fwnode links created during
> >> of_core_init(), was therefore reported as an unreferenced object.
> >>
> >> Store the object pointer as u64 and carry it through the object tree,
> >> lookup, create, delete, paint and scan paths. Virtual addresses are
> >> still untagged and cast to unsigned long where they are dereferenced
> >> or printed.
> >>
> >> Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>
[...]
> >> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> >> index d84c1e2c30478..428e2679dbcef 100644
> >> --- a/mm/kmemleak.c
> >> +++ b/mm/kmemleak.c
> >> @@ -144,7 +144,8 @@ struct kmemleak_object {
> >>       /* object usage count; object freed when use_count == 0 */
> >>       atomic_t use_count;
> >>       unsigned int del_state;         /* deletion state */
> >> -     unsigned long pointer;
> >> +     /* virtual or physical address of the block */
> >> +     u64 pointer;
> >>       size_t size;
> >>       /* pass surplus references to this pointer */
> >>       unsigned long excess_ref;
> > 
> > [Severity: Low]
> > Could this use phys_addr_t instead of u64, and place size before pointer?
> > 
> > On 32-bit SMP architectures with 8-byte u64 alignment (such as ARM EABI),
> > putting u64 pointer before size adds 8 bytes of padding, growing struct
> > kmemleak_object from 116 to 128 bytes (+192 KB for the default mem_pool)
> > and pushing size into a second cacheline away from rb_node and pointer.
> > 
> > Using phys_addr_t avoids both the growth and 64-bit arithmetic in
> > __lookup_object() and __link_object() on 32-bit !CONFIG_PHYS_ADDR_T_64BIT
> > builds, while moving size before pointer eliminates the padding and
> > cacheline split on 32-bit CONFIG_PHYS_ADDR_T_64BIT builds too.
> > 
> > [ ... ]
> 
> The LLM has a point here; it would save some memory on non-PAE 32-bit
> machines, but it makes it more opaque again that pointer stores both
> physical and virtual addresses. Any human reviewer opinion on this?

I'm not too bothered about 4 byte saving for a debug tool. But I don't
like Sashiko's phys_addr_t point either for 'pointer' as it is also used
as a virtual address. Can we have some union:

union {
	unsigned long pointer;
	phys_addr_t phys;
};

I haven't looked how it fits with the rest but on most 32-bit systems we
keep the current layout. arm32 with LPAE will have a gap of 4 bytes. The
arithmetics on 'pointer' remains 32-bit.

-- 
Catalin

