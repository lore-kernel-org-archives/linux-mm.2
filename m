Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 188FF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vPfdPy/Q
Received: by kanga.kvack.org (Postfix)
	id 1CC926B06DF; Wed,  9 Dec 2026 23:50:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A3966B06E1; Wed,  9 Dec 2026 23:50:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B9806B06E2; Wed,  9 Dec 2026 23:50:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DDFF26B06DF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:24 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 569A4120638
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:24 +0000 (UTC)
X-FDA: 85526847168.18.24EDBF0
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8BF7540006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:22 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="vPfdPy/Q";
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.182 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878222;
	b=QksWfimQNQ2bRCoIARKDvOtnL4WmhgyW4pfeFlEexpuAz/Ua2BzFeTLkXVu9gUH9tqAJY5
	suDV9QSyM0BL5tKw7RfCDlsyISt1q/dcHMmDWxMrX1F7nWI4CWHD+mUBolAcesQxy+hOJn
	87a31uDpFwCtsQLcAY4hrLypUCor9fA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878222;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=4dENZRGaKIc2cgLfw4OJP9C5JoGL/Gkm90NW255SmHQXc4of1xiM4IUUwaPIZUz6m6XVa5
	m8k8QAVFk3WCcbnq6DxEW98H5/XrHYVOy3y/ixE31vg+q3XDZpu/bl6pMtlOS4miIiL5iS
	0ieuBGv1y5hIiZOxMQunIoO5iQsTHPo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="vPfdPy/Q";
	spf=pass (imf27.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.182 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b502b9b702so21138897b3.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878222; x=1797483022; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=vPfdPy/Qay77ZH6ILBxydCfiGqrz1VaD/I2Iqr+kNzTz51HIwOBTEQJ3kgVaXBuiYY
         uwQXA0gA+GJ4FWInsx0NOh+wildvaR8ggcRKw7o6BgcSSRh3b/6e/40jh/cUjPHkgYIN
         qds1JcnMqTyOXWmCdtLho3WbOuDfjn7EIMHB8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878222; x=1797483022;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=E27iFh2P7qvmxSMCPd4d2htk2K+fbdAKnG1blzIcZBm3Ub36E+PGdOBAUCA9ROw5Mk
         IUTclC3DkbwtYfJzKclWmo5RibUxFSdG3UWJ44IrYym1gar/7+aaIxu8YD8DBcadR74Z
         wXKSur2tzc5rF13jCdK0XNVmOiOlLeITRFch4QWQ2qeBrosJU7ukPN5B3frP7sAeXHDC
         UVAyw6iT7w3HyOSxQeZMFwCbHgXgLrpMGmyimfhVquHTJtpWNYcLB1si0jWJ63GbzWRG
         z2vddaEKoVM12+EhzVhqF5hAt4uk/rzc8a+HtT61iDW2pBPVrL4URCbNo5O5Aka5yCsA
         0ZWw==
X-Gm-Message-State: APuU4Z+La4V6R+2pJ4meyC4PW8otNzgtka1ZHAASgUbAYbtgg9uk7Owu
	3qe9Io4vAB6alE0rdi1FqGCuKX2nqyo1xrRdA14eg8TIpry4qj8miw1nxM58dGHd2H8=
X-Gm-Gg: AZFdTZdo2PyqdiZR2jslRU3BFCOELvjy/CEYH059YVisRE4oNzr/zX4LxwDMgcJix9y
	c/8LsHwzL+r92sLAGaDtpA5Xm67BF4rNBpkBO/b/a/qiHj3gCRF7SX1TYvEvwmzUZJZcJDY90Hj
	KYrNGE+EoiJ6GNRXzln6pu2tsi4Xr3Nb31Lbcfrpea0bTC8n+CRiLeNJTzUJPF6j5dLPsmwbnbu
	UK2BXhjsmSs7XDKAULSvpCkmXe/QaueSkhbTyYeJ8KOlq9PRwb+v2Cpa12FklXoMNBXEW9qRHck
	ywjoS0pP1WOp2bVNhVmtPd4ACr26Rc98Pb3J9BVqLdAmG/PqVGSFy2GGQBTW0o2DNLNzgvFpv71
	TZKnLFNuT1bX9CTvDOs25EnZibkP4QkVKTJUoyWmZ968LdhHHKaVrhTncG+Sf9dWiFEHE2aQRHj
	tWKNsKATHeJpEXzt37oRGPTS7N5Icp/7km2NJb2qt0dpD//ADWzzin0WiJ429ZIiQK6YNhyCK/E
	xDnw3ei9YSODpGvhmwqOx6rMNW5GPuyOstkUTa3tt/Fz/Ex9Tao7/XYgzasmxgmDYQ+8cjVzZYv
	51ipfeNp/nhngTKf3ApYKH3vPmHMIICiQZFbu1X9cI8x9XpfofUTZ68NSt2xuHykzSjCZC7BgNk
	+b0fkwPuYU75CRisIFaKgvJIyfeSNirICVClTWajULwlX9hwSawAWKD7OrBjdb3FsVABxHTeLf/
	Qo6uAKg3CCkq2iOO2R9fP0iCdovj84tv338AEoS7hVWSvvV7OPNrcygDL3vdMHE+4fJXGXuWY3p
	k5FyQ3t/13b1bKEmdM=
X-Received: by 2002:a05:690e:1209:b0:674:981:a937 with SMTP id 956f58d0204a3-6802db0ff70mr1816662d50.121.1796878221711;
        Wed, 09 Dec 2026 20:50:21 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6e3esm2377471d50.6.2026.12.09.20.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:20 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:17 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
Subject: Re: [PATCH v6 7/8] mm: use BIT() for change_protection() flags
In-Reply-To: <20261210022805.3519876-8-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-8-gourry@gourry.net>
Message-ID: <axoviVXt7sRPfeEk@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 8BF7540006
X-Rspamd-Server: rspam03
X-Stat-Signature: rhdft3i57pnf4udpce1goe5p9ths3xsw
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796878222-784769
X-HE-Meta: U2FsdGVkX19Y6n+1Ah10kutfwPJj5453lCcbJ+rSuOOkF3REOf7rwIhoZCfM6xvo3gH4U+nUeeMLYa7MvbFfdpK4y6qlVrpzVNvymTVKYfaBAk2QmdbU0nvFRFzyGcdMfigGlcQiS7IFijOGtTI/Q1pj18o0/UM86z1c2ZnDAY6YQ7jSd0jLh3muknpmlmg/bdQoNkiI14JOHlxp2nX61IPpwh3902y2Rae/fY66OIjjr4o/GSiuyt4SAoZfSM2pl413KWF9UmJoQmyodajlTDw3SozZRgxrRyH8eS8qj1VG0FfIs4gpeYv0OrXM68pkW35bGzagi3FhXQmrJAGK4G7Cp6b+HyLdkB0naoojctt+WLk9Kx/2xNU2TL2KZrzsx5/ZsGeCQeVXeCdLYF/jaRyvpL25hFxWeKyuPZo9blVkXCAQaHRR7aWTuRsDXpsjZ6sZsFAckRsA4fuwVBP9loOAbtrGOQm5q9YBpfL0IZq/sXXuWnvrkTLOUEva428u1XomPE0IaiYDebKSAioXLeHeGrCgEm+/Rz0WwY6LDrqbWEWeYBmunS5zjM0pNEeCRRBsE48SbAs2kgcNMRDeBPq8y22weUObZpm/w0KmfD/Gq5JGXUd/SQ9h/yFiK8fpH7upWaJmOeT0R6MPSi9SnqCHKxHXq1pk3iiwozARYOcywvXE3AYmjmysKyolaeEpKkuITDNyMx+98KVimm51iEoxCSY4QVoC5k/bL9UT25D1xKtt32UkyDxTl2BFkdnpSSYHbIUWlrqAPVTCbQ2PtfmAKiCnfO1vCqfn9pErzFTnEcBVNqqEfYYbVweLcG/oxgnNqJMYm/rbTeMZIf/hTPFuJ+irjSGh2y+SOvY2nLfRSylh1lXmCfDg7GJkOnX1P6C/UTmesROIZVKCg7G20u6pnt8fzqXac/k4vVLUvoAg7atSGSf5hcg+G8Xz0ZDK5xecXieI16Z9cgU2sa6
 JzG7bXg1
 MqAqAiNZ3kCeU0NsSPzbbMNbXMzkFlQgZdsALoclLIW5JsuYq4bv6avSd1VpZU9Bu1kcqPIW83uM6WVJnlW3OQm1kSndEQ9foeyYXaNeoHadYsW5uMfFqjQzkCVd6RGA98BNLPmbxVEr+oC23Xc66pI0G9/s9bu4W7orNIej7Hrj8ehAev59tzkf9gUOBLwHBSwMk57hXlbE94wKNguV6YKPo48a86bXTPhjuHuGwlq+VLmidCkglk9pWm/lQ1Pv+hNEsGewSTAZSi78B68XzRumdckQ3rFsHXwgVvvGPkZQXj8RTETitTOSreyqrN4S6fFyICUY3w8umLDMjA+m3T5K4M+Ufr6+8d9KT6aNcRaj0OyfF3cX5ULY0PRNDetPfuFC2Li4C9vCnnnSoTSoQdvhXspZuGhhMCWa37T5PE4dVn1GgVakpzszI6NnAuN2QF2W07T2qTwGFIDCSKXGi1eLfqdOFQWV7NAFginKi3p12Tm9C0b7w2pnJjO/blDc742IfHuZhmgUDBcvuO2SAvZKOIc7DFkIndig3FLaVZIAUrH821MBAdDm2wVpcFfzYlZBjxvFXXpob2tQM7KsCMP8vSYHNc+FXaCjgRMbykolYW5QIMofB07MbmrL+HmM5g8j9Aa6WcitQOXX0YC3ztykAanobIFf2jkNENrkzK5RRf0sPMfUzGi/TenbnQSJTVHk9/6JqmlzP9QHNte2OOUI+DqEbCAQM7YCSpMKwbTjkXQ7aTHyjhqexKoLoy92BPNq5zpF3kky+KfsAkkwxSbqdxWzAJkIuZ2WHObj+bUb8A5JPkbnkyN/WvIZVkauSaAg+MrvzOBak+5/Jhlo+7NmfJUkwZUrT+zYvdFc93EoPxNm7SjwgRtH2twwVojA7s6P+Gatq44MoJk8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

