Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5076C606A6BE
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=bcNPE8vp
Received: by kanga.kvack.org (Postfix)
	id 559756B094E; Thu, 10 Dec 2026 15:11:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 530C66B094F; Thu, 10 Dec 2026 15:11:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4472E6B0950; Thu, 10 Dec 2026 15:11:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2229F6B094E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:11:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A99691A0644
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:11:42 +0000 (UTC)
X-FDA: 85529168844.27.50F1FBF
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf15.hostedemail.com (Postfix) with ESMTP id 83166A001D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:11:40 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=bcNPE8vp;
	spf=pass (imf15.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796933501;
	b=apu03sJd6llCXCpiDvTFFCaOObdnX9YZVD+wrhKHVBtTxzayTMgsPcdOZI3VANJy0slIa4
	yThBZfY6eaWC57gc1VPB7Rwc7wfDtJHabomhHqfeo/97j+ek1lOfJdFbv/2QkYmTvP+v5D
	0gCsph0NJ9Z4W//1Tfj4iq7EEnYxwoM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796933501;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0MNW1PTU3eu6HqJtprI/qdJcK/i7M+HEgkV+FonGUG0=;
	b=g7LH3LDDPoFfw+3bIlMQw9igUvUCTZovlmNFuPa3LDOW+XrYkiqi/mvhEdr3P30sL9Ka1a
	/BtVxTGkIOufwjhGauMKvLyvPtLPxVraIHFVq/3kGNCG0J4RmV8Aupszh3v+f0/2oHjUb/
	g94zzaK4mseWtfCYz06qL15Y67VXUJM=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=bcNPE8vp;
	spf=pass (imf15.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3643540E0277;
	Thu, 10 Dec 2026 20:11:37 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id LKOBAIDS8KpO; Thu, 10 Dec 2026 20:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796933494; bh=0MNW1PTU3eu6HqJtprI/qdJcK/i7M+HEgkV+FonGUG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bcNPE8vprUqicvlU4qsAOzHfxFplXJTRb/GBe4dA4AzYmqP8oRrBxxUy+448OKr1B
	 ZCer9qUFiQffC7hKeNEnC9++3fk8vABuwR3McZGBj5pg+NXQsKj4CAo1dmAN2nL1Rb
	 IxfignI6drmuq/x0850hnjEKJw+6/xszU9iQg+F+jlkWA8FZYjQqHNGn2eUIDveeuJ
	 GubxeqBgKR+VtitfDwX+KBhRnUbgZInSyjR2qGP/EWc9tTggISamfkaduhNp6n8UIM
	 REXRVYn/hB7hNA1yHnZ57J3UyDDqkTfsAA0WRJxsOzCjshN2Mq+h1JgJ/JGCHUcl4l
	 oqVMLXxLiGYbR1rWHWCede2Q3OUXDKOcxi7kYq1mmILWB0Amr3mJZqoq4AVguTvVJ0
	 5nX/ms9PUWrKA5dMMi52gqa7rYdP/odbAtvWtCTtjnlCuT6yicVyAzkwuw1TAWACS3
	 kETOQR3TvKci6RwLx3Hz9tz/ts4UwSCWTpDMjxzmOmO0tCdFZETiIS6VYucuZT4PIO
	 2zvJKO2zxVwddkobwDQHGv2QP7cZ0iosP7R2Yt+GwM2Nja2I/+J9jyGT287kHlrJ17
	 uKamPCbu+8BL0dTSUYCO4TGHQEDvVGmQNPTBZIXUN/lQTyoL9WdtJ9r4+4rbHnSKFx
	 IYb/10AZQNcwQOUWgZt4J2KI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id E2D2F40E0222;
	Thu, 10 Dec 2026 20:10:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 12:10:28 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261210201028.GBaxsHNNvTzeM9EWoP@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
 <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
 <axrr8RUUPC7VEBL6@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axrr8RUUPC7VEBL6@gremlin>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 83166A001D
X-Rspam-User:
X-Stat-Signature: nn66odu5esk8mbt3fqejdz37q83sez3u
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796933500-825724
X-HE-Meta: U2FsdGVkX19CLJKstQxeG7jIPUOAPyrrBLUfeLOCw0uAju0Z0qqDmQiuFLviMqpxxczY1g38U+om0Ba9599MPdmXXXMx/Qcbsf+f52SE7+2hAqKBteTDFtZMa3Fc4E36by6oBC+IVJ9bJQr+LlPg0LvumtGo6lUHbi4mbdGlqylGUnxxS7CTcoyKw/VrOv72P+uuYtMJMuoZNF9kHRVs1EtgtwaYaeELe64YCqFyOT9uv2bDf+ja0jv78o38kcERq5rJMIH1cHdw+738qBbITBXKfYKHX70qHpoyMMqphwv8gjBFQc6ebGKCuYkvUwKylXw2gIJnlCqo2okpAnsk5txs28JBmplPW0joGRWh+N2xkFxFMN7J40iV/H5yTF7Vvdcjylnr5n6NOmWXG1NwAl6BRg6kD1RSwsYt63BY/66Lobcg/VQzyXwsaESPQXX5bEgiKR7HVhsit5bG0rn2XRGy8u04P80Uuegdx2kiXHV3qjDipj+H+cC5prjUyHpm/Cd2AaUhPS0nu++9fKER8/N4v6L9E98VBA9ly41tZGfIk/MPf4t0CKzFP8qkm4srByX99tj9DVLo3Vc0GZduZ0EMN+Y/S0axJB8r79PlK8+gK8ByGwkqrqkebYuc1WwMUDXYr0ofkiSKi+Nb7eqZtLSFmjzQYyQ+xb+0DPhmpGCGhHv9ZnzIEG394Ak/33Lap3gdnP5keJf25bEQlynXKrvW8wwLDRbh3k/7KNdwB94zE9ROYfhsdcCXgkLs+Ckd3/9qpsalbOJ409MXi3T2uz821PW+iCDVnthcfEUehlvXGTtNyGokexIuyvpARqnekSmWt/erwX2af/aod0+hEY4zI0Jkn5cYEbWiiB1fspYHXZfx9pYe7aP9MzcidgbWxwiATXCYM2YU8vbi7FSI64VT40aGXmh4N6FKwebdvwK3uXzCgJ6DLGOWV6qFSdu4z3+3zH6cju2OjJ6ax8k
 EzKJ3KOO
 xEm7xkVi2uDtm2I3Lka9QBkdyg+nA/q+XTDAyDnNqysHqnSb3EZwlX5BgqVfp1v02R+NbCCqRh5/Gy7dShscT1WbwaGi2n9zmJZPJoXdSMHpTCmB2ax7Qr1JEhVjUATqgzDsv4/9Y0WlM0U6QNnKUgrWxT9KRK0mWuR56v3DBSq+2geApDVYbubCtleb53cYiQbV0OWY7GWXJleHe1wC0zsnlWbC9VzKVRJWv5bjEmzc01Hd2COs8d3Gmea+yE9QGJowGr+Ey+t5yoBFsdAGekEJoNwyXBCqJAA6WnqO4O6uM5vI88hMvq73cfRFxEYSAW+kRmptgdU2WZF6egKtIgiebA0FLyULml9UcVnnOA8y+B6luaTXv+9vbXDfvUv6FSz5ScLy/eeygiQfZ6g5NM7TKGFnQqKJ4pGbIbYmrPKY+gtyybI7VFv43x8/QIG+thVAq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 06:15:55PM +0000, Lorenzo Stoakes (ARM) wrote:
> I agree with you wholeheartedly, as somebody who does
> disproportionately-more-review-than-most in mm, and who has been burned badly by
> the AI slop wave, I'd like to see more of a balance.

Agreed 100%.
 
> But sloppers in general are not going to do that. They're not going to do
> anything you want. They just need to be ignored, long-term, it's the only
> solution.

Yap, doing it already. IDGF if someone is pinging. People need to understand
that this cannot work this way.

> 'Write-only' developers need to step up though, especially now.

Absolutely.

> I already dropped my reviewerships because I simply don't have the bandwidth for
> this any more,

Yes, otherwise burnout. And no money or fame in the world is worth a burnout.

> I know many people who've stepped back from review who used to it
> more, it's really a time that people need to step up.
> 
> The silently relying on the 'usual suspects' to do the work thanklessly is just
> not working any more.

The networking people are doing something like a scoring system: whoever does
review, gets her patches reviewed first. I really like that approach. I am
trying it in a poorman's way, on a piece of paper.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

