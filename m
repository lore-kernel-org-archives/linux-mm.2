Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC531606F671
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzsBiNIm
Received: by kanga.kvack.org (Postfix)
	id 084636B05B9; Mon, 21 Dec 2026 13:26:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05D1D6B05BA; Mon, 21 Dec 2026 13:26:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8DDA6B05BB; Mon, 21 Dec 2026 13:25:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AA4CF6B05B9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:25:59 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 272D281655
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:25:59 +0000 (UTC)
X-FDA: 85568819238.27.CB9BF39
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5A4B840019
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:25:57 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fzsBiNIm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877557;
	b=BEdG9uKkHomn/D3cn0Cp/kvRKD1GvM5RcR0uqn9Tka25zXL6YTdVt0ZHVkpb0jj0OE6bSF
	wxKjYTx2adBIOOfFGwNGIyG63BG64A7OgyHdctqzyWOYiw6pwo+kQ4OIBYYjGNIebZojhW
	pk9+I/3HNzCg3sDyYS4E0b1yIKwBCdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I42nUXqW0P8bexVUH1o00j2Ma0H+TsQpd0FQT6Vg4Ao=;
	b=li7rMVG04KrFcwEUp6em6erE5USpvWIy7nTD/aiQATNSsJ+zV1zk5QnHcCAVTDdLr1vOz2
	gRsrDlmF8JP7ZSYgLuHgJ8xwSxFU5OWYy5B1HomgC78GBRElYoWRfBYvTr8DlNl7TRx01J
	bdKql7Kez3xfrO1n60FoykHgyYGQrek=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fzsBiNIm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BD8D3612AB;
	Mon, 21 Dec 2026 18:25:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F36D1F008B4;
	Mon, 21 Dec 2026 18:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877556;
	bh=I42nUXqW0P8bexVUH1o00j2Ma0H+TsQpd0FQT6Vg4Ao=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=fzsBiNImIN0wyVNkDgZ5G7B09jWnGwgsn2en8q5BIhRSSSAEgNQZ5EHhn7lQ8qyBV
	 K5dNQVSBjE8MMwdNyewuhnw6XlIgbPKTmUleCPC7xzky7HIOWJFzh4hzf2G2zJPKvE
	 7c1luqHw999vQiKVwkRJhgdFOsHwqb9FGsyBco+2EWsIhwG0HDh/TwguFJvu9BThIE
	 /TUwwiFngu+yDKE6IxUns8ujQAPWF2zINdwKH8ayWaJTDTMie4ESCIDPIBGBsUyAxa
	 L3zGCStv0Fp+Pji7N1x/d2yvX0TDQ2wErxNqDMnjKUhdi3byg+sEliaIBT2yuIbayf
	 nFD6IHSAKaeIA==
Message-ID: <e320f2c3-ae45-4b65-95c5-f2d44f5e82e6@kernel.org>
Date: Mon, 21 Dec 2026 19:25:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at
 boot
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
 Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev
 <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>, Steven Rostedt <rostedt@goodmis.org>,
 Mark Brown <broonie@kernel.org>
References: <cover.1797787473.git.chris@chrisdown.name>
 <804bdf23-8156-4d31-a32a-7ef1ef641ed8@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <804bdf23-8156-4d31-a32a-7ef1ef641ed8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 5A4B840019
X-Stat-Signature: fzmkajozj435is3wy8snnjkm8waa79ns
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797877557-724994
X-HE-Meta: U2FsdGVkX1+zue/CC0At76YLbOpbkbYASucsCtfgY/HA1gmxos+mn2tKXGM3ik6T7uomIcimCp0roHoHhNbILSZEv8h+3ZchXwOQSUNcyk5g7r7MfhnK4xOiY0JpVICiJaqHwtrrbnKhdM6MABOMdKEGowoSemHOxp7XXd3nyOyfnEzi4yo3BhrQa1s2SjPJRuS9tu9grZUZ03xxcR+ZhRQ3QwS1PUapxF6VUwEu66ocq3QyXoKpYDJ/EgMfDqekfiP5e5y0NkGYYw2SHbpau4jGJx/emTi56Q3MOx3vQy3O+YAD4XkoAcAUA7Ogbmwn9W5aR7a3+oD3+MtFf0zD8ZolbtyLKRQ2vzRBYJGToAwFfsidQlQBTVH/WUmTVeeoJCt12n1Y/q5jw0O7SqSDM7Ssel1wbWA5FdrCRtCyPc6eKRoYDB2CrS88TDG3SfAQq7kmqEmqnxApMRNxpTdbjw9akLWS6/F7rIf5wDlwcxzdjAk4hysEFQlIkY09JixLT9SKTf9qg9Ax/KIFEc76Ug904kL4L4BfL+9KdgLEdXO4tUr28Jr4XZ6MrGgxPRFqzG8t8gwWj1/18AvWA4p5CZIzIk+KeNWI5ecZc5PpcS6K1tnS19OXMGhaGXCCNafasensxnW5v9a0lm/mY1j9OSFfSv45bd3Vjw4OiIoZ1o7DINVaC+HpdpPHTi158FF+5yoyDQOHg3nVhhMb/ViytAm1IDkilUwIEauvs9zt4R5Ul0zXBbBtJ3Y6kgWocVk04IRPgjNl9/6+flPnXCFGftOcKtzBp/FOsBrv3kjS3wKbx3I62WZV+SLtoLL6mrqb4nPQC5ITeEgR2oWsCWFU4ugslH1VWJQ+KJBApe/Yyv/mga2+SEo0nal6Sy9wHUj5jRqa8n3dKJ2v9cUDIpdMZXJqKmf1dnTx3W03P1DSD/hsqhdhDngeIQV9NDiyE+MrA+Wxq+y2fsywclu5K1l
 GNH2lLtm
 2w0Gx2LQb4mu8IL3lHtp5AJPHSP/d/6Oa68CAg37Zjjgj93+v/9dMAs2D0Bmv0CQqEKo42h4NYXgOw2Qp4gtRHbksEddiVeSJXtmJaX6nJfBSwD1buNTmRgRRwY66CZOTJ7yUA0xciYXUruFv6QGgl3ohFFgHuwiZvHVrvh8K+6H7pDSEbKCw7s5YZaW/ou7IElD2u3EWeVdAlKS90ar6SZ0eq5l9KvxIo0HzH228hmBUSXAsqosLZzKKug5kPyGoUrsM7Loq/wCR1HNbwTA7LvlcmHe8qMvlUmGSLh2MSVNjJxMEsqqozH78Y+0rJV/NuNjtUWyuPilRyd5voG5ElHeSb9GZksVWWE7z0AsRvRpvJC5HN6/MwRWqEpNLKehIeAQUJ6XfB5OY26afnOmEfqYuJuKHTGcjUteEruT4ulBKWS85UmF79QNc9wN9MCe1OeoSqxhtlDmtQxGGqEmXiljcnuNLnuhu64jgY/dVFHE35sZ93tP0VgoEfMBRPHvGN7ui
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 19:23, David Hildenbrand (Arm) wrote:
> On 12/20/26 18:27, Chris Down wrote:
>> System mapping sealing is currently a build time choice. Hosts which
>> want it and hosts which need to move or unmap these mappings therefore
>> need separate kernels, which is not ideal. Let's allow the administrator
>> to choose at boot time.
> 
> Let's continue this after the holiday season. Please resend then.
> 
> https://lore.kernel.org/linux-mm/20261220110132.7237-1-david@kernel.org/T/#u
> 

Ehm: https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

-- 
Cheers,

David

