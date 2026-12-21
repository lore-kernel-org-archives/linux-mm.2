Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BED8E606B86E
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhtYhwFL
Received: by kanga.kvack.org (Postfix)
	id A93626B05B0; Mon, 21 Dec 2026 13:24:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A43696B05B8; Mon, 21 Dec 2026 13:24:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 90B636B05B9; Mon, 21 Dec 2026 13:24:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6366B6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:24:13 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BC24E8164F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:24:12 +0000 (UTC)
X-FDA: 85568814744.16.F7E0274
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id E7B608000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:24:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LhtYhwFL;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877451;
	b=bglYlTmf3JjsyInwkeYXGjaooKeJoSwp4mp3ZvplWXJ/CNIWtUAW8VWrJd+4rW6lWFPsPT
	WYSYdFWKD7Sfbx/OVsIOMACLNsGmYF9cI/pG3RZ4SZ/0H0ZQT+YQY8OS2YYZ+E3yFabHVO
	fwIruyb8syBXMP5DegAatltVe1Akxh8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877451;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U2M1grJzpbuwpQUwmRwreHK/4UaCWiKiuiidncdz4Hs=;
	b=Du2160xzU1j87x/23ZxpnwCu2oxwkuFhZEZFTZFMhJ2APHdlQkAMBBnTt+wDqIJopkQij9
	7hjivccxo7y/ZY0c6gciAmQA39sUw4+kgxCoKYC16I8Tl2SMCsgDr+Pe6Wzk7ejD4qADEe
	hM5RaeeImaZz4ZhBlZKOFsFVrXO9jFM=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LhtYhwFL;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A1E361913;
	Mon, 21 Dec 2026 18:24:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C1AF1F000D9;
	Mon, 21 Dec 2026 18:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877450;
	bh=U2M1grJzpbuwpQUwmRwreHK/4UaCWiKiuiidncdz4Hs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LhtYhwFLj8VRmeAmSClS0jDuLerfkWsSLzNo7zwPGT8s4BKRQK1W7OSbqhC82eMxv
	 2iA9POO0o7L+Dky1dJuDOAay2SdNqdWIzTIYDlYBRNZNIbSuS4GeijyS3/MwWuBez0
	 j+oz/geDfNVT0gZNlbG1n1ihKlefMzoS9Wx2vcS231RJneVRDDoCknZqniAI6u6rGu
	 G8N57uMPm6UWuI5t1OUS8wxqJdvyeDqgcaJFWvTmHu4F1yOvToW8tRw5s11siPxTi8
	 Sh80tM2f+pL50PHoYEkPPxHJ7oWvq1bUwTjfU706HYv9/8qH4OyhZmQ4DIQCfJUTPI
	 TEGXw45vtIrHA==
Message-ID: <804bdf23-8156-4d31-a32a-7ef1ef641ed8@kernel.org>
Date: Mon, 21 Dec 2026 19:23:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/5] mseal sysmap: Choose system mapping sealing at
 boot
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E7B608000F
X-Rspam-User:
X-Stat-Signature: s6yhe677wrmjgpe7zjhbwc581de1embd
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797877450-854751
X-HE-Meta: U2FsdGVkX19TNQ6v7xcd5o+uU6lbeDVkmOe+OnZMjz1IkY0YBzsjYEmxA9Q/C2JdL/h/WAq4TgddfaH3KrRYMrhw8ci89yI1ki2KgdAsdlE4FSnLcOQPcrbVzwKBBFJoGEURICOT5rHKCT6YJZaKa0N4J7oA4npkj9F77i0dLpBhyq2chRRuUVCvGkwGHpYXqFKkwU6qF0YlEdjQhT9sR35u56xmQ+oAo4atVzO8myULnoybudRdSX8/4HdGrAEe7t6AJyMvtmNPE3aT3MM3hzeOVakwu/bbUAytiXaTV7L9f8cf8iv86TYHumfSEpoRTvSTpySFeLntsuKCL/16Oym2DBwJbQFtdZ5xadb7lFr3NH6AMFYOid0xwOySRIKHMGX1VuCHdDJO7cow3yL4o85DJggQe4uZNmRw8HHHC5LpnlUumBQbCDazxNcvf/ounHtvLbdfvhY8Qumr5Mwa0qaQ1v5h+2+iFvgq4x9KWo3bpaM+q9AajEqZWowa6lCYd96hdzwTF9/kSGo9rQevRHoQFo6SMva2aKlaxTvtlreVWa2RiyBieBkPbJN3WLNhcs/dxE0dmUUP0uyc/hy5OQXsxNJUXCZ8hn03ItliUOHDb/Z8YZD4r8p7yNmBuKbj4Tw0ZAudvhj6z+cply/D/sONIDrrlUu+bIjIGaqjcVeRqlxQXznj+j/hYNhUWjnsbrGZi1Ohs+K2tEk3euvy5W1/1AkbCj1uvWRhBZ+gAhfDv0lGBohNNfWOnge/HbCTyouob1N362IHtyRr2gdHFhm1WBERNN5tBg3x4HZ29eEcfdiFL0ChmaRidhEkaqAji2J/ac3F4GpLkd2QbMIYXcEbngdtvPUDjKTsF1r1rHkIvgUS2f6Zf6wKpeljaCnSZXoHmfPTzizcmO+L9uP0Sy6zxsFUVxrK/ij86GKbB0cWYFYsRKrGsTIxklZDeJZxXJ1cHjS1r9drm5bm8gL
 1ws4i/XC
 YmAerVmPH+grX6nvjVDRrGFDDvVeS1oATbAlNjMVA2L3H87NiqGAS679UGDm2WL/Xvqm5hPMK1PUSw5sPfvXr2F0ccez2WVs8Qgcbvzkk1oSrOgHb5PCS4oKo78Jpcu7DWlUqkkTm75WEpOWZ87ysZZzOaTwvuWLKoQBzt4sM8RIpwivzELlJbpuT/nfVYZW2AD1MFSX9vNysPiFc7GvG58bFNxvTdgBG96/cusS679mv87DZXAoNG+8dUBO4JvvrYB+vXJZZhm9iNZqLMVovUGXHHKhtDCT8Nz1kAc1IWIfZPH65spDPVMh92ICj8w2lgZZz209WjuBgiU+tO2y0s6xzRJWtWwk2Fx/K0505qAjYQzBNyMpkP8q/INhasPalju1yAin9uHNRaxB0bnYFu1lmh4N78wlWBSdAafUqIbI5JupNZ5lHRj+eZnXnaQZqJsyqlxg7mRRHm5JYE8x+oWE+6Fly9aqFvxxUusb8J7LQv6N0svw+IQGNovZJYSJP2fWU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 18:27, Chris Down wrote:
> System mapping sealing is currently a build time choice. Hosts which
> want it and hosts which need to move or unmap these mappings therefore
> need separate kernels, which is not ideal. Let's allow the administrator
> to choose at boot time.

Let's continue this after the holiday season. Please resend then.

https://lore.kernel.org/linux-mm/20261220110132.7237-1-david@kernel.org/T/#u

-- 
Cheers,

David

