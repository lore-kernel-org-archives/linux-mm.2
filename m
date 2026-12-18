Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DAA1606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyWLX1IQ
Received: by kanga.kvack.org (Postfix)
	id 9684E6B061D; Fri, 18 Dec 2026 14:56:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9196D6B061F; Fri, 18 Dec 2026 14:56:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 808A96B062A; Fri, 18 Dec 2026 14:56:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5CA966B061D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:56:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CB3EC4093E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:56:17 +0000 (UTC)
X-FDA: 85558160394.12.57491C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3985C1C000A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:56:16 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HyWLX1IQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623776;
	b=pRHjueKh3sEYYV+jT5dSalk5XykH/9UnM//brLTuxDMnGJx7wdVVMOLMJ6NGXu8p1DSVwf
	okEwbeMJByfTHCKNosu/uw31y4wIqnZlvykXZfSuE6mnAAXkdlo5Rb2mGwbWwr66e9FBAR
	AuJzpKyN6BOxzktW/0f3QKpJpKQzkEo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pRr+IjxeEpID3dIdjnFZK+aeyNjljCmoQ6QQwNlmL3c=;
	b=tB0fXlqR/Nw2Ye71FjsGcBCrfWWHFaa3XtyPxhN0JHgBq7Mf2uVpcQELNY8DH0TyaqMP6k
	k2ncDqBQR50FQkMGl1eRcLFlAjK3rrGUeQ/piVle+nr0x8tiFyalhYSwm+suJbAvl49CRS
	zgQ+Svyp90kpnweSYTOFOf+WSetiwvg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HyWLX1IQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B809360F94;
	Fri, 18 Dec 2026 19:56:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3E01F000DB;
	Fri, 18 Dec 2026 19:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623775;
	bh=pRr+IjxeEpID3dIdjnFZK+aeyNjljCmoQ6QQwNlmL3c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HyWLX1IQ6g303I1HnR3B1Z/kt0sbm4Rfcq7uCzT+jOxYgGlWAGwX/gminwfj0r5Sd
	 GnMk8O3JtKZMqUQNPIr5Pn0tQkPmB6SjFC0Js1itFl90yATczXQb4b8ug3Pmel76/D
	 /ykL6Qxp6OMfm0+s7mhOPOaYZYN3l03bP8R8L4OZEDZPDwefNuNEO7kvnKWWdun7wk
	 QK++3tQho4xwMk1CKGmxZ6IgISboT0YLekgPeWEMQ675wuXNKsQVgpcOmuRmVnEG9A
	 jDkVoFK3sEdSNgWI0RYBmVjO/SgXLjeVE+2xW3Gwp5P50gg0n/HxBNaa7wpFyNiR82
	 W+k9K0Nd/ZWjA==
Date: Fri, 18 Dec 2026 11:56:15 -0800
From: Kees Cook <kees@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-hardening@vger.kernel.org, linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev
Subject: Re: [PATCH v3 0/5] slab: ZERO_SIZE_PTR alignment and ERR_PTR
 hardening
Message-ID: <1797489676.123c392a062150c9@kernel.org>
References: <20260903203720.63689-1-kmehltretter@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260903203720.63689-1-kmehltretter@gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3985C1C000A
X-Stat-Signature: cy8cqh3xzehhx6tpm79331shegjgochn
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623776-700574
X-HE-Meta: U2FsdGVkX18qN8qNDdHZqbBUIXzm2BgcyQvhLaS5HGV8Y1cypANRlAqVQDZeyJAKZuTOI8Tc/cbV44KUa1hZCCWEMLU7Cyf89W9d+5HCLfrNrg96lFYNBq7ATP/AhH81+27MGjjgCF5CDcIc5r/3c63aFCuV+f9nhQcA9mc8XODr1dKFyhkRoc8rPmlGd+MfZnwarsV1ORfOk9HzxHoWC8xWh8N3QRb5yq9rxGz5ctee+6l0qywxRDkXi6wy78PjmUv2P/AlFwipRgFjFpk/aC4ZR3ccbjwyCifM5dvPutC9YTN52gEEW0Np6mWBqlES3LUYf8yBROyptdQQkXwCIjpP5pRPHYAwoAcdb+gmwArxiyOECANjhkAazIXTOo6hkfZHzgdAEeShybE2p98lAA4PeBxdyDimEN/RiSWTB1naNkgeaDXyhJo29poNYSiwCxunG9Marj0/5nKgziziDhCE5IRg6p7CSbQdCzFpwa9EtYyT69Ov/cRj7alepMfw8RBvcnWJKibVupc90bFO+2v2hnOZYZ93+F/2WRB3Zt5HOmfXdmNQ9RiT8313bG/wS70e7N+33Dln7h2zfq+UxDXjDH3QWliWBZvxsc0WTnIdKEfI+o1Z+w5bzNpywoo8xqoBHL6D2GBT12zeqGX8pDHmiwn4RPcn+3RDt595UMrI9vCuUtL7VfGGmEjoeyqJS9Y6zhAXaVAXDoR8NNLn9FwdUTd54KE8L4YytbX3VL0rfSS3zTweOyR/9zC60kBpRf5bOiZcQKBWGrZ8b6Db8m78ZNF38CCD1JghjdC6TJrQF//aaFzJ9AaA84WkidOmwSbHiJSOP7E2DrFpcxcAwYJToQIf423itGZqpnPFBy2gnW6+CIwTc7gffvVuThbTmTqRXf8G6nJNMwMPUX4Ta/rl2UY9jM+EK/HHux4fByr1CVVWVXqRJXdbQXKw0Ot/FUkj91XpAb3fDBdZYVj
 K2jlr8QK
 Par0nKKpKZxGVPc5/luyB+o0P5IJymOaBGfMo1uriP+b5UujS+Zd1a+XAJ0NV560WGEYXn0sJ+DbDTkrYhWpxUdE6cSpJReqYMSeukg7oZ23W2sIoLaV5qjpAu0+inlasD3FN8dC2Iyu9kNMRNWgATp7OF4AbLgyjsvvFLnoAA6qcCj8lo+TIIibO4kcKAV9qhHgfxsZXYqIEBL24fiENfoYfJX3BDowQS+ueumIG+jLTDYlbezfGSj0oxKmd1bmyJexJER6CD+7CQNZEPBNleQAYxtLLDUCN/rhLv/exJ5/AmIyLaBpr22KvZC/j76jxpkLUrzq5m9snrWF+l2ndhiiXS7VkafBJWexJa3ExMbHR5QHehTYJoontVXbpcsm69uV8qn+gwwrdgOe638CYzv3I3P1mAz+SydW4drKrI48lgpkl0vjUwaLSOEtRhin9uem+e7bJNiVjSthM2bH9riUxqECm0V8/0X6zxMxRDSptuLu7v5GXBIzRp0TZwIjPoMwXBAcSiceeRLAhJbDWa2TLZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Sep 03, 2026 at 10:37:15PM +0200, Karl Mehltretter wrote:
> Patch 2 limits ZERO_OR_NULL_PTR() to NULL and ZERO_SIZE_PTR. Patch 3
> handles ERR_PTR explicitly in kfree() and hardened usercopy, without
> giving ERR_PTR special meaning to other users such as krealloc().

Sorry for the slow reply, and thanks for doing this! Keeping ERR_PTR out
of ZERO_OR_NULL_PTR() makes sense to me, and the usercopy and LKDTM parts
look good.

I'd lean towards Vlastimil's suggestion to use WARN_ON_ONCE(), though,
just to avoid potential log spam. As far as fault vs warn, I think it's
better to warn to make the system survive on what would have otherwise
wrecked it. And as mentioned, the truly paranoid setups will have
panic_on_warn already, so no problem with "survive" being bad for them,
since they won't. ;)

Also, answering Harry's concerns, I'm fine with these changes all going
via slub (or hardening), too. (It's easier than coordinating 2, or 3,
dependent sets of patches.)

Thanks!

-Kees

-- 
Kees Cook

