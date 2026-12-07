Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D61A3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tnag2aMJ
Received: by kanga.kvack.org (Postfix)
	id D726E6B05B1; Mon,  7 Dec 2026 06:14:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D22FF6B05B2; Mon,  7 Dec 2026 06:14:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C10996B05B3; Mon,  7 Dec 2026 06:14:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A5B066B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:14:35 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2D3C480263
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:14:35 +0000 (UTC)
X-FDA: 85516928910.08.9A11237
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 84FF8140007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:14:33 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tnag2aMJ;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796642073;
	b=ViSwrW3VWhc7kwZsm5mXCwEBRQvKzsE5Ia8Wl9m0aPQd0wuiErDczJtIsgKkfUwHYNZXjB
	ShpaHLtrIf6NFmb+iFsL7kWMvyVxybHLfx9++Q4ycu2VeURRisrVOgSUrbQtm1stUSf2W3
	moQOOhGJ7cKZKS1Ze/igpjWWTmYZDqM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796642073;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SB6lv+LWGLILTOo4SiUg6ux0lsnk7W47dLMWZ1nXwXA=;
	b=yhPlOBX3ecqzRipyGRXhtnByMVH6Z4kh07nFrOF4iGD2Um0CCONSVNpZeWd7puFy188jE0
	gdvKott/zmTKBFKQcpBuLK0e5tXoWx5F8uNkBGLtKIszF993HM1un2z3o7mfOe4O9rafKX
	Ny3T4ez3i55SVIRyMHyvgiPtwfgBXYQ=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Tnag2aMJ;
	spf=pass (imf26.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AC20B417D9;
	Mon,  7 Dec 2026 11:14:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755031F00A13;
	Mon,  7 Dec 2026 11:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642072;
	bh=SB6lv+LWGLILTOo4SiUg6ux0lsnk7W47dLMWZ1nXwXA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tnag2aMJCww5YV9/nG6GVI+4CAxrVAtek5uMjD4Wbaigtjcv4ntWcwdrfYVqwIri0
	 4dzbanDvHvKF65DRXAXRwiIjxW+yMzbLqUJ8k20n8GhxauiGAWFGSax9YTIWkVRYg9
	 IQVRU7cvtBOxlK0gsxj7CJZs0rgxKsVb8jv9PXF006UEa2slgiMQgdIcZvEx48q/72
	 BMwaaI3jNczyi7RYqqvgiWXizTCTuLAK4eigK4fs7ltP5x7x+Bbac2kpJRv6iLV9Jg
	 MiInIsNe6hgGCB4yfCF9w0t6sKk/+bYHBlyPuuL8QW+NUQ6H5N5XtgP2SdEaJF1irB
	 y5cjhbPmBVCJg==
Date: Mon, 7 Dec 2026 11:14:21 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrii Nakryiko <andrii.nakryiko@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, 
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axaU7-trEVIOxi5b@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
 <CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com>
 <fb398f5a-713c-46c5-ad45-3500d5c925e0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fb398f5a-713c-46c5-ad45-3500d5c925e0@kernel.org>
X-Stat-Signature: uck8muzhy3hpt15ir5toxaastg55p59e
X-Rspam-User:
X-Rspamd-Queue-Id: 84FF8140007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796642073-987650
X-HE-Meta: U2FsdGVkX19uHWCRaNU8Q1gpHNwmAOY19YLePweYsxfsyFcZtoUe0KaubOm5vN77ZQZJX4FAsmRIRMWkwrQYkZnPiMFZZ5cwugxKvvEt/xjPrjb5a/gWNjPflCtQhda4sPH8bi5WgdhgrBBCLKyT37/az/5L5M7ujNX7kiI9v2ayh7QuzUJd8zXG1K7DZNUXZjS3rbJfjPNmAot1wRlE0MVCEOBByt5ZwvJyiMNbw4t6z+bjntT8bhpxGEdaJkXnj4mIpXfXqLO+IouIpJHIJmY+px1A7JxCUN/Ne8/61nML1eFRYGLztgPkkW29YYaUNQerOUOWxMzbDCr0UIcULIfcKBtZbwhovA2VD3zIych8mX6TfH0Nh2cEuIorddAdTkg0FbOBsduS3mQUFjSLfHDQWEZoqHFMmmvGnQosCiR77P6kJYQebyp1NeM2RGIJ8zZ/8eVZp3LpGNATlvWc2PbBEPr87KD1duLgTE/2h5bboiMZkKzlMgaSumPuAknutNkUgobdvoqrGyr1GLqH+1bUKEUuMLqhyGJplbJuYVRz/sxF3oLeV0NIdcRZqoEnj5ryPE9oTRCL6B6P6ZZ9c6+lYDksbY4qOGOigCbpjFK9S2nsNng3MoMwgIIK6orZpQ4YHgIiu3KUj5ReQVVTqGHp46GlNMpe6qMLbTbF4be0Ufnh543SlQBRexJp+NrFTT/6CaRYti3NqL5ZsLpfR8ZOyb3etTogYXarhYaFvSqPecDLmiIL5hWQUPr+p9dnJfSxWf0JB6Mq/qZmkPdc2mHKYkNVFHwkiapzr+nPNzdzxmfJM+u1DIDgoRhEK0TuLCQzZfubK2w/AkEUUrUm7aAndH4aIDfvdlw+avCDYgFpC+wUA6nAzN/o0Y7MxrQm/y2NA0f8K7Ft5CQc2Ei9s5tvGZGSG9fCcAY8ge3mybdWe+3i6nInWUsc/7b6maZqkKH8o0EopNq5I5bSWx+
 K1yj/R9O
 sobd1cJZlkdQmgH8odd3t6rHsVr5T+QzMkBxvANyfFRnXssOxChu/G76tyuad+FH5Q8pRfz4zUV8TFdY27319Er+nWa6Pece1pSHmAFTHn4xe44Ym4ykMrCHrWn5OvPLfbR/G87YyjzA6ej8DmVNVLWqr0xA3Z40AM1NLfvleHzzAYXL1RkJdGMah1HdJjOFTqhhshj5Q0N0N1dBapCQC6yy0U2lJKx8o974dmd0FWYInahENGFL9y/6obaZTdgTjSFr6fp3ewf5R4wMzEYl/z8/qBtpOhzoReXD5m1fp88MM67yTdQACC3uj0vexsiGXamVN6rRCpVloEL2kf+9FwH/p/SK3cREkaLzSTMKZoF4dUAtjy/3OMJnAowbTRrqACo5+touEj3rwOEWvavPwGbSmC5tJnzG3o3civMSkVRLZdSynkZYrZn64SkSOPYa7YKWuCGZSdry3CIzLuZ3USH20SNmmXx6tsInjCh/rAD3LeVT3Uccu6IKpm3CUECscDJm1l1mBnrB8HRY+PODL6fG7CeHdAmkdnVOyaCfRXeLe9QkhTKdPi89N9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:43:19AM +0100, David Hildenbrand (Arm) wrote:
> On 12/4/26 22:30, Andrii Nakryiko wrote:
> > so my AI asked me to point out that on GCC mk_vma_flags() is not
> > inlined nicely unlike with Clang, and that mm folks might want to look
> > into making this GCC-friendly.
>
> Ack, that's something for Lorenzo.
>

Yup, let me investigate that separately, thanks for the report!

--
Cheers, Lorenzo

