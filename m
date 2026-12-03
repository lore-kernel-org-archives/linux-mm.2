Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7A62606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=an84mj+Y
Received: by kanga.kvack.org (Postfix)
	id E60AE6B00EF; Thu,  3 Dec 2026 00:39:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E118D6B05B1; Thu,  3 Dec 2026 00:39:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D28626B05B2; Thu,  3 Dec 2026 00:39:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABEE36B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:39:42 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A503D1C3DD0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:39:41 +0000 (UTC)
X-FDA: 85501569762.09.2A0C918
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf11.hostedemail.com (Postfix) with ESMTP id E562440004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:39:39 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="an84mj +";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796276380;
	b=X6W4htticxVLBK+1YaU3AV8B+xhBFK/jVa/xSjuHG37tpPBvDMX0j5yZ5DrujX5XIVcmo3
	A5fB2vte/EYP19RzBva8Pmqztm7bjh2kFWUluUg3WgQ4f2XHAA2lbTqRJNiuroIf3TsNca
	YSXKN2R+SxJWjcdenH0QeqZN/QXcSgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796276380;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=saVK/WuMEaIj7ZLYGc8PpGqccd8h6hL4NqA3n7emvX0=;
	b=CLlMCadOGvfAJGXqkZXn6yMrRm0tRgZJG9FR5HkNWqz1PoOyM8lPakcUNDziiGV8mVwZs9
	SXDdE+5jjwxLn6Rw6aMXv7ol35ZN2aLoCOMAIGcl8Adr3gv0+wlSc+Mm5zdCnPnbJ4mviQ
	SrZopZYKx918YhNdE1h70a/CEELKkNc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="an84mj +";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf11.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=saVK/WuMEaIj7ZLYGc8PpGqccd8h6hL4NqA3n7emvX0=; b=an84mj
	+Y3iqqp+ZapHzQL9og0HZoNM8tysQyJjOIb0xWpKWbY9WZKWCHMjp01p8rVhiNwDPW6FFhjFcwPGb
	s5KjWW2xLLuGzX3obz/B/0hgegVF5lVoDqJ0MKElrBgEEQ1M5zUDQcyQ1yxqy5rk510V1nTnTCkgU
	+SMOhcF+u9B/oDMD0QGh+H/MU/6JDU/+xq4CRytv6J9sDRPrRw5D0S79xRe4xfyIFxD21moUJ/Hiq
	03xLABWCwsV3GV7KUZsTSCnApfDDKchKKBw6q9hEBxJiJp5OT2sgL4SNmZ3UOIXKNONOO7c6x/9az
	KD38J+FuLE5xllHgIqKfas0fU6lw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYzXX-000000022Ij-47GM;
	Thu, 03 Dec 2026 05:39:31 +0000
Message-ID: <9e2433f42c7282f4d666682bea4a76ad434fd2e5.camel@surriel.com>
Subject: Re: [PATCH RFC v2 03/54] s390/boot: parse boolean parameters like
 the kernel
From: Rik van Riel <riel@surriel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, linux-mm@kvack.org
Cc: Adrian =?UTF-8?Q?Barna=C5=9B?= <abarnas@google.com>, Alexander Gordeev	
 <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, Andy
 Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav
 Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>, Catalin
 Marinas <catalin.marinas@arm.com>, Dave Hansen	
 <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, Gerald
 Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Huacai Chen	 <chenhuacai@kernel.org>, Ingo Molnar
 <mingo@kernel.org>, Kevin Brodsky	 <kevin.brodsky@arm.com>, "Liam R.
 Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Madhavan
 Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,  Palmer
 Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>,  Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner	 <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka	 <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Date: Thu, 03 Dec 2026 00:39:31 -0500
In-Reply-To: <c3c18ce909cc9c16101c073650a7a1c5b779bb79.camel@surriel.com>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
		 <20261126-generic-set-memory-v0-1-v2-3-723f1e33c3d8@kernel.org>
	 <c3c18ce909cc9c16101c073650a7a1c5b779bb79.camel@surriel.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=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
 0R1hfU577aXDc2c=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: E562440004
X-Rspamd-Server: rspam12
X-Stat-Signature: 348zct3sscwhypp7dbwjk7ochc7sn7n8
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796276379-557733
X-HE-Meta: U2FsdGVkX1/JR+XzGWRB+N71Jlu7BGWvVUka8hf7+EORdwoY2xs/ThT7FUoMXP1/3ed07z8/Q7zHafoYTY9kGtoHhBzu5zaRiXtVLBJCTiReVQb+BH97qPtakzvk3S1i3QNS80HWs/atCtAhCaEKWGOGafvFiE3wtVWLPN5GbQCilonZYiOsTunqkOTYOXQiPqcDC7IJq3SwPJl6u2uF0+zbuITioo5T4n6Uq8epFeyXPaMQFPO3qzTqjMLAjzDXXZRaocY2l+y2DZ+/r9U8vyfEaaPPmr7ZRhrXei1D0N1Sc83lu8syO2PHDQeLwe1sVepm6OWKNy1mWgINIe7arMZal13GuUXYe4rryMRLnEJKVkRcsVfE6N65b3JP6lAu9OV/f9la9net72b9hNgThtTt0beLiLmhunSNDdSBUe/QP0IVoMBN0zisJl9MCofIzaSZRpVU4G1DSoyoq8xWl77GFQyK3ureQsk7G6Jxn/Ymw+lzOoVzCZ1TYdfqN/E9MsIMLKg/CsJz4rM34UBANDRXD5RKkvkgVsx/WiHE0SMd/7z0WTrVOFiKo+5V2yMNuzNvQthIunF/rA+CYTv/D0h0UcYW3mcaGXVywp1UnUnPzvX17bSxkRnVeFn3S9Qx3WC9hGbS3pw5pWKkRLiOdNgRx4YZb5uXN3+CemsUiNt3hLGinpgLcxZuOZiL3zg0CGY4ejNe8YJ6SUXjMDD3W2/S3ftZ8/z/dwzIosB3YC/QBS4etvgFK8XHXkeaysanaoWXjXGFjfvjhfh3EEkKdiD6bmIIxV9/gdXhGNZAE04d2xphQNprZgSJHGn1fqK+x/DoPypP47XA97lvwXKPlQ8XPX7GVpLFdSf0gOIDjUp4XqIO7ADQ4zkHEAF8HWcRXY8N0rns3ueT8QxaBqhb/3k7dj8N51VlCtUJIx1YAUKoXjP8rQLkWK6o1zaUHSn4n3oS6H/7V0ZedVF6ZgR
 Ndmw3NJb
 eqgrLRGxqjNH8iq8mF8RuLXcHHKpl+8hhYgaQuVGS4GsdJZQCW7AZJ0GiKO0j2VXwa0cMoYF4jfswvZ1kDFr/g410LYNXCdGceIBVTBR+8X3OIgF3KHVX8l6AfJoh+AfOn4M5/VkW8X04YRungTZ5ZfOgPexKTnR/wNKZV10C1/M1pgEugYot4DqYsrQFFkGLNQdar4R23nKLk0D6dS1CYX083IIo3nh5Fo/9hEluEQZOhr9fpDX9+h3ok4Z67eM1nmwUIi4DQB8KegNcg4bJqHz1O0va2J8Nb8OAcGqK3t1iLeyZClpJZF/MXj6hKlVl9gG4MxnrguaIN6jkCNTFCEdXzwOVrR4MO/TJa0bs1HWnWYPDFhHXDWx4tSlvLDdsaGV+8jTlBNIumf20b493A9C/GBxThSNmYr2lSSsd99LFujJ5AqMkAhEEqdKx2E4kdml2T30CHGDJ7q4vSiWqlQz9CC0CKXc5hGeYeThX/4QrFik=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-03 at 00:32 -0500, Rik van Riel wrote:
> On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> > The decompressor has a copy of kstrtobool() that takes only y/n,
> > 1/0
> > and
> > on/off. The kernel's kstrtobool() also takes true/false since
> > 0d6ea3ac94ca
> > ("lib/kstrtox.c: add "false"/"true" support to kstrtobool()") and
> > enabled/disabled since ae5b3500856f ("kstrtox: add support for
> > enabled and
> > disabled in kstrtobool()").
> >=20
> > The decompressor ignores these values, so "cmma=3Dfalse" leaves CMMA
> > enabled
> > and "prot_virt=3Dtrue" does not enable it.
> >=20
> > Copy kstrtobool() from lib/kstrtox.c.
>=20
> Wait, why does this need a copy?
>=20
> Is there some reason it cannot use the one
> in lib/kstrtox.c?
>=20
> If so, that reason should probably be documented.

arch/s390/boot/Makefile has the answer, the s390 boot
code is built for an older version of the CPU than
the rest of the kernel, so it can print an error when
booted on a system that is too old.

That explains the copied code.

Reviewed-by: Rik van Riel <riel@surriel.com>

