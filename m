Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15D26606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjVm0ILt
Received: by kanga.kvack.org (Postfix)
	id 30EAC6B05C1; Wed,  9 Dec 2026 12:19:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E6B06B05C2; Wed,  9 Dec 2026 12:19:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1FC1B6B05C3; Wed,  9 Dec 2026 12:19:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B57F86B05C1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:19:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 44167804AD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:19:02 +0000 (UTC)
X-FDA: 85525104924.10.0634B56
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	by imf19.hostedemail.com (Postfix) with ESMTP id 4CE411A001B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:19:00 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BjVm0ILt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836740;
	b=j+eeaO+3tRmiWvuU3aJmBWAe9Uq3gpMNn48aeLDr476S7dlFrDfXf/E5ZAFfF2n0hJgV12
	3Pzgu4p/0xCkIvU11pJybrhS97kDzgZRIok5+NjMrjn7n5tUdZB8KEI3ThowhbdhznzNg6
	ewtFlsed425Nx5UoBWZhJt3eqWFdkmg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836740;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tb+GxXmf1xpJgKIWLVZ89DX99CR/4a+WEpiq786hj4I=;
	b=2IEkraS7LCvQn5HghL0DFkxRPoHc/iSa9mRM7vwdyMRGCcUl3YEkVms2CBCfWVJ/mALOMh
	c3G5HBqIFGGGMTkaUegzKlClTGwRsrsyIM6WD922gxSwKwZ4k8Wvg5hzXT/xkqc6xSeim1
	u2NuIG7qY3rjmi6BBkb74YHjmEaOvRQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BjVm0ILt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.137 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so346632a91.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 09:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796836739; x=1797441539; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tb+GxXmf1xpJgKIWLVZ89DX99CR/4a+WEpiq786hj4I=;
        b=BjVm0ILtxK6Mp8iv6n4n44fio/aENH5hg7+ep2RNWUcPXP5B/InuwtUsEjb0x5yv8y
         zmMIlAmYqnqDiHPA1ZjWkvrwbAsUbHxQBQeMdFH+A8pf9yxJ66oyE5Wm4LU9AWvnmIkI
         nTo6pxGWymRfsRW5SaXfw96bAYRwdooJgpAbwIsKEMs1CARUzFB1FMxWWbdXI23/XKmO
         IU/MtEQwXriYMqTLGPpCanCjwZTc4RJFqLl/fHDs5xD6HtTdI2E8r5ZdSgJ89XC/Ebz2
         XaoZyuOqpqT2dpQ/gkQh3V0455mydaSijaIbKNfnUC3v1/+BNZw8ROAggH0EQVFlTCWL
         OzdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836739; x=1797441539;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tb+GxXmf1xpJgKIWLVZ89DX99CR/4a+WEpiq786hj4I=;
        b=xUONQz9rOpQTKNKPYyIQhnT2pVYVmnpkpr62UciwO42nwyj9hEE45w4xrJNZQaM7mu
         KNgQkOM//4RxtSm7Wy944RuELmpGtHt09U70OdvtBfnHn7eQAUKqLHcjiAfau/QSK3Ub
         rj8vEr0ID+ykEncz/DLILlpjE11osNBkdN8ViRg6W8TZ/cYv746N+tJeInxX+LUPFElg
         DWLhEE2Auv3Bb5QHhQ89vBVFXailrAAEauSlqVt6fbM6lug32M9U8L9v5HS/wge2S1gc
         r390ftS5whQTe8abf8rWZd4t7a8yVlfqVEM/QkL/aa0AUf5rpR2Wh2/8MdhtYidWsR6k
         77Sg==
X-Forwarded-Encrypted: i=1; AL+hErEbryvI0JpuhAZE/lJrsCCLp5nGfrzq9CM7Ew234ASzCcM2fglAq3FUzIfMjUmTSWNdXFiBh9O0qw==@kvack.org
X-Gm-Message-State: AB4q+uGbbbxra8lhM7Ne0AjAJb5MKYsy/1uts7vjVcM4qa1zU83mfHeA
	4cVcD5VbjrjecDybW4hgyJQlH6hq3yNhqnNljNypnXefc2ywZLwN5A1x
X-Gm-Gg: AZFdTZchmwabhNONbg1g+t3yDCVHr5p9IQimVcXOCJf83lX9R0jscUfJvBWhOV82FL+
	Fzeaw/JyHecw9o5DHy9SyrdPNFeaBxC4KkkjWS7+ra20Q5UmOiKRt/Ki/eosCvmkgUKYFXR9a1g
	8Hcx1Wy73zGuepl/e0rcIEWwOTMia+UZ7gCsJxL8M1VYBol+5K+sQQvrXKdKMIL0vm0F3OiD4nB
	os6yQronCVVGxlZT9dXH3uxM7S8gyBKnyuJ9JYL1mznd02dGVNfPgvwZpsaJnjkdHI8nIx+RrEF
	J3RQLFGYo8TCXzSXJZjdCvdoWLtmikoQhpbTkDYeOeHeutvB4SoryZHO8J0t/u3+08AJk8Dr1ER
	3P1kAODJSFBWWLHBWP9qkIlj6UhvZUuKJrOD4zcn17I+QjkGmVIe1G3ZhzdwJTZTtB4DO91GLF4
	9poOEi5Q18jiOGAGn+BVPAVlkPcSTKKBOLIBBS1HO9y5aR13eNnfoDkf3Ki3XEKhanE6tUl2Qhs
	yKTTxDs/vZwWsY77+BgHgD9Vw0aKnIE/b9YoC6iSa3a1JFkDVhNTi2Z9PX0MAW6zUXTc77uxv12
	gVQIZGFI592kMprleFan5Wjc8s8zf8mfzPG6l6VnFGyngOuytVQJT7z6iewZwX/mreUbbbHSk7m
	NiMWpFOvzp+ZMn24gPY0j5r8I5+CnCiV85HPfC1+0uYcpt3EqpRO+ZZ5j+inmEBqq9hio04BiMB
	vsgFJQNWk=
X-Received: by 2002:a17:90b:3c02:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b86f6ce7f2mr3868888a91.20.1796836738984;
        Wed, 09 Dec 2026 09:18:58 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89ce3a96csm168019a91.0.2026.12.09.09.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:18:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: MGLRU: memory PSI misses swap-ins of repeatedly paged-out
 memory
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 04:15:41 +1100
Message-Id: <179683654190.630058.17035695178112558014.b4-reply@b4>
To: Arijit Desai <arijit.desai@crusoe.ai>
Cc: damon@lists.linux.dev, hannes@cmpxchg.org, 
 Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, ryncsn@gmail.com, 
 sj@kernel.org, yuzhao@google.com
In-Reply-To: <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
References: <CAFb32_CnxpWywxFYmhH5BZqxx1CoYZ9XmJtDWqyyCm5TsN6dUg@mail.gmail.com>
 <179681450814.135692.1840946302951004101.b4-reply@b4>
 <179683307705.459353.15076767731974111661.b4-reply@b4>
 <CAFb32_DRLVQL-nfzvQjWfz+=5XSnvW2WmKM8LG4CKKVujUzAMw@mail.gmail.com>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 79k5yzrkgn3itd86g4rmxozb6wuamira
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4CE411A001B
X-HE-Tag: 1796836740-633095
X-HE-Meta: U2FsdGVkX1+LK9cXmjQiggQxfbiUsIXFXQfpcgJaASpGwXyeV+vYRasFK2owPaa9p5W/vIjndEcOb3GQmVQ6KxwTlGxSZqz94e3wPEEwLt/EQGtxBGTV/qM+PbKRYEUQX2hIV87wuoUiSFzQK27dHBv7n/DKoMHKxFUTF+vj093h6RZsVzJKv11wjyrw9QSr4Anmqr20kX3QXbbzliSwbDCM9TWG4+IWxFZqR9E7MKPfJWMeo/Rq2l50KRWshb321FxjHdON2+MrZEVs7lH66pUa/PmsMD2LOlUHuLv9PjPe4ifamJcYVZ4dyxCiiXqekDavEtGXPzSvaZ5K8FC6z83qbx2gr7R8xKUYPxZyay7K9Do9+dOdpfRroN0ICu93Df8f70BbxlfRvNPFYsc11nj6zMFo8vTfi1mgk8GuHR8SYNXBHSZI/2rWB8aIsptBPqLDxSg3hUUddcVPt0z8Gsbl98q880kStEnm1h/II35SSOBRb5D6VW6LqTp5g7jc0Qtq8dob0HCSSwhOXSiLInWW03vl6BGNTdgVJgsQRqQkzEA7RnKtlQxIIPdRqSgZOLTAF2+5ulhE1Ien2iCeRBlaXCEAR6FpmGiZgbr5R62PlQ/Yh9e6dzluFAgu+67v6mAXd0gb41slu75uEZIf+qGkxjuzD2W/SirqM0krxxKvmKLA/vkvFgQPhnuTFpZxi1bCcvh+jjAPrCPrMx9LbVUa8EnDar+cTX+jlpiqc461wj0yNNsM3g35i3jaIzYQT8nDdsl4VaobR6Rxe7/a2KTS6cd2wITv5rikuGUmeh60UoAfK+wdf4Tcqfrhly3kLYnguSdiQcyRYKFOxWlvB7JvYS7QbZmiqX31AHus6pp6k2Czrk/5/kpSvj8R29XOMB8xbwsR4Yo3mUzsvJInsnuFQQHpgF2lTJ4+0kbSjxrf417POWRoDdwfJeaXsvpimv/tTAkwuAORopBxAbl
 lRGFH2xd
 AdwehEaik9mhJNv5xjbyANJGzPaS/yfRoO/t+KsZzBYvX6PWxea9UF6Xgmtg4u+bW+cM2p828MT9WC4HOoPCkqeGQYIWAi8DF4Z7om1ka745H4NoTK87f4N+2dznSeXZqGJqlTaMO2yDCMcKD/47i1C7ruqJ/fQOEvyDQOWSQRYBwEAL/HM92WgCogAsAkyxR6p9Zgqq6nIGr5SJWfM4lp4KtyiVwSRYCbUnSw2UeRj0k3/TLlMMPq8blkRz04jyamt7TqIFmdhcx8W/fAzIqmrMsebzkD4hlj3HpfjAZ5OA0e57RQ7hUR7ZjYMj/KUj+7iXa62Lvpi7NNy+Xxap+wjOeVP9zhneSXjJuay34n+yoeZ1HTR3HhHRt+5oWm+Yh/D+IHWfwMROgHWvpbMqT81R0LzbFmcvKsvOl0q1J1hxOPqnlvGmoUSR1T8ZF+IUROl4Tlr1O8qIRnvHxBZoE6hvlSoA4HXcd58MOTW0kwYmCdxkWudzRD6DhhxKjaOBysewpeRUQgk6qS7goUhbyQKP7nBX+5GyoLOlaIUM3IzKQK6rPJ37JOS72dcIQTuwUkq9Cdd6U3FwUiNuxlc/yPkQcTiedmQAuG+F8KySCWnZgL2iEZVWNPMVQCwDk2eIZftzfMHWzWFs68o8iiH6B+DLdtqMyjpZGkdBI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arijit,

On Wed, 09 Dec 2026 08:32:39 -0800 Arijit Desai wrote:

> Happy to turn it into a patch, and to share the diff and test.

Sounds good, go for it :) One thing: FG v9 is in mm-unstable now and
it drops lru_gen_is_active() (active is refs-based there), so you may
want to base it on that.

I'll do the DAMON active filter part, and happy to test your patch
when it's ready.

Thanks,
Aveline Noir

