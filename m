Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C828606A337
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=jbs+lU46
Received: by kanga.kvack.org (Postfix)
	id AFE816B05C5; Tue,  1 Dec 2026 22:36:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD7896B05C6; Tue,  1 Dec 2026 22:36:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9ED1B6B05CE; Tue,  1 Dec 2026 22:36:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 44DC36B05C5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:36:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A0019C01AA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:36:33 +0000 (UTC)
X-FDA: 85497630666.08.15E7BE4
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf03.hostedemail.com (Postfix) with ESMTP id E6ACF2000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:36:31 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="jbs+lU 4";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf03.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796182592;
	b=WBVfXtgfhodmkt95ECttweg81DMkE8/m59Rkkd4mHfAzHewMyYr9PaAD0ATL2y22X9Vfy4
	5A1wFXR7XClKKxc/sIr7O0QTYKilC32gDMqz+2+YVpntLDfXbENPrCDpMDRzg3C8jph0x7
	R3MG6KT0vUnHYQJ1ksgNNTF9iVFN7lE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796182592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ddwo/gm9XrdDhMlDPvwiUiryLqGfV1b2T9SzZAfcBm8=;
	b=NehqUTcoO2JVI4jxe8TLGNlc+5e4YHt7JHrc7gn34CQSkjeJAahoC8Pit7w2zknd+sQBjm
	75StQNVsYC1gU1mV1sN86+3PjW4IFi44rQ8Uv8/+mkDEK/BhxZNkjIzpmMVZOVRXQCDOKa
	Tce7wAGd3tAWxV+ZjDtBVSQ8H28DLqs=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="jbs+lU 4";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf03.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Ddwo/gm9XrdDhMlDPvwiUiryLqGfV1b2T9SzZAfcBm8=; b=jbs+lU
	46jfSrWDdVL3PrHWBwR1eQwfKZCg9Xeu/iikdqnf9jCZoRWrd6tH91u1Ae0yRBN3oWY4J6gYSE9Xf
	do7cCq+NS766JCzVbgBIpA8t1aXyTrVPUrRJGR/hsAKAbcckGStybnavAFLdIPP9oYH3GLdRhlEnT
	RyNMqSjSfEBkNPECKtn1W4MKLCPf4ta5uV4nik3QEbfEop4TZWU3MmMLoXIWoYNXQdHYWeMZPC00I
	/6zr1+GBihwsyjNV2tTL9L7B3SuKroMbbwrjM/fn58d7f2/crVWgV1pD10PIjVRkx+OqEwd/eb46x
	WvApToloMdJZHiaqXc35e32hfyfw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xYb7v-00000001kOQ-36rL;
	Wed, 02 Dec 2026 03:35:27 +0000
Message-ID: <8292b17b1ba085c97a62be401552da0d10ca2070.camel@surriel.com>
Subject: Re: [RFC PATCH 1/2] x86/mm/tlb: Skip batch->cpumask updates when
 X86_FEATURE_INVLPGB is enabled
From: Rik van Riel <riel@surriel.com>
To: Bing Jiao <bingjiao@google.com>, x86@kernel.org, linux-mm@kvack.org,
 Dave Hansen <dave.hansen@linux.intel.com>
Cc: Andy Lutomirski <luto@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>,  Thomas Gleixner	 <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,  "H. Peter Anvin"	
 <hpa@zytor.com>, Andrew Morton <akpm@linux-foundation.org>, Huang Ying	
 <ying.huang@linux.alibaba.com>, Sebastian Andrzej Siewior	
 <bigeasy@linutronix.de>, Juergen Gross <jgross@suse.com>, Hou Wenlong	
 <houwenlong.hwl@antgroup.com>, Chuyi Zhou <zhouchuyi@bytedance.com>, Xie
 Yuanbin <qq570070308@gmail.com>, linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 22:35:27 -0500
In-Reply-To: <20261103012626.2699661-2-bingjiao@google.com>
References: <20261103012626.2699661-1-bingjiao@google.com>
	 <20261103012626.2699661-2-bingjiao@google.com>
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
X-Stat-Signature: 95zuxwyneqd6ugjc61r9t73k6qzhiuf4
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: E6ACF2000C
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796182591-824289
X-HE-Meta: U2FsdGVkX1/phFTeZVaButgSLvAev4owRbuoxSlD90mTrdQgv5sgfgUWOceR+IZaKu4POjOwqIFj7eHbnatNN87DkkelU2vGvPwKTmeSaQDW+Uh9jvP250MtWea/8k+tjNsTNoNTaDooVFBwdbuVmefYf7keWpj7tMn//j+JYKq2CynUNgekmjkp4U2BTfBSVyH8SVX0LaqIyT/PuJWRAHrqkSrd+43js8In67EXPPVb4nkuFqDGkqsShK8Fb7EEtNgG4634iUtKHO9Z+yCmH/1s8N2h/G6qyt9G0eXiJ6v2AjIdXcgdf3hAiDvSMLj1Dh6lR8wkh+elyXbbSBKJ7hXr/X5SUFaKACHCV5U6tWGzAXZEPoEHSIu9lvg7nsUaKc7sd2gwqRNIlFf2GvdiSf+rdBgLiMCyyTOc+DXM5EuhB0W8nI2ggIws7SdUA63E9RkTtBzRGrBjBGDvYzAoAKg6pc3/qQ9X0f8xkkyjj+TXc2pKhxDL8Yn9nutGor1m46K0UR2lPa2J5K96IMNLtqqo5pDT27rp2/cGWzgKkFEbvrbjeMjR4kQLcGAM89l+CiMc+DG9Sc8VlpleQeFmnbEYoqOy0HDZwrAy8soES4VsJfw5itDy9DzJ6R7/rkrvmeVPG5Nwbj9w4UsIJF/ivmydb6iPAguyWnSfxPgaFMBsE84Q/kOHBcrB9eYetuvEUYI3A4bJ7oQiU2ofkwO/iOHfJeNMc0T3zu560YmtJ74EDbdJdOAEasNlvc5apSMPNIW+5EH+jlPy38bir9gW4irMtZxnrqediYAXHTdMa13SK6UKfutuX3K4/6iDsNofqktIxN7tAwW6f9tVTzsh1qdjTBoDjMP3T7U4ULgw/aqxo8mpOsohU93v+YfngLiMXk3sZMwg7QJNv6c7B996YsSbkmWqHOc6ltQESRdyeUNYRBtgTZMckMwoCaHXnYV8eFlqBkM+uM3ayhcoq/p
 c/RyoeSo
 +sq8e0B7DtNBdIcgDRShoiqFBIm40UVeb/eorLjeZUcGco6bXlvdBIqBW0ZzGZ1pdqKUq7HucErqfX2KQxNxlEn/UkRBjHXjmrGz3hyVIBGeeRTPO6U4JdFT4etZCtpOrZOrUqgg1rMVZNTQXCCF/1s93kx6BiglyUgmPil0OFGoiU+ReutJ7PXqP30YjwLiXdCfrxrfI3Ox32GtP8eNfkxKcl27cZ1cm43xRPJQKIdV1a419Z/BzXlFXILq8CkUHy2DsTfAu3GPQqHa/pRGo4Pgmeon0hgXJ1y4thbKvrBDsLHzgHzG1EMB8jnRPdwnBysyt/03LalO1mrMUuZTS1X9bXdjYar8oFMOCh2LNOj8f8mjL/RieMDMWL//Z3LJ0J0KdLr2jUVB4FUrk9u2YKUAeRisuWS9vzeuAKKVYg88rtVhzAmo6oDwOY6qI+eC5ExUjL2HZuoC2gwsMuqh1THuueW0SwLx1/1r7/xd8cNpHzlSc/oNxrtS7jDaunsMpck5Bl46dv6UjxDEUlk5dYJmTkEkHtcmpb/eaCW1ZxI6WwWNODXa11qV+5z+8ZfXn7QaDA1MrkBihCyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-11-03 at 01:26 +0000, Bing Jiao wrote:
> Commit 72a920eacd8a ("x86/mm: Use broadcast TLB flushing in page
> reclaim")
> and commit 0b7eb55cb706 ("x86/mm: Only do broadcast flush from
> reclaim if
> pages were unmapped") changed arch_tlbbatch_flush() to flush all
> non-global TLB entries via invlpgb_flush_all_nonglobals() when
> X86_FEATURE_INVLPGB is enabled.
>=20
> However, arch_tlbbatch_add_pending() still unconditionally ORs
> mm_cpumask(mm) into batch->cpumask on every unmapped page even when
> X86_FEATURE_INVLPGB is enabled.
>=20
> Guard the batch->cpumask update in arch_tlbbatch_add_pending() with
> !cpu_feature_enabled(X86_FEATURE_INVLPGB) to avoid unnecessary bitmap
> operations on every unmapped page.
>=20
> Signed-off-by: Bing Jiao <bingjiao@google.com>
>=20

Reviewed-by: Rik van Riel <riel@surriel.com>

--=20
All Rights Reversed.

