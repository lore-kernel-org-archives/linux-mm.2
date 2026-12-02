Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 434B4606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CV4gk7mw
Received: by kanga.kvack.org (Postfix)
	id 5C1F96B05F2; Tue,  1 Dec 2026 22:49:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 573166B0603; Tue,  1 Dec 2026 22:49:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4620C6B061A; Tue,  1 Dec 2026 22:49:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 18B346B05F2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:49:34 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0BD23401A9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:49:33 +0000 (UTC)
X-FDA: 85497663426.06.72A3FF3
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	by imf26.hostedemail.com (Postfix) with ESMTP id E52A5140003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=CV4gk7mw;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf26.hostedemail.com: domain of paul@paul-moore.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796183371;
	b=6sN1mxwRtPUWebw302c/9h7GPksR2CHaZkkmIqstjA/X9ec+1VE++PcHzzmoNMH4ySNTyX
	DEA1/J9fOLVpo09cywCKHyt9isfmTy8Nr+jwBrUFRygo7XELPuYACEBVGtj1p7dgl4W0Ki
	8f/uRFwTZWC6+6Jmi1rFgJn1LWjUhEo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796183371;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=JtGS6CYSDUCxNG9ly54IyeuN/p0RIGlXO+0M3kbYv1SEuBpKUpnJhbrMVx/PoTfOkWzOLU
	cmy7n/yMjG2iJ11MMQldWapm+Q9ukKDQA5Uge04i+/gbZIjN+CFppTjnKjVcjn1d6yFikm
	EEI0eJX3n1tSCHXXQOi2YQwEWmRZPic=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=CV4gk7mw;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	spf=pass (imf26.hostedemail.com: domain of paul@paul-moore.com designates 209.85.216.46 as permitted sender) smtp.mailfrom=paul@paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b413997581so8587951a91.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=UZ0+Sk1NbKo6JKoduoVU1ALShj7H18dx5D/rhFZc9s4WWaUpgwHAV/WQnYCTADnqXy
         UDefimeih7CnGO8/czQSy6dz+LHQkM74/JRPxxi/8/66xLad0fHoBcNRNev/WwlI1HZo
         aS5l9AbvYlG8PjB++bxREiQAD7tbM+k8C41lvmuy+8TPcnuF5IcCqEK8gTVmcrwX9T+R
         XQ5yG4JWwa4gJaFpB8ZTauu3aYF0H8xXBxE1fkdodlXOJgQE4VQixMuZqwy2pWHYtPBY
         nJ7xdoOavlrSy7htho3o42YL55x87qAmDnBcwt3ij/4hyGLdlY+96eHolMzQM9qcgdVm
         tATg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=rTvpXlP+eSZsWNhpR2quCA1DqpIofZAcnDsQSJazrms=;
        b=KdNCA+kLewywfWi5IIwZmENOkZXYOvYuhxGYMp1owoh1p7Fute1a39WyOqe91PElfS
         m0uBBDc0kXxZ+QdtYKPTC1mZD1YyRMnaaMLncJw6hsGQwsBjkbnnLBH3IJkaCp0gS3aP
         aQ6VjKWIXFrVw0NloahhN6ct70ZhLYvYgX+qcJKMPP4YyYCPGVHTVBVgBTHmfKy1Wydb
         Wf6yi3i+53C6I/bknDPEjcgf3d77+bD4hoU8f9INwEY3ZwGM8ZGnBTzpv7pKjhz+HxWC
         wa3/S5NU1lY1ahgX5ccs/zSS/WERuJ5zZOY5jv544nbCbTns5QGLhtf5119wH9SvgYss
         Y2Fg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=CV4gk7mwdEre5GbG7ZPhCT0ujdZZZes+O6R2PxqsZ6Tkg/WFdLP0Z5ZafISp7Y7irx
         AIPEpUhdCU4kpWIFRGJO2iwedR7widUy2Ku+EP40Tt37I1u+4EvKanSbRvKmw3qdWgEq
         VkiswdDmKqy5BwRlDjm7k5aHliHMaPMpzH8jZjANGMK2Is45AxCWRwyhMHKqASGGEa4o
         EcLkqC5IUywAHm+n1uDw7qeZNwxukUKiHvRmP9Cv66n/2NuEXmh/pv3zF873InQ0zEOF
         WT6WH/8pq3lXvl9wS/qXtsdOOJ61TsfEWf+Z57dnk3Vest7S/nYfeQCh1wH007W/2xV4
         +LeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=zV7DnstxsvwCYtxMmqd8I/y2guckBv41HdF4Lq+crkxviXGJqeWd4dZ3NWwTn8bcAc
         fv6JIYlNJDJBn0/j8tqJm6lD1Cl3/om95L5q6NQ5cg1jmPwlzqp7eYNg6+bfZ5B/JsDl
         Tg9xlliGqo7hyjzY9UtBkhitYa4DA7xqx08428iIpU6fnWkmCVJWTh6xnUlIRjtCim54
         t9KohqQFh73SzXLcaTuobnSveOmh9QHvxTnVkvb9mdwSGvhOghuXm8yT7DchV6CuoRfW
         X+s1vFBk9GKVHiekPVAyzuUls4zeJj5eSK0CYhmsvYxn61PfzRfmFtkKl2of9eNmY+23
         tKWg==
X-Forwarded-Encrypted: i=1; AL+hErFrUQff3jaDWoibnPLc90NvMFWV78JrLD26LB8r05+vKW7I1/LDPrQXBUnNgpXIUoXqLJq3t2q+VQ==@kvack.org
X-Gm-Message-State: APuU4Z+6+OtXinq+g8sCzSTjBGz5i7wLXfkPQwIfzJ/iGiqLsreV+R3X
	hH9JLrDUQbQmARBlsC1aSdGeyZ1g0IRhfYEov6BW98FjTWyifPFd56wimTnRUu2T3QYBNhAJh9q
	kx8nH1d3ZJf9MFZPG0/rHxlp4hr163hhDkqwnHDP4
X-Gm-Gg: AZFdTZemILvZ4b37HMs3B8SgN5H0VTZpOI4AbN2u9qDz9/9fSgFqXrF2LXoWdxllm/S
	t+K5vufH0c8YuYXXN89zulK5G9ti91pjkCnKofZ4mFMCXr0wYIScuqQmCib9zgjgr75R39TnTWu
	XLAV8LacU9pFFguwUaRdgixJLMHgS9yM6xt/kd6ZHoYvHm0T/w5p6I1TzBT3el460p71ToOENTA
	/sZSmY4phKQvKVtDaRIzFgY89OZoaU035e5Uut5LZBQiobjh9yUYYCYa/UlSmjZu25p8R/jRgCv
	cV6Sedlq++6cRBuVG12Dfz1W8KFHLzrQb60+Mzp67iBxqovCAc7EMNwwCi5rnkhdFFHsEsW+9iU
	hADuiXkVEXaRXTBp8gJs6Ekdpk3VlXn6gvTiwtghRDXmKnBhwshGjgXCb2L6Fd/4IscO1
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E52A5140003
X-Stat-Signature: t8jkbziypi58f4d78jrhpge99os7no8c
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796183370-484334
X-HE-Meta: U2FsdGVkX18iIpG7AIIUs/OLGZ/1/On4GbhG79TrQhRcOY6botDQ7vKWAPQCZ0b5SGc21t7UovDMHTz3Ehg4VqG/+VmM7fvJHbohZT32lH8wgxv5swfmkJpB5nTIZOCd8Fg5lsrYwmbuQnZFiVsYIGYR6koirF4ldGBONpRewPPTzHdOeENeKGoBbQwageEGa7spq5sWpE1raj1QuSU8QNtJzeg930bAs4EEHojpo1mHyQCeb49avFxir03qFaXYteiTGV0opsvY0gPcAaatxllQC5z2Yp2R/LQffoZFeDXQvZTuwygTlKCX2uIxuQbA22/fIgCgLdmkr0MgukPXZ0L6UM7waT5bvM96Em76GVgznGl9LtGNITu0VOKDVUH0Qbtcblh70zawAbitJdta53+XuW38bNChiQpCXOBzhENZxpT9qZMglj7ggev7jM2xOWx+ERH0OEZVX6MFlA7MmnmCbwe/z6Q7JE2t68rgL4eICrb4OgvQV3TJhMNDZqaSnD1rAa+JDQLCWBhMAwt7bCkmMGvwx6FNTppaFF0iSuFR67lSf3+aJdqZK1QFo4fc1+HYvC97fSzEZSbJA+1GocUJo31SdXWWnS17Zs/1BZrnwpPFdv17hqzUHIJJQz5leJU7EmVuxm54eNiLMKPk8gE4e0MRJzQQ6mmIy1QyzbaM9kIYdMBoFOTdAAMUhyBTdNlsQ1yIEVkh2TX+gx9BICeyrB9JJ427VRX/COM+wr3z1poM6hoPGRmVmnQJTHlzKeZLXrEuDWh6EZ+ZSmAdqpu+bYWukWSaqquwerFFOwfiONxWDuve0LpmQ8Dqf9rcWjCBT7GAz8ZkOhCjgJYI0UmjPfioW4k5Gf3UZu/MrCCBgta2PEpdMMjTFO9FJsg2C9f3PvW5UDhyg8QznyS0fpeLGKB5tzZD50FdQ6yWe/Ks+Km6N+y/yCYsWDDzwiaKx/GVtNI7z6s40e0VgAb
 6apkZAjH
 VvNLwpS16TSmIuhJljpbALMVSkRdz0eEt55TUVi9DslCzpbkzOGVlhpGmY+iymm4n5ZvljPEJDT6HDXj3kAb8AXgwuJdDk+tuEuOuLQ3M8xIAbeMZCBYB3t0QCIqUGooZXNGqWot1QU9uJNhbKtgsn9ER+J+bxIeUkCaJgljBZYtUrRySPbIp/liu9HJ6fdy/BHod9hA6x+pgEKhXUbyOYEy75GUhKbR2B5NLgeTT70GKBaERBvPUiE4SWwnIwgo3N+GO7e2JgVjzZ1FSrGnkJXAA1BaS0gUVwqEMzpvhFTZaNxdlb9+Nulz/WgLtcM77+EjEfY8c9cx9IT/8VbdUuAPVKj0uHujlq1mcj5/FK4n/K6okRAl6VqQFpNHoUInui/OgMi6Al+ZMSJZjzJPyrEpF5o92NKS1zjjCSPjllWo8KaUg/lWivMFJyXcn+i9WVcOfzZ5beKaSkUry9E6LrkgNcRjlNTX+V8rTBMhmDom/84WPbtExdrqOC7sp8yrqFWhxne7CoTf+RLlGUeH/X2bX85qx312c/7ZDgN0/vOwvTwk7Mg8XWAe8CnH6haFad8tc/JwP1vspprN7cYfkv9ZACe2K1WE0GLkVAWbWJrsBrRcQhJ83XCLw8bp0ByLyJ8h5XiHgTeNqscaWZKpqplZO3OXbuZSfLO8CILQuvro5vL8GZhA7nkPDMoxHlwSOOcCd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com

