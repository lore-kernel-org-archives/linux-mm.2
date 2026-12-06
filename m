Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5939B606A332
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 04:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U9op2LXj
Received: by kanga.kvack.org (Postfix)
	id 476FA6B00EF; Sat,  5 Dec 2026 23:53:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 400C76B05B1; Sat,  5 Dec 2026 23:53:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A19D6B05B2; Sat,  5 Dec 2026 23:53:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 06C9C6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 23:53:20 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 713B816070F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:53:20 +0000 (UTC)
X-FDA: 85512339360.13.7303A1C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id CFA08C0002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 04:53:18 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9op2LXj;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796532799;
	b=kb4rH21v8YUdGmu8NK+icsl2qMeIGCxZLzhWy2gTSLkZ1nh7eOZq/2H/tPbDnLxpXEbZOP
	2VCu6KzgyajWzeMOO/9lH15EjODdiEb2U8dK08/9mHJPNKjYr6Mxg9uj003LvZbeRJbmJT
	4JfLjqNXAv5K8nfhuKl19pnIA6SbGTc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796532799;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cB2ved3NRrgjHQrTk9ccc7QJYgnh2f4VQlcCylO9rVQ=;
	b=qzTteZEMj+Vb99oEGoq9jHa7a9Fvxyfhmh0YKm1WUoyXCRr8GJVY9DGi6oFAIsHNguNrW5
	4Kym7oqjVd8U0MSUC5jhHPoc2RQ/I70cuplASjTPKtVhf6WDng4/iAbXg1DjbI0bhV+2fl
	D5FNpHYvY0LacIb557IF4yMJYVrANso=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U9op2LXj;
	spf=pass (imf28.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 8ACEF601D9;
	Sun,  6 Dec 2026 04:53:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 857D71F0092B;
	Sun,  6 Dec 2026 04:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532797;
	bh=cB2ved3NRrgjHQrTk9ccc7QJYgnh2f4VQlcCylO9rVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U9op2LXjIQ86QkSu2Y0Do1G82CjBBE4b/PIJTh0WycIeRaEltf5bI09Kub5vAQEoP
	 ioz8mZqqq8zm6GVvrGrrAdAQRiigJzwcJdgjCnQRU4Ayw5YyFfDZgl68qS4leNlei+
	 zG3G7WVFRhB1o0hlbKMwYrfZ7F00Mt+4zO+fWXcs2fJ5W58190hldxzNXqTtavBkX8
	 FUFgGcGYskT3L8Uy5SCdUcbDMnr26uImJ1idozTbaSwv/2UgqIHDcpk72MoSt9wlZZ
	 86vMSO2kdReZ/MnWjLwsTauFzrQjEigFMxkh3OJn7OuBR9VQFlY/GmG/OFarz9LyoH
	 bomLVdHhDRTRA==
Date: Sun, 6 Dec 2026 06:53:13 +0200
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
Subject: Re: [RFC PATCH v10 27/28] docs: Include runfd kernel-doc in the
 userspace API manual
Message-ID: <axTqOcDc2MuGtrGa@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-28-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205032633.1702772-28-jarkko@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CFA08C0002
X-Rspam-User:
X-Stat-Signature: ybz9n9n3qzpmyatyktskeqpjkz5wbjiz
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796532798-891312
X-HE-Meta: U2FsdGVkX1+bxc8AvdXcp8E6DlpIYn1wq1h7JD9wmylixFqjXQ1g+YlYYMKis99B9E6tIPU3lg55yn/tDnByPnTl6C/czAhKB7ezKbqIlau6LIZEL/X7OpnWGIO5hN81/+We+mBKdWKPXgWjvF2UKGQi+6rjgeIZQm7udg/nDBi0cWhUvRIaCKPKgSNIYxNnOIupT40ZJGACxts35e4Q2uCdKxWPi2NuGSEnxtTjCxgmhY+ag7jCiiyG4ZlJyPrpBB+XKH4ULgdTjxEM6sjNKE+Fw7c6CzMJpXx5wBpapSi+kUbD3iMRMnLC98sI/dIX9SR1DgweA60OAidnmoRJ7ePvdTG/4UQldJJzqOq7LZQJo8REOxSuaszZGWmaQaIxPYG3APOQw2BkWOzvC7+H8yl2whvGpidnNyMXuKiyHrzUJkt4K8D/YwcjBcQu1vrIzobUc2g3cuTjtcZ8VuHNm1/pPd7FFp3zVUipbwB3/JqMf8eW+xO6+yGJDNRRDsJRmE4Fh9OH6/6r2/qLLc6+261gAEyGXCwW51aYjKQ+X0fRu/mQjeeb0/NSLxtAPbDZV1Cgd29/PNcgGuirWNPxsQxe1eFeI9oMOFea9a8jJkS+RTsytHZFOawU0to6L5yFEW7SWPmRNrB1JGAQxxMAm4hBIGcyt0ltOFYZ3do4rACr2JJ5PnKIn2AT7kpQOQqPNaX9zT7tlvOTmrAf64/gO9YYH+ZwEmahV99uUL1IFK5qJUQpCJyJDqzUknh22WHOM6wxa6KAHUMMXPs267LnYe5WSk8GF/7T5WTI2+gr7B3nQnb/hpc+2FfvKGdxAmLq5LvP4YQg18c/KA3KPaHQIMdkeeGqtJKnHs8DXSlhIr7601vUuF5EdKtNoQJyXujcfDTGTBdN5quWt0LXUXuWl8ht42EjGh3J8RVen84Mgk4I1IPi3Alw2LLRKvzNXQemOsOlrv80CAbc1SfdKUd
 6uDlGgnY
 iRpOKxyYQTpxwQYjd6c8Q8L7O5qd8uIW0a/0Nhcy0zcTr/Qa6XQZ5y2dIWjZxlv57PwQ/ROvKnb2qGn53QhVU2gzYZM0Tcn5xn88kvHThcUJNog3TXCMd44694Qzk3ThT4SAeWVdFlpsGe+vi9pzBnr3nbIU78uIVFx4GVsDd40yIfW+2k3DXZlO6xEfxVHWtmfz13bZk8dYTCTQcDaNQ9NcCheL7tmasGxzJpOpr4lAwfccPttZfOeT18orVQw325fTUE+Ne0udvrR6lXkhutNa+QArce8jsUSu+B7z91aLYKBcVCmBmBq2BzpAtU1T7DCeHYsvuP8CLftwiHsz30nC65CE6QVFgzhk3g3EFw9rQpMd5iyHFvQ6YBinvyr/Za0lmQbdKN7LTosXHqH5rUbal+fo2tWPhJLM3klsBtVEgZNvI+54iRwoVb+K0THzmVG5hHbtMBCNjv8izngVksGN7Qw899izNE6v48vH8TKDrQUeXgyiKnluKLeApkk0oEUl9SESbaqt1S+4w3CFFm4zwa+W2CfN2EL/6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 05:26:32AM +0200, Jarkko Sakkinen wrote:
> Add a page that pulls in existing kernel-doc and link it from the
> userspace API index.
> 
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Documentation has been extensively refined:

https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd.git/plain/Documentation/userspace-api/runfd.rst?h=runfd

It contains a lot of datasheet type of tabular information and lists for
checking up things, and is actually a useful guide now to navigate all
of this.

The kdoc inclusions from other subsystems than runfd have been removed
as a result. Also associated kdocs have been rewritten in the style
and conventions of the respective subsystems.

The supplemental documentation I added fully supplements it (and more),
and kdoc-inclusions are only used for runfd API.

I made these changes because documentation was not in par with the
implementation anymore, and any interleaving between subsystem
changes should be wiped away as spotted.

The documentation contains detailed information of all phases of the
container life-cycle and various constraints affecting them.
There's also code examples.

Br, Jarkko

