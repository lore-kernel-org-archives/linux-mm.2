Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68464606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=I9vV7Lta
Received: by kanga.kvack.org (Postfix)
	id 905BA6B05B2; Thu,  3 Dec 2026 00:01:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88F8B6B05B3; Thu,  3 Dec 2026 00:01:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 756FF6B05B4; Thu,  3 Dec 2026 00:01:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C6186B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:01:39 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 49F7B8056A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:01:38 +0000 (UTC)
X-FDA: 85501473876.29.85D8E94
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7566C40008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:01:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="I9vV7L t";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf17.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796274096;
	b=z5urHq6jXyFDndpkjQPYQG2mqMo+mC6JF3wy5ucrfr9haUrjSnGWCxZWr2/yxnkAjpcPe7
	iLJ7K+upg7aIyhtqRYdwmpp0bAm5oYsmsUJW3ewh2s5UygqR7PklBVxIKfTlWGZEF4nAAK
	5TlVZoQsYBX34bsoQz9pS9Jsrd1bI+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796274096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0GX2Ks9iNHxhMFY/ff51qo5Yoqvxj9/GfOOK9tze5WU=;
	b=qo4MZpt5/dEE5bkUjLf3n28PEMuMmbymUhcb4b8X1N2fVuTgEiLij1fI3cxAwv6CDI4qYP
	En5IOyFu1K97s9erIpU/ORclfkX8aJmnWCtnacQCV7vkFz6NFDNPhv7EcnMESayKnKU3W7
	oPUhO8oYrOoxrp8gwmWxfYbd2Vs7tI4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="I9vV7L t";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf17.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=0GX2Ks9iNHxhMFY/ff51qo5Yoqvxj9/GfOOK9tze5WU=; b=I9vV7L
	ta419xF//Stw5UT8webamZnnp5eTjIY2j/qmUS8kG5Nf7wgs6RjgTesTr3o6xDBSjOYkPU/jV6cx1
	WQ+ofBG8Xzq4fb6IeU6MZuyKKFFxOJzPli5dBtaotezQJ+A6qMCARn7q93tmDov0csHVfihx/YYN9
	ZhbM0JmmTE30N0ckqlqqeC9srL4dX2HXKKkYq9pJukIAW/OxDJk9PXKjlchOb/c+8XzXoelqt1W3V
	aKCqs/PunmQ5UYxjRKF94ji6QiNpNfxXBXfm/R5qCc5GFD2Hg/PzjDRy0BbSmV/AQ5KJyQfu2Ablo
	dpgETd5Ou4L8f7358/j0iuCf32yA==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYywU-00000001zIP-0IIf;
	Thu, 03 Dec 2026 05:01:14 +0000
Message-ID: <b5ed3337040777b96f5e218368445e685909001d.camel@surriel.com>
Subject: Re: [PATCH RFC v2 01/54] riscv: do not use P4D entries for the
 linear mapping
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
Date: Thu, 03 Dec 2026 00:01:13 -0500
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-1-723f1e33c3d8@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	 <20261126-generic-set-memory-v0-1-v2-1-723f1e33c3d8@kernel.org>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: dk6u4ajfm8mdjmytuqrie4a7qyqse5wd
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7566C40008
X-Rspam-User:
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796274096-303902
X-HE-Meta: U2FsdGVkX181v2x+ntk4eAR1X6GUBihYoNyy5j3CMOhRmyU8dfDc+CPUP2oVN2a+1Hw9NAYsZ5AF9LgDcSGcrGrlRUo5/H6XF2NBMpdkmZkoAMPzpCxou6ztua9/Vb8g0XKcOWQ1cp/hRvdvjYdBmqiC/5Awj7ELDXTQgIzxnsUTrJrdymPro4SuJ/29s/YXp8BpmkJ+ng/b+IQ+pWr0fEj2fR/XPRfJDefTkXS4sdE30BL9aizly0/lofWLQAPcUguodLHi+W57nojX82DTSznT8PG5B7uHApq6JOvn3vo2uqoarKuEFiKNxTr5Y0UO788yF4J2IBksiMnmpjsXfFaUZtKvKgxFHCy5Jmt0BSUjfBoE0w8sTNv81hh7gnXu9Le+NWx07d7AazAihKgBEIDV1AdtYreBYkmQogM0Gfy+RLNw8kQ7FCd9o0VlZIrKf+d7raNk3D6eFGl8Yfoc2AK+mo3TqriRCt0UMGrlva9/KrgByRY8QqvbMBsLSAk2B7WUx2MPJQHVUmau9ALXdGQhdp4jwQk69VfY0VBQbS9oy/OuXeelTgMXM42HDn/kLhpsGetc+94iCj0JUPBK7zP+gxUA3jmefXbPzEZIZ8Axwdv6lCdDR80UGRQXDaigVTpjBKW44R39j+L3EiO/SascPdPlXwy0sVxb+FCaSmR/No7Q4XrKPL092gO9Y9aV/b3TtRb6xlqDo2pphWrQxR9MwMO6JLtRTJ1TNmAGWU770uhRyWwjUaZhC+zSPJi8gUXomsDIrGMFAJeZGQn4NitRQPt8pjSQLR4KqJaFYdKb6W/tUQ8+0FMZsfS6OWz6TsuQ5Y8Br9y09yR9vVALAhcJuQkaLrOSOdqCVCXI5r0L7AcoliVT/jn5eViHXlibrS7p/f4nG4f5mSiNtt+jVFJV68QeTlC4+OcOofuheFjtCap2FnRPeVBAMrb9EcfzAOJZFqo30kHuneeFKri
 T2+JHeVE
 7rCElC+Gpk1xdsyg97KKi4MbTUIa7hGRMJ+8uSTEVpl3yh+UjpihZQ7ttxOVk3IxJJ2SxEEbJY1A81BUzGdOHss4uO+Do2PxHuWxFFRUpfzDHA6czvLNYosBZCjzWbzkxwo+uZWh+6WwKjApCpxU2qdZ95W/AyXTJIM/VyjKyJBRt+OEX67r/UPt/+wTgBDOtGX4DoPA06UCm21jnqw5yUS3O14k1txUWDwvUmD0VOPGlZfdAUQHZH/6PRjTj4SSdl5MCV0V1KJscg+7TWwXFKfNn3AsOJgLOhhzk9pzve5BY1r8YJYlSEkMcW40CxQblEMn2J3Awi3NWaqrA+HgZEdvApASd1qb69U89TTDrc2l5ruh/3ftf4TskhKHvSrdL22P03am606/F8s36FquGiXIn8VAfp0ZCtsblQdRTTDYAuM5VLQCYHgXB/hqgOYxlWXT2O3DTpcLdPjeIB8knnu9Bt3gKptzkiUSCMCJzgyeOt9CsjGmuUcLyT2qA3DYbeinn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> The linear map uses P4D sized leaves with Sv57 since commit
> 3335068f8721
> ("riscv: Use PUD/P4D/PGD pages for the linear mapping"), but riscv
> has no
> p4d_leaf() and the generic stub returns false.
>=20
> As a result, kernel page table walks treat P4D leaves as tables and
> wrongly
> descend to lower levels. This affects the split in set_memory_*(),
> kernel_page_present(), ptdump and the hibernation page table copy.
>=20
> Stop creating P4D leaves rather than teaching every walker about
> them, as
> commit 629db01c64ff ("riscv: Don't use PGD entries for the linear
> mapping")
> did for PGD leaves.
>=20
> Fixes: 3335068f8721 ("riscv: Use PUD/P4D/PGD pages for the linear
> mapping")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Acked-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

