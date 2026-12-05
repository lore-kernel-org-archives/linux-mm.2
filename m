Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FD93606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NE4Dqy76
Received: by kanga.kvack.org (Postfix)
	id 585496B05B4; Sat,  5 Dec 2026 11:56:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 535946B05B5; Sat,  5 Dec 2026 11:56:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FDEC6B05B7; Sat,  5 Dec 2026 11:56:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 187AB6B05B4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:56:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A63FF1605B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:56:51 +0000 (UTC)
X-FDA: 85510533822.01.EFA9EF9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 18B70180009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:56:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NE4Dqy76;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796489810;
	b=KgrT7X8RfCMw1/HA5IKAXjiLnak/EccGf6EgmJkrkVNZl5ltYEfkFfj4pequ2xcLogj3fZ
	Lk2wFboDh69pIIoMkjTJAfqT4HckOcRRTSEHHoT9BxR2KvnC8xqOZy57b/cBoEML6HH+YU
	PwGdJc6zpDLZ//ry04/iCUq6leBLkxE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796489810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pM7fAyd08hLjRtvfX1cxPpWOpKXkRoi3X998fxR+7Ho=;
	b=Iily339p+4QXY1vahdAiAbTxd7a18mF5IkauPQ8J0yyPX4FieKCImMba1ck1h3zTNe9qI1
	hIt3ckcvZtFXqjpfH8Un48c+1XHBNzWfAPnNDU2E5xc3guozoaLlZ3xljPysUbnalLiVKw
	DD//ghBQUgz+GU4GFsaRPQ6rApd92jA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NE4Dqy76;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8585960CCA;
	Sat,  5 Dec 2026 16:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7D4281F0092B;
	Sat,  5 Dec 2026 16:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796489809;
	bh=pM7fAyd08hLjRtvfX1cxPpWOpKXkRoi3X998fxR+7Ho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NE4Dqy76rZKIkHSileniyQfZEf5BlB+wWvH2M5vcGZRHWDXD/LXa5rw99bNAKdKyd
	 VixPYbZeqv66uxWyNT48kWukS2RSQdhGxWlxp6cMQMtYT5j+llX53lbqjL/T6whc1k
	 9LrXQw10zSiY54SNRXbApTAxuBdyZX6nkQ54Jj4SZwjUaHQlMEbWOk28oDtW03daWJ
	 TSLCSjKZMol4Iy85gEZuvPsVPkX1vyeXhkqEiRjqYikJv07KPEY/1bXg4CzJHT1Vh6
	 Qj5wohjfGK3b8m9r+/lFtUo/WG3VZWu/u52JYDZpjQWJjTtiVeSdhgfs019/pFf2bq
	 szU4JxGhhVjNw==
Date: Sat, 5 Dec 2026 18:56:45 +0200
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
Subject: Re: [RFC PATCH v10 00/28] runfd: Staged namespace execution
Message-ID: <axRCTbaneaPNOEBz@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205032633.1702772-1-jarkko@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 13s5z76fg89k8po9nfkz9i61medwawt6
X-Rspamd-Queue-Id: 18B70180009
X-HE-Tag: 1796489809-844165
X-HE-Meta: U2FsdGVkX183b8KMJNBum9mpzkzYmWzS3n3OIaHA38uwWO8Je/0/J2I1vhREL6TTyQyReRen8MCBtGBr2BqpFUWRnIl2MoxdSoPGWCfkJOKAqo1cTYG6DzOnT1QPG5GIRoGM+YYrlEthuzsZyd5YvhAmBZ7RW7e/N0UjG5cbCkioeA/myYHTB7klkgZjBvcnhlzdlZ7f7JET53w2ldajgsKKIGBtA6EbFQ1QtS0px5Yhz0MbANdRPlos7eEBPKjsUKHjOemCDIaM9L7UntvQIkoJ1qI5lBD5C1m2dmZ7ImWN2uOvyx/NUPafekynGKA8ult9tXvm7vvcHCu0/CSTef9bSO7TtRDFpzgTqfV5Csd/+GeBOfpHdBG+HTJ33ix7bIhLqRsC5RF3vProsgO0oPYe9KAb9KGVbFNXw+qBvmp/B50fgMxrsU0tgFKtATqJKpsKgnddJstcd0oWgpBa4RPb/DA7Mj4Ylmd9bWgXPhZd2KsGn1qMRR91pP9SzGOMgI1fBGWUDl6j584Qha2fPno+BKAo+YbKdPvv5SVxYTolGd/HXySVdGljPFgFKOew2RbItWtthH/CKc4g9lqo1wZaIDHs9McM8iM/N9k5/Gl+W1nSq5I7m0uZiaVUWREJAEME6g3vQlzWJX60qzMkHSVX6lEAyFe/F09PtDbYJUpF2T2ZvdmB+DPbS5EfIm8fC79WB+wSyQHJ1w26P1m97a8SgtObtQHLQfv7c47iiGl79JCnsgMPx1H7qUtRqPa1OEl2xBtA/Ca82IjPfsgGkirZvD2qS7Sd+H2RyO/6sBUPdhK1OV9R3JJn8kXl3d1040XqJXBg8xg1w2zritHeqtlFeA5netei1jhkMlUnej2U1xJBl7ssDwIzEbyWUmBukzYTsp2VIorN7rHl14Si/Pg9GAkIz/8TsxiX1CyxcgKRCJI9tlX67290/fYJm9r0+HRqOYmuqZhoe8dYwGq
 97RJlSQE
 gtQQzduUBgbE/EryOZGuGoLjWRr1KDMGY1cKcCua0PZDOqC/OgpxPDolvbPFqs1E5c4A1b4VE21foL+VqoZgePCfQ0LBNOI0r3fU6p60GmQj96qpOebZdI4CXwfBtKPVAn0exDtx0k50rZrwOpIM2lPNraemWL3PPeu/poahfHaZwSIT6L/tPCn+2R+J5uKu/OXNbawQUkvoNfiGhH6GG5opOGtstuvaEEbDJdfBgPtO4ZwUbSW1W49Nh1EmHRyjfOety1RSSA3QDfsxlShFIZ0SGtIpeewmdNQQzFuwFtyUkh8Q8+MRBhLgdgZQv9HFNjNaswS+ZyKkRjJu1aY2hcQMzaggm6EP7FrCX7XB/hhPktdUocfV1JTzmVEwH4DPXYLNzS3qI6Km0r59h9YVELtVMqVA7JthPRkR+iGGIB7WmjOV41TQURoz1zKXqk/4jiLG6NY+Sscs0vt//FR325JCU12bO/88Lzeafbty8jagp5PjznrIGLPvDRyGSj+97xeyjfbbPNvmOMII=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 05:26:05AM +0200, Jarkko Sakkinen wrote:
 > v10:
> - Reduced to *SINGLE* new syscall.
> - Rename nsexec_open() to runfd() and update the related interface names.
> - Replace userns_set_idmap() with the NS_SET_IDMAP ioctl on the user
>   namespace descriptor.
> - Drop the in-tree nsexec selftests and package the standalone ucells
>   runner in the Buildroot runfd image.
> - Include the runfd kernel-doc in the userspace API manual and register
>   the ioctl range in a separate patch.

LSM pollution is the next potential target of redundancy now that
syscall pollution has been fully addressed.

At least these are low-hanging fruit:

1. security_runfd_free() is redundant against namespace_free().
2. security_runfd_share() should be replaced a shared hook with
   Landlock, which already contains an equal hook.

I'll address this and then I don't know i.e., need to see first 
how LSM surface appears after these updates.

My goal is to squeeze this patch set around 2000 LOC but not
sure if that is possible :-) A realistic bet would be something
like 2300 LOC of added complexity but let's see how this goes.

Br, Jarkko

