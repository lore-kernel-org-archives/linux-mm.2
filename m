Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C7C7606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY7EAAKi
Received: by kanga.kvack.org (Postfix)
	id 3C58E6B00EF; Mon,  7 Dec 2026 03:31:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 376F56B05B0; Mon,  7 Dec 2026 03:31:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 265406B05B1; Mon,  7 Dec 2026 03:31:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BAD3B6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:31:28 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 520FB14082F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:31:28 +0000 (UTC)
X-FDA: 85516517856.16.6B712F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id B2925C0009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:31:26 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lY7EAAKi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796632286;
	b=THCgFmdfIFdJ4uS/H/0MABNRwIHgY857OKHofWtA+swCMsifUJph1temYt9GyYdcTQPqAs
	A3avORYlp0fLynQeNnVz+uBo32ynA7dgQqItRkGdmjE9TxOxLMGwWxD3UyWBMZ0K+ULtNi
	VKMaO8dTLYPLWmx0yLWEV0swnHAvqQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796632286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YR/P1FmUp9cDvx+9IlMfnSJw1dMf+RQkWWz8F/oF444=;
	b=7923fY75sz76QDOkhQ8c76QjvWEpabYnR8DZp574fsUMH1K4MhNl7POFPPAIFEBo2lL0B+
	ZRe1tQ0kcMlqcfu2tJrsAC+qMcw3LTeb9PVwSLPQ4MJya1SP9KmM5cMONN6MDcoqUtroo5
	Zi0F2xsp/A3eSrD7xTr6HVF4tZWb6rU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lY7EAAKi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id EF0A861DE5;
	Mon,  7 Dec 2026 08:31:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 000041F0093B;
	Mon,  7 Dec 2026 08:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632284;
	bh=YR/P1FmUp9cDvx+9IlMfnSJw1dMf+RQkWWz8F/oF444=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lY7EAAKi41WVrfTM0d1K/v+N6AWDDAuqxeEBshRpq8L4O6PFVE2dRlNTtvdoCFsMW
	 fhHnR4DrqYWcdmHzkTVUvDqc4MU2tIt0VmES0ayaKEuYlCTB2ScA9fV67GWshMHSnp
	 QF6EjX25C5IW8O03mqdm8ROllYoHhuuyoH2+wxnrmIp4kc/EaWCfuNWLGdsFm7aMy1
	 t/OUl9WAGf7jGNuLZrhPcGJcnBWrNOlyGsXazckoIXkO8HgDT2sLqd4ydxrZooi3kq
	 vM1iIjcrZ5SozaYCY+grLd5MFqhGKIcejGsmlHe1WSnR351p4onK8j6dCrDIudcwL8
	 WDTC+k0JoiAsw==
Date: Mon, 7 Dec 2026 10:31:20 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v11 18/29] runfd: Add RUNFD_SHARE_NSFD ioctl
Message-ID: <axZu2A0VqplFTLdZ@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-19-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207044042.3902629-19-jarkko@kernel.org>
X-Stat-Signature: msippbho7ygddu367sxb98ukijergu4r
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B2925C0009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796632286-857852
X-HE-Meta: U2FsdGVkX18Bla8ibaPvkQDLbLoNYHE2yqEzlhbv8Aj/u8x2DrVv7abthdCTGweOEN2ybgk5IRHd8LmskdX5r2x1m1DxegLa4Nt4p2uYPz3wgAN54YZQRMzYfZPUdlsIiYZPDkWCIUP1+l7VIl+wHCstdAl8FO8NiMUWP0EzorpTksYhgKZBBRHnsUQe+mvxNBh7fWJ+raxiJz9vLMVPGOtMfKsRFYWT426NbhIzUgGsVJOIugNK8ovXZfkSSdSIDZV++1mZx94ma3kmzzyafwTcZtzbneaXBaJ0EIK/54YKyTdxQhJCGa+rz38yE96KZoP4xXgKWrktrmXtTlHZibVKQPyb3eoJ5Dzx0KbAlLPrpGB8ti53DfIF8yVMldVb1rZWbCnHeVYmwSRhi9EKq7p9FTyuuaMirkIwE3dvliG4FkiHUKhk/bwUfD+sPr7F7B5nReWUl745b1XZwzfBcOLFa9gzP/f56VcfyVrYG21kbWj9qWoI8Ikprrut3Ro2Hf13W854ZhMFEL2SL+eKKMjX1CcB3hI3YxB5puzAs7J5EgWgymG+Cp0NIpcUbqaRDYet5tR7BnIrjTsGRo1cHrh57G2HVWzbJdaF7fSnbVu2ZEdEwbep5wWwj0esE58LnDfUmy18tzzXqMjkMC2GYcjvoqREs3h2IVTDa+rxTiTVXhfaf/uq2J2Z7c6olPuhBj5jDL7TkjqcIEW4lN44XiLlkep5ntHC3nV0KYSsRW9EOCMq6PQS5/KxHm1HxML8/rTzQcIT/bWqbW6FjrLdujnbCYiZ0Z4P8u9TYi9R5n14OC9TnE7PWgAu539KOxaX8ydYa7l4ON/XuXgUQncggAhNa0ydxHwxe426lanfSp6U+YhxiJVgDqg/UlM5fSBg4X4/WOjAM6K+o7Z8FPGmvFlVUpuMxJZPI1F9fpMOP6ENcXBlKnzLpjbtf/NFMWHK9uHp41FWoZbuvucqJVt
 g9HKIpqS
 jkayWqs/o0YoptdYCOytggN76/pAEf5Cz1ziNwhI0//QQYBnBEaNwqGsUKN7A/VaXGfwsnGDAtIQV5uknMdgMYvqqYNhdGPB5Pmwe1RUEt5tAQDorNMjubEGqsl8Lw6uZSjrKnpGarzvP367ud5nIrgmlNxyb2ZNOsqyUzcYqTHgkzYlP5PjVwpOGAU0tObrre8ewbT7WrhNiCr4toGyTp87uVtckMXl8+9WoMmxS/lwPb2l7Yo04LNNFU4jQo4pb9qFl2cG4Tyc7b2wT5LIsyXV3+GFrEq5OyGeSB3ZE1fEuzzTk0feDlHmAUWyWofTNuazONq4u+WZ/K2CW6su0muhM0Qcd7sUJwCNFW4kr7EiupY+gEtIWn2yMK/WrhTY9kTlpnMAsqG3mD9CS6jFA+JAqnZ1AX6HMhDpvY2VGEBaSST3iYpXjbW6SpViLYCWocd7w7yC2VSmHFpbZ+ITNDTJrcZpN54D+P3uBMeL3QB1cUesbOc0tBhcmXFnTLYJIC7qP7kU/yGcn42I90AVQUog2y81qvGHjTAr/3KhHgPr6TNBT44lY5gJYqydaBT+HlfR1JqT6GogkpOo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 06:40:31AM +0200, Jarkko Sakkinen wrote:
> runfd() isolates every namespace by default rather than relying
> on unshare() deny-listing, which prevents workloads such as
> host-networked sandboxes or sidecars sharing a network or IPC namespace
> from opting into specific existing namespaces.
> 
> Add the build-phase RUNFD_SHARE_NSFD ioctl to replace the run's
> cgroup, IPC, UTS, network, or time namespace with a supplied nsfs file
> descriptor in-place under run->lock while the run is still in
> RUNFD_NEW, rejecting calls with -EBUSY once CLONE_INTO_RUNFD
> begins. Require CAP_SYS_ADMIN in the run's user namespace, and
> require CAP_SYS_ADMIN in the target namespace's owning user namespace
> when the caller is not already a member of that namespace, and call
> security_namespace_use() on it.
> 
> Add runfd_get_nsproxy() to hand the run's namespace set to other
> subsystems, and fail RUNFD_SHARE_NSFD with -EBUSY while the set is
> held so its members stay fixed for the holder.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

It's a Process... It's a Thread...

The thing is that a process *is a* container; invisible at first sight
because unshare semantics do not make it apparent.

By turning unshare semantics around into share semantics, previously
invisible containers turn into Holy Containers, managed by run.

This follows the same philosophy why we don't have e.g., special data
type for thread, and retains all three entities as transmutated
versions of the same entity.

Br, Jarkko

