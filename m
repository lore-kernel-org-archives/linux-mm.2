Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2CA8606A336
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzDmqSnY
Received: by kanga.kvack.org (Postfix)
	id 00C0D6B05C1; Fri, 11 Dec 2026 07:11:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F26C46B05D6; Fri, 11 Dec 2026 07:11:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E141F6B05DE; Fri, 11 Dec 2026 07:11:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BE6F16B05C1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:11:43 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5B8BF409EE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:11:43 +0000 (UTC)
X-FDA: 85531588086.09.2FD5F3C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id B139C12000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:11:41 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hzDmqSnY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796991101;
	b=5TWy04LmqAokLS9ke6WQ9WtiB7Olr03F3IJFif+a6FhFjK5RkWiTSQUExl4DFDbhX6D/Re
	fXOGRPdToGYRCiOlRYYq2vDYClQZTS+tmkJrjvRiA3iXPY+uBjhiNFLcymHUn0bsIjMBaT
	fmFgi4mYyYJbvNGG4AoBlUGJglsVttA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796991101;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fmgqzfDG56rcFi/zIhaQVJOH/buSFKjPXK4LK1o78U8=;
	b=dO/uY7XK9aYdQ4C0WFfR0TONRseeX9UHqyQ7pSF7KEPdSwg+AqlrSzT2YZXdSMB712kZKm
	s6iI53CSTz/CzGH7mIge5ie6wOW6X5uOaECymHUFKwdDx+LBm0C3sE/kJbwcSXSCo2hzua
	5sBw6KkA5Dwsidm4N2qg0lYDHGjzlbQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hzDmqSnY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 3A682611B1;
	Fri, 11 Dec 2026 12:11:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 442A81F0092B;
	Fri, 11 Dec 2026 12:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991100;
	bh=fmgqzfDG56rcFi/zIhaQVJOH/buSFKjPXK4LK1o78U8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hzDmqSnYmCSIhPafJXnRggmGVUWLoo3FySiGWqB51GZE7+eCbQkgCiVUGOAcn2FJY
	 AktDZI8bdR5c5PPnA/EDz/qbyqRjlYeVXVWTif3U3V1v3mocpoDg3d3R64pojNaw0M
	 +MYYa7S/BpqupMn51x8v9WTYRrSFxJcOY8s01/PqIYIl+oM1YbfiJbZbkb+fIK0NSP
	 rInG3psdIBMYWqEfmVSbVt3+fAxcH1dx+Awi+4wL+7qjOyVGUANwGA59XLHh5bBATs
	 JVHHtv35oNcZB8kG56+n8Hh/7pp0isELvPNgazPU8TVO5UGcy64LYNQytLJo+rKopq
	 uopubRiwBBUcQ==
Date: Fri, 11 Dec 2026 14:11:37 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: fsdevel@vger.kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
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
Subject: Re: [RFC PATCH v12 00/30] runfd: Staged PID 1 execution
Message-ID: <axvoeawj1Ct2MGaF@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
 <axr0NyxXtY4UpjH1@kernel.org>
 <axr1IIQ1PW3blocC@kernel.org>
 <axr7BcCcQtp38e02@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axr7BcCcQtp38e02@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: fj9dhuboyks3z5a1k6ac9wpx3pesz6kg
X-Rspamd-Queue-Id: B139C12000E
X-HE-Tag: 1796991101-40971
X-HE-Meta: U2FsdGVkX18M/2Y94FPTLtl1LrsgZ3DI3xLmIc+GiHlstdiTYLTwkiUcy2IMoJo+R+lTsx7ZU6y0tW1/vEbwGN36UEIRvb4z+o6IMUMJo4s0x5cf1e2SCaKrI0quxC/fwVVCpvT/5YMYrKJ9RShUM5FmJ37vKXoiAivzUfE0pOF4C0Pf1yUZm+b96YWJ7Tq6cshC5VmPj/1cKTTFFc9qrZW7DCq8vBFl2fKasDNro+lDOQg+4su/+39U3wO0gbDbGfFlw+EEG7DE4Gftfwfi/GGcx/C4snNDlAqALFqgLKbmCI/Mrpi/0ea2/nk/GXd3APiHxriJpCgxx7ufXRSHYcJ38kGd3SXJUOU0Kkb7SDYDg9tz3J2cJyWyk5A0j6JeXCZ0VbcChKmsurJuU/SyfEieC2P22OITfGXh4Q+q6Z4eIdh68hytVVYMVN66UojYHuFGgQ1z5PTxcc8sdYGUUeAq2qdkXTr8N9yIPGsRJzlfuNpZspBO28zf0hCGkClBkM5hFO91Ypl8Y0XZguyAOZTa7DgvtJIA9lO9/9bDf6U61nP8RWTj5QOzj3Ur8RoSL/3ZIOuCgycMU6rTon+9bgnyc4Qwsp58wf5Mpxq4BjRZ7/tCFfIBqp7Iry0oZ5f9uaDxmqhJjHkt1ddrMFytHp0PWPI5NxTns+7ocTm8idTiCBKLQxTa1wOibdPFlQbFpXVI32N7YGi+YP3bo8QNMe8BheFoE51JFCcoRacesInyRH7EQQHgeGzHEjpXSuL4BgBDsJFUqvmJivlTH1KjqLE/SIm76KeMNMz3k13ZfrEZWRgU7NNtH0FPbwFpI3v6wjVtSbn42aLlhAFueZWAoA6V9xVLPjba75XfumZLMS8GgNG2R6HNt5ikGFQbuvuxQ3J7+E/N/aziq8QG9HTvS5vPQ/CI0ZxmZf59bQ+pW/EIFA/K9urqq3qfOuUlmCZY7/6B7beYEg+W+6gpZLg
 pJYY2lPt
 XnFAVA9HJ3QSOPWODQRwv2wKOLptxzm+0ynOyQHfn8RkMADnCNqKj3vvzdqPq4+8Bh85C3Zrytc4LFKbAYIQjSeGCfQzG3/YQ7HTPln5P/zRW7Vmpv2iP++k/rgacTUeQQbQg3+GkI/Dnton9qNWlpxGKmvB/QrnSrPhs62DpdcHxyrHrYFgE87Na96kzMVnj1XjSqNO4gpv8YD8MIs75ksMDeYNIWvYvnZn7gC38bf0NZXXOlGrXgMAbUg2BE5gO5CtvboTHVFEYpcfuHCX+HloRvKRutff1oAFzaSQQAFVHIEH90xLYRUoq5gzu4Sp5JBm6Zndx8VD9mtXhjeNjbFxQ/PloQOTCYmAG/kU6U4+UIGZMBD/LrEuDrLYGkKX94RtsLULwKuHg7R+i2sdHmRlC4Ghhn6p8tqllaP/0Bj5976yCbdXNAYRhlvQKti/vvPOp1R29RGaw3Twlvvg+p1yEljYlKX68nJu1ed3hJn1zKr6Urn9PU9ZQ5vUAHiny+v1qHeYvFkmwPwQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:18:29PM +0200, Jarkko Sakkinen wrote:
> > Or browsing source code while going to through call graph of successful
> > runs to be exact. Not a merit of the test since I just by chance found
> > it but good reference point for improving the concurrent version, like
> > are all the remarks you made.
> 
> It would require more time to fully agree or disagree on everything, and
> when I do that I use testing route rather than this route. The only part
> that I disagree without proper investigation at first is that no effort
> was done but it is not relevant and I'm fine for you think to have an
> opposite opinion on that. However, I don't think this is 100% true
> fact, that's all.

I'll do something harmless to work as progress meter that can be checked
or ignored that I'll retain in 'runfd' branch and update when there is
need to add an entry, or fix an existing entry:

1. validate.c: this will have deterministic tests for review comments
   starting from 2017 up to your response. It exposes couple of aspects:

   1. If the test captures the review issue, then it is evidence
      (note: not using the word 'proof') that review comment having
      been addressed.
   2. If the test does not capture the review issue, then it is
      evidence that I've failed to capture the gist of an issue.

   This way the effort is exposed and open for critique. It can be
   always checked from tools/testing/selftests/runfd/validate.c at
   'runfd' branch.
2. stress.c: the stress test which I'll. I'm working on improving the
   state graph model, and making it progressively more concurrent,
   and doing more dynamic stuff like live mounts etc.

   The approach is to try to do recovery on expected failure like it
   was real software instead of unit test alike assert style. This
   provides more interesting data from expected failures.

   I'm right now uppgrading the test to have runfdless containers,
   so that I can run it with a mainline or distribution kernel.

This way I can occasionally revisit this branch, and if someone wants
re-use or upgrade  e.g., NS_SET_IDMAP, then validation.c can be
referenced to check its status.

I'd believe these are for common good and fairplay goals that cannot
cause any harm whatsoever. This is what I'll do and submit bug fixes
if found during the process.

Br, Jarkko

