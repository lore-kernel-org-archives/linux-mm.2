Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF2F0606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 17:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lxTDQ6JW
Received: by kanga.kvack.org (Postfix)
	id 830F66B05B3; Tue, 15 Dec 2026 12:21:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8086D6B05B4; Tue, 15 Dec 2026 12:21:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71FEE6B05B5; Tue, 15 Dec 2026 12:21:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4D7056B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:21:43 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6E79DA07BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:21:42 +0000 (UTC)
X-FDA: 85546884444.08.E204B7A
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id BE79C4000A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:21:38 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=lxTDQ6JW;
	spf=pass (imf11.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797355300;
	b=15bpB63mtss2hJhwdwFjBwiytk5LYOgHmpdbJYk7qsDuYMlF/HKEyVObmbxtO8fGCChNo4
	OhY18yhnyiMqoMnHuP/NjbcMOpDYw4uvN/koXUSDUpfwJYCVJ77wDSZk4LKPBh4oAzSktx
	hfb6Y7zHAAm1pAmYeU1viVa8f/0fFkk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797355300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CI9EnrLhuEHvI66SMBm69m6icKQTQNvLsFbZ8Z16jOk=;
	b=i73ypv58dFWHqpJjjislAQkisvqJkDtyjh50Po9JJR5VY6qyh5LwZPWqxXWwpI7TT7nKHF
	Ox5/uHa5eGy5smcWizlnGtGR4HcJ4AQ5sZiGRk/fRs3ibefe8u5QsEpDlXxdKu/xSg+mGL
	xafqKkVY6NDTfKHeAhoYcuxI0AByM5M=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=lxTDQ6JW;
	spf=pass (imf11.hostedemail.com: domain of catalin.marinas@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=catalin.marinas@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D8279497;
	Tue, 15 Dec 2026 09:21:34 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 974023F628;
	Tue, 15 Dec 2026 09:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797355297; bh=DO4icUYeE7zKECSswJQzYsqcWjSjk4OJ7f5MTAdSauI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=lxTDQ6JWR3cDmfuG0jJ7qznm0mjC76sGjFfLFO+0H57ohUal5cATmjYZyg+t3DQOU
	 to/j2HPlXZ+qbJqQt/CXni7sn7dbojlTsHbnsdUo223vZ6/ItTixKv+e5K2+iRzDsw
	 5+B5FxVYvWk2xGCWohIzWCqTQYjHU13wfxuvv694=
Date: Tue, 15 Dec 2026 17:21:33 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Stefan Wiehler <stefan.wiehler@nokia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Patrick Wang <patrick.wang.shcn@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH v3] mm: kmemleak: Keep full physical address for
 OBJECT_PHYS objects
Message-ID: <ayF3HfucgDDSo5sX@arm.com>
References: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215153650.3108345-1-stefan.wiehler@nokia.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE79C4000A
X-Stat-Signature: wouybdpgk8qcnomg99ft8frkp7rposxf
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797355298-930129
X-HE-Meta: U2FsdGVkX1+NmKGmCjAGpVloZKoIpAYEL9HXeS9CUnt6Smrzff5K9u41v/eJy/FSDSkeEca07HD6LFqeOaIJtVtD5jqz4248xuCBqHaAvh90/hbYRV8rTzafLfc3StO4qytT+ycRyGyvrXFf77WHu2PBjWQQy6OKtqIDMTCoXUilEoG3yTu2x8sqZ+cpN9AttmJYAtE0HXrro9ifhZ7g9orAVNqUwSov/1ELjxD8OlCYnJAn7n6m/VN4tIYA5RiUgszq9wdSgVqV17Mb/Ti0h0/5frALz/hEaRdou6tChPHF8P1D+3T6i257cZgylrma+zLAOj5xkgefKsGlFVKvas4+c9f2/ANS4ECqp3IyP/xV++WbFPZgf8G+dB6MWGKhk5R6yi9yBO7srNghRjGqeev88vd7fCLgSXQv3dgranAxEkKqXBdqjeNY8uoGzNClQdPRqNw5JQKRtG1U4IedDm2thbtOFPp79rHP3YETi2yx45C8VnB5BEuQHiSRTia4FxStosgR47lqM6x1IFCqKR0mLnYmY5AAooSQ7BZ2tSuIorNXmMxeKNeX3YiN+9P59+vJTFjYJJhr1RltwwOsy0eo9jJCp2nKA5ZRK2yKuXkwkDAT2ZDVkQtotlT4k+JrqLk+H/8tRNzsgO6T4qybEDnk7s3PDahfbLwzbpvjnuk7cE36YnCGeuZAjW/8TTNubvhWl8YQlwd5ww3rfbI0MoByvDEntnuxPEKwMoMG0w65Gbkcbo5Vm2dvDWQjg3+mWalJS1GNZVqVwDWDKm6QSRP9TBd6AaxGYsnrDV4oB4HhdFq2zGCcK6USVUBYQDu1q+hfxwJMeF0Ns3LWSKAzDsCez0wJ5Yhw1DiNQtc2dH882zJIELiTz4OzxQy+0SE9s8EX0x2sfHR4BcRUVc4BaX/TVhRic0fiAX1Piv1s1Fh+gaS/G9Zl79qb6ABLAmJLkwlRG63+U9ez36UAl3X
 uDxb18Sf
 3zSWU55wozjUBGYg4Ym2SyWoyHK+1x6ZxZMS8yJ8yDLBn3/16Xh/f7R3LQ4ujeb6ZOKdc3o0t9SEpA015dofrP+5uNPQX7C9dmuwP2omugeZB+2L5GHDYEXbtsXXtTqIFHliJGkkggNA2Rzo8XOpGMGxHo4fiUrRj/ZeRw/l8JFvyIdpV7/hMxTe7OiwYvSUara4K8MYQNC/gUNZlYuXHEoliCfZ0hvp1VMqaeK3LYNGGeA1VBtB13lSeejAKKxpr3sYXOAk1T8LqnlDgomMoGGlSfhDiZChM/2Is6XLgO/loJsuD/locX9ofNU5jAk9fRZf2GPgWMzWxiaR4JeLVSszLAYoSdar9mW2ImibzATTsEbaHhCzyqhFofsGF6lkSfl5Tda+5xOvszTJidpYvH0Ib/0NXilJdCeCL2BAA6AeXQhp5uFxujFphq9ar4BmK1HBMQNE+ou76YSA0GW8G4+6P1+pCOxcSoWfPPqd7/YewUpKz7l2E4KPyHrAFHpKgvI4NWhAY3FusCLQBzOsyxTDNHOxCO0gxV56+xZnosw8shKqDoME/sw3daFqQy5kGBcu4OavqpmyeNMFwLKScGWnrDbIwxq/K+B21w/3BWOu19vEPVt4nFbMsFlA0kDScvvX7gI57NhX8myyjHJB3CeuVfiFFGo1oDsxr
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 04:32:56PM +0100, Stefan Wiehler wrote:
> On 32-bit kernels with CONFIG_ARM_LPAE, kmemleak_alloc_phys() and the
> other *_phys() helpers pass a phys_addr_t, but kmemleak stored the
> address in an unsigned long. Memory above 4GB therefore lost its upper
> bits. At scan time the lowmem check then compared the truncated page
> frame against min_low_pfn/max_low_pfn, painted the object black, and
> skipped scanning it.
> 
> On our KeyStone II setup, the unflattened device tree lives in a
> memblock above 4GB. Every pointer that only exists in that tree, such as
> kobject names, property names and fwnode links created during
> of_core_init(), was therefore reported as an unreferenced object.
> 
> Store object addresses as kmemleak_addr_t, which is a phys_addr_t, in
> struct kmemleak_object, and carry them through the object tree, lookup,
> create, delete, paint and scan paths. phys_addr_t is at least as wide as
> unsigned long on every configuration, so virtual and per-CPU addresses
> fit in it. On 32-bit kernels without a 64-bit phys_addr_t the tree
> comparisons stay 32-bit. Virtual addresses are still untagged and cast to
> unsigned long where they are dereferenced or printed.
> 
> Lookups reject virtual and per-CPU addresses above ULONG_MAX instead of
> truncating them into a match with an unrelated object. The debugfs dump=
> parser reads a u64 and only searches the trees whose address type can hold
> the value, so OBJECT_PHYS objects above 4GB can be dumped.
> 
> Fixes: 0c24e061196c ("mm: kmemleak: add rbtree and store physical address for objects allocated with PA")
> Signed-off-by: Stefan Wiehler <stefan.wiehler@nokia.com>

It looks good. Thanks!

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

