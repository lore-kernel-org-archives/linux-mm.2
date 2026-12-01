Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 286C3606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JUiKbjZB
Received: by kanga.kvack.org (Postfix)
	id 47FF66B05E7; Tue,  1 Dec 2026 16:20:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 42FFD6B067C; Tue,  1 Dec 2026 16:20:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31E9C6B067E; Tue,  1 Dec 2026 16:20:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0D02D6B067C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:20:08 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8F9D18010F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:20:07 +0000 (UTC)
X-FDA: 85496682054.03.F5A8DC9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id D6D6920009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:20:05 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JUiKbjZB;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796160006;
	b=m5xFXyH18EgcXyRdyIaYg60A7lputGd2VNzLZ8xiGwo3CVVFGlLtDCYYJjLUUkUuXlRiS7
	wbLiK9NuSXSdjDC+Q7xJFPHNdHkyenddyvi4O60Go/MmNrE+CZL7Wh8oDCZyUZErD0a59r
	pLmcP/vWFC5YoIwGuHRpgsI4iDVL2RQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796160006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bvFCxj8hEHBOhzSINksUWrjDXmRKqNn0gcUYV9Mg13Q=;
	b=rS8cTSuEIaGv9vYEzTfvHmF8ZdxtjlbXinjgvF6fzDFBgf4hUmtn4dkocUSSaGM5Q/epw6
	iF93iGWEWQoKatk1UAZJrdgS51WPZrkuM2bPkbRd4jrtobbXVAyGfSnYsZurPFE9uwJsaj
	mIeRC/JhZFi7Gdite3OrahaFC212SHo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JUiKbjZB;
	spf=pass (imf31.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id B4BFF4234F;
	Tue,  1 Dec 2026 21:20:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id CF2961F000C1;
	Tue,  1 Dec 2026 21:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796160004;
	bh=bvFCxj8hEHBOhzSINksUWrjDXmRKqNn0gcUYV9Mg13Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JUiKbjZBBHY0kegg/FnC/TfvpOOcmNCEXeQDKqAZnOlv5xtKLQNdmTiCINB3QixDh
	 QjEly0Oc3TVKGOD3V7tFWXjKUQw5nW9U5uizbZJQxls7g6FPCXHp5lDhfhGe5VbMVL
	 e3gRhaWaavywqeqoCpfZhzXcGsOoRnfXsl55G5NqLzk7AZhpgJPFuLZkJgaTaUfZ1l
	 +jpD6/SgfD1Cb2+smkjNO+/trHK1bsfpXCGn0mtBPvI3X/zzKmT7/Jj0IEm1g6I/uC
	 nwMi4rY1NkKEa+ok9lK5GyMOSSIgkTeG35ZV9dgr7TwA/jpcv8lRXOsu8bko2cXSSR
	 roUyTR6bdT4kw==
Date: Tue, 1 Dec 2026 23:20:00 +0200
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
Subject: Re: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Message-ID: <aw86AMDZZdPft3m3@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201031002.593830-30-jarkko@kernel.org>
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D6D6920009
X-Stat-Signature: xuxt88sfetjp3jfxguquwgawx9yqcy3o
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796160005-729066
X-HE-Meta: U2FsdGVkX19+zi/fx1fIK4ZNyyKR7Sj3q3b1fC78c1I7iDT3+2d3KqTwjTJ0brLrFSYY/TJRu/oZgK8AULzeiYAxLVyzhmClnFz09Vnvh7ttKKIQBxpMPJTp7XvU1keP1gE9bA/pkylhNcCFDd0FBwgzTU9VmVHZE4sXyN2o5/R1u8KdkFVNIFgRlPgokd3vDhs1cSXPkGfSN8Pf4QGCtnFhb6gMRfJ2fW5Z5Edtf+7uS4mLOFyOpB87A0um4hJexuFyyMqNocO4HLggK8oDdb7KL56vjoMz0wLSYBynSgw/tTWU3bJ8BaFRjtPM+pPrpLXxG7SCPFRF2kl4S8AePa6MI2ibRdyT7Q+XYJ1yLZCVoZz634YWH5whs70Ufk9/+U2RkAk5cRk0aTrReYc0pigId6P7dpdPQ48Be79Qi2D/P5kFnfllv0Qo1nS0SCvb3i9wZlAP6yXw9g1E1cccs1u/AqzokVUHC4S6CwXpkWgL9Pdh7ZwR566WbZG2AwTwfLjQF+vzbrWhI+PzheH6XRQtccxdKuSYFLKtuSkQL5A+R3YH67izqKCuSiskZEaI/RabCuMrrwxgyaw/cj/AEoeno67pnlNTMYsXA1W8hgQRk5gZYZM+MYZmT/ObO528pD4asxo3wZZ+dV6Wv/m4s9RrY82CQNbSk8x96frR60yH+c3Vfu3/U4rkcPyS4WGy6k84E2lTv8Bt76aiAXyCe1HOBgsR1E2zr2N3aJigl93TJ9TZo5np3PAN77iezOIEMVwQiHDqHfmDCHt86I1ppvdvX17W9/J+LoF/xBJtEqcSi+E0ySDQ/Fwi+BJSJqg7ohARUR5SjXxo+wD2qywG+ikvwQyxzW8eidmX/P4tHE6SzcnFrpCmVwCAUtFBuW1M0QWA9p3N4eRVp7jGqjfJZaGoca9Cp8UJaQ3RyGh5YpThvHExP8DEGwVsIZiTVGPhUjfOX6soSYEomrgfavl
 wN17ohk7
 Ly0iHiiNQdgp2qRl7Gbh23YvHFhPFYTtSFVOO4RWLjDOApr1qXaVUCW3LkJHEkEGaguv7VwFoi9++hg5APiddC1Mx39B9hhLRvWpWqcqHKEBru+ixSxC1LjQrIqxO4DiTsMriHJ2/6LNRjUzNFY/fa2+MlSW2q6PT7uP11++oUOyIXSo90UsDrak0XBw4Ernjm3mloQWH1wEVwiacNYZJIsYDhcE7TakVZJGyoeICvHj10gO+km3fp2M2DrSfO6IHZLI/J6hGshaxcw8fPfX/5X1aeByzig5fvF97Gitbjq7ahBpw3nJTQUvKia4U0/TMniD8pPQ4PLOvRuFebDU1Ymx7Oe9jAzV4+FiMPLvIIct4E16++qLa5pFDtdcdwdqSt41VqVWWic3uwCVhLrdb/rHxiDCX75k3Ilqi04tkRNt5fAqL/2DqiUKtE0eSWSo05gW42XVt3k/rHdWyD3axAFsdYS903Kox+zyTcY0KP8nWb8MUF346eA4n6tL5vTQVosgQDZCvtk4oShTM+Cc5dLwAC39nc4yKIz/dmQ1NmVmxu9eN1qAbVYK9HGW4++Ca5C0xgZxg3NPUuipJVxRdK6NSWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:10:01AM +0200, Jarkko Sakkinen wrote:
> Record maintainership and mailing list routing for nsexecs across
> their uAPI headers, core implementation, documentation, and selftests.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> ---
>  MAINTAINERS | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c72a281a8167..9a856e611796 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -19976,6 +19976,17 @@ S:	Maintained
>  F:	Documentation/core-api/symbol-namespaces.rst
>  F:	scripts/nsdeps
>  
> +NSEXEC
> +M:	David Howells <dhowells@redhat.com>
> +M:	Jarkko Sakkinen <jarkko@kernel.org>
> +L:	linux-fsdevel@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/userspace-api/nsexec.rst
> +F:	include/linux/nsexec.h
> +F:	include/uapi/linux/nsexec.h
> +F:	kernel/nsexec.c
> +F:	tools/testing/selftests/nsexec/
> +
>  NTB AMD DRIVER
>  M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
>  M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> -- 
> 2.47.3
> 
> 

This is a technicality; not a goal - as Claude likes to phrase arguments
at social media.

I.e., I have no opinion on this at all and any possible outcome is an
acceptable outcome on this patch. I'm ready to help but I'm also ready
to give space (N/R/M is I guess the tristate here).

Br,i Jarkko

