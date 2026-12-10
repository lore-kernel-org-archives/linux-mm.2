Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56086606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njC9Dk8k
Received: by kanga.kvack.org (Postfix)
	id 79F286B07A2; Thu, 10 Dec 2026 06:50:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 776766B07AD; Thu, 10 Dec 2026 06:50:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63F716B07AF; Thu, 10 Dec 2026 06:50:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 420326B07A2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:50:09 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CAC4C806BC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:50:08 +0000 (UTC)
X-FDA: 85527904896.28.58131C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id F399E20009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:50:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=njC9Dk8k;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903407;
	b=zqZEYWM8Qay2oclmDi1iP0rRM6+5PkjdCn5T5WpXFPgjc9/UB3yQfI72SfEzC+eyyxeyUU
	Rw9sYjricswU6NdmcCBlQZraP7Zn9nil9MMD3hMQRvw+8h36/i+cEOY38imGza/Y3kSvjX
	PQQPSl3mFvv9loWacmbkBEqyUu0MCxs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903407;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u/PsGcH0Cwtkh6H8meWVzV8LNg9gkD/DicRtuG6oLuw=;
	b=l2yg76Xa+XbQJ23aoMxj95WG/VesA9Mj+8Aiunv1VPde/FIcBEd8NwBh0MipNW96coFOsL
	Q1f+74VIloK1fIrrosIGyYzKmxbA/y13QEliV3FyQcpq5FVAcjbYr5cVcIl/3YWDNF/KQu
	3hzLyMx47HXkGmJiTL4m0UKCLz6ErEI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=njC9Dk8k;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08AD5433BB;
	Thu, 10 Dec 2026 11:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB1A1F0092B;
	Thu, 10 Dec 2026 11:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903405;
	bh=u/PsGcH0Cwtkh6H8meWVzV8LNg9gkD/DicRtuG6oLuw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=njC9Dk8k8xW7oWMAB7M5yuyFNUJjcpC4cvmCdK3yqpSlVCdDf1CTkJB4WCcj049Fl
	 mtPcroXgByeae9/5y6DQ04X+ub0c16qYDN7MJvzcr7xHBvmD6Cowpfk9MohEMfwrB4
	 orRf01gC66h0lOkKvEzbvx8O2kuLVehXs1jUjW3kK7dKLtrpn34Gu0eoVGov2Tf/qA
	 R9X9zej21gbV9yFRDEhQ0dQGAcIQbxrNS8JB1ddZ9ucArUYZOYG186eY0hL64OAyJN
	 F+tzGIKy2tsDVBckEDOxhRpaoCtP/qiAbK5msF+5KMi/UZazrCgTiOcA6GVUqsGrRA
	 4ubGi81VPxukQ==
Message-ID: <a54444b6-e156-4ff4-947e-3eadd78dffe6@kernel.org>
Date: Thu, 10 Dec 2026 12:49:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
To: Borislav Petkov <bp@alien8.de>, Chris Down <chris@chrisdown.name>
Cc: Steven Rostedt <rostedt@goodmis.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
 Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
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
 Jiri Olsa <olsajiri@gmail.com>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin> <axoVBuk0ugHqkcgv@chrisdown.name>
 <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261210030614.GHaxoXJoH2ETOekCxf@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: j1r1q9fzxrajxekkt8o7fuq1m5yhxs7o
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F399E20009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796903406-589103
X-HE-Meta: U2FsdGVkX1/SJ/LxOxRG8n+sLOwv+2Yqx5iwNNKBgVV7qZuemO3Whg0ltnigss1UV/CkZ3YJkzxIvbcgSp12NcVRQ/jG9fl927lrOmhu3z4l88g136iMDyF6R9JmFlKyxzO+ctMNjMVmKEIGfVyMhl+ypgYt1QPDPu85WLp64HUHW34tpRAN+vKu0wTKOQNkqYIUJnlK7iJIr7kzoRZd8LQ7g3ElXKK00q6DlehPox4Bn/vCDhr6wn5bzD8XOXHjTFPLHsuBwOTHShoNKC2EXl4Qg0ApgS/IIQH1PnXs2LKE8tgVUdbWmRoyIaUHr+t7J+LkV1rHUNEgLBs3zJ0ArFdRRwwFYeIgpFzuQmBAdUgNp8cpwZSQa7r2uEKEIFl0rpz1x0YviSh28dyDprZA6Sv9LR5S1LmilFM7Nm04yCWQVobe5WalW31ZeVygZqCVNxbKuVUE8P1bNERozSZ9EFBtxeeHt6QTwWlxPFWGUNHQjhFU4+1HqH/KlvK+HfZ0p35nly4SDzaCOOQmMNyQ4ciFPeyGK/WHhEJqpyO8BK5KlKkThFmZDujs/uPL809KvEXzGyIEwnyTbTcbUaR4iuoaUno8kYtbnch/tVSgpupEqqjVCj9yYeUMFQ0qKP9VsSyjpAjKH/TLkHCfRTWjHx8hsEc97Gi37eNjROLptY70ZXor/pD6lLNdgMSevy2/mR7AkbI08+1W3knzWNwpmuxt+vU/6A8kRVQnvuCuw4xA0R/kCFjRsVxhGUFtiJ+L9j6qm85K5MQ55vBNgBcoxUX4aTBearIaJpGSxIblSumIITb1wgFOTKrnGI6vaQXFkqPgePN+Dl+cQVKeoNkKYwnYY0fE51VuGShFwUf6IY42BHPyTOsPaQ1tmdyqagbFxqLmIdryW6vhlG6F51tWwxellhnlnEGoVYdLLXYMSqiG3iu8gdlzwqrnqWOKR+6Hp4HzkfRMlZEXxwQV4cG
 yPDT5RQ0
 K1bmmnk3nHLmvht4fVa5iWMGW3724+BU2kZdGFPXYgWu3G6zXwayAoQqfMljGf4WyTzcaFfGFFzCL9UbuNuQEbOXF3yZjrG9DkBBsCCSVNxZMoa7+i2L2giTR2Yj+hh1O13g3r88Sn5ykbpYCW7deCDTCPC/EzO1S8aYKfhdsLoljXIPnGC5dLfniBnnRkYt9UsVu6Gj9hJXtXQoXxib573YE1iSvydzPdByMpu6Az1tXubpV9nobtodkZpmuQtRXdUDjJH8DFkiUP9dleVJIS1MEtH6sxW0vL37GaE2AInD7V0Zf3Yc27LJ1hG4oiqe60gMq3ka+qtnKh3Zm+nc8eM/Q5/eB0EwgpGrMcH59Ccao31rc0qYxpubEG8m+qngxfwOdTsgZDgQ5yX/CgOQE2nSIEXYHLFx8a6acOFP5dc/ZEjo0H6sgkxG5mQnII30o7zcZpeX1BamidYFy5hHgrX02TTIPKNg9gNOIhEGkM17MhwQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 04:06, Borislav Petkov wrote:
> On Wed, Dec 09, 2026 at 09:57:10PM -0500, Chris Down wrote:
>> Anyway I think I've found my first kata, and it mostly involves sitting on
>> my hands for a week and staying away from the send button :-P
> 
> Oh, look, someone is sitting on his hands. How about you do some code review?
> 
> Just find a patchset on lkml - there's no shortage of them.
> 
> Good code review is the rarest thing to get in the community, the most valued
> one by maintainers who are drowning in patches and the most unthankful and
> most important work at the same time.
> 
> But maintainers appreciate it a lot and reviewers learn a lot while doing so.
> 
> I wonder why no one wants to do it but they all send patches and constantly
> ping when the handful of drowning maintainers will review theirs.
> 
> Now imagine if all submitters would review too...
> 
> One can dream...
> 

Amen

-- 
Cheers,

David

