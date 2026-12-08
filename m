Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DAC5606A335
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEvNe810
Received: by kanga.kvack.org (Postfix)
	id 810616B05D7; Tue,  8 Dec 2026 10:29:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C09D6B05D8; Tue,  8 Dec 2026 10:29:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AF996B05D9; Tue,  8 Dec 2026 10:29:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4241B6B05D7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:29:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DD7BAA8B4A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:29:29 +0000 (UTC)
X-FDA: 85521200058.20.54FFBA2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 0CAAA160013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:29:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WEvNe810;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743768;
	b=hV3Qv2DAv0htrql2LVPocyuSJ1alLfx1Z9ccOrZttA7DGbbxnIli+9wCw1j1DK18beGJj+
	09kPbItlAr0rtx4HCe1+Sf0m9QwfGmFMgFaykserb5L4kcNZ8qkBbfdwb5a3JobgQ76/Ua
	q9f3IL8RjfJvj47ByqTnq09Y/TR6Vwg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743768;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bdbRDNJRnoEHB/zSbSjRTIWWMt9zbg9kPr6NLcLfs/w=;
	b=DgWgp7XiB4vkyD84+vDrRa2EUgw68ATFOOqko0FbHKYG5ZrW0G9AfxmPskr51Y9SEXUOh/
	6m93eGEnVvP2Fc+CW9J5zHq/bNAao2FTZ3HCghwSVuLwhY3yNnMQVi0T80ejIC8BnLrrjg
	kI6NZ5rGCazmPwJfENQNLnY9ZOC30fk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WEvNe810;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EBE8441AB;
	Tue,  8 Dec 2026 15:29:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D35951F0092B;
	Tue,  8 Dec 2026 15:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743767;
	bh=bdbRDNJRnoEHB/zSbSjRTIWWMt9zbg9kPr6NLcLfs/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEvNe810YvB9sgX4yiaXWXfeG1yK330dVJdNGFIJYNyvyLIBbWxLqZnRZJJYesBtF
	 xEAisWYBH8p5EmjuwzAJOO5TUvbOwm4Dv7QgNIHkfjLKjXnL6DOl6HD45+xSjo0p2O
	 hxE8MxXS0NU94K9TOTqtPnB0ej9kK7xFmHjktvs7MW8d6rm4OE0q1RG9OkggsR31/K
	 rWEsAmcrDBHoY9GgmxW6Jncvd2XZ0UEz3/8qsWWe9VKIjPk18HpgS28/fMszcb7ldT
	 jE6Wf048S3bt0lKyFsnCVUoK4FnI+T1tIZq6o/LTuHchHN2Zpndc+9V2SGBhu4foo6
	 NqlBY+pOcQmaQ==
Message-ID: <sashiko-outbox-256901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 22/30] fs: Support FSCONFIG_SET_RUNFD in
 fsconfig()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261208144501.1176622-23-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-23-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:29:22 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0CAAA160013
X-Stat-Signature: hjambp4zxywcxj7tqwdkrke98a6a11dc
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796743767-240290
X-HE-Meta: U2FsdGVkX1/tI0m1jVDvjQwMMF9r2Lol3nlDfF4FcAuRAln/Xa2SJ+KLdyh0uynfutn13CWHzYz8IlqybdSUQCYUdkm0LBypSYERvJiTAZmWE07YDZTUjB79eL4kFmjyAZFNm9pXYzsk9MfjJnhmAxoJELW6gqLG1xLFEStZjTe/OfMVBbiRK/2w6duZIjWWT02X6q6jT7qVvWZMvc9GIJ6ziAf3ScuRBseTNmQohyOHrSTToeM4VBIjjQI86XMlu7iy2vnRYg8ECqQKRnDwyPKu+ZSR2zzeHvgrEdufjp2jeNBKnENtHWTjuTZDfCJeBNMAdT3wz1c//ksTbxOsLgM9zpFOf0BcKFHfmOwoge8sTj2NQneO19Mf54QlBGP1f1rj83zsbl2ro6J2JFQ0JUA0HlQCai4sQGxpjFTnEsYUxEhqti8sYt8D5UhJhIEdoT8sFejC3K/Z3w7sFuKo7Z7jST7wCqqjMe0oyejHFnx+l7GRFgc4A51mVwqMkyHaISynB1czTf/mKnR1e960g+y7gER9FSIbprDpSrHxfml2vj2S4ZHNI/509vVrmRBe2le/7NztNPW5hcv9y1nqWbbcm3GCHJh1dQUGfOTJMUseFZPOOmoaQXInCL9dT65PnxFhJGqvoNWtxPyLcWFh2lFAwhUYEDFQL7JcxtKWHVOA/l2V4SkU9uzU93LMF+WIVysDJWcCvZOmY9xZXk02zcDXosNEfF468OC+uLuejpdRKUGRTjF/YBmNw0sG4fu33hnHmyAbBG3w11PlojrcoKLyBWtaBw5JP++dMzGIegfHv0LbiitybRSxlTAHgCfqewqSy6ZG/aqruRBmiIKqwIUlU65ddgi86XnwKA0C7ZZnikb3hzLxtCi7JibU76rYDvV0mc9a+GWAY1D0a9oHCs1ZmDSkqdulttt7R1xRDSeCuH1lUPWYAvMfIELEUES++iI+CvAb8gwvr5Fe5R7
 TZQQc4JZ
 t4RT8WJRXSR/Vr89ukT6T93ZCf5pXuMuhFfhLqXF4F6u5MGGrD05IR84EBSVXTzm3XnFJN8XVqNLZzniC2/cfASvuEQ0sIQE9FfSJDOdPwfjqotXwSuCVknQLnKxj4zwtH9qnw2YVseMgDeAji5MYrPieB0jw9MtPXVXI+pQHf/WImpL0yltVhyhlmNbzA0xV55OFdpB1Qs6EYqrGCVnZOaetxL1OoZayUqbYWoJolcXthyOZyrwcPXfjHB+k3GE6/wyLO3HDRdAqAUM7gwev1dGWdbW67RaO1VMoBKDohJEpotLdZ0qZShV+r9T7qlWPJOayGnabyZkVGFnutaenPm/0awppuA5IvtThpma80bOCmPb8d5yGEAqMj2qxarqrjoBqboVYYxk8B8bLKTKyPDeapnWjRLisx/rMCsEkTSlwaN/u7+AlF5Znc05ao+uH8cbtNYwgJN8xwb2KnSCRjEHYUjeGK43vsbhjQeihgqTq8gHaAgSizGalBvZt++ppFIAn4lkZt1cyDkKykxzWKnMmER14CUDOFHB8BuSoPuGKkQvVi59G+Vvt06tyxUlAYIOroUWTMwS5MHNOB4SYyvEhWtUQ99mSHv4G0u3+K+FcQu7jeLYiJSRQNUPY1zFDsKyI38Rja7MJMR77DGFtCCToGRV2XCq/ax2hbUfhn+krT4nIooZFBy6l6CQZjrulBXYGbhVI5+SET+XinmGqMBZqZq8FiLHz4+lQRlESEX8zDkWca+LemvF9GlqBEoI74YRJS+bO7jqc4ukdpvsxsw+vPAk/GIBeM//KPgwAT0W4j36eciYdELmIkLYqK1a0VO3LOwUYOhgJ4pd05h/R4fMfhL+Jg5s4JI+TQpbWmwlyY6BarEEJSKEsornZ8dLJIXR8oD6cDnrMebU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fs: mix of __free(put_nsproxy) and goto error handling in
  fsconfig_set_run()
--

commit 9508e3b8a0e139bfd9cfa0e51d51d66c1d833d9f
Author: Jarkko Sakkinen <jarkko@kernel.org>

fs: Support FSCONFIG_SET_RUNFD in fsconfig()

This commit adds FSCONFIG_SET_RUNFD and the ->set_ns() fs_context
operation so a caller with CAP_SYS_ADMIN in a target run's user
namespace can bind a new fs_context to that run, and opts tmpfs, ramfs,
and devpts in via FS_RUNFD_MOUNT.

> diff --git a/fs/fsopen.c b/fs/fsopen.c
> index 70024870fefa2..f1ebad747ad92 100644
> --- a/fs/fsopen.c
> +++ b/fs/fsopen.c

[ ... ]

> @@ -41,6 +46,91 @@ static inline const char *fetch_message_locked(struct =
fc_log *log, size_t len,
>  	return p;
>  }
> =20
> +static int fsconfig_set_run(struct fs_context *fc, struct fs_parameter *=
param)
> +{
> +	struct nsproxy *ns __free(put_nsproxy) =3D
> +		runfd_get_nsproxy(param->file);

[ ... ]

> +	ret =3D fc->fs_type->init_fs_context(fc);
> +	if (ret < 0)
> +		goto err;

[ ... ]

> +err:
> +	fc->run_bound =3D false;
> +	fc->phase =3D FS_CONTEXT_FAILED;
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but fsconfig_set_run() mixes __free(put_nsproxy) with
goto-based error handling.  Cleanup API conventions advise against
mixing scope-based cleanup helpers and goto unwinding in the same
function, for example by factoring out the post-reset setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D22

