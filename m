Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8FF0F606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vbxzCxsI
Received: by kanga.kvack.org (Postfix)
	id 614A86B05D2; Wed,  9 Dec 2026 19:33:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 59F4B6B05D3; Wed,  9 Dec 2026 19:33:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 41A4E6B05D4; Wed,  9 Dec 2026 19:33:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9372B6B05D2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:33:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2D5BEC0617
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:10 +0000 (UTC)
X-FDA: 85526198940.17.660B40D
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 41EA1C0017
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vbxzCxsI;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862788;
	b=oyZR1i4Dw77QSVpszFR//rskQ4S0K1iP0eGS0qtmxeCcbD7hYsA0YNwKE5jOq5sa29Lacn
	jotw+e7pCZRDjp8iig/II9TQYYk+dn16fqo6ScrNm7MgU4hZa6mD46X7mmrwGJZLZBG7f2
	KMDSvmPqGZ4EtEjNFSOZkhdZHjIKPVQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862788;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
	b=RN8HSSGvUB4/S5yy5U08OO3/7F/Ykm/0ZNH28aN707KUqE1umHCRrd7/4F5OVrBW0+FYkY
	YW09JgefNmgfDNG7awnTsVMslLhdN3gBh9eanpaa9S3nnIwP2nEccZrPFXj67AArbjFe6d
	wzwiPAQ4gDU7DsE0blVY4BEjPdHvCT0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=vbxzCxsI;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.172 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b724a664ebso14645257b3.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862787; x=1797467587; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=vbxzCxsIQ4no3naYvgqIzYdJ9muuwYKLY7zp6tbCwLjOVAAMHWepoqxNYypaaiJ8uj
         FbLoD9qUKSW/y3gQ1evkvM9ilw08cETfseVpdhkw7kuZLRa7+tmJKMPP7bTK7i8Gbvhx
         34MUdSj4AjIq4LmmdID0OO2Zo4N4FP8HfG9SU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862787; x=1797467587;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j2BlF3nvwxyhE9QQeOVbXNWG036+QY4z51etXsC2vP8=;
        b=bHV4QnHUgbxTUhOS4//09W+Ja8M4/g1mNVZlC2BNv03XpOWGcuL1ZZOdQF+ZEYtz4d
         BXycYQj+7CKEuch/jpYCv5mycFRtD/w1g9FpXXJB98MVQhWOiVycbRqZPhJYZOHJVnEu
         DC+SUBh5iJNmXTNFBhpIxr6Pj8ajHELXnxr+AsLEq7EPQZ6I5vkulrptaWp27UFMFTMn
         h6MUihgb6RodxEK6kSC8odg+xT05GFL0NYPg/M4SebHRPZTEkEOi6LXngylH5NAL70lq
         28z2vlb6Sq5vyeUgjm8dU4L4m6NxriyW36pzCLGpio3yF1LR9zwP8yZfE42yjTMOXF26
         Wlwg==
X-Forwarded-Encrypted: i=1; AL+hErE0y+5Nf5lNpsjvJ57VoJn433/eyVBetG/UR4oxDzy5H2pYg4iEAQqmy2L1A45Ylao0GLqRnNN9bQ==@kvack.org
X-Gm-Message-State: APuU4Z9WaAyoZ1m4hLkNi/7CB/WO9ZjUWBE8nisD5cpk5/6VasJrdNGW
	Rg+op3tIWnb05G9UI8EvnZo5/ZPZNXOkPwFuA2gdHG17KAoy6S6eH43ufchB9dKQNAk=
X-Gm-Gg: AZFdTZeQ7xG207yv6LxwZTILHPtO/1aHqVaXrQy6mg2mEe4hsH7mKnwy34LW2UH9gY3
	UZRfAZDcRCHv1Ii4lNMjIXOPp31gRQrVtQLIBT94Ifl5WZPxK3gGNhJg4W0bFEBMa/YM2gF1+RB
	q9XjVuiz+un6v7Jh4d6Xu64T7YT4kya2tWItiINFwLALqNey+SOlTB2QqKK32cPkh9azgM/DseN
	3ZDSfQWIef9d6I6I4kPEtNODJ4Hp0BqcVljQ8js27I/q5zJjz+5I7Y2SDqTm+B1EUIHeMhOjzEQ
	NPfxn1U3X8DPITZFJcGfdzBlqWfTP8MCTvnwNQkUusnuiyCFIOPll37k3ZWPxoT8KpiQup9/Rd0
	+EA4qizHf32+wvy3vkpDpQsHzdrJx0KA/7zKAGADAtcjkb5S8v0ukSISPrWNq39qgL0ST8+7iwG
	9yzb+xOtN7o2ow5G0OWTnEQKJrZ+FtTr/XTs7Ti64KSlc//+YlheDRk/YtMRB9wO8mhBCQATeAJ
	sJUxNTdgfEMZEIvSb143563FTJQLZMzmINnCga9eJgjL3PwF7TKg8s7ZHJ+QtTVuucGZAtDGol4
	8LGbFoUygWvLz512qQhFkr0xdtpoK3/aeatg8E0Zvn+/FM9Ldw4FU8rylKw55Au8sLM/jnFkDli
	1KdyLDfqUD2UjUMgw7rvtErBhKU4U0OKh4E8wCoAHM+8qYIj9nz/fi27v0/BCXAivlzRjvSlIim
	Tm3dVga51sa8KWmWYqvIc97fljVGReRA+Bc6mIpx+1gokltygh9u0BrzDr2d1mZbL2oNZNvm0OF
	u10TAHem1MGTLxPo8s=
X-Received: by 2002:a05:690e:12c1:b0:67d:ac2c:4002 with SMTP id 956f58d0204a3-6802da8cbc1mr1610083d50.52.1796862787383;
        Wed, 09 Dec 2026 16:33:07 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366dec83sm17441167b3.36.2026.12.09.16.33.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:06 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:04 -0500
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-security-module@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 x86@kernel.org, linux-s390@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 2/4] mm/mseal: seal system mappings in
 __install_special_mapping()
In-Reply-To: <sashiko-outbox-257990@kernel.org>
References: <cover.1796692823.git.chris@chrisdown.name>
 <2541b1f4ed333c38072c7f25823e039bb3de9ea6.1796692823.git.chris@chrisdown.name>
 <sashiko-outbox-257990@kernel.org>
Message-ID: <axnzQEhZXRQkQPEF@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 41EA1C0017
X-Rspam-User:
X-Stat-Signature: yq7ezbiozwzkxkpkgtmbdqrusasqg7gx
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796862788-803945
X-HE-Meta: U2FsdGVkX1/6Dq2ye7u2UeAbDkOFcKphrTonbwKOE8FhqoybHbon5KhdTLieIuIy+2Rui8lViLsF01GJgX8tCvwzmDhAEVWZF7LA/7fFvLK0fS3+x9MlWVJyRCrwBBLwfMPGb8iWTHxya34ZFUt3Or7YUt/1+3PG7xc4jdrigVpcjJCVkGbGYDaFppZVGtnhk47u4xppWFcsDj5yIItgSEflk0bIxp0MIkrsMuDhSjJeh4OSWtVcWYaxHWDPRaeDNSj1ZHNNPbQTC+KR92mdvPntsSG5Ptpk3pDirdRhnpaTjoCoakjJUSjNv8N08OJaJ3uRGh60YPwWuhqNiRr79AX84mlNi8tVshFvbsSMq1rmdJQ7R/SingZKr7wxVtgGj99IzSWDvJFHy/2aEut7zxMq9FDQNEAlT3gv9BkB/+RqnFBERaSv33sNaPQDuBK/spdpbeEQPSyD+c8ipMRnsnnxkw3Fe3UMYstmN35lzPwt6qJD8xMorDGK16StxGLVsg9bkWngLXFdzJFYDOV7nDaLMlXdjDTru4ygkfm5538hfPfLvOV1YPXuADJw7Xi03SDgDYcckZXsOsYkjR82jt56kh0oyUUJ4LImmvbSkrZWWM/xli9PlPJnIUyxGIojcpGBA9ZuDYs9vCsgkqKx7wrq2mdx3DYmvTNI+pDV48fwwOZ9sekAV+C9H9EnZDbESbg0FCevTR1qTlctDF8m5inygEbO/ejjfnCkbt0KZIQ3wL7zDrbMlwBtb7zsTeHfYIqfcMhiBbMbNC1CSq+/4vgLkgj0P+3K3YIU1ViYoz2cVtbIf6PdBbvBElyhw0JIHhKYABDvvZ493k+whsn1k3tfDL3fEqDADpd96yec6CvVH8hiEOHmjnGIG+joHI9X8HhZOTYHCPHO1eexBinqClc6+eQcD0T5QG/gz99RuJyRRCW52Db+pU7pvtdVYzJfh/qr8MH3DhTo0elYd8H
 uAld//BV
 02jsalju9y1sDphAQqL9MGH4TJQUb8ypUkv6lyFOTCQlirNHJP5c9re9iagTv+XZOoK+6MtLaXxGAwAR66JEr9V1KUEGAVAUs13iEQN1Bh8MbMzlYx8KahySl4BZzMc5rwR71HgulQHaWc7b5i5/KsCE/tbZ7qX7/FFdQJOgU0/oInBwI6NgniQ4g1Gn7NxutfGMF7LqPeZpsQsVkttMEKjmNNdh8yD4s/3kwfjSk2cBW1dfnOEcgoSSMUfO55CIHPS0ReJD33vGvQcHTqyApbhxWWuG9Q0lqgg4s4OOF0nkVRbmH8JfPfiVmyc+E4Kt8nG8iJ/H8MkWvlDte8q/rXhhN4KJUUCUz+IW/x5Qjn02hMlNZIpeakvNkO1fL2osC/rPRJ/IeQt7hhWczKXFSxQ8wBILzRLjBz3EZEDQVSWumZK2jS+cTmvHO/sbi6dBO+lBNvNux9rcM+FYZw+ZZU3p7AfqIo89JceSJhrJE4+oFy//5PXemI5KXOJtnOsnlMxcsJxXpGva7PiBth06ewEY+riWMu8S8ECIDAqhY5VOGn9BN8/aegHzGjMXaaL7JswIN6HwBaWh93rl7h9UkiG/3EZLhnJfC19zBhfLjSFGNKXu5qqX01bGKHhVtZFKCui6ewVGOAa2ZkllQsNpY7Wt2OVlK0kzBllQy/xfNee0MYiJZAmEN6Bn4J//1Ebk57zGqbLjHAcwgUfAsUx8OaSVp8TKgKjHbcO9+HrTcgJuXnOkIB1jfM7k+VY88WtdrTMazWb5apwSGkyYrHEmtLKlAzGOo/Fc8e1BZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>As reported by Lorenzo Stoakes (ARM) on v1 [1], should
>config MSEAL_SYSTEM_MAPPINGS be moved from security/Kconfig to mm/Kconfig?

Yes, that's still planned. It's left out of this version to keep the
series down to the core (as the v3 changelog says), and will follow
separately. The same goes for the identical comment on patch 4.

Cheers,
Chris

