Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70E5A606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buserror.net header.i=@buserror.net header.a=rsa-sha256 header.s=rsa_sel header.b=d0vOhNp+
Received: by kanga.kvack.org (Postfix)
	id 7C3E86B05B0; Wed,  9 Dec 2026 01:00:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 774ED6B05B3; Wed,  9 Dec 2026 01:00:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 68B266B05B4; Wed,  9 Dec 2026 01:00:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 522046B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:00:34 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B2411402F3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:00:33 +0000 (UTC)
X-FDA: 85523395146.26.885180A
Received: from baldur.buserror.net (baldur.buserror.net [165.227.176.147])
	by imf31.hostedemail.com (Postfix) with ESMTP id CE20220006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:00:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=buserror.net header.s=rsa_sel header.b=d0vOhNp+;
	spf=pass (imf31.hostedemail.com: domain of oss@buserror.net designates 165.227.176.147 as permitted sender) smtp.mailfrom=oss@buserror.net;
	dmarc=pass (policy=reject) header.from=buserror.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796796032;
	b=12rK5V3UAK3ovatpM2RWtmwlfqvISDspD5nNXKMpH+/PmdbMpYi6VtSHkmYionoDJw8Ech
	A1JV1rJVUEbRI/0Ux+siig/DtgTWVfaAMgKFsGEMe48HV7ny7RZoYWn6Wr0tXADcOGg+X/
	QOKFdrIqaxfo1q6sWk0/X/bZbvsS/i4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796796032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tiRQdB/hbVReKRaycMFP11inKltK9dGKf+AmJf8PVBw=;
	b=YStVyjvGngx1yLjtRMMy9xEaZ7ZD1MDoj5fptbrgQUSZ+DkMy4YbKTI5avsSWMQ52rM3Ce
	UvCfcySQV86BbMcahuQ8i6Fn3he8jhiU5ZYLJ1XLAfvAh37xjkRlHlLMejgul0ee2Lp4lj
	/wt9M80tgW1HXST3KN3al8DFPxvfYWE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=buserror.net header.s=rsa_sel header.b=d0vOhNp+;
	spf=pass (imf31.hostedemail.com: domain of oss@buserror.net designates 165.227.176.147 as permitted sender) smtp.mailfrom=oss@buserror.net;
	dmarc=pass (policy=reject) header.from=buserror.net
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=buserror.net; s=rsa_sel; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description;
	bh=tiRQdB/hbVReKRaycMFP11inKltK9dGKf+AmJf8PVBw=; b=d0vOhNp+cvSdJLOFd85o6WJAyY
	0tb8ZUaYLXOIR0AbsPbkOMCQNpmg/DAo6DhLgWRvnxdqk46gXEI8DaP/l+QhAAltkNWApUKqKbt8p
	nCIXIFdJ1gtonB/Yrgx5RovCoghzJ6H7kARNDj31OrWVBE7Tb1JaipduXneTgbYOboa8OcRtRS97x
	bkbo0Vako+Pvpq+CNMZsup/713/wxGuwlBojQYCb0fm5M1oMuEypr6vjecuVAhJHa2bM/ozPl7Qzv
	9YDwIaG70h0x86l8+TrIUV7Wk3uvVLXfTmpBd3shEG2sSLQ2woe2RKY8v/6JFRK65xUCnSuooICF6
	SdtT0a6g==;
Received: from 71-34-16-191.mpls.qwest.net ([71.34.16.191] helo=[192.168.0.8])
	by baldur.buserror.net with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.98.2)
	(envelope-from <oss@buserror.net>)
	id 1xbAit-00000002azs-0ySY;
	Wed, 09 Dec 2026 00:00:15 -0600
Message-ID: <20ee81ba-d265-4ef3-8ad7-0d6b5c861276@buserror.net>
Date: Wed, 9 Dec 2026 00:00:11 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v3 04/10] powerpc: kvm: allow flexible PAGE_OFFSET
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Arnd Bergmann <arnd@kernel.org>,
 linux-mm@kvack.org
Cc: Andreas Larsson <andreas@gaisler.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Linus Walleij <linusw@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Malin Jonsson <malin.jonsson@est.tech>, Matthew Wilcox
 <willy@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Michal Simek <monstr@monstr.eu>, Mike Rapoport <rppt@kernel.org>,
 Nicholas Piggin <npiggin@gmail.com>, Nishanth Menon <nm@ti.com>,
 Richard Weinberger <richard@nod.at>, Russell King <linux@armlinux.org.uk>,
 Thomas Gleixner <tglx@linutronix.de>, linux-arm-kernel@lists.infradead.org,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, x86@kernel.org
References: <20261116124832.662455-1-arnd@kernel.org>
 <20261116124832.662455-5-arnd@kernel.org>
 <afebfaf5-f3ee-4234-875d-e5ebf1ee64fd@kernel.org>
 <83495d02-4e09-40f0-94fe-e57a1e73d1a3@app.fastmail.com>
 <14e28b99-12dc-4000-a704-8b46cfeb3c0f@kernel.org>
Content-Language: en-US
From: Crystal Wood <oss@buserror.net>
In-Reply-To: <14e28b99-12dc-4000-a704-8b46cfeb3c0f@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 71.34.16.191
X-SA-Exim-Rcpt-To: chleroy@kernel.org, arnd@arndb.de, arnd@kernel.org, linux-mm@kvack.org, andreas@gaisler.com, akpm@linux-foundation.org, dave.hansen@linux.intel.com, david@kernel.org, hpa@zytor.com, mingo@redhat.com, jgg@nvidia.com, linusw@kernel.org, ljs@kernel.org, l.stach@pengutronix.de, maddy@linux.ibm.com, malin.jonsson@est.tech, willy@infradead.org, mpe@ellerman.id.au, monstr@monstr.eu, rppt@kernel.org, npiggin@gmail.com, nm@ti.com, richard@nod.at, linux@armlinux.org.uk, tglx@linutronix.de, linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, x86@kernel.org
X-SA-Exim-Mail-From: oss@buserror.net
X-SA-Exim-Scanned: No (on baldur.buserror.net); SAEximRunCond expanded to false
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: CE20220006
X-Rspam-User:
X-Stat-Signature: khyz4ubmaabojg4zsuuiupniu5rjeq4f
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796796031-821968
X-HE-Meta: U2FsdGVkX1+BjQdfkLRnrbIk0wHUc9m7ig5wk1JmCv1/L+WgjVD3vkwNM48ZABMGm7AYkZwXd6JbHNBKgg9OOvwDQ+uMuxrNBwTkH5fGIL/7YH96ynTeO/a2ll9lM345uhRQVKqwTVIjps/GPnekCjVZ/oZShHok1vUYrxDf8f79rAYkWfdDcJNIxqVsSdavGp8hlAgc02ncfnRLyCImQgLCioQffgC33LSmqd+GKEs/72bBq20bPtBNk1Fdnw/ij+mjiaNN+YUpeLzXpI3hfW0LPqaF3qByeNGdHISc8qcZzdlb9SdTtwKlhuJS74Kyk/IoWCKncmWziB4Xjr8B8qJZ97RESwNtkIoMUN8cChS06Q14htwpgxfl/JVAPKDGrsyrKVSKevIXADcwDismsqcnYwmrm4QE25pdzNoBrwP9Msl9eal3TNclhhclJ81rXCdQgOZZRyH5Hz9e6XqjTtqUNY3PRtRmwV6ZZYD5Oj1C54jTtxuV03rS9rDjwm2IpBcQuE5GH/bzbLRrzhAPjfguE7O6W9RCF7aatF/kz1RjYstEFXlfZxbc6rXK+Kx6iLA342OygB9e4pWZRNaIp7YEE6kKmOzrErYME41Kntd/TNZ1cnWKNC/x1uejJX+hvQgpB1YqCJGQVtNBn6QGOvVnRxhpNvcPsJ2zWERhWgjozzYeKyGVQpPrgngnrAPsrNXurGXYt1wKCiNKNWFtWJBb8UU0FeqvXmROUjlUvSJ9cjeJ0rdrK5b0KVSkP5//EOuGyDterrWtMCB3goZbB7qZSJS7WvHXJ+VEvSZAChDoxH4BT6sGwyJM2CCf2Qpuis8s3zqqnTRtUP3DzEm+ce0sEMmVp7adwwlYWnvStf39X9rsuHJY2DR3MlMy5CdgZ445KHDz/EhvYEbZNkFIg8PYFJj/DyIqIwZPaOSQvLSmQb6M2ku5fjkgbptDd+3D6LZ9fqeiKCk34Cdjsv9
 HDcgiD47
 xPIzFoJAo7OB99klzdlkOMuFOWTT90B/idXQVT3lgv9mtOhq+TEl/YXXS4DBInF6KheRd9mHsg3GcU7Fc/0pglQNuyzE4iqsxfcIOQpPrpN32dXpCn+5KVUW1oJSaRlGa9rw1kjhYt4X61fXjnAs7E4dXhvFyl0HG0+3aj0PbI14GAAkJa8ID8xHesfR0Rv4ldpYrfMUZ3Evv1l2vXQU/RKB0pj1h+tUR/fe3xACO3oM7evveJAu2t6hrTWXNH4/aK6S7rHVbRq6MIal5XGaKnvk7nTtI0rgS+Hq1dD4EpQZG7izhGXFC90kG0GOeYkLTlKLIcgKohSf3WE+el9IcXH2A6z9LaSkREkNFRnUiJ9o6DMY1WXNSeY8W8zDU1yTlKl5uZryMNBlIGQLjOPPNRJex9uSfKrRRwLrwJwC9vuIOhv87ogGPMO0BhgV3xUg4TIiebMqfownQRTBwCMKaz1+sW4pbASWN3UkRiVboLEyjmASYaze3KBJSky6RWZ2Fa2Kq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/17/26 9:11 AM, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 16/11/2026 à 23:54, Arnd Bergmann a écrit :
>> On Mon, Nov 16, 2026, at 14:38, Christophe Leroy (CS GROUP) wrote:
>>> Le 16/11/2026 à 13:48, Arnd Bergmann a écrit :
>>>> @@ -115,7 +115,8 @@ static u32 get_host_mas0(unsigned long eaddr)
>>>>        mtspr(SPRN_MAS6, 0);
>>>>        mas4 = mfspr(SPRN_MAS4);
>>>>        mtspr(SPRN_MAS4, mas4 & ~MAS4_TLBSEL_MASK);
>>>> -    asm volatile("tlbsx 0, %0" : : "b" (eaddr & ~CONFIG_PAGE_OFFSET));
>>>> +    asm volatile("tlbsx 0, %0" :
>>>> +        : "b" (eaddr & (rounddown_pow_of_two(PAGE_OFFSET)-1)));
>>>
>>> I think this is not valid.
>>>
>>> With PAGE_OFFSET equal to 0xc0000000,
>>>
>>> Before:
>>>
>>> eaddr & 0x3fffffff
>>>
>>> Now:
>>>
>>> eaddr & (0x80000000 - 1) = eaddr & 0x7fffffff
>>
>> I'm probably still misunderstanding the intention of this code then,
>> my reading of the comment was that both 0x3fffffff and 0x7fffffff
>> would be valid choices here as both are below PAGE_OFFSET and
>> large enough to alias the correct set.
>>
>> What are the actual requirements for the mask?

I think the patch is fine (though I haven't tested it).  We just want a
user address with the right set.

> I'm also struggling to understand this so I might be wrong. My 
> understanding at the moment is that here we are looking for the physical 
> address matching that effective addr in order to find the 1:1 MMU 
> mapping. The particularity of booke is that you cannot turn off the MMU, 
> so to simulate MMU off you have to have a MMU translation to translate 
> logical address 0 to physical address 0.
> 
> Therefore IIUC the correct calculation should be (eaddr - PAGE_OFFSET)

Besides the issue that Arnd pointed out, eaddr isn't a kernel address.
It could be any guest address.

> I guess we need some feedback from Scott Cristal Wood, but I have not 
> seen this person recently on the lists.

I'm just "Crystal Wood" now.

-Crystal

