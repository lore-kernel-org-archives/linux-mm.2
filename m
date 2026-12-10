Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41497606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 01:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Bgulh838
Received: by kanga.kvack.org (Postfix)
	id 58DDB6B05F3; Wed,  9 Dec 2026 20:32:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 53E156B05F5; Wed,  9 Dec 2026 20:32:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42D716B05F6; Wed,  9 Dec 2026 20:32:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2198B6B05F3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:32:04 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A63ED1405C1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:32:03 +0000 (UTC)
X-FDA: 85526347326.24.1C778AB
Received: from relay.hostedemail.com (unirelay04 [10.200.18.67])
	by imf30.hostedemail.com (Postfix) with ESMTP id D235580002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:32:01 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796866321;
	b=sUZJ+m0WvWMYElFTf1og64ixuimPws97ypMEjH77b7+HrM+dNovtuGa9QQWK/58I8Rrt8F
	s4vhVZBCn5zcybqO93tN7XNttUbpyOnI5HMcaIVws2zUxbYIIH7x/djtgn62+1BxdZPMfH
	SX/1CNE4/dgYsnguxuii515zktuKMHM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796866321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nb5P6mnFiSlOoXAgthtyAWfmnIbtG5ZRxMWcqQdV+24=;
	b=3kaoqkj2wUc0Jhx7pn6yfCjqX2t/qxFSlK8xWOimCXCDnI4FgaqycH5e5VJIE3T9J2w8l9
	t39WU/cRFkoHf0YghFrTKuVUiSJHvnXI0PwGBEpsTTqirIlI5kZwQhT9I1yzRr0v1PpQJx
	mv9OpaGa5fSqc2Fjy6RVFlJlGhD7cpQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	none
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ECCD11A05C6;
	Thu, 10 Dec 2026 01:31:56 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 81AB72000E;
	Thu, 10 Dec 2026 01:31:35 +0000 (UTC)
Date: Wed, 9 Dec 2026 20:31:33 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Borislav Petkov <bp@alien8.de>
Cc: Chris Down <chris@chrisdown.name>, Andrew Morton
 <akpm@linux-foundation.org>, "Liam R. Howlett" <liam@infradead.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>, David
 Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, Jann
 Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, Mike Rapoport
 <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
 <mhocko@suse.com>, Kees Cook <kees@kernel.org>, Andrey Vagin
 <avagin@gmail.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, Shuah
 Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Jiri Olsa
 <jolsa@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter
 Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui
 <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt
 <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti
 <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik
 <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Christian
 Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle
 <svens@linux.ibm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, Paul
 Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap
 <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
Message-ID: <20261209203133.6942f991@robin>
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
	<20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX184IY4GhLUSDPM5QHMm48l4OhiLZwQCN5I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=Nb5P6mnFiSlOoXAgthtyAWfmnIbtG5ZRxMWcqQdV+24=; b=Bgulh838hqou/DsUL5cl+j/cuYhTMvRSmD40Ncak+AxO6UmKPjTRfvberURUmbfuOAMYJw09lPyGBvVqC1kN3KNokh4w84l4mX6AEOVN9NwUDzYciThH6B5ieF5aS7HAHFXuIKhHiJmNBH/MHdmcJkC+pgWcpp+ScYzvPO3kbJk=
X-HE-Meta: U2FsdGVkX19Z9Hdot4MHCz+MYJc7Eq1WpN5zXuL5J4UyFxR8MDFnjw+JB+5Dgz6C9AlizPKQck1Z2B6o0zSZFExgLtz0pivS1KOhgbCMkFWEQE4XZexJGa28aPNBg/LTYkiYihOOi1p7z/H9T+JXJg5U++98zv4D+pSHGqL3IHLxscGWNRI9fchEehrgvXH+OsAl1FmvX2+oNIXq/Xm4g82uF9OhizaPqPc3uBY1TxA/VEqy+rfvcF1QuNdLpUuS8CEgwD6CQxPiuXGVMPzWIJDMuCbQxzNp5T2W7hmC1udrHvdXdjIw7nZiSdGSyYxA
X-Rspamd-Queue-Id: D235580002
X-Stat-Signature: 5aipm8fuga4nxc6hdhfrxayddbmqye8c
X-Rspam-User:
X-HE-Tag-Orig: 1796866295-462864
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_2 autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796866321-374700
X-HE-Meta: U2FsdGVkX1+UXi+C2XU5CWi5mfr3ZuJ3rqNcb0osZEuq7qyawaqD32pVstjWJwZOmVwPJyohTR/XOcmDXuwZVLn9qUoz+8fDkD8RdVREFo7wWW7dMAPvbL08/WPvUPPeBVp81CVwK9UDB3nYFH59/4wSD1nf75qbs656kcAkwk+cQR0CnHaFOwWkUhUnzDrSw61SWcKczUwc8nPXnvjFkC0JaayrR30nvhPKSBL0ZmqFGZ6pSl+sbLQTr8bw/Wml+OZcc7tePp5tFnXabnHuK7MwD47SXbsX8KOHOxZCjbxsoejNxJvkIHJ6YugBes8yM4PUJHr1xNrq3ioV2luaxlhc/NusidW3OOtXwdEw29G65H0VCvUdSlbIarpHOC43YwOjwihl/+8qJPO3WkmghFTYqCfaaYc5BBMRB6nty8ACDD0Zp23p0sYTSbCZp+mgLE7z7fjbEEOQbKkeXnOFmOZktfOeOuizhe7mwXIYsUjIboG2IbHjNKMwU3uTSrgf4cyHj7pSvHg9tM7pj38XLNwFjjfGvoK+FWw0EEh9czqivFxEdY1sNQhes7o52qrhNKqenL1vafvqiM8iz6P10+PPOJrpa0tDaRnw1XO7govj9kl5Ba2utHlNpgGHClCeHPNUfncU2h5E7ureS+P3W/daDeCkQsLRDQS9Fq6cHJzXRTzwZxux+DbKPjM94B8yPz06WG3FmyExq09CCwRg3aUWI09469DroQ4dHdTq1OriA+lACpKF53lT/JtBuyPgbEGjpEOa41Lnd4I7JpsYa4DbXVIEMETr9a0QBH0MaTD0seAyecUoTFgoUBXphz3KfFIbJitww727/+SFgDALzgRPM4buMNAOCRISsI8iIOAwfRBJEjon9KBRtOQAw+JIOXvIYgdmnL6YFm7og+Zd4WMfOt1VBxdj+x60WDOpU+w34rgkgR9AEHsEmClK27TVHaXDb/qS2YM4MHznfxJ
 hA91JjDb
 qIp/QGknpxzP5q5tJxTukMn6i0k0KNy/dxL5w24MSuwffZkZwaeBfJJmWAzLZafmUPFOmkEl7EhNXGRgSUFiMIaGLerxg+vj1p+6wkVCV1akmLZDICqv/QUeyiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 16:46:20 -0800
Borislav Petkov <bp@alien8.de> wrote:

> Once upon a time, patches used to disappear into the void without comment,
> but the development process works more smoothly than that now.  You should
> receive comments within a week or so; if that does not happen, make sure
> that you have sent your patches to the right place.  Wait for a minimum of
> 						     ^^^^^^^^^^^^^^^^^^^^^
> 
> one week before resubmitting or pinging reviewers - possibly longer during
> ^^^^^^^^
> 
> busy times like merge windows.

I swear with the age of AI and Sashiko reviews, the new policy is wait
for a minimum of one hour before resubmitting. But there's no more
"pinging reviewers" as you just need to wait a few minutes for the next
Sashiko review! After it comes in, you just submit the next series to
get the next update from Sashiko. :-p

When I was training for nationals in karate competition for doing kata,
my Sensei would make it a point to only correct 3 things in my
performance. After I fixed them, he would give me another 3 things to
fix. I feel like Sashiko is doing exactly that. It gives you 3 things
to correct and after you fixed them, it will give you another 3 things
to correct, even though they could have been corrected from the first
version!

-- Steve

