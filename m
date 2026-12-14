Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3C1A606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=Vizi50TM
Received: by kanga.kvack.org (Postfix)
	id 632BB6B00EF; Mon, 14 Dec 2026 01:12:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 60A026B05B1; Mon, 14 Dec 2026 01:12:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5201D6B05B2; Mon, 14 Dec 2026 01:12:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 287C66B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:12:54 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C6F66A866C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:12:52 +0000 (UTC)
X-FDA: 85541570184.29.3612126
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf29.hostedemail.com (Postfix) with ESMTP id 98BA4120006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:12:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=Vizi50TM;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf29.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797228771;
	b=NWU2ohY/UniPrT+oJYuIuZwC72ma9JrhD2k+2RpGKGryNsbKAU8xgZwYPqAE+FSYMHudwM
	8wsEGeA48G9jnrZzDKdP/GaGXMicy1tXPQFYTusdRoDQNSJl+C/FmMiFcfQEOCW2YVyySX
	p028PcvY1D3UTC5gXIU9ZF/zjTZSvF4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797228771;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nKpMP4JXghbdIxjggf1d7sT8wYgZDHGvs+e4axT7cd4=;
	b=mteUdJujGVY+7MHkypxfBUBPZcWdvVCHPHYWLqTvGM1GhNF6KAPj/prTr/ydkrBYCRHMvk
	DHPu9W+WNOS9LwQ6p2HpTVA3PM7h3vAvtSgAq158mPkdvJEc+pKdiTEKQ2al7zz4K/yvPh
	kpyK1f4dHo81ArMdSAZO0tHhBY4N38Q=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=Vizi50TM;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf29.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id C0ECB40E015B;
	Mon, 14 Dec 2026 06:12:47 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 3DQRhQz-ZyYi; Mon, 14 Dec 2026 06:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797228764; bh=nKpMP4JXghbdIxjggf1d7sT8wYgZDHGvs+e4axT7cd4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Vizi50TMgvAZzQr3SWR/C6fFBC5oG/M3lykby7VhfItOErKmPVpEc0hBuGkddT2DM
	 JKiTCa+5NRw6BQXqFO5JXjaWm6WGfyz2kFhztiPDXfL6TSB0hdlm3CSjJ7JhHx9skg
	 Wm5JJyz/o90EhDpekWDYedG5oe5e4dMa+W8lQxZeE9IrD4x+r2F8vuvAjwpYG7lron
	 XQJPmAHJ+r8PznV1wFcAU/f9OHDyeUxx0XJmpMs7kxTwD7PkM2irl3LQd80O71iDsb
	 afIgaof0pmCbFG0O2aUjbmcmkSIs+ywmSSC1j8DOOUxxAm4N+Q2ff3Tul9EYIcAdR/
	 YH7XvE0rJDX2jUX5qTi7wjKSwvcVyqjpiuq/dhWsRIMA0yxL2H59t3e67bBEdeCrmd
	 uCkNpQ8YSWuML6cQiuuYIeR/qmurWsKV3K7dly7U5isf7FNiy4g/Vco0II+DKpEJOM
	 I4FHhk//6Asz00xUmVf7EmkvytMQaL/ftqFoLbYhKR6BF/tsqEoRiSq6y1OZjyTKWb
	 qedZTxiR62yja8XQ9r2PzvOXdsOHmfIEHPuC0voCNQVdT/BBh694BwW4o3ZjKhhY37
	 Yv3+nh3ILU6NsUf7vi0dUJDUuBpXjJ0aaeU+AZmdMJbIvVm0JSGAtUYwxpr8sFPKRM
	 NsNevc6xnqZnwvf8Oaqo70KQ=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2134F40E00B8;
	Mon, 14 Dec 2026 06:12:01 +0000 (UTC)
Date: Sun, 13 Dec 2026 22:11:58 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5ase00344m.fsf@kernel.org>
X-Rspamd-Queue-Id: 98BA4120006
X-Stat-Signature: 88wxiemu6ynsujxpru9xhe9xh3ubrnjg
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797228770-703222
X-HE-Meta: U2FsdGVkX1/jIzdvICZpt1lc9OvAk44r0NsjdKA8h4vGOMBFSYAmMBOqtcTlhZUQT2qIpdd//dnHdh/3suibHOpFplijv5BpY8Iu4eGgZN+rTZQUozEh+0kZyzoyOGfNBqyuqobAhmuqpwBSoji/m0ClOHYKcVrKqHKRqk+qSxcZKswAy6OBlY9vVan0FYmGN9RlPKD8tLGyZwvZT5DKad7tJ9rUy6YjtfW3UDF1EKHjIz5q9NCpy+qIs30H/+iHpTCe5b6R7hpPX9dY3N+AXqDKTo9JoeeBQOVv/swVvRuM0r6HuPptuBoQzvuD84xCZH4b/fCuVIzWH3EPy5y7UxloJPf9o2NnOKQ2rSKXhxnhwP8oDOOq39PgHZlCNRuRlJGVzlXkTATHIGHNvXdgwBLzCO9ScyjXpb7m7LVIhLkWW1sL2biciw2DqS6AqQPx3qNx41KMrYBibTbSVfXjC1g8l0NGTbWLB6Myzo9Jl9cibxhElkwkJrs4lEWPyOC5BCbzcwZE03OGc/EnDc33QJEa8xytc7dqQxRVVE0H00l3u03+cptlns8coyixxguNl5PdiyLCcUqQmwwOd1DeQMv+2kCb6bs4thnugSanGeWzTW3b1X7nXzddjDQ2ZkXWEtGC30yQX5K3KAobaIAjEzJZsu/oQqrdJlhb186tXzhM4xxkEhJnN0CWTuhq5fB3TTaXvLGgPvDNPHGCdZemq19049EXhHRPC4SvFivLm69KFWiMKB2lzmTAGNVnx4U3vDJ2OwJb6MGC8FSQ0cOYnPyqeLVjeokRuySLW7N0tN0DDtWiBH121h4K0eJDBpG5uItlBNZT5kFLhexvu7BiIna3p2qRQyXRl094yvC5uTXYA/2p34tG3LAHl22Vn6YIr0725J1eJlEvT8aYRVLF3iIqZUvbS4jOBN+obj9jhlKBxiUeOrg2hdGiWt8Om+9lTYnJrv53zn0rS7mkTiX
 zKAnNxmz
 s2F6MmY9gTjvZccyDkFkgqHKxn6dzAuCKIeyIkIyHTQ6LsJPddjsyhtV8LbWmOACwNGes3b+MlkwShnWCuOyC+VG8ql+rjWdqL8ra9hReTCrH+AiZk121fNBi+AybZZp/Du8+tMvveAzozKcGYs9oblQ1iRD7CldRricCfc9mzDswl3t5OWgpWev40Vy6JohBogoMsV2+YWMkiSRwG4Hv0T1Wt4lmGOvJdfXenrWrvXFJFjW1ieQMprV7vPiLB2OKkxKro78AjDH+bzRzGzVVmf4kTdVRY0yQ3WxCsvMurt4fYB0AHWIFcyukj9jgG+9MplB/gBrmor/DZd2M0hx4ejFbG3O50kFQLEWuqVtaSBiHfbaff/IG3qXX8nJiOSlC8iudsUbUJHeqOLjFVNQhBXauBg3G+ZCsjbMH5LnEec0Be/Ysan60KyYfz+9R5Wt3xVXN/NIZQtuqaJ1xpRm7Ok/+SQu7ONy5tWuU8kXi9QsQh8jDAnMJ7dubqaxKdDu11k0/m565JK1ljQ0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:28:17AM +0530, Aneesh Kumar K.V wrote:
> I took another look at the arch/x86 callers and identified additional
> users that do not need zeroing. I am updating the series to preserve
> their existing behavior by switching them to the x86-only
> set_memory_decrypted_nozero() helper.

I think your whole API design is backwards.

The function is called set_memory_decrypted() and not
set_memory_decrypted_and_clear_memory().

If you want to have a function which does both, then you should call it
something like:

cc_decrypt_memory()

or so, which does

	set_memory_decrypted()
	memset()

and not redefine existing interfaces, like I've been trying to explain for
a while now.

Then you can switch users who absolutely want to clear decrypted memory to it
and leave the rest untouched.

But I'll take a look at the whole set applied to get a better idea of what
you're trying to do.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

