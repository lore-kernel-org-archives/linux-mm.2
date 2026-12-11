Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11F58606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVljBMc2
Received: by kanga.kvack.org (Postfix)
	id 265246B05B0; Fri, 11 Dec 2026 15:41:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 217206B05B1; Fri, 11 Dec 2026 15:41:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DD616B05B2; Fri, 11 Dec 2026 15:41:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D83F96B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:41:22 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 67E2A1C43E1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:41:22 +0000 (UTC)
X-FDA: 85532872404.22.7EF59A4
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	by imf31.hostedemail.com (Postfix) with ESMTP id 983B820005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:41:20 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LVljBMc2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.222.41 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797021680;
	b=YWbsaKjL+PHkNYUumlzf/MrTb4Z6IqasjcI295aWXQbN6QbAgpWap7JECGcLjYWlPkXnuC
	M/5M8AQsfa1Fr3xistfe+gAlHQpYjUwRsZtkNHJKFFT5DLK32+/MvKvmDkkWzY3J9jLMFy
	x14OzIGZ+rTttnraaSvGzDe2RM5O1IQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797021680;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
	b=iYJYnbMkPpgI7uZzxTKHKuyiKIhvBQUflGklHw5da+P9jyZoTLwbk/X0cEA1mTMhjiZU7t
	SfhCmXF8OOc/5ul8RjncMrpxzANfvUSSSDMEritDE+TGcq7NxMBwHDwwEFwsRyeCyhGxN+
	48eKebJ18ur2G/vLf8zwnWe7tdN6pEk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=LVljBMc2;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.222.41 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9906034086cso386688241.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021680; x=1797626480; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=LVljBMc2tAJxoUMzGy4X1WWgA6NZAmzANsuADGom2BMU0Q1bXq4Qbyr+bqfrPJ83yi
         hT+L6SnQ9ANEYzArzzZ68z9Jza+qINAt6bFRGNZSzp2V7Sf9j+Bggoy5M6vG2EWI+j0j
         kHn9e4BrJbAUiTms67EymFJDgqXav9QtgSAyyJg41cy/GA3mTizWX6jdcJuJNgH1Yk+N
         +kxarZAlxaM+qVwnoW7wxBMylClntAoTWNCTCI4unkW517wA4CjRlemJj+Uiwx0S6qXj
         WJDRVMwFWm4T1GYFpwgsIq/mdvGLmXspPb1w60nazHHvUo8hbm52+Z66UuXEdSTAwRsz
         C1VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021680; x=1797626480;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDpEbqg4haURPt6BRdqi7B79edhM5yyEWlsZiBHjvPc=;
        b=1zx6P2j5L2p2P+Y6iChpBrRxj3LHsDRJ57eb5OLFh1gCYCCTGypJ/IG/mESCW8pc+W
         Oe4+yljY9ow6pGWs3ShT7p7EkrZERLpVzF+YfrLECklARtGzKHR1B9ADcixtXHVmR8Nu
         RGwGYUUC0BDEDU9Vfucw8g6l/06KxUI4Y7oN7hc1y6hcWukcugV7jZWvrObnVzK0o1qz
         xHZpbSrQft98ekl+L1FfvBVLjjLiqPkpboOjUd6FQexefPb31nw1pph75nEg9RgbfydS
         V1S9UIW/X2QeoA44BhB7bKELPjQUVTO0EoMjdqfHq8ytnDUfA/+rIjFV1e5JOW3iVl/s
         Gziw==
X-Forwarded-Encrypted: i=1; AL+hErF4w6/pKCWqc6MtFkDzukGOgX7RJWWqCrxu1QDcvAZL3qVm+AEWXo6f7OLkagLd5KLg8/6pxEsQxA==@kvack.org
X-Gm-Message-State: AB4q+uEAj/KKnQ8LhUScTPEL46IAxkL5M6jdnGZ8+71WFGdv4gwsGo7J
	ke61ppniV7cbMDm7gTm7DSOuiQenpo3I5TId7S2WsTIQv/1yQGvWHQtf
X-Gm-Gg: AZFdTZf3ixDb5Hx/CxR+kja/GQ/hB/4MX1gE+r0krPlRQuxK995niuWArQoccKlqGw0
	zT4BrmVn1i0/f4Q/4PXBqpCRhdiaNsEcsFi2KfHisekT5h1ad3+jxtMrY9yxoKY3GFrhSS9CeQZ
	HF3dknPjLqjSsaK0aa4cSem6DyVY9EZPUeXCrXZdAZnDDu8TBHVIGgH2xPcsB7LOPzT3On0n9fj
	jds/lN3ZCG6zinE/StYO69cAMn79dx+a/Fj9OP+Xl84e/A9KGEg3FQOGBqjb5zazidT6ZQJ1Wy+
	X36Su/elQyMbGUREM+ZAiVEgaepeUbJ3TOJJEETjOqQcdb9IBedFB5HmsM92Ry4RDC21NG1Jj+t
	GE/Q4hKD25Gxy2IkqLSal9eSPOZb2IeJxyt3MQCO0SKRLGKOcqYvLG0GlUUoMdnM9VoFsCcQx4H
	3MraLQLS4SbkXTPGjbF3EBvlOb5omQPBMLIJ+KstC6PVhPjZlIHkmoNoVnfbS2lMfix6yUL57Uu
	qpmkOA6kRQ9AyExAMweeKLOaJpuq3pMR7qdxk5kPRsQHwy/6S0kRWIkFXazdtXjuSyn+iaH9w2e
	M5rCUagQTJE+iNT/DWQNkGfuNDJLXzAzIinrDkh92W8UEttWDQjIsKwNHtuesMmX4MT4I/OYq97
	tEa2ArwvRgUr8L6wnlEP0F6/Cu9QenaY3VQ==
X-Received: by 2002:a05:6102:5cc8:b0:7cc:1ace:fd06 with SMTP id ada2fe7eead31-7db73132987mr3048727137.20.1797021679442;
        Fri, 11 Dec 2026 12:41:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d330b63sm1348931241.12.2026.12.11.12.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:41:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 12:41:15 -0800
Message-Id: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, <chris@chrisdown.name>
In-Reply-To: <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com> <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ykwf3j1fm5p5pu796f3to59k4yuyni5w
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 983B820005
X-HE-Tag: 1797021680-287544
X-HE-Meta: U2FsdGVkX19RWPK6np0NdBauGkmWiQMhMK1UvliIyqNeciNBI59s92umCyMwbv3HEgCis23/WmFSNIPkN2C9MbDhQ039lF8UgBYK9uJdVGr8u/WfH7lNQxh+Ojuhe0cQCE4f2+YRpJCze6WsdrZgNZZ/VI/TG0GesnEXbq0RYYUwwFj4YwvVPLRsSaP7QtaqawqXF/cgDwEH4arDXDJ6kt4Mhh4JQo5vLF1z8tVfXPf4ojX4htliS0pQMtyMCpVrDkooKIf4FtAiIB2Ex/vqStVf3COBjcoNj4kkVlaKGEZhlu0mzjMMIRvrRL4Bs/Pt6E/5EUfZaF9ri0iVdbqdJ46p9kiUTUDjppdpg2GkwHxOq6vECrg7fAutF/C+rm8dbaeva5wfyoj4zrZ5y1iE6sIPVo+TEQZVrMH8rA7N/Wdr0yTWkObDHRAQD57fZU8re2NGgGowgQFlqTkgrTHD6Vuf0sa8NyQr+oGhgnRXnh8NUTdzvflCgGzoqyMYZ4RCaPZsBliiKvMQoFFMkDBYXwylVppdQS10oi8mYr1wjHgECtAujQQYQeMR8Zac2lxToM7jYosbFUyNp9z378dDvgG4rlK9eRsrMXSER7rMIYdnOKkac8fFBAvZFYmMXMLoPY2xl8WS4apcq1fosn6oDKBnfsBBZSGsqO4DCBoFDKaXldrsSXfWViv5JC3gC8BhF7ZqroYTSL2Q7UzzfZdiQcVBX6CS5G6QEdMpu6rOvoZ2Ms1Q/5vRMZCejltH0wmq1cnx0U1GMTTpQyMoATrXrbZ5IF9dVC5854SBe9S2eCjzhSqbYBg4ataz7Zkc9qXN78l9qx2H3bI1OplQ7ZvCpxwAsT7MtzDrIA1iimER8UnSXuRpSLrbQzZ0z/zdOazWYTGdsC7blkRRpom/rMhy4qTTrJRtfCg5bryn9PO0aeMpSpC9bv/z95SZd5FR2HF+DsKUxM3aw/HTFIhL2Wd
 /VcdK+xt
 JNiUqpc6VZ9XogFsw7UZfAh4hRLoXU3WZbjwt7vqQa4iyHM5+PPJvaDT5cJg3Sjn25eqz49z/e9m9f9GrM2Nmyyixb6NuU4BriKhmqlazGbFxyDghHcFp97HO5oPtrTGKvoc8G995e0urTTFTM8tcQk8o7KNoyBSf0HoD6k0EXR2Aa7SR6HxofNmlVkrRRzQPQ3R2EtUDTrlUWMs9fDqt717OmRAPVXME8Ddrpoufga0uqMB6U1UZHt+rSApD5IrTK/F59n9kRvjuvFrmiyssgAnnJeFIjIqgZDjnHCq5X5AcegA0LqFuuXMEIgUpoUKvuM3BSBBoU/McZHhvqF4jBjnWYG8G6QgYNsS4IWOPs8ZemLUzKInT4TK6hYYYB8JI+uICtywbh5Mx2EgL4jzYNr6oIeDk3SNFfVRRlo/jhBubY8acF5PvYQR519dnuEBTwdYTytYgTWiAGdOGNT7SzZtD7LYL4Mxd/7Vnwigh8RVya99kNdM8BuIbfG13PpXjMBbso6zDIyEn5VKqWtGwYjAaJnV6NqoNivSpSZCfqhFE8zrG/2WUoCxbcgO8nEbYQK8XVkVDROs0iFaq+5/F/vQERjzXWkDDqx2vVSWEkU/spAdfx1GfPvl3rO72Jt6hZQMxHV5xrYLWIBtM/z1+ptVd4YyTLJx92T9S+jzEW/hSPJgGFYQ9NnMl1mhNZ1+dwazwjE80O8nUfnvOwz2/YIUn/xcec0JPfA6OHoLGCc5W8JEhslY+uSBb+MyoI6PbCoD8YVmn/hLgioKbBWyRilE+OLarwicXTvPY0tDe2Sz+8f4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> Is ManagedOOMPreference the primary usecase you care about? I ask
> because I want to understand how you envision this being used, given
> that the policy in this series is invoked reactively in response to a
> kernel OOM versus in response to PSI or some other system. (Though
> such triggers could certainly be added in a subsequent series.)

It was an example.
What I sense between the lines in your response that you want to land
infrastructure first and truly useful bpf_oom is a follow up ?
I think we need both from the day one.
Production worthy bpf_oom will give high confidence that kernel side
struct-ops are solid.
I want that bpf_oom to continue being developed in the tree
after it lands.

> I'm somewhat inclined to only handle the ManagedOOMPreference
> initially, and add the pgscan_delta stuff in a later commit running
> proactively off PSI hooks or a timer. WDYT?

I don't quite get why you want to push pgscan_delta to later.
It doesn't sound complicated reading your discussion with Chris...
But I'm ok with delaying it, but, again, bpf_oom needs to production
worthy. Something you're proud of. Something you would recommend
people run in production. Maybe for one specific case,
but it needs to be real and thought through.

> I'm nervous to take on the potential maintenance / compatibility
> overhead of claiming parity with or, similarity to, systemd oomd.  Is
> that valuable or would calling this just managed_oom_preference_policy
> be adequate initially?

Similarity is valuable imo. People already know how systemd-oomd picks
a victim. No need to promise parity.


