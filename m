Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DDD7606A680
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 18:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAhY/j/w
Received: by kanga.kvack.org (Postfix)
	id 5B0576B092F; Thu, 10 Dec 2026 13:49:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5880A6B0931; Thu, 10 Dec 2026 13:49:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49DBA6B0932; Thu, 10 Dec 2026 13:49:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 22A9C6B092F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:49:35 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A222F1407A0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:49:34 +0000 (UTC)
X-FDA: 85528961868.22.A783209
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id F25DD80002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 18:49:32 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YAhY/j/w";
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796928573;
	b=4f3gNpZu4MzErUZqvruN2FNfbk85K1EM5R9J0iTswNebUeDs/2FXfyg2x2uTwtYeU70buG
	Fs7ZI4YinqUHnx9R1DVPL8/7KGBRpvrt9thr+zw+HJljvncqgHP1GYMdSNvDyFjyLEiNHA
	rU1GQ7M2BnruSBtI2JRtnWxi9CS0H9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796928573;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1KxABoKVCGP2HYEB1ZzO2ZyFHoWz/ePFT5lo9odz4I4=;
	b=twgMt2P0f2syY+bIvLxNx2rI+LnIAMrTSg1tQoMWb1VUEhZHN6nEBcADsOYgtRFito7rG5
	vCP36eeCYewpdvsK0J+2qXwMGBFPGXNg+VsmfAHY1VsbiK8V/OU3TUKD2XkHdlOg5eSwUt
	cYgAUlBFJMBc9dpuCCG3CKKaHPTzTZw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="YAhY/j/w";
	spf=pass (imf30.hostedemail.com: domain of jarkko@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0263D40053;
	Thu, 10 Dec 2026 18:49:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2CB1A1F0092B;
	Thu, 10 Dec 2026 18:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928571;
	bh=1KxABoKVCGP2HYEB1ZzO2ZyFHoWz/ePFT5lo9odz4I4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YAhY/j/wl3rComu/KAEDAAAMeFqXS484MfZrocdocS9ySuG9DDbvN0A49yxakJ5iO
	 Q20ntG6eD6LyYHKEqQA+UphYeMQQVna2UIv2Vp6343X4fphm2jQtO7b1o2BL0fG1My
	 HFr4QRhT6R4OhIfK9xu/qkXsU3YalB9DUyhuNTLY+ZjIV7O4F5SvuKZ35qIYK5OezH
	 bS8iV31WbJaHsZDy197/BOZW2xaLytQT6Qbe5O16Lef0hYhbwWtMEPeI12RUZ90x9V
	 M9w331AU2+wU9LT9FBtsGQliKxMx43wKFI4Vo5o+J1ptZBZAZA4sQLZV1FtLwlE1wN
	 +85sjk4yUd0aQ==
Date: Thu, 10 Dec 2026 20:49:27 +0200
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
Message-ID: <axr0NyxXtY4UpjH1@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-navigieren-gondel-sitzgelegenheit-0c14e6f83929@brauner>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F25DD80002
X-Rspam-User:
X-Stat-Signature: 6jbhkf35npgoeznkqomfp39efh6uneko
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796928572-936474
X-HE-Meta: U2FsdGVkX18KylSlqouzpHDOgqbEhZNFu/oYhPOtCM6wkzLiCxwP25jq5oENRT4j3PZ6KNpkFxeGR1R97OB/YrqZfZUBQiGnDHMmvufhRhWt3xR6tRgfoYjhQNJRBCqskjwT4Mo3MfgdJ5CKTp2QTAx3ju83AnZEzHZQh6aMfFdHEvUTV9N2wzicC997TBEkUaOoLUMVrTkL1eX/XtbJMtZDDtE8Vxh/0m09W4ugTXgL0ThMicFFiz+zCM2d+HLbTP85vNR2kE/Uhbo0OivrXatcUHCh1Rpsnd/UBSyVHo4zt/QnMRjAUnzUpEHcpv1tHDCqet7ZLs1gNqdWWSDBtRKhwwtTYFN4cIaubVKgjBjxXxj3UOipQZbgKwHfGa725KogsSjB0eQfbR0dmpR/oBoHVz8xT2r4PEC3Is/Sh2I6md3vz3CCabG9+dGyrHnlVrK4pq7b30DYD1QWTILclGhwnGgepqHrASvfTIM3wciEiXbsfqnKQUlkutOEgXhxx37gpU0doSTQx6SO3BMDOIPHgFxyEMjysjODHxL7QviYNGjpR5OF4phURJLFvqvBL3wINN+ZwG8Bl3EH9AFhjmkkgwPoo6efUPHCAu9Wwtjhwl+yLuBhVc+R6y51q0Dg9Xoe9GPP4uDJPJtMwdBgQehXyUzPD6gAAx7oaGDeXs6g2QDeLxNAeWHFfrqifqexPEkk+LAjoMDKcc+LTjBXzXl8EV3ffSGtQbi8lFuHRD7KYjHgOT+ShardGUGFfNtsEZqX7nbsii0DYKxQp1lMkKLVFdstqPNWIPlDChGfIJHW+qbaUAWB3ueshq+IqDkUjI9s6w0FcDdWUMzDXDM3chynQ9ETivZdHXtQ5e9aLqARL6WHbkc2UL+GxnmwBS3dya3ivbv3cY6sVohkoAEP+Q8JrBVr2ECVsmTRIBD41GYanQ8WDdfaT9dQhRS1P18pImtfG3trGRL+/IBXTej
 lzt1geOI
 eVNqP8HkCoXwV98xh2OWDmuktSthBXnBt1rxuGq7shaSwphfA/fYqNQ0ix1PglKanCJmDmeNm2+lsw6IscG9BvK+Ia2MaabERwGZJvhhKRZGlOYXFzuJBhytYOs8z3hNrJcYP85uO+ocrFx5l0xEaPpnJpRnoFDGk7x+TzDphtUC/gHsTsRS+FAi5gvz0yNGIt9DnBkOFXGdzIWwXet6lEvUXNvToTkI3xBI9O1CZLG9u1QMzrYYViloUMaOjvd4fTFxyKWkceHLM+hMoJ+vPmuKHSC06CdzD36LQqfIEObNUHhVWX9R866HZZWiq6sWcdteUE9saKzDjM8z7UTY4C5tqhAx9m9EYvIC0F7HvHZE+CNNK9+PG5v1EeCdxCct5/evpops6S+T/0sV1Hxeqih9Wuo5G83bs4coFAGyTS4o+Zrc2XVndNARGkCUyy8IzGQjKrhWtQzaZO1QuH3dA/Xboazp4qlpLAi8JwIsxvblV/ZR0eQtgvQlf51VQzsqZBKD4Lkyqk6+Mt+w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:50:55PM +0100, Christian Brauner wrote:
> And stop brain-storming solutions on-list.

Thanks for the response. I'll go this through and improve the test that
I've been developing for artificial concurrent runs so that the state
graph has chance to end up some of the conditions. By doing that the
feature will improve along the way, or shows that it is not feasible.

I'll make the test itself run with mainline, with runfd, and later on
with cells.  I can test runfd and cells even  with the same running
kernel, which gives fourth test target.

Some of the issues in this patch set that you mentioned have been fixed
but it is not the main focal point anymore. It can passively improve
in the process.

I have a few possible bugs written down that I need recheck outside of
this feature (or actually source is yet to be confirmed). One of more
obvious looking I posted already yesterday for vdso/timens, which popped
up by reading call traces of test, not through failing test. Sent it
just in case, not 100% sure but at least Sashiko confirmed it.

Br, Jarkko

