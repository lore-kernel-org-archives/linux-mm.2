Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E10A2606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FNFHYARA
Received: by kanga.kvack.org (Postfix)
	id F04F06B0708; Thu, 10 Dec 2026 01:09:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDC976B0709; Thu, 10 Dec 2026 01:09:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF2806B070A; Thu, 10 Dec 2026 01:09:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7DD1C6B0708
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:09:29 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1B83516048B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:09:29 +0000 (UTC)
X-FDA: 85527046458.09.322B95D
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2909B4000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:09:27 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FNFHYARA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882967;
	b=Yzmt9hSB2W1v+P2uOxy0e31ALSAzjO79wmxELWAPEkTBoGIcDnvUjtdV5X0C9huyg5Erlu
	Jo9v6CdJuNYhQ7jCbQYkG4c60kFnnSHFTncGfPaKgPzNZwe6/z+rP6789LNZDMK+nlhQE8
	rFHwjUefrgPIlYBdSX4BMJWxJ6pzEGA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882967;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
	b=NSqaDAU2k2veDLLxFAW9QdunLrkTGOyPGz06aBDeKft9ULdQK8VCY1mx+kYd24NoOq+o3V
	wmuwsyC3gOq3Z1ANEjFl7qoWpCqtsjd7vZjbhVMFRIOmC7GlrDWTaL13iQLqyR3O7ncBUT
	jCS1i9PUVSBEGsyocpUpFhtVpbCD910=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FNFHYARA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf11.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1835176d50.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796882966; x=1797487766; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=FNFHYARAXh9k3V0FF8TLOxK9AH/3iZphpkocWXN5OtTUl8zvUcIo7O8h1fWp/GWjY2
         WQoOz+BAsbYfJ05dwuuFrG/Tzov5Gei296BNThck3k1+oGbDGPmC5XjEaVx2j37OD0tN
         xDfX+OWwK88efhBO/1qyNr/p7xlUGoTBe+51Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882966; x=1797487766;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xId1fOsnB9cakwseE2Ttyi4+LbN8ju4fdCBCp0vqcno=;
        b=rdIDWoOodvRTenWclvWDxSRU1OhJyBl85UeRE9qCl/raOJhK0VXjxQEXO0LxXZgeQ+
         EQBJi4UZpYrxvlwfaKXGYjWIpjiC+39kAbdSDwB2YFsBz40oHNITQBY0+4ITTCKpRBHB
         0RWRIHkNK1coGk+IuQANPMtlwZZzuhZKHiquPWUO/DJzAt3bl5WH3CmAcp0sAvbn2vQx
         3sTt92z93vHtSjAuXqcCsw4iUN+IKkGRyb1mrEMfjyQ0zZmCtX4HFYSB3rUlJfdlaOm3
         fLp4Q9sxwQhtDXEbyqsUzdE/rIvgDe2nc/QuLkR+Ksp1seM7OKMiwAFHzCpxKt74Cvmz
         4eYg==
X-Forwarded-Encrypted: i=1; AL+hErERcPHEYasvzo7nLhRshevUozl3zG5AzY74yyJSAYSWBEIvtUd8ofjifQNPn0A7NL4x1DPckMeXIQ==@kvack.org
X-Gm-Message-State: APuU4Z/SVFFkHbxnBt7iSt86tvyNGAajXYt+hTK1wq7O7GrfTAKEcdVv
	FtewOCIqGLkDtR5Y29/XvOalEjboAAskO0Z0GtoyeCtllBKBD2A1iksOFtuPrd1BeKc=
X-Gm-Gg: AZFdTZeJxGf5pCkuQPascF/AEAzyMjaJDzC28y4mq+HNI4JflVpuIbkLgT2sves7kFH
	y/ZM9lpJmw0j4HYzMX/bOcgAboPgYmQtcds7B/sIAT7xmuqXNTGwqrHROH7/BSkWemv1RV0IvoT
	P/rHahteksjUjuUAOoJ7rTm/apXLCqMmNJ3N+U3gbcUwtzYcfZq+hHtkTds9rXrUactLfS3qJyR
	TrLSsG+GPXa8rPCP5IMLYtC4JeBIoPJj0KkMazl0BIRhL0FoImegHM7XqB4nuxT7S3E+7HBv0DN
	UJbKBqjVkHLPoCJywl4j3uBRiBnOSt2kN7Z1agFCvGoGmuLzNR19OpTWUgeGQ5osNA3Do76uG4M
	P36n6KGj5n4PLe7SKgOI/xTWSzGzTBGwieIcU3cJ6FKAsoo2wa7urdLmIGRdAVWd/uL5K36Jyi2
	2PdsOTDyJSmyQrY3xp+gD5IvhqwOZdWcAXUDKxmbCv8dwOcwMnekgPJahJGZee42UDZneTh9mi7
	F6D8ba7BzlpXw3BNaNTAbhc8VR4N0cFtfx6xqg7gnHU+ewjvIff/I4e6Ni58eOdzhDhYFEubLsp
	I3u/nO3Y7yS83fzj3loIOgh+SrOzp6BIwRt4mFyxeEn0A2TEh5LTRghc8BEjpXOrx7aR1Vbxae3
	PRZk9rPQ4nJBl8qS78iBtRQuMuSVsc6vSFhEpZBiAwtGM6JSfvFBYrKukFgvzfboOo0Md5q5wAA
	NfWgHfdxvkre92pLTz0tvb9flnF7CX0ooOqbYot6U2+R0VqjkUseNpVuvrXACDgpGu1jihT0vu8
	Us+B9t1WfDjKY/uPq0M
X-Received: by 2002:a05:690e:140f:b0:67d:bff8:c405 with SMTP id 956f58d0204a3-6802d971a54mr1975403d50.5.1796882966141;
        Wed, 09 Dec 2026 22:09:26 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6d12sm2434617d50.4.2026.12.09.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:24 -0800 (PST)
Date: Thu, 10 Dec 2026 01:09:20 -0500
From: Chris Down <chris@chrisdown.name>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>,
 JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>,
 Josh Don <joshdon@google.com>,
 Sweet Tea Dorminy <sweettea-kernel@dorminy.me>,
 Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>,
 Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org,
 linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 09/13] bpf, preload: add systemd-oomd style
 BPF OOM policy source
In-Reply-To: <20261209183232.2129429-10-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-10-bgardon@google.com>
Message-ID: <axpCEDE0qg3Q4EhS@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 2909B4000A
X-Stat-Signature: ptb9t5bpdj48g7s6ckfhh5whuzzdya6j
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796882967-885431
X-HE-Meta: U2FsdGVkX192J97NS8Oxjj+3EyaedFR2PTmZkRpD04KNus9d8buTIVMDkNDm/WGI7/sVwZWmlYTTgfOUEkt1B+ZsGDqRf9xeJ1VGVbm5kvGOggjI/SIWyv4uJCKzAaZ5FEL+C6+5k8ij4yqCHUc6mxDKl3neAET9FEn/vMI8wyUFvGr9dxxG/GXYpOmawreApm5xbbfLRhzO2F3GfR8nTfOKo2l3leFOIFRLr9YePSR3fmsujT0VyurH2Jg3jzeajhn9U910uZGODUcGGsmOSSHARYlATDUK9t53zF8hdw0Ep9hwUTxqssKBgj8wQsNDrDon8OoLHzyudjE0x27Wr+rz+FKiA5vOoC71VOn0AsLXltmiZ0gl4jVxl1XQQ7nWG+hGsQgh+yXLYYIkjv+FJ3TzPgZ7LPBFZ0itGCrW3JP8Q5JkYnEequMOtCVPHxBWP1wsjoMO5IDwqv1hNxdvbfGBBf3/26vCOEQbByTmZZavroPmcIesJ4hk1PHeo5YyS82E+CsyRfoNmnGmD3KcRIjTqo775c/aaYNV0G8dYJTHtFsXSKpxd/7kbg9ZwtjrU0DLvF8eJvLXOGXUaucauKGIJCsmYRXIWF/Nuv0Fh+fIPAa4QjGdqSFOAC7MD0Yj1kwVqK3nVtCYQyuy6j3mwv+X9O4jVR3CEYn3LdJZgNve/1/PuauPvM7s1+kyHPDYrSJf3I4ySe1pzsZzrDo0+juAHlt+itG9DK8RreRWM00tZCNpaQ+kFJVfXV833Ydif+qD2ASfmHbG4NHmD8nyLEgUftlZUrmPW6Qcii8Bk1xAEfamPp5QmAeOVYZBeaAQjKf/aG4lHQAGR9HHE+b4bU01WnjJ8WAQhF4n5rZrsI1LFZD8Bp9O/3UY+rUH0oLLoH6iSnLvsTeevR/WP91ITjd565/oBdYyJDwaGYh+ha/yHs6Lu5r8M23V4Z72sAPQ0EmMGIRst2jUqrduqyf
 SipadV4o
 8RsxbTaOgWAYL4+JnqajbDDefUgZ2v0EocxPxHFuBqIylg+118Rqu6BptqKDD4uxg4x7bzJVadF0imUeoCT9aTfGlo2cipcKP4qN7RLp/ITuQXzpWUW+QQLLlZJc7O1KtGQKr6z4jtQKDxBAW1uN7ETqlbYwQ/2oD+vTmdWLSPeT9GXzlOXKkSCdVX9y1c/7IP5MEl6KOICge3PMsP++TCDQl5gMptURqmiZi4iAXXLBnyCjPGy/X8dW2LtJ0m4bzLLWv1AKaocRRmiA2BKLW7nsztJdKHvKJIV3ys+xVZBwzMKYZCjF2XuNjwy8IN9t5LfUpBrAWDkEKehfRE8HAfME5C7AcAcLquOWf4XZ2C0uJijHUP1759WVKfU5p+WuMIYtVLb1N8dJ6vW/nWbkQMIMD9x66skpMnvRDa/YO7febbX4wD54iNAT6xOKB1PdF0E6qWAI/640rwB/Y1x07X0AGhjeHqb2R0ebdS7UJLKUY0cXNnaBafMPSL3QAR0gBg4ZU8LbV8HN4cW5kwy0cDGcan4m/53/9//FIs1XUOVsxbYZ7wy0dEJXMGk8ZrWTfGHfEYsEEWkKwRrenjWksI8XuWXSPxFee/OgsmhWwx/1REWNgQUyEAgxy91QO55dGOVrFQSWb05PF7SAncq1yeHzaisr003Imru3dFOJ2PM3IiyRaCLjALha2VDMaU8dHg3q7dpZwTvicsWHk4Z2TAFWie21qSaDQRE9GBdUoJeGa9V/l9bCRFNopQF5VTl8R4QtD7kpMxKgkh9c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

I thought I'd chip in from systemd(-oomd) side. Given the title I get the
impression there's an attempt to instil some amount of similarity, so I
thought I'd have a brief look through and go over a few things I saw that
are a little different :-)

Ben Gardon writes:
>+static __u64 oomd_pgscan_delta(__u64 cgid, __u64 pgscan)
>+{
>+	__u64 *last = bpf_map_lookup_elem(&oomd_pgscan_state, &cgid);
>+	__u64 delta = pgscan;

This is a little different than how systemd-oomd does things. In oomd we
rank by reclaim over about ~the last second. Here the window is since the
last relevant OOM. So that has an interesting effect I would imagine, that
an idle cgroup with old reclaim history is much more likely to get killed
first.

I suspect you want instead to have the policy have its own periodic sample,
eg. from a bpf_timer.

>+ * Terminate an eligible task in the chosen cgroup. When memory.oom.group is
>+ * enabled on chosen (or an ancestor), bpf_oom_kill_process() delegates
>+ * recursive group termination to the kernel OOM handler; otherwise it
>+ * terminates an eligible task in the chosen leaf cgroup, retrying up to

Hmm, don't you want oom.group semantics? We also do that on OOMPolicy=kill.

>+ * - user-space-only systemd inputs such as ManagedOOMPreference/xattrs can be
>+ *   supplied through oomd_policies, keyed by cgroup id;

I suspect like systemd-oomd you will want to only honour these on
root-owned cgroups, or users can omit their own delegated subtrees.

