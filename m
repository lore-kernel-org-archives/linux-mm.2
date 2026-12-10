Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03680606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=ZtN2nbX+
Received: by kanga.kvack.org (Postfix)
	id 126956B0911; Thu, 10 Dec 2026 13:02:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FF456B0913; Thu, 10 Dec 2026 13:02:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F30256B0914; Thu, 10 Dec 2026 13:02:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D411F6B0911
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:02:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C64431C41A8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:02:20 +0000 (UTC)
X-FDA: 85528842840.07.3EEFAFA
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf20.hostedemail.com (Postfix) with ESMTP id 724CB1C000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:02:18 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=ZtN2nbX+;
	spf=pass (imf20.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925739;
	b=a4PXHXY8A9fSO3VVCl5kJLataTvz9iS4FEZpAB1i2YS9VjAPQqGN4rfRVSMpa9eEsgguud
	RxamRcVfMn8MiniYlw+mDxNpJ2Wp0mYOohk8WIMEZ6mUQMWTSvGU+cZwt35KrugynU6sia
	cxgPWf7/dha2+6wJa3Wbqv8vSjTzRJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925739;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oMbPH+P3VOt7jx9b3bv2Gfy5MgNMbG5zGzTDsQ76I4Y=;
	b=QHLBn4rccIYqyJkp1J7DnASgA37j+EBsNp8slfiSbt/w1RKzeeY+K6z/LchtbO/Muhl8vK
	a4LelXnhn1vnK+IvoQ1Qe3cwGUsQmHrA+ViwjNhLtO+kEpSxxKj0ImO7cRv1wbRQIUOWhz
	wETmHzzddhxYaBmZz6EZtHQcjGG8QAY=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=ZtN2nbX+;
	spf=pass (imf20.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de;
	dmarc=pass (policy=none) header.from=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 4E22840E0284;
	Thu, 10 Dec 2026 18:02:14 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id bf6JuVum6UE7; Thu, 10 Dec 2026 18:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796925731; bh=oMbPH+P3VOt7jx9b3bv2Gfy5MgNMbG5zGzTDsQ76I4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ZtN2nbX+qj6juXMnrKpK6qdVN/IR9AaOXHJHbIoWgUEJazRUIStEqFkle3mCOk5Eh
	 cM5SSL2D74PcVp8FkmC54wuH4cdfkx789a4GdOkZ0YM3HqJ1B93VBuKJCpd7f6KC5D
	 eGk8o+Il9t0rk3+z4uZw+YjeSFcVXdsvLmN7STzN83+EXIdn88Dpe4geZYGAGnhkF5
	 RLtKgLjhx5LcdWromBNCKDWfQY778P0T+E4fH8TOqu+rYLCEsqYpAZncinY2SSeksL
	 NeDB1NcsczgLDRri5SQqGFpCBaZAhXZQzYeN6jPdF9UfM7cYFJ6zPuEBtQTMKAMvU8
	 8kA/u76EeqHM42xmbtwVEM03VSYvLcMvQ2HMrnUnzjBqiNrKXjDhTbHErVwUPvZvK0
	 K/UrxauWKs4x/FMA8extoxrrP1tKZlD6Gn2MzKC7+idMd9FzKQA4v4RJBCC+s7Ihce
	 97QP5RjgdI6NoVHCgqMO8Rg7nSyIdc+mej63Pln3lR5fiypfYCS5rc+uv/9SOzEp5E
	 BlL/+vIBihg9plzglUV1aV3uFWtXcxtVw4bUa46FpBfkFO6gy10wGTDqjez1wPbE3H
	 R1G6GfVkMC+tiHyhH9SrFel+O3IQqzTktr55GieJRUCEX4iNB/OMcI5xtS7AQshRkj
	 HXrWiF6aC8jpEhrVMh1WKod0=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id DC0CD40E01D2;
	Thu, 10 Dec 2026 18:01:08 +0000 (UTC)
Date: Thu, 10 Dec 2026 10:01:05 -0800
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
Message-ID: <20261210180105.GAaxro4WjJ4CpZ7U30@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
 <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
 <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
 <axqUSAgGO8BFUKu3@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <axqUSAgGO8BFUKu3@gremlin>
X-Rspam-User:
X-Rspamd-Queue-Id: 724CB1C000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 7d1wdf46bccam3xe7xzb78dfh6mwatit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925738-794846
X-HE-Meta: U2FsdGVkX1/96GFVlA+LNE3XsZ43DagOMHOlG3JlXQcsmDWt8gFNBDABlXq4mTZG4bySx2OtYptbtHD9CS1Gc4xnevTXMmbStN10ragYmUkYBvefjseKguwFqWhldOLHvhg79cKGVougreZ9ObPscnzW5FTcjh4oTvNLHrPNpuEA1aQM4GusLyiCm2HpF2E6YHtXdURdQAf5BrH7ID/ot5bhWz35TrOVNV33JvkXctOwlS9tO+J5/pEy5JLEFGt9LNlIVILKsWjup4dsrtkb7vn6EC7cGJURnqS1B3JPHHiVwR2C4NtBz/U4lcM8ya7iYbXCHlFeSGI2c/jjL0prMSheBIXKsyujSfYqiJPctYhwT7UnYj7dltl0tpTO9MqDAHZsWFkztyGWg79qDi2sZRrOAjvzG23zd3WLNSns3kCRXacq/KnW93LhtCQJVK5QPJshTD49mmGY4oxHw9MaJf6rJSbjY0ufuYaoBta0o9/17IAesd/QXqXAsVsWWAJLqc0c+hjXy6Bu93mdn0wJ/Ev4hcEaOv3kTtCLt0S7YsM14Yq6Mu9DX2ltPl4D+hCl9nzIErwwoYzgQYCRlP5pkHU5IB9hEYy697spIWK26Le40CM2kIZ5blF1RI/TtbdllRtO5tCFyWCVt/G+sHKRcwl5gnLL22JgpCfeWUUcqZT3xTzF+J5ZnwbsLYLbTGX1wu/9IUpXTeHwYKqxJtkGeNRzDWOHg1tYgf7tp/nUxuvL+1zsSs5x2SM4yehI/ibW7ojkrZ0wI0nxvsvB4i9cZuwPPdvaj/jV6P7Csz507hry8OxyB6H5VZZrH1jZS/Dwnl5V/jSBVDeZOK5bQRboZK3ha0etBbPCOO/dAyNyflMd640ZN9p3k1clW4AusoAjhyL6JpjuETjZAQ8jkqcE0apSTQ48gXE/FIdoz6QXeuQ5te50SsgQL5TMKtdiBKXX0DjDW8NXogGpzhTBez+
 LY3M1z11
 KthOw9QatNBdz9qxHv4GjMfj8YKKXEJ63QXiBSZ+naTCtlQshlbMfrDkyNhKnmWWe+cyhm37jChWqci9qmnpV6NYAS7DIdWsr1O0wi05pdM/vJhqiYgdjc0va1plBrlZKSMi6gSsFGK2lfYaxNsiSTmvx6HPwHtWNLmV9Msp04UJsH6CVbpuwbJYJ2mUoupo0LeXhS31FRzoHb+/5lSK5JMfC2+4zhvDnYsKKd89+v47hHEsGz+Ct2UAkSEaMcn9ovBJqWP0+oyMKmcDZIr9sYYvmdOq+YAom+Sp7vnWwJ5PXsm9nQkfOMQhIm3fXKWjh7RVygTyA9wunKs9Rk9SjBjCDhegDz/MbBUAAnTBG0Y98vlHcHTLy2ssIi508K3O/iRgHku2eKCfeJWxy3caNmhJ+e0wiWIouP5WW2qsviD3MW3XzIuf5eP42ABUEvwulXf1y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 12:01:59PM +0000, Lorenzo Stoakes (ARM) wrote:
> But to be fair, Chris has been doing review :)

I don't mean Chris only - I'm hoping others will read it too and realize that
the current situation is simply impossible to keep long-term.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

