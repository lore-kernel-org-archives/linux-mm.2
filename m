Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1ED3606A682
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=iuTNGxZs
Received: by kanga.kvack.org (Postfix)
	id 8A7146B05DC; Wed,  9 Dec 2026 19:47:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87E8F6B05DD; Wed,  9 Dec 2026 19:47:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76D436B05DE; Wed,  9 Dec 2026 19:47:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 510AB6B05DC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:47:35 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C40ED405A9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:47:34 +0000 (UTC)
X-FDA: 85526235228.09.B724487
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf29.hostedemail.com (Postfix) with ESMTP id 98922120012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:47:32 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=iuTNGxZs;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf29.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796863653;
	b=Tplmth5jRTdXSUxAo8Vnb0W4ldCpjV/k3gtlVqRr+DeKTHdQaRzl6uuuNELZ4X3p6ThPHA
	c/NOwje/OU7PiIIN1nWyGJq4YQGsT94iauHgLLRcgll68b+uadIC7MmfIikLDbiCT5a46H
	VHQXdvDgyd+doCXBf0nYImWdVv97lVs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796863653;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=32r0KVg3yvnkWyyfXyGiMGNfCgpksdzQ8przn1vmvlI=;
	b=mayFo/o77Y9Siu1GJPsHdoaa6mq1MxbY9Qv2EQT0FagvUvUcsVdi8X4BFggHaBoMYKXz2j
	ACnM0O6IgTEdibjLBWusbPosCJ4ZL/Hiahilq6hQkcjPAGbJTBFJbrieTmTR8V2yihKac9
	ZEjCvGNLyRXMjeLcRAEiAsnRAbAp4hY=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=iuTNGxZs;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf29.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id B00BA40E0277;
	Thu, 10 Dec 2026 00:47:29 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 7-9vC0cjG5FI; Thu, 10 Dec 2026 00:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796863645; bh=32r0KVg3yvnkWyyfXyGiMGNfCgpksdzQ8przn1vmvlI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iuTNGxZsEkXY/Ir8WYSxWFdh8/vKxlo0v5qL42KqTzijm92CqS6HTaDtgR631qwup
	 dZgkcS1SWHXXHevREyvhopOBiOAAV2SxO25/+SaQJgrGKy39bmIDudz852uE0FU4Su
	 5ZQ1LoWFQt5LFWz2vZCrenRj7F9NhKETucX7DKObdGodG14ICivrxa9xGVSqL1aGvF
	 j1igv4SmWh/aLR+Rh2VLVr3zjNrZO9IZaJBtyOEb7AZjNv4/woPr5ChyZ5QO/HqgMk
	 nVKvruA3QnyRju+rk/Vai/q/6qtsNEoy9uQqXs+pXca3Xc3APw8LLmL5ooqILL4tw9
	 lEf2X1XXV12IDLIJjkRZKeSDDJlV27MI/ZWxSwDoYwsU8Q7VkA3t367sIjtamxv3+i
	 iYYnJikxVdj+C1cdVesFIhtkxJX9h5YnNPvOzSPbukqiQwXH1dzz/g6XGehXkJp6w4
	 YS3MkWwyp22kYEb1+ey2HdUiOHC99CwYYjKiieHx3vKqNsYJpFwzDwBwBAtZ+8Q1oz
	 3Ex/iEXjTcxK+TAu+DwTzdQDlGAbmVuPOucPCqsIiN/Ui/248gbPq4rjHnuGrsFNbz
	 SZZNz+IQkAG/0YCJ/qKBGkDTM6cMk8zDHu7EailNfZAIycCP/U8kSSbA9wnoQ3FUyW
	 GR2v8h2c2dTWNlOZWl2v64Jk=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 0E62040E0244;
	Thu, 10 Dec 2026 00:46:24 +0000 (UTC)
Date: Wed, 9 Dec 2026 16:46:20 -0800
From: Borislav Petkov <bp@alien8.de>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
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
Message-ID: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <cover.1796862702.git.chris@chrisdown.name>
X-Rspamd-Queue-Id: 98922120012
X-Stat-Signature: qeo3454rtz4cuksg18ttdxudueotugfo
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796863652-919307
X-HE-Meta: U2FsdGVkX19Y1OdR9p+FdU3qUMXBCQ7ETDXwsibjT4z1jM4q6kNSKfjiTZDG2phbr3Vhp8ojzniKSZd/SIyFsEEeRK/WI3JozKIQmZQNWc0mOpu0dUbqLNoSNOexUy8/4Ck44/xMtPNLMBLIbm+mznwKhDEXv9LS+gNS8ro+eDdWQI5NOfHglWw3AHwWZQRb4GvuoHmUytQ0RseqbC8csBcpP7yE/NXwRNNOVwFkt/2htcYAWFBstm2seI+juTZUQhqqe9v0OrdJkiOBNU//FlajQSWs1BuJbErkjr14V/mS4gwSYM25hrrwUhitvcvyFvgeSuvmhL9P6FiToguL1/sZgUAHYqGBdie++lNNgosN8lvrfB3Q6Tz8EqplfgXbY28QlbkY2gA8WUelkJibUfWRZOCRENdhB7jjOV/3S0PJFMcRQLgnp7AUMnAQWNRFr5XfmaLw1G3vJteZ8t7u6p5pvFN6b7G56LaZnpLRdTBua+Oj3lbX5GNKV0DFnOquzRWSlXaXXyMJSuLyAiC5V3INoOJiMah1P70QJzr2E+s3TJNaWOtGEaIklSElt1Pgq32FH/ATk/NU0Fb6k1kv5/9JsNJhfzHVOgKCJUbN/t9GCiENUcnbNsfveprXQ3jmNXHTHxVAI3M0r1oxZC18ctWPd+WonZLnlQ++sr6WqCiFhwaDRhFC6kQWeDx0xdnjHlU4WAs4bJiBLLbu8FBT6fV3Z+q/MbfXWrqFzN37QtTcfTMqMX2mQYT2KKDshGCmMvxBD/Wgf3hZ2ITyTtz1E8fgIjzx5HNUFCp2WTKiFFGhpQmHprT1UrVknGZIdi+iKSZCXLLd0LrGoAmnUbcAsjrQMuWwvBjif4E0k0KnpCbupn9QFBZaVV9VQwrrYVkF6NlhSgx8yXrmz1KJPpb00PHkhtQxLihogMAKbtmsGsT2BWXGajohH+6TKqOuqHF2BpYIrTXjSMnd+nNAubb
 95bz4raZ
 PIZkq/UI59d2QR2Igpug2hg90dea8EmPH77tYRdSjIGuR1K+ylYZzoOj0vwWZ59IAlXbsiKbnUUHW88wZUQ34Ff55vIp/clpVSkxh3FQtTJSNc02eVKY4BFUAVPg8H7OgJVHj4q1PdO2DNGLXmYiDYmBT9fJPJz0Noi6ES5/DKfUw0x6B0sritQlc9maFLVRl9vG7TPnurNPxaHj6MKEaibDZ1slBktoBBrKUAdJ1voDI5rSlSOJzEO8z522PhmHg71nwjB65WVS0BBbc5aB4UYckm70fZBJtnygEcMQeUa8IK0w0lo26GQHHG4AdBksZtfnVl2rpyDbnyTITiampDGKy+7c/maOsVYeJ9dJIz4KWmEbzhmC+ZWtJUKMiGD97wDJ3ah3uBYMpGtyfxQP5HyDM2nUKv9DNm9VCAE/WV281OqcbVj3/JYMspeYvxg7HNzMg
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:32:52PM -0500, Chris Down wrote:
> System mapping sealing is currently a build time choice. Hosts which
> want it and hosts which need to move or unmap these mappings therefore
> need separate kernels, which is not ideal. Let's allow the administrator
> to choose at boot time.

Nov 03 Chris Down [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at boot
Dec 07 Chris Down [PATCH v3 0/4] mseal sysmap: Choose system mapping sealing at boot
Dec 09 Chris Down [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at boot

Please stop spamming!

From: Documentation/process/submitting-patches.rst

Don't get discouraged - or impatient
------------------------------------

After you have submitted your change, be patient and wait.  Reviewers are
busy people and may not get to your patch right away.

Once upon a time, patches used to disappear into the void without comment,
but the development process works more smoothly than that now.  You should
receive comments within a week or so; if that does not happen, make sure
that you have sent your patches to the right place.  Wait for a minimum of
						     ^^^^^^^^^^^^^^^^^^^^^

one week before resubmitting or pinging reviewers - possibly longer during
^^^^^^^^

busy times like merge windows.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

