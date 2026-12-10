Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25653606A323
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XrPU/Bkj
Received: by kanga.kvack.org (Postfix)
	id 727516B05D1; Wed,  9 Dec 2026 19:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AFBE6B05D3; Wed,  9 Dec 2026 19:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 52CD26B05D1; Wed,  9 Dec 2026 19:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2DCBC6B05D1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:33:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B5C31C061C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:08 +0000 (UTC)
X-FDA: 85526198856.19.F87F2CB
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	by imf28.hostedemail.com (Postfix) with ESMTP id C4E68C000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="XrPU/Bkj";
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796862786;
	b=yBegwD6vDtfGAmFK3xS2ri+7ihZJ4XmNYQKIbSI2Gaaz8uDRy5XztgPzL6St7CkFnSFdfj
	3/SFw4pvpqQmDsvb0SeaSCfrNPicFhzet33uGEC1mB4agna6cvdt2loGGJkLz6RPojFAVu
	Of5PnxChMTR4cTfHKTmutKsJKlO9ZHc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796862786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=ENzgTA6dImnck8IYv8KPR2NjlMpGi1+ffQh+QxUb2Rl24tNpzYRmYkn7q6A8bRzz3Sz4y4
	du+8XZDeOm1wsgaCo6yqE4QsqgTcDz7isPsa1KPiYmP7CRRPImil1McrDkuWVeIqwEU5EY
	Vc34mFx+ry6iysgK47VFJS+kuL9XXdQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="XrPU/Bkj";
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso1541323d50.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=XrPU/Bkj5N4SYX0CEkpLpMx9t03oeSwi33De+oLARXucG15hMJpQ8ht+Uf4dzeKPid
         TZLdgh7AnVCfj2o0b3oNV/Ecnescv/Jcyj4TRQpQYJsDHpxdv+TxqG65yNqrXZl54eW/
         HYQncdYaFvJ43PCBupl8Qm1MJTSQeIHt9G1lg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=gAcDRpCloJpjoQ1r7qMvhyiiX+gCtoHjfebL0/Hmbtpu4fJvCmapP9Tm3Kcru6V7mn
         a73R33fDb2AQOhbZxOizhx8fOtMtsNijL0JwVm8JGgdw/SWz/vioJ6nkxbQTMW45+10o
         Ij948De1AkTEo4ZrF5/ox8SVYAusPc3BDHqWTegritaxZDIAhY+zxXUiXZcrSqjuRZ8/
         Kh92rQ6umuJoSUudTtbWdyqxwnlNEP6OTH79neG+wJ6ZJvxwhtsPvReewa7FxQc7lafw
         owf4vlypNgh7tP1zNCgOySwvRV0faY4I2HkUrVcciJlAu/V689ZpENCM1flXYsY8l0sU
         1Lqg==
X-Forwarded-Encrypted: i=1; AL+hErE+vX0KVTsqDtqdRa9InLLDLTEsPdkOk2O8FIywAjzV8wfYDYzvp6FdMS+8pHW6ugyBYxqpgHogBw==@kvack.org
X-Gm-Message-State: APuU4Z8zle0Nir1xd5D1tlebSbks+QCsmgK+2skPZyYkrupVDOtJLcR3
	fgCOx8LX63osEj4cZt1R9zTFMb+w/MV7tdpm8EbVB2wc+8F/AG1OwwhZy98r7ceHuKw=
X-Gm-Gg: AZFdTZeowDfVpkifZ42zsxuncc2I6jk1a5ivlQH3BKn0mBD0/N06rizXdqrPIWQaQQK
	TLzyk5WOtqFFY8rwCBu86vBbw0TL4jlP4qM89ZBa7fGzDMn5NS6NdGjWIzSA2pjwXm6klIDZNEv
	56zNk+0ePkiImOT2PUtvCmxOaqUjNa24ptB5BJgPk8TJmp/85M8Gx5IrgFdf71eJ1Ws4IMTfijJ
	qONZSXKZ8FjSi70TJCznGTd7OCNq86oKcCnmV6YskyM3PayQmtF67rZP3bmAgTs7CeTV0wpmlXP
	dxBRS69L8nyJa9DZKtysxkwCmcmFE5UhfTK5NU7mlRqwRwNtki3CdUFuJvzRMnx06BgPJeQmJ/x
	p+Bb9Z/E4d+k1koanZm5ioeQ1rCu2Z1AEIiIpbWDbrvGdtxaWjqZDfvDKuwhfdtAjep8ZAGYfS8
	a01r6MQu/W0kUOu4h7Xvzg/l6c3UQlA7Ubr7QQrhL0yvJvXFiUyyq+zsGqO9ggLkE2cxXXVbkOA
	eDTBAzE8vi07S6aQAiO9OchAJ7rv6xfj4APvaeURmiiTsMYmWD99pHq7WO805b4usu7955GQuOj
	xdSQIzcXOmhZnGs69as+HG647Ljh3DnZSaAwp12wb3Y/ilNwgCdO3kyxL52SfYHfQzXvqZVSBTH
	xuaWC9rR9ADLIl8YcDpm/gCF49eRTPKiQZvSyp+Cn2C6kEVmlFmvaNqmKtfHfchM8q0q/vmv8GV
	Cw/n9t4ywAL0RA3Jy47Z6LGtHUbP9BMhfaX7s8JC/0AKTDbyaUNlgXgSwqdfmsXRVSq5CztY9ZO
	gp5BCrSeTjMkmP9a0E=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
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
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C4E68C000D
X-Stat-Signature: xm83g9kmsaxxxs179ec5q9sbbc3z54at
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796862786-82275
X-HE-Meta: U2FsdGVkX1/yJolrkGoxn97CpI6n/Vtj7zF3+M2r+UHkqBHSHsL7aKBxCBt6ymSFvEAj8YqxaU3or5YsZAMRHWq+rClyUU5rt/xpi9ZJ8A8/znpcPl6JOdshI89NCEHOJihmPNRCQD5WPRUUK1ex8s6UOpnzzDGJJD/x7CXE3gG7TrjiWITHAPlmaEo2zyDxVI/PlDy9BmurPvw4WYPVJHpwQu1APjZJsmeqEHCMn4fVkbtTyp2J6A0NE75otP6doTIlvUKklEzMYErkMbTnN6TspQep8dXSStgtPWccDxfj1Ij/2zdwEzIkuTwXNXMP4Fn7GN7a5PdZ/dkVh22x15zpObBiuycG2+yhzlBblOjM6rItFTsAz/+GLLCtH8+OVrVcm7Nu3XIjQjSOF/+Ikf/HCDNDOUKnlTvkxVXpf/6ZYs4iKlnZEAZj5n/4breZc1ypgayGMHluaXN4/8zLQhBWxfo9syBOIdNZGLR/07PHAH33hE6HkW/uY0mycvMx3L3YitceBOiPrKhKaFyyK1f+tYNmDex9hpiLtKzvaxNRT+weg8QdGO7k995/ybsobytGhFwUFh8jeNtCmKilDsJYX8W85jIWos1BfkrFHskX596uAsdRQxgRxb/ODt7vsSVHtnpIfn0gkshUoEJtYw7S8UZWIwVNhREdhsK3v5BYd7DHA2iENmVHWWHffG1jfPsZWIA3LMqfbaCu9X4d5wPedwuSlDPsQy3Z35mwhV/vjqo6kZVl3VaCZsy5uhmBoV5hCvu7zkkI+s8xHgZFXd3UEfGE4U+DGd5f0e7kcRzljfp/AtXtlrOzExz4Lfmu7lCnIsU5GfYns13JGikOiHpCgOQCFNtjooZ32fjo+gduz+jWBPtjaCUXmQGZtdCnmrkBstKwN9bm7glC7UtGh6a5H9Rs2x4S5blj8UpspYH66Lj+Uld2R/JdtrspyX4jQLXdnltkhr3pvb9KdLA
 9awvSYTK
 dwn5bX2i/m7UBs8Z0HYCd3BVtFaiM/7yEihsf1iepjoIp9iMB/EK/HszQMsJs3Hezi5xMvMfWVGQvADKaIwJKhxH9x4br7C0wUWAWsd9sYpuHqrWRBzXiodjkws60Zbne/fbLbD8R0HhkDROK6yRd+ACfIbNAsXPf2WefUyI1M66zKGd7Ww00Ct292RhGs1CMEKnKepGpG8cDQZLqCg6thtRUZ+6378rFBItG5QxApG6x3Pl5sZ9Ku8Zbq6IXulAdbDl9SpAigOG4IbQxweldWnJ0awaJ5z6aPd2A9+KAHn9X7P1aSPDVsESV6ckFCKoqc5EAeaZQLhFhzgL5o1hkdqYfJl+eRYz4sGYHddOfU9OdHnjGFBVQoVp8OTY4d8X1gvhd4QHxYmIT7RAdvIYknW/35WHUy2pK4e1ZAtZkb8TuDwKoY1FN6CJ1wgld/lI5ysJ2wOiADR6tvHaytHNWoVWbJid58rYxU0XmMnaPz3c2z+ELVmTDzbdRCClf8Zt/mkoZAoRRljcznrGD+zrmmd8bYtdy8S4hCAP1L8uHS90DLITG2dA/7rzYH4bt5DtS4XONw5WaHUsXp8nOqXiJEGqRuy9hoSnfLspaAMNBE7RUBtVl9VuF6nQIBw0zoYHqTrYSG7XEz8IHsHWKM0/vmQM74wyUmIus/SvqFx7N5Dm36drF653arziQAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris

