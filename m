Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A9AE606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l9jKBPCC
Received: by kanga.kvack.org (Postfix)
	id 65FEA6B05DC; Tue,  1 Dec 2026 10:21:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6377C6B05DE; Tue,  1 Dec 2026 10:21:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 54C826B05EA; Tue,  1 Dec 2026 10:21:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 351726B05DC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:21:06 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BE71F140EEA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:21:05 +0000 (UTC)
X-FDA: 85495777290.26.0CCAB2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 18905180014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:21:03 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l9jKBPCC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796138464;
	b=MKMl1p7WxPg1i6u185ny585qcX0wayK3W6inOoKkXZkFq3XrGpsBHDS515g1wzNFIsLE+t
	cMp2FKwXEYDpyDvt30y8g1nJnWhu65b9Sk3VfoJo9Q5R/qROeWOCumUXyIDKoxlx3eLRnk
	FxonR8v1rA/1kThpSI9gGflSy94Y+JQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796138464;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=majpTt+IcV65Kn3ekh/MFsNmwr21KjrB/iiqft6T8LE=;
	b=UFfI7xiD1OTfDXZMSkuQs/IrfhrZebdOyktax8nQ+ac9ZOfesGny7xqBXX3xK68uQgM8F+
	T+Uuo+Pbxb60tevV9VtiXApfZchJhJtmhhbbH8MyHZK5wv7Gy61+Yt/Jg5xw81b6wgOxAL
	Bmj6zz9z/HhGwKTOAjWaLQVvvayBgJg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l9jKBPCC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1258743912;
	Tue,  1 Dec 2026 15:21:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C7441F00897;
	Tue,  1 Dec 2026 15:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138462;
	bh=majpTt+IcV65Kn3ekh/MFsNmwr21KjrB/iiqft6T8LE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l9jKBPCCM+xHYz1Sf+bU8GaUXc80a8Ua3fVXn5w/EI3yX+wzMvVcxmaPUqA2Q/jWb
	 tl4Zm4eV4gVrlxZs5l1my9oZN5lIHSXuzHUGdzM7flHuc1fSF92hieIA088OXwCfqu
	 6s36szVT2DsZEDbrro0fcPhIUGB+5wvjrvtXrrZPRh7xfNrSu8yX+MWoqxJcRR47wC
	 4lZljNF25c5pYY+iRy73UenBR9zUYKU8oEDq+vzO0YGtdjtSIksSiYTmzMUhfRIrsI
	 2ckEjr0leYdILWzY6qI7Xx8Z8OD/Btsvqx6Da6QziQm/49ihtHi/Uo3aQzpBYMxqDf
	 WH2EQHSLIaW+Q==
Date: Tue, 1 Dec 2026 15:20:47 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Jiri Olsa <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org, 
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev, linux-riscv@lists.infradead.org, 
	linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1793718940.git.chris@chrisdown.name>
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 18905180014
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: cqxkqwy5hp3buz57khes7qsc47hwfuof
X-HE-Tag: 1796138463-389007
X-HE-Meta: U2FsdGVkX18P0V80rW3CWSffQw9xVLgFiDdwzt+7kocroy4eNIs+9YjJpKwfbD74FRhEofOaU7JjmZ0dGOKPY/2cqDaFGn4yIYtmsoQEiX/OlOG7asPV/zm9TP4/z2KL/cubU8CwfCpKbArfuI6Dh6esbMAEI1U+gk2gGcEsl8+IyC7Hkewf1RKLdlWM4QBxMCPcaCCFLMI/qdbPVim/KKPJT/QyjcBR/DILnz2NGr9lo7wyVit4V0OZND9n/WLziBYIB34faTuc9vnvKnYM5vR7CpkjUtN/4lHnp4wke0p2wcp/KNSTaqF71jkvM+c/2Ys3OVJANleU/4/5QeY6tQ9L1o7spx6VvgiDooXjxKCPuRLUvCm6nErNBcVLHB/TTQ36V7KAdWi8fnYTwJYQskUc49a/M5FjNjnp58/ncTVUpU/bXC8aYp1VjL6dmrpd2AJm8OxiqpKjPha/LYSWNPtaZGGxsWf0Y5ab+fPePGLrASN7lnEfsSE4NR4ktkc/89kQDoXOeJmppERRpPJV7NL/M9jlQ0IMhMcEU1HrDPclFdkMBz7pz6C1DfTXAZDlatz471NK2Iil7ZaV2w2EHxnQnC9hKiOV0iUTflXBNFQ10JCaLqEXp0icYwhHUT6h+ityzbUCwsUllcZ+LPXDw3fXk4owKL36d4UXM4KURLGA5pxgDaiLuuEaM+4AXC9gqdnz9Fmi4mTFNW2ha7IE/5vN7qkZgrCSM2dprdgvEeUQlV+HR3ZuW6A+a96hARRV47zWWK06POOUhM5avZEFW0KZBrR7sIau3FYMvqw0GvCT2leUqcNxTNeigUwwtaS2nRRkXatYCVLOpvfebSpS2edbH3/LCXm1LLwzjPUSAMXHeaujXyyDbAgFrrKIHxiLlGNrMiReYfcCdw8Br3rf2iiBqX3a31izaqhr9F//4ubMAFkPZvrOGEFatno7WVuvFO27LldE3u8CRryHgwx
 p6Ik7NTg
 wx8Br8TTzKAo/StP2MSHP0KL3xuVZK5sJ9pcUbWMU7Z4xCxghT056eqRCXpBDcoIvb4S7eyIjCgOV7z0sGPTXqe5thTEFqDjLEg5kusi4aeNanaebONnPeqVIU+TboxI+ZhCGZvTcBGc3VKDSHGsLR9rhynFxDw1HePnWw3ogGZjkvazNNb68V29K3fuwV8NDifTDiPmC16tS+4eAx3618v8vlZMTzxjRgyvHJZYf6fmPeFIsQRjagh1r0ZFrTXjAeia0+H65sNWf9uEsP9YE8atQDAe168OrbFTYJYzJOvn5PKTM1L9LvbhQOGvah0OXCoEcc4Fdf66lfnOuNDDsEr9O1XAVpZUCf6YbAgZfJi5j4z5NEQ52sb93cm7fPnSmm6WO8Xal2KeZJSRGNIoYpN8Uc1Reqx6Ijh9TZsS1tUnNZ8s+KrRFzHMu8bmG/qC7pIHX18l7fhG9Jtzs64pZMRHoTlPXqbomjNNROEGScrhN1cC/6D2r556tHFmlQd4+UARgmbhSBr/8C2ruvZzueiIojA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thanks for all this. Sorry for not replying sooner.

I know you have largely done things in reply to my review, but just given my
workload this cycle + us being in firefighting mode ([0]) I think this will have
to wait until next cycle unfortunately.

(My inbox is a disaster zone that I am trying to regain control of...)

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

--
Cheers, Lorenzo

