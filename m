Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85F5C606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=l6WwslEX
Received: by kanga.kvack.org (Postfix)
	id 6A64B6B05B2; Sun, 20 Dec 2026 11:06:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 67CA76B05B3; Sun, 20 Dec 2026 11:06:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 56BE86B05B4; Sun, 20 Dec 2026 11:06:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 25E2B6B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:06:29 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5373CC1234
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:28 +0000 (UTC)
X-FDA: 85564838856.29.967FE44
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf17.hostedemail.com (Postfix) with ESMTP id 62BA94000B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:06:26 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=l6WwslEX;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797782786;
	b=B+3ZLSvhKfPIWhTj4dnzpFeTDG25HX6qp0JqOQroBukHf34/UFYByVkyF0RKQWKrbor3tF
	PrdkB7jI630ooOkNyZSEP1tgFoa7xdjJ5+gi3oFzHXShNfl2uQ3Fvg6gw9AzPU85Ood2kX
	1rmPbr9D7iCsSo8LzgI0AdMDWn52jWU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797782786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
	b=A2TwwvRjmFrnMES3GipP7xwQc5q4IznfuYw76w9ypjFAsY9G4Zg9acF4k1PQnSMUALgHaT
	8HUpAmkGGffp8Xnn5gy/ey2+Qc4Mz5as1tTxYdBXaVM4zGNakvdq0SLaI/i9Wme8hJ5yxJ
	E3AKwyZBFkWcsZprHwkyd9iKRV9RuXQ=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=l6WwslEX;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf17.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso1908036f8f.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782785; x=1798387585; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=l6WwslEX9o/Wi/2MJ8jg4d2k9DGoYk+niz0263rsOK90i7TD8YhzEALqpRnjMSiFki
         +4TJOslGbgG25j8S6iwX+bgcqoH6LhTiwuPdoz/6dnH78XV9VU7Fa1x6jtoQAqu1DWUr
         jT3+iMqfJTbiIdFJy/E1/xFaA9p5fCIyIAuRo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782785; x=1798387585;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNy83loTxzcXqoJwe1JBL1vxyRD35q9Tj+N/sN0+Ti0=;
        b=eA1vddXLT+uwPsf/NlDaY8SPEqPGFg803wy1S1UTAplyvdJ8ids3R89pI1YN8Us4vt
         851GgLnu33VjwYtEOJInhP7/c3TsSnu5+omlIk/sVPuJ323VNMUvW25WpIu8EVRpt0HN
         IwOieRWbtQJct9VQxonZqgoCrR7p2M3NAibvaKNxc1oxQ9dhqKLJKuXa5sAbRa70HjGP
         jk64E75Z0Digb5JTuM+tAE+SXywm5Az41dx8nM8uWD8ikOpJ7DTx8TBbhYg1IVcbkQw7
         TramLKNvTEj5jGlgvEVeuq+qLri3PEDUiQgrfTa6j8tP2y+7sAKyg9mOlBpNFBmSmC53
         scHQ==
X-Forwarded-Encrypted: i=1; AL+hErENPcvRRbeFZjc3LSPzNnrn9KZhLpfCwqR+3zntvNZsNbIgRb9gUGa6rTAxFvYwb/llOedm0nomxA==@kvack.org
X-Gm-Message-State: AB4q+uGVCewJRsaeOXjFuMwCAXQt3P1Vaxm/2x8PjkgGpEtGjF9mSCt3
	k45K7eKqLOFAyq/JtUR0VQZKKBGzPYRhKuvBFFG+r/eIkcPgeAP7QhW5hsc49ikV8JE=
X-Gm-Gg: AZFdTZf6Wr6grbagayXHdi7R6r6PKDya/+FullUPrd8KPa9qqNytPDntPaLTcvEpGAe
	Z6A9VNsJl+hSn/STIHegoJ7a9mPz77/cxrjFoHMj0WK+qyDFKy0QTxr2hCIFYiEtncLqfEIe1cF
	uHomhRmA2i6wkLDSvpBeC4jcZZeOWGzVsiVtb7SlsgPAs2Td3opnQlhr/ZCUuhO3AbWQn0rx0KO
	yF5X22fPp0zsXfMEdPZ2dOA09qQdnSYuRNuieRwM7diQHJQLhoINBU35gH8H2Gj/ZndqZgdRMjo
	I0/hzZsBulV2Y1AEcDJ5gX9mV7rPAKam5/iZ7Fr7WQZ84iKLMuDYvKlHUlV4gf2BgtDDoCmC3Mq
	sRu1A7tuNlLlW2H12Gl9/PtYSd3uUVi05/jCCHFaRXpQbX4A5QCbA22slwi/ShHDaT90eFAd+wd
	L7cMKFVCSHEOHiPiqqwuyepytm60/drHJKrA7avp3oHBFlQ+dwOjibRR0i6d4UeWBI/xUwd4ZW2
	IybCMJbsngAjpLMDXRbBnupKpRwbq03B/Qk8AhyL9x251vUxhfWfg1ZeCNpOydqjT6nundbLnCl
	WeGMXo4xl/HoQgEbq0CYzpD47OBtXTuyM4QxKlfjcZM7N+EGefq8HXWp8xsywciTz5vJE3Bc++F
	uQE0mjPaI84zq1+lqrWBJy/e7JUVY6smThYH0SGjxLyhF880Ra4gwAPE7LbMYmHs3gqyCpXS5M9
	JAyCAsQiVU2P6QHbz8QM54S1e5HAgmG7GnNrliUDfenwm15NKFjW0zBW6gF8uwLnDlCggNV+Bnr
	MSRxGofslEX6/KUTsRjcyb23pER+/8JljVDY/vzsZM=
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr80963235e9.8.1797782785006;
        Sun, 20 Dec 2026 08:06:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40bdsm86353205e9.2.2026.12.20.08.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:23 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:21 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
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
	Borislav Petkov <bp@alien8.de>,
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
Subject: Re: [PATCH v4 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <ayf8_bweOgjTTgUG@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <3bcd461cc1ad7cf882aa639e601fa1aae878b154.1796862702.git.chris@chrisdown.name>
 <axrVWOMUjMfyyoLi@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axrVWOMUjMfyyoLi@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 62BA94000B
X-Stat-Signature: esub8jx1gjja6aoy6qgiou3dh1mtqcjm
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797782786-285797
X-HE-Meta: U2FsdGVkX181jbPEBjhW6v8gSFewSCNpFTu/7btDOIfV+HnY0H37TBpFB5aZReRhQIC0wQ13h50fnI/wD7wONelx00Ih/r3iNA1LNdch5S5Ks54wde7YRbKa+PkxDuUsTTkYJYx3X0/3rpDLm6zvN+yzY+mnzdAtM4cnLcRE+ARlRWMYT8j9P0T2k2XEXJXzTN7IUj7tQfok344ypJ67SoMloHf3mss6jbDuMsOLQ/REtTBYK8gQbwbmmjmfo/xT165iPkweh21xGNxtA9a6xTgfYQj1PVxvPmok/kEWpfGWEYFcUstTW+hOmRGRUyfcfS3LUPHIHRTOFxNLJQ+MX39r1nf2n9Rli98o/IyQAEjuYfBj8WKzPIwmQcWRd/bxOpe6xcjQYiH1AYhaHJtATeOmDRePvC7NcTnfcUJjelBiO5zen6RWlC+OHPF/uD+xllepk0GSKuVqdiT4Vbjo6p2NcBGcECHelF0SY1NwPwe2l12cRBIIvygMvftI3dQWDdauwI7sPdJhzpDKshw3PImOw62GtISgZzAUUMv8MBhgp9o1CKUFya58pdZb8BQ/9tRflkDpU4zvh1Hp9A7vSRSFjDwXJozgmS9ek4WrG7vNEGVUhFfMsfoYBE+XWapsy6UeSWfchTUCYKC4xCS1cZrvfXNEbK0LG+OYqrw0Vv0gugrAjD6m2/gVZgEMMq1Gk/TAtmGgqn6pQJyJH9ppEjXeQK74rBYsBQey9qGstlT4V56pOQ3wjHiiDOszHWLvPFsim95vqrkDNy7or1vt54UsG7R95aWqXsY49EPCLP0U0wxCsYgcSRkRwNdXemnQYULTNP++8cxoiiEwyKIeQ2WgRCtL8GdK70DG3eE0Xve/lRxz0RjNghF8faCEDbruvXBQuFqIGtaZbyYK84fplQxWRa7ihlID2KRN5FDP7/kmF6mK7gtK3UwEYhF1eTWjBfFIwEeCn09MTQye1m5
 US5lMrR6
 g9B++rSkRiT5Fnk5b/UXPcJpHJIYVQ1jKGajkKfFIwChDiebjf8v1Bz06lvQHFoJn9jsboEyENox8KDGvXwiWL4abssxG5UDZe7OUPoyvZEd9mUarNfbzbzMbkbQ+qi6M2GH4HX4E8shEK7h8Vr4uVTlmMhdFhonCXnzPZz3eyDHLB/ZPfVCq/zA0mJ9VPQKKX23hOdLFFpqQBbySS30Tp+yHXKZ/kFKveWZRIOGqwCcwl5zxFXZQcMdu1w6R7fmSPPbUvxPvel52A8DF8veWdeWqFX9E0qq94cneBPBwoEYzTg+Ydb7qLO2sYrrLieVJJFug1U8rKsc6x1Ycl4kvJl+u+MjzUQuoCofkTSQGEmf53LAR+bjQVoQ8l6NCzUcsVE0l8uzoiuzjOVAQ2n/lDjPBpFBH4q1VIOpkGXaDCg2e9zxcnnt+FWugxB7MTA1H+TGh7y8qUvbquNsh8G7nLBcRWAS7bzTmpfBQswKJ6lOZHvHNYeewYAftUS6cbWtxf6V4LNfPviFsllw8k+9o/KO4c/aYD5m1oaFQKrdnrIJMD4bHOLsUE78zCjQNvbc9c0a9t+tfqjcQMZmQRCNmrwDPigpLQYeeGAQkrY2Wy9RIwvyvFz+GDQRlPN7oK/vTjIQzKA6TCNsRPyX7A6nUu+a9fblbuChHTSRcPOG8gQhMCsAUdr8xMXaJkDiIyKfd+qXyUle/IRKEbKWTT+K9DbsMZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lorenzo Stoakes (ARM) writes:
>Maybe worth saying instead that VM_SEALED_SYSMAP uses the legacy flags API
>and this patch avoid sthat?

That's much better, thanks.

>For x86 though,your series changes things, it removes the
>!CONFIG_CHECKPOINT_RESTORE conditional, which then makes this reachable
>dynamically via map_vdso_once(), and then you do have a problem.
>
>So you need to figure something out for this or reinstate the
>!CHECKPOINT_RESTORE requirement.

Good catch, thank you!

I'll put the dependency back in v5, so that those unwinds can still only
run when exec is failing anyway.

For the help text, I'll go back to the current wording about system
mappings and take out the part about passing the flag.

