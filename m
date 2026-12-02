Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70D3F606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=T9Cvk7z3
Received: by kanga.kvack.org (Postfix)
	id 9079F6B061E; Wed,  2 Dec 2026 01:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B7C96B061F; Wed,  2 Dec 2026 01:32:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77F486B0629; Wed,  2 Dec 2026 01:32:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4E7316B061E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:32:13 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D8B26C01DC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:32:12 +0000 (UTC)
X-FDA: 85498073304.07.0192550
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	by imf30.hostedemail.com (Postfix) with ESMTP id 070E280002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:32:10 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=T9Cvk7z3;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.182 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796193131;
	b=Z/juYivnF1jPpcwsOhtDficFOhbu6ywP0rcwglWay11A2VnFMZzZYLmH11CxbpMxwaQbRX
	OVtDLtL7nq6q4FlO7mLkqCUmDqX/9Ligw6IOhH5/P0aYJRoUf2rV8uDnV8i+xdnJ+TCdFC
	cb78v91tb5oVCk2CTI715w/g4fJmeJw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796193131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=duF63pS7s/KLnhNDbUh1h8fcQMn4QPw2BwBiIP1lzo4=;
	b=ActWe1M8cdqGtUo8MDNJK2mxkljvozHt8YGvn3elRajfjArtMrzc52FYBNvyLb8dbnPN02
	gosaRTk2B+AMWUMz7jmW2yk7Z5NaVAduILiWAnDCCBUXo6Ib/e43Vm72Lml69NdI2TXowf
	gTFycKr3mwbnd4BVjltgrtMMEV9jFZY=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=T9Cvk7z3;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.182 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso112568097b3.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 22:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796193130; x=1796797930; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=duF63pS7s/KLnhNDbUh1h8fcQMn4QPw2BwBiIP1lzo4=;
        b=T9Cvk7z3Qs/Ct3zakCutQnpp9Q1Ntml6CyReQSKVWZvF0JX3q01SdocFYMxuUKEKDb
         97xVnuc6EegDB2PYBg3ha0vtyqs6EjnIn6eObfAW506yxlLM8ofGfkUhj0rpNv3J/XxI
         mYLSO5HUOGoz0GIJgDDlY3lEuugOo2sl04+/Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796193130; x=1796797930;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=duF63pS7s/KLnhNDbUh1h8fcQMn4QPw2BwBiIP1lzo4=;
        b=fpKnDvD9VzksuMl/hcNuzk+NIyUy2XIB6gCX+z/DX7RYXYMHPHgUl6mo1Pw4WKGQni
         HTdrPBm8MTkohWPB/vxFSbMVjqnNOMCO40IVkCQCib5toNCCnwz9UORG3RahQ2ja+UYH
         F/LuczYwckygS2gVWVmeaXfcL+tMmwniBfx8uF3fbqHDzA03D/inDYXKZakiTpl1b2ET
         SnaLTglqnjto1+T+LsXz0vBI9XejbyJeyVwocNdcdS/btoJVxpM97Ko3pwMGRlMSluTQ
         g8cBhpuYXcrG+/fYNq0DzWaGAG100MPZhn8OxuW3oF2LxttSxIn4YjvfU08YVNjOyjgY
         glyA==
X-Forwarded-Encrypted: i=1; AL+hErH8UtnGS0qJVbMhuERgixTGAkMsfPL4wdM33RWsYwyaKcv0sXN+YS49dRVcoFNC8ZePdtJjDeQ3Sw==@kvack.org
X-Gm-Message-State: APuU4Z8rymXpZ/Gmd/ASoBsBLGzwyJ/7xErN5Q3FHsjuzP2fNkJP8urd
	0saeHKdNu34mtHARUKQAd04qW3Z2qnVrH1a+q8JXJlls9gObZadOUAi83+uEqCKIWZc=
X-Gm-Gg: AZFdTZdl2JEDFK82ybUNwQn3oZm6eI6LHDJl22CP329/Iu4BzG4QfynDM2CjU2MZD3J
	fJ3hggqFWL7agYhNXqmhNGcKdoGLXvlmbHRvulorYajwT+3YYIKqQEQpUqzWzpzzV3LWuvlf9jP
	tpCLzmUYggr2kgYduIgQ6S6dYOhltjwW0BY3LEpI/X9W4H1NN4oYfKQakMyK2dQRQgbyZIdjpby
	0mKuOTuJ8UIbakZLb+v3uMiWHSIOz0E1Hii1w28pCK0BJ+VW5FD+fmnWDCxWckZrXSEbo1fleE9
	vq+X57w6QACU7chtR04DghbdS14HhEu8g6o9VYCnEAnyHr0LNZ5hHPYQ10vTROowIhXr67dH6nz
	q4RXOXJZdHjEw0MYMKUSih+bKvl7X2c/qwszdG1uvFdCZincMp+78Co8TEM6K2Hviov5AKjkVnn
	JttggEhQoKdvmgqxgLPokZC8sbbsnRnNRjMx4a/J/8qccMoi5FEXLNxg/G1/oxB+3hYH5igs7EA
	7CP8JJE3HZGGqW1bcESmt1Z2KvUJJ5570TMiesGbVEsaXa0yrA/FoRurbbA9cYO0tgDjl7DrII0
	KaY1xYSabQhgLnOV7WhDVWkwrOpR4wv8bhaxDH/RRtYartS+n8wtc7xgDgWdDj8mr06pFErBjNp
	7GwDHpPJBJw74IEk29a311gG/O/ZtfVdzoAwFy2KUO9uju2LnXicuFSH78pkaIyuWpx5/zKR+qv
	sHAuhVGoTK8h5YZzS/PGFLaQqTVbsFJ2cQBPbXegsjy3rtooVLkpdEGnLrEYTS6wBSkULOxF9eO
	1OmEvtvuc9HQVpgflmFRxmq
X-Received: by 2002:a05:690c:6d8b:b0:8b0:7c07:559e with SMTP id 00721157ae682-8b5204b53a4mr199687667b3.36.1796193130074;
        Tue, 01 Dec 2026 22:32:10 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201bb6c7sm153848927b3.6.2026.12.01.22.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:32:08 -0800 (PST)
Date: Tue, 01 Dec 2026 22:32:07 -0800
Message-ID: <cover.1796126791.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] kho: handle failures to reserve preserved memory
To: rppt@kernel.org,
    pasha.tatashin@soleen.com,
    pratyush@kernel.org
Cc: graf@amazon.com,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 46q8cwtcw1gc9kckdffnjcpj53hws13n
X-Rspam-User:
X-Rspamd-Queue-Id: 070E280002
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796193130-130843
X-HE-Meta: U2FsdGVkX192QpkgNJs1jRvpLgjTQpHKydw/rHSRTgvl/8KlizJ7DhQ7Z2jufjH96jPpJiG2rtUO2GgEk6xZMbbsrZnLtoXsyqhQDGjDPjtSDSJ0DzfOvhPqah53wSs0kHySBFaXCjejk/lB4ZfyE1FBWARTJofPt54yK6gvZaSfE+KXQxUA4vbRtwWWLBRMbcaWFgY6yVVFBlCQwufiPu9SPm/DgJlPskPeDL34Be0eHhvwKuUF++5ERdoogpVF1PFiwUUPEkjOtUEJc21BH+Y8b/512WjpeJhHjT2IkkurUunPdQEOonFcDoPEdrkw9vvfJM8xU5/900/VIiu0A7E+d3Ky/b1xb8K2KlP8mur0+OfJBDBfwIRYCK3wGknTjgFkogmLKiwgKYQjgiWLzZQdOu4oxfhqk0MzlUKP9+VyCtKteBCQyilWY1AHAc0PLLR909XwtHah/626SnXw07aIuSi0zTSCku4bBVSrDf6c/YG5RnDsRBWO6gBcLII7JRPlQTLHX3fxQwIu4WfqyxPE6lPiMCcsQvyuCNRKOfJoa3A8+tX7Iv9fRZplECnhkXyV8JWWvE+cqThCBbn/CoZgkmaswnmx9JbbBawR+MzxNPTiLjpboAklDOuiUSoI1NeHaIyxEpgvQpkjrLrLzM+ymUBPNdPpwoDsKIp8BqD/5lbGtcmbh9vSr+bU9JdDCYW7l6XrvTuSgajfNi8ILFGzzdXtVKJVmyMkfb5safR43SxpEox5ApHJmJhhY/vNFRTGTky83VInHSwjCu9OrJ3Ssr2yCYy19jEtTlhqBgFPggYf/7nY5n8g/YCUseSa++3fyYpeWauAnME3l7kxvI6ljK4+1rr813YzjRfWr90qVUMmJrMm0xYMKNPo0Pbo1+4QD2SfupJtBvrgrqjbO6Di9GJwgPBzUzAUUxKxiwwaxkYKrOM+LjKhlH9CBagH0FLWqYHIBCt7T4jR9UZ
 ISu93iMM
 39R1fKruAVUQXjPZTN1fY2tbmHp6ABOiIL7rXKXF/YRPSwELhlshdlxcZkYNwAg8QhOaCccqnXONTemWCTkdSxeAl2e4PufzyGa75pQFGa9WdX77Xj709YV+mX7GWavikKqvf9GrjZpdm6lKx+jxs7apPtLLrMrq4fvauUKqf3Kl5LwB71hkGFZz0p6vg6GsHFg/c9cjdnX1jlEqVSF8fQOS9b4bRWW075o3a6tS8FRX9dBrEXJaGfxuQPO28NIT3qHhwKdygxMTLxYy72sD/TNSbR1mv/bNb2HPrzKb3KiQH6WXZ/Uu6wSlBotr37SJ+PqYcd7+qqKv9zHAbttwcvEjdnBPY1jbU+5jqN31KpubFQk+SqobB14+Vkvam3OIYmr3HY/cxluGfFCavoWCgLG63lpXNbiPBhtYyq7+PCoYDvpkzjIqu9BmCd6u9wnGMAmNSv1vI66vS9b9bHrQrp8Oy16O6xMS/Uc15Wx1DtZlezXhPKOiwURnw81UIsvZpGXe4mulKYrumoV8x7RF0MI8OK3Znqm1vcoj6ymGbhSwgKgbcof51Zc1LkumQZWOEApmR4ZzIOCm+mN4zowJyy/pfI5Yy97DUuZugExO54PpKIRpbrJBt5ueixYuC7pbnoMip0nWM5L1VJ9oIruPxP4WMIfeaxKbGtGNi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a kernel boots with a handover, kho_preserved_memory_reserve()
reserves each range of preserved memory in memblock, but it ignores
failures. If one happens, memory that a KHO user still expects to
restore can be released to the page allocator. This needs memblock to
fail to grow its reserved array, so it's unlikely. But if it does
happen, the result is bad enough to be worth handling.

Patch 2 makes the walk stop on such a failure, so that
kho_mem_retrieve() drops the handover and the boot carries on without
it. For that to be safe, reserve_mem_kho_revive() now reserves its own
region, and patch 1 stops kho_init() from releasing inherited bootmem
areas after a failed retrieval.

From a quick check I did with one of the reservations forced to fail,
the kernel logs the failure and boots without the handover. The
reserve_mem region stays reserved, and a later KHO kexec out of that
kernel works.

v2:

- Drop the handover and carry on instead of panicking, with
  reserve_mem_kho_revive() reserving its own region (Mike)
- Stop kho_init() from releasing inherited bootmem areas after a failed
  retrieval, as a separate patch (Mike)

v1: https://lore.kernel.org/r/avQUquBK6cO6tUUI@chrisdown.name

Chris Down (2):
  kho: skip bootmem setup in kho_init() if bootmem was inherited
  kho: drop the handover if preserved memory can't be reserved

 kernel/liveupdate/kho_core.c | 28 +++++++++++++++++++++++-----
 mm/memblock.c                |  8 ++++++++
 2 files changed, 31 insertions(+), 5 deletions(-)


base-commit: ec459d99ed222228b3d601818fd1e24822a450d6
-- 
2.56.1


