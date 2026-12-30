Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33BA0606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvvkUxFz
Received: by kanga.kvack.org (Postfix)
	id 466186B05B0; Wed, 30 Dec 2026 11:24:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 417D96B05B1; Wed, 30 Dec 2026 11:24:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32BA56B05B2; Wed, 30 Dec 2026 11:24:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 16A006B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:24:47 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9A9B7A6D6A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:24:45 +0000 (UTC)
X-FDA: 85601172930.13.F90D53B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id D219F40016
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:24:43 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvvkUxFz;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798647883;
	b=IYMtqo9w3P2yFTbv/D57j3T+QCYw2IccGgg730lzp1ZGsGnzkD+7VeHwYDAIoI5hrtHZav
	r8cfL4JC6I5D8iVNpV5uFp+QZF7ETrx92XvdYsJL00E0GzEGohvMa2LrcaglS078chxP0l
	nklV/UmDo7iv4OGj0LpIUN6gFnwrvw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798647883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0bwiNNm/7Gp0HYWwqwrYiAxkQmqiwcpeKOrv58F86ww=;
	b=czsytevk4cIh82j+b0K6eLZ40iT0ufLawwcZ+i0QiCMombkAcXEh3yEWKMTDJKQVaXjYrZ
	SntI36Z9CNRFHfz8AmWu6JKFDb+gvaynrbOlpfEGSXAUeJETwyCQ58Ukfd7kD5qVGINmvr
	oOJYy9LMsj4ko3g8bCdV3QXOO83E6w8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvvkUxFz;
	spf=pass (imf04.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3423C601F9;
	Wed, 30 Dec 2026 16:24:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E74D1F000D9;
	Wed, 30 Dec 2026 16:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647882;
	bh=0bwiNNm/7Gp0HYWwqwrYiAxkQmqiwcpeKOrv58F86ww=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YvvkUxFzgngucoasUu+K4ICtw3NjrYuxPW9IKxt7U8O5nwEVngsuaWnozmgVbAl+K
	 e6b/kGwKi5+9WEl1ZPdhTpYB+9IEAkpMiZJU+YeYDewOvnkzrRcV3QgkmU01o7nIJ5
	 YpM4nBfHe5d3l84iE/KQztAQYkUkmG9CwCHXBULsSKgsjuIasfvfy7vXz4SkuZn8IS
	 3ulC1Bkg70629hXuzY9PD8JB7TMhyvxUTpXtxubFhR/iegIQeXbJmRseplwML4NEfA
	 2Uo9TFyDfjXjC8LniwrfXlUiGjfhZVvuxb1oVlEPeCY1JIZT69FLUUx4knbAQJFRzw
	 84ljuZDtViARg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 5/7] kho: validate the bootmem array address and
 length
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.12384196765224233417.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-6-tatashin@kernel.org>
 <179861776034.2345675.12384196765224233417.b4-review@b4>
Date: Wed, 30 Dec 2026 11:24:40 -0500
Message-Id: <179864788013.942462.9275114343775295826.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1746; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=3A9ejwJLtY89NCN2qrYxHq9JnRJ6T2zzXkViNxdGDp8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNTBI/2BW1IdkhCwhqrB1Ds8+0kosuWBzNWWSy
 IeBtY92F2aJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUwSAAKCRC7dyhM23N6
 3sEVEADH+yZPsEo/OO6KvUMepUIxbdCNHuSXH5ucUSHr+ic2RYmvO6u8WqHMwlttcnZDe2cjbTe
 w9aZqnreStTtsz2dMaquXrGuZgte9u6M/WEgBMNWhm+YVXWLBtxNuw3f4oDS7/X+3meFWZKnq7P
 Fooy13X4uRXLv0EgcJh9eY4wpsNtHl8t8csOsB95Zd5D2KR99beW6vondDab0C8iFsu78zGfEbR
 XuJD7+zAgYVbGvAdIV46Bsi9WSlDAEieJPTYFQgx0xO6vo6a54c++dqGG71MYgUCvCVLTIBHCAS
 xnF8GTz2JNnlwxbg1Rqgr8vN3sWlQPD/6YLlxb8LX3PpYNfY4Xx288g/impM1khxfQRnKMarYDt
 mc7S5hVlVUOwWv+kLtJQdSrC1JNwNqnWp/vNA1OSSeZN1nLq7dTqOp6hKoaemE1J+s4TH+QL09M
 YMNN9tHoKkqYPQcOreBJI0L2Yj/bfGOGDYm+oHv4X5976wsFy8fEWCNaIGvvhv1db6dSro/PrYO
 SeaLtglJvRtPRieR97S1i2Rs0kDbRxny3EHQclQopyqcHl5uosJWYX6VFDeVVooSA5+wmXM1/8y
 L2rxfmuUnJslV8ZoJxKDJsJ0ixQh+kWgWbC/5K4Y5rP/AIMe03jcaWR9fJFJYNp2Q8WSkWHlW+H
 xtlFm5YrVivKJ/g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: u57qykshoszuybczr3971rm95nhog4dp
X-Rspam-User:
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D219F40016
X-Rspamd-Server: rspam01
X-HE-Tag: 1798647883-571447
X-HE-Meta: U2FsdGVkX18bV5p7tSjp+DEJ3yxYDKToiCsWz2qsQXpiDeHaG2qPOfJydqs9F6aGOt0qhPh3YQIG5a7hohfOAM8xrm7iErHcAwDnaWUaoXnLGHpKLd/1GM3F6DxCvvi7XKtRywfNRnFmlUxrf5z+tqAuk/TYhsiYxTSGdOb7K4EZ+blDmXwhGtqj7E0pioc59KxQwyIlfFjqL49RAJL45cg3sD5fDnYbBcRpvlgbCxmuwaat2TvQVgRJZr8UpZrGtc8tbLC0oYh3ehsWQsx8X4xs4WDnbu7j62RJN02qLCXxJoNA0buaaSw2YS57bq9xKccZ/ljXuc+ADSKYzSSvLSdu6Vz+xp6JkfBpYpItH3NGJ1pZhodKpjukm71mhCENDCJZSPkYa/Uav4/7afu0+7shBhWzzUOtNFbUIzOe0lofJGpuuFaBVws9uRLQDwflt6v0dzKJeoH68NppKobN7PP9gvt3N/LyvpVqySqIZquB3nHo066BUYcoQfT6KD9VGcsrRR3mxLRLtv8EMxaki5WOmq/EKu/QchaCe3YWxIT5dn93EQ14/K+zyM47EZfXCARif6WVmnsWhoBSqrn7iFhOSO4vgBOYj086BH3fVdL6EabTFcjXrck2gOptclmSY1ejOaOyKWB63vuPW5LYtaaoQlVLXdoNjeivf9qvwrmzqBuQS+KbryK6lclvMEEoLtz6zA9FXPW3V9e9o5FYFIsMl3+hkXoFtI46VpB8e+ZH9YWXrhcGMIeDKIRjM3Y11GXcm/GT1+s3ogrEaE7rRBOe6vyTGb57JGBukjAh6ZbZh/ekGinTVVJV0t748WuExCqXgjZHGXE2p/lXXkejOb6EU0otKajKJzr9nKtK8XapdFLpRS21TsiDnR1836lMWeA+hmCOQZ+QhdkVnBt+ihsgAYqh03WOMDlpoVf7RLA7A0J3vY2NHD1VaQTxOuoxks5HMczdZeyumJHvZ/l
 ULFmrKoO
 DJGFKdriSr2f5odFx1C3Ndk+FjIxmUj9zlRW124DG4suSk0CPE5dTdAUNm7kBFCpcuUtslNZ5yzyB6KPLf7eeVjC0SwP2/tzdsyISg41Du2zL/RdGwwcQwpiUO7pEfQt/jpmrSx1YpILn3zBFwSj3RzyDydiw+FK7Q2OLmRGGgYD3PP8R5BWsGrDFHQMMSAaF/hyIehHVym4eZbfFrVmO+FWfryaGTIoV92u1dZFED+d0hsYyiLWMuJpg8Acl71045EjHosbX24c8fCHmEoVSFJ9ZxqeEKElLIg+3eLQbUmAgHKRhP/h6oTliTxQjcmQuUrafi9U9U6WoiAQJoMgnBTd9jUXW6PgX+YsnclysMY2G4eOyVKG6Ae08Na+L+OWA3+ElXL937uCtfIjikgclt/Zqdjvxwzb4LHFTw/DoigWR/xY7wyHEsEu/F4kjqvJsYDOp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > early_memremap() checks whether a range fits in a mapping slot, but it
> > cannot tell whether the address is aligned for struct kho_bootmem or
> > whether the length describes a whole number of entries. A partial last
> > entry would be silently ignored when computing the entry count.
> 
> What is a real world scenario when this can happen?

This is defensive hardening  (which is why I omitted Fixes:), and also
emphasized about this in the cover letter.

> 
> > Reject a zero or misaligned address, an empty or partial array, and a
> > range that wraps or exceeds one early mapping slot. Account for the
> > offset into the first page when applying the 256 KiB limit. This lets
> > kho report invalid handover data and skip revival without triggering a
> > WARN_ON() in __early_ioremap().
> > 
> > Put the checks in a shared helper so the x86 decompressor can use them
> > before choosing a physical KASLR slot. It reads the array directly,
> > before the receiving kernel calls early_memremap().
> 
> Do we really need to touch the decompressor? Isn't rejecting handover in
> kho_populate() enough?

The decompressor runs before kho_populate(), and process_kho_entries()
dereferences kho->bootmem_addr with no checks. So a bogus address/size
can hang before kho_populate() is ever reached. Also, if bootmem_size
is smaller than one entry, process_kho_entries() returns false and lets
KASLR fall back to EFI/E820 instead of keeping the loaded address. Once
kho-ro allows FDT-only records without bootmem, keeping the kernel at
its loaded address is safer than randomizing into EFI/E820 if kho=ro is
omitted or overridden.

-- 
Pasha


