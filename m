Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83184606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 09:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoFPVPni
Received: by kanga.kvack.org (Postfix)
	id E88346B00EF; Sat, 12 Dec 2026 04:51:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E38366B05B1; Sat, 12 Dec 2026 04:51:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4F516B05B2; Sat, 12 Dec 2026 04:51:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B89096B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 04:51:22 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5AC161A0B76
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:51:22 +0000 (UTC)
X-FDA: 85534863204.03.0E0E06B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id ABAAA40005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:51:20 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XoFPVPni;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of chleroy@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chleroy@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797069080;
	b=ZWA9eux0sFeUtBDK/gT3VZTceWXWMlFe8aqRp4w7NK3ujM5ugEL2WYeVnUJMOr9CHVdhaf
	7uFp5uCHAnjRP+sDHpq19ErLCj4zgKTGqg5aIk3OEUbv2JxMuPopAkgt+7WkUIrWoocnNz
	TGygKjNzfJQNgVUKtCNSde6dd3Dj4E4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797069080;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SzlZuTb2fwcubrR6uSHyRoc+E5g2lWKewSnG17/3I0U=;
	b=rq/u9aJFN8rwOC7EWRhMtkAVWgtqkaTFrqANeHuFcdfImKZ8lK5DhlkTfdTewWX0nFql/9
	rCEwDIKCyMPsjR09e24JLZLBKHlmO0gCmrIx/aioZwjuyxkL3YvuHNXYCmavTY2WPo483g
	xQUyczVI1C94kHsIUy0coxDEsqqUDwg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XoFPVPni;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of chleroy@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=chleroy@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E704260126;
	Sat, 12 Dec 2026 09:51:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C95C1F00936;
	Sat, 12 Dec 2026 09:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797069079;
	bh=SzlZuTb2fwcubrR6uSHyRoc+E5g2lWKewSnG17/3I0U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XoFPVPni2kj5Yl6dYHSOA82Qj0cqhgwFbwBjFZSJT2rHbB9OfGCsQTa4PWtuMCStg
	 Zj1aqfQ6yrVGi0QV+H0k2PSV9Z0dSlnvbxvxU/MiIjxSaLh5tNABkFMvWO/WZQ2R3F
	 YEKfIPm2li6hfhA1RJzmMP3Wg8rDMZsbCM3A2eU06y1d8BO2m06Q/cxeJSGhRVE+ml
	 NWhSU98wEhR3G8UVlrzkYcNj0dApS6G4YHC1M9H2OxnQenWT/Q99tWWf/IjZSX2XRO
	 uXIBJm457LWjuzY3dw8Xsg4/BWSSKnC3ZMTYIgC97JppaX+kifF5JLgBuoFeNGO65f
	 letNeryZHaBYA==
Message-ID: <7eb47b74-a2ba-47ad-a092-6eba4c99b330@kernel.org>
Date: Sat, 12 Dec 2026 10:51:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] powerpc: Add support for 128-bit cmpxchg
To: sashiko-reviews@lists.linux.dev, "Nysal Jan K.A." <nysal@linux.ibm.com>
Cc: Jeevitha Palanisamy <jeevitha@linux.ibm.com>,
 David Laight <david.laight.linux@gmail.com>,
 Samir Mulani <samir@linux.ibm.com>, linux-mm@kvack.org,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling
 <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Usama Arif <usama.arif@linux.dev>
References: <20261210134202.1595683-1-nysal@linux.ibm.com>
 <20261210134202.1595683-2-nysal@linux.ibm.com>
 <sashiko-outbox-263549@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <sashiko-outbox-263549@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: ABAAA40005
X-Stat-Signature: b19o7f3poq5xraph4m5mehyem9xcaneg
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797069080-712643
X-HE-Meta: U2FsdGVkX19k96lvcXQocB/OmB//TQNAHm/8ReLEDBYU6kdESj3piojXiHhXebwBHz8NXXSa4zi/EMET3nTMalFxhzCMdnhqy+zbxI8toLG9VOgPX5tE39kOIm3F0byXnw2y5H7uVVVd22bVljK6OinY8XTVoJj30mcrQDelq9nFkPOIPzo98qYtoVURznkXvPt9hwU+UoVd/4oh1JOVMDTeOrKFZDtfVu+SsUKU2cW4xf9g57RiTiTwQ/ZgMSPMrXvOOwxdqaLjYdQawkzUhYaERvczjgl70J/1N1bok25Y5rOgN2JO+8dQut2v1cKa4zPWqDP+5dmbPWt1FP4ktgfs0Qzxtxh9FqWAQenRVss9j+sR32L70d4/TqCln7lB4fB2mjo0fKV0EA7sVoYvSxW+b97c3H8yF9KQrBvmmuvjrC9pJIXMaG51R/3fx6XhQNtzaQ9mFST98cr2M5nK1o+xf5OSNG79W+FV1vDOJdFVw8MQUzD7QkNXYaYPxrU+CrGonOsdpPNPSwE9KNTOwaKKRacMY+wukHEIa2qxymSrtHMJ54ennttVuOLmvNvyO06nmnhaWVUwAdbIO6Vh5fhBtFnt0dcFhMELb3uvlCozNMEKLeONPy8DVrF+/FXNUnX2RaXggT7XHPtlAtATWMVPghswPHSDwYVNYnwk0oiZHPivYKi6u37OiH8Hte2rVSQQJmDK44HIpi+WI0RLD1NfWITiUR9rNIrbk1XrqhGf4MGopN7UX9SIQ/BMide6hxGAU3rphqB9DF253+XpPcf1sAqZ5dcKZbivKsAeuUJISoKnreokVtgHAwId31aQwxxoSOQIEz0CxexF0mn5IwzjjcWQgD+DysbpQRUXnXz97engCdMmtHFh3CFqlKcVRTMxedx19rHqfpE6GZbvekyObxOPXIWAuKhE43F9i9yAJymv+EuPVtmWqNsNdZdaMkcxrs4FJNwyWERNBTA
 M7fEQ1GB
 4/3vlAhRT03q93XK2gqpeVo0FrWPyQliJXKL5jd/nne69x70mnDzkr2siqhogAxjXeDZ9XJGhcZhnS5zU6i+NToTaIGucoqGpHkClAeCdEM6UPNLQ8uMVrfMOx7LTO6GXr1WImM4oqTapdo0KjTeFArQ4xOgMFMDmi4ik+xtdXMgSQZYrnuApi+cNQKB5MScO4dSCe7sXngNdwqNmGn2QSLS8mvF2m6F/AodzzdE7TybfxWlYaHEnPVe2tvai0xgbCz8Y4x3jVEaK+tf5HzMipOqpljwH13culWsMRxKQKhFsOBv7rnCV5GoKJAXG3rmKxSRtQCavy5+Ld3OXN2AGMi7XMvbPlqC87dQfZpNxVsp/Ch7B+DqAgmqh8S9+kSKHe/ILJJb9IsgOyQc0J/oKbO56Ujpnz5Tf9dI++1pBx8HfJzUd4be8y1bYg04hlI8/C+eCJrNgqV13JlgRoaqIdzeOzIAyiQKup5IxYOlVc9t6ubFbmAHQIO1dQJV7Nz4pcX5Og+CiNNeNiqYUKmuPYRjpsn0xsZuhOcAZsFbwAmUjx8FUImUOzWmO+w1nCc5ZHvVysmEOyJJYw6xjC82jovZPXsuE7jKs3ECiTWsAN4JFSXesaVCAFsrrqzfDk1a9rFOg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 11/12/2026 à 14:44, sashiko-bot@kernel.org a écrit :
>> @@ -163,12 +164,14 @@ config POWER8_CPU
>>   	select ARCH_HAS_FAST_MULTIPLIER
>>   	select PPC_64S_HASH_MMU
>>   	select PPC_HAS_LBARX_LHARX
>> +	select PPC_HAS_LQARX
>>   
>>   config POWER9_CPU
>>   	bool "POWER9"
>>   	depends on PPC_BOOK3S_64
>>   	select ARCH_HAS_FAST_MULTIPLIER
>>   	select PPC_HAS_LBARX_LHARX
>> +	select PPC_HAS_LQARX
> 
> [Severity: High]
> Will unconditionally selecting PPC_HAS_LQARX on POWER9_CPU and
> POWERPC64_CPU crash Microwatt systems during boot?
> 
> microwatt_defconfig enables POWER9_CPU, CPU_LITTLE_ENDIAN, and
> PPC_MICROWATT, while Microwatt lacks the quadword-load-store feature
> (omitted from arch/powerpc/boot/dts/microwatt.dts) and does not implement
> lqarx or stqcx. instructions.

This is wrong.

Microwatt _has_ lqarx and stqcx, see 
https://github.com/OpenPOWERFoundation/microwatt/commit/4b2c23703c

Christophe

> 
> With system_has_cmpxchg128() hardcoded to 1, kmem_cache_open() sets
> __CMPXCHG_DOUBLE and SLUB executes lqarx via arch_cmpxchg128() during
> boot, triggering an unrecoverable kernel-mode Program Check exception
> because emulate_instruction() rejects kernel-mode traps.
> 
> Checking a runtime CPU_FTR bit populated from quadword-load-store in
> dt_cpu_ftrs.c and POWER8+ cpu_specs in system_has_cmpxchg128(), or
> excluding PPC_MICROWATT from PPC_HAS_LQARX, would avoid this regression.
> 


