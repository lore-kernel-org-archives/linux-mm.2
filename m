Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CC77606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZG0DqKGU
Received: by kanga.kvack.org (Postfix)
	id 6512C6B05BE; Tue,  1 Dec 2026 13:39:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 601B26B0676; Tue,  1 Dec 2026 13:39:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F0406B0640; Tue,  1 Dec 2026 13:39:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 237326B0676
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:39:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B9D27140F81
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:39:34 +0000 (UTC)
X-FDA: 85496277468.19.64DD31F
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	by imf31.hostedemail.com (Postfix) with ESMTP id ECEB220007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:39:32 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZG0DqKGU;
	spf=pass (imf31.hostedemail.com: domain of onyskoartur@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=onyskoartur@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796150373;
	b=MH+LmlAvwHGblux0dfMh4l4MUAzlcFp0x8niv/pD6tgKi8PnUvdjBygE2t916LdbVqu8jk
	Ku4xntgyVd/X2O+9Ihv16Xs69eng+Tqwhl4yrueSpEkZaU+kSBWxLQ0V1G7DvBbnjoKjTD
	A9/PGFwQ33+Avrhdwuwz/iFgGkUXfcs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796150373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=KjsJlDFSyWj7p2xNH1MoLALGp1T0evptT7MaTmO0a2A=;
	b=xUDT1aBApSvL9QQ9gyPTAexAEya1+T0ZSmOSUeZP//b043WNFCgLm5MnrqaMfhg6s54ZHN
	iRo2KgC2zw8pgmJq4Cll5sEYRRCD3tZDljXm4ioipzPRqp/JTZUiQE+BHSnhFFBZWWR7aC
	KiH2lABo1q6HR4+944pGI9CxEI2Rqe8=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ZG0DqKGU;
	spf=pass (imf31.hostedemail.com: domain of onyskoartur@gmail.com designates 209.85.210.180 as permitted sender) smtp.mailfrom=onyskoartur@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a594d313a3so7910850b3a.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:39:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150371; cv=none;
        d=google.com; s=arc-20260327;
        b=EtakgR6X12ColEiGQym8k5VhoL8R3ZmCyd10rTjthuz9qwQvTwwfRRIbo7RLwsY0Wa
         ita4I+MaySihAlcCBj40+KisK7oob4SKUoG/iK6NjrLgB5lSyNyTSa1AmbG8ZpmBptYC
         ie3//KUOme7M28Y+wr9G9B56WUZhgbYt4OOZzeO3zcSoPDXFXMgQkTSFiQgqQw7WWLqs
         WB/wSlUvge0JpM0COTgBHn4C9Q9YxoXbwjpKf8/lvYQmNKNvI2H3UG8liXTul0VJ5ysA
         +rbJWEC3EhoeYItgSb0KeNbgfcO4ScS5LPrdoWyMwXaSZav+cPd2DbJ6pO5qM5cCSnks
         nA5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KjsJlDFSyWj7p2xNH1MoLALGp1T0evptT7MaTmO0a2A=;
        fh=+18Nz5PzWL+QRyTRP0yrZtLYNamDXHmiEV2fhYW0yrc=;
        b=HXTRSEEKFviZ5M4BdgJvHDDoSS2iAlVPeR2WGrOZUPCZn+jbU9zXDImp3qbfGZpO0K
         YnHUze3OVftxlE9GIBr3U836W42ZDm/iyMqvr27Dx2Iq52rMQDmTU7bI8fcwp4M1Mpve
         BUPyuYrH4cdbERPGczLKYxM/Y85juPYXMdvU7E3XTwqODPZumMyUt18AoZqUMAb3EXpE
         AdGvTM0IiSiAb136A/pB5tEZBNCwCbRVwrh/ehPDQ5l2R1m9JEkbWwhFJDTnLtLOZlwH
         37kBcyGMaFJGLQlnuOvb0m4DJAvWq7c+0n9NMCR2wtBntZJJ1EePSXbPJnXjc88ro5Si
         6bfw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150371; x=1796755171; darn=kvack.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KjsJlDFSyWj7p2xNH1MoLALGp1T0evptT7MaTmO0a2A=;
        b=ZG0DqKGUBUcRho/QSG7KDHvd3WCAU/7LiS1UbFzFrhK98KKpClLbObDfesr7viR0wr
         8juk3GEufgCa57HrT4PUxijIrtXQPO5pYfH7eQgTOdXlpWLzSg90XhtKsuab9yggdWnN
         VMxWpav7K7/0+3q5DGwY9nYjgMlsZNcUfRj8PKzqy0PF007lIbPSpUJCaf0vmjYkGJzG
         qG49BfCCEVhNQ8/8dmzWkjFQXPbpn/JGlig9Vn9OTkTcj4Uczh7ky1V+EuYfFmlRljvu
         SRU2qXl7BUj5+Nx0oaKl2uaWmNNGukoGSAzU6JwgonbI8OEm3xtKHcI3Uvd2cxBrqhNO
         WFqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150371; x=1796755171;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjsJlDFSyWj7p2xNH1MoLALGp1T0evptT7MaTmO0a2A=;
        b=g4IbshqkOVGNmJnUJwr8QEouGMqgH6SUZDIaPHBAKYWpH6UIB/67QV1XdKgIHZvrWg
         FwwK5IguhkWBxLdu05r8QQKJdPB4jM1H4AQCfbK4MPKUeEpKn+onZuJSsFdSo7n7r//a
         PfJkBD9ATajhLLWrCtY+Pk8eNAt3ZrUJlYSdUa0UpJE7qyANbDEHSXYn9QTZFIRhydg0
         mLDzQ/dEx3o0+CvLxxSI5P+7l3NdNWfzwKL+hXN59UTSscxTmEA9BNCZ6h/+tnqHUVAJ
         55+Oi86IVU74+s339W0TEGcC9VeqWG4jfsevtD5igk70T34qUtqPMQQuLPDKUkOiOYYn
         Moyg==
X-Gm-Message-State: APuU4Z/q4HZGy4Pkf8ciqxu6JQ3jC0RWHdc4mud5lhriC7UZOWLE2Dzn
	XemrMxY/nk9TGlLdreqIOObpi4QGo0KHYzlH0oMJZJoPApneEh0k3xe5xMwOAuOTKBkSVxhDjMC
	P9p0kwbB4Nl0ITEFmgOhuSqfYYb4EiLOgWg==
X-Gm-Gg: AZFdTZdAhZog8Yn67Q//DpoS3Y91qEiWh4VpF9ozJa+rhzYipQGTscwLj57VekM8Y9S
	n8kSLfXj25coaobnMl8X/Cv/qD0ftf5OgLJ7xcyY8yBnl9Wj32uJE0xfpC/S3yLnAKiBnrvgNw+
	04P/Q8nbB+V6TnPFGzh4Rx7H2nfiOYMqf390CzEYCATeeW8l9xMZBSJ0P7W6XRbHaVUZKDf/r+g
	/Tp1/kcnBsqM/yy0M2ZCd2ESoUVWenVap76skt+VbgSd/UZFGvdj51ByovNeZl0IgI4OR83roKS
	oQ7GYvnPqC7aESOdNVCP5Y55xasfM9gmmPDtJ0C+RNmGpBi7nYGDiTIz84ZZnNjrMplfBYxyXts
	+2ZHvYLKyu5dKCyOKUPA48xioprTbcQS1ae8=
X-Received: by 2002:a05:6a00:b48:b0:89f:ed19:f093 with SMTP id
 d2e1a72fcca58-8c87c864e92mr37962525b3a.34.1796150371356; Tue, 01 Dec 2026
 10:39:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 13:39:30 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Artur Onysko <onyskoartur@gmail.com>
Date: Tue, 1 Dec 2026 13:39:30 -0500
X-Gm-Features: Aa3M54o4DHZa7rUpYsR9tjbWNR9VG5JX3mb_WNNWRB0-63EXBcQ_Ma2pJF66aWQ
Message-ID: <CACarHMttKkUO8E0Gf=Dk6-hpE4RdLm7yXS38Yj46nbgoxokwkQ@mail.gmail.com>
Subject: [RFC] cgroup v2: document convergence checks for nonblocking
 memory.high updates
To: linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: ECEB220007
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: o4ccr1nwrsbhwz6e1ni8wycrmdrndsos
X-HE-Tag: 1796150372-327580
X-HE-Meta: U2FsdGVkX1/rQjplH0SHS4AXTxEYkrf6UCsdfsr+fkR/9AN1shuH4oyVBwlL+2202sGVAI9kazlab0qJU4mH7IZZ0VCQT9eJmavVChiYBiJxOtyMf0Lz6X7CG0XLa/SPbtP6jyYnwl83IL/QwsbRSP7MuFOUW9ov0uRMGKe0ZiJvJglTqTh+hjNe5uN36XVhcV84oSXBE6x5i049S9PrjOOgk/zAE5QCXbNOhE7aRmVlEVS1Y9qh8p92gAH7rYDehB7fMfrtkVxxIN1EKoMz0RKhF/K2CJ8EPLEr8CHfOWlISUS+z8qHR5fFfZ5FvzFjC602TXqhJk2+wpuL5vpHlX/jK5eHEYnYYo0aTJpYclnX6K/izdwh/FfBBxI8F8RlMpuw8jmnZi0zCAOKUb0SRUD2GpwVjzK2Pa5kjUyW+lO8dFJ0zniGEIaOujw5BKk96FS2QZnHkZbeX1Hp+iwBhgxnpRuU31ySgakF0hiX3S4Nw96Rjw11Q5mkt8qxuBZ7ZE1T5O/Pdm873jhBXmHW+D/qtCSCWUxFaVmuM1MlnUGQ1zin1IbjWGySwtrkHCfStVaPXtFGuxk6IpxcU2CI+hsonMWrdIXWoL83T46PQeS54pYYRopz+6s8JbzJjrC2mE5L8jLJ1wopVoKgRTU29WnRI3nrETojUcWHYHyBOWtLDWtLKnwdhqvKgyq5fq7hzpeTUBTaVdVaihmXQmfjZIufvqCPazVq5cs9p2va0W6+F+ru6wWwfZGOOVSsj3ecfCzqtXzL3Ba/KZIORhfGzvBhfeUD51Vx/E/Ohy0VmkTFoqlOtSMbII53SU7pGAEzqrjihfk5gQsbywzsTk0O3yEOkNbQ1XOS/Ps+QClvWD+xJ3LOGDCR7MRHoyn9OGee+nRAdkLbeq/pRStGimazHAR7K+u+oQ5TUYEhYvXy0biuvWbdsGkMuB9vuTo3RR418fHosec36IuP4cfJTZd
 pWIau06m
 ZD9GJzr/5Ig82p7UjkjeZ2kETissQvBot5g1Ydnj/IRGFmztYPXDLI2ap5R4lBC2NLHEvhwEKtF4lPbyYHrwv1XadUZJyRyzgqyc6wJ/Sh8Yp7+vESJRxA8QkZmduMJqAICvDM4tXrMtDlg86lwSh5Cc7L+iFx4x3d0X4KfBTz7y0T4FQgFTvR/ymIjI2+62iWbqoLsoYPTKXqNlTh+2GXjO8nQ10093BrsLYu4ADt5R/85aerdUyfdA9uEtOtJFYt3A44Cthj+Foj8n7wt1be9X9jGTLR4rBBLKiQvIGucz811ppYFAB+ahJnJ0lQB6exWWq1easAqoBer8hcf0vCRPygOYU0lvzsE0KwrQBMQHqxVIRo/D+nKeLJyppV8S4UFxW4DbQIZXAE3GQfCjZkHWdny1JysE6KbMqTXwzzXI9iUeO8nJbolU3Q3hr1pp8M51ZJNKYBhMpPHrfIF+KEufVKZG0JYYCWDk9OxScphU2DuGDG54illNmxxxwKrIYLPS4lTrXfh/T3CQl6ibOe5RvAp/le+1sGDvuMLnh/FRVNtZSC0N0wCu6u5oEX/cWlXb2/e23dDiGfgJJoWLA9h2lSxC3ksT1YIWXTPHO0ReiysKGlenwYsQhbWnyCfZ/rTyp82Xz1OwuRdW0QR4gBZL0SYexcakm7GrxWj62rNy7i/9VkzIgEKkG6JiaK4NmUTZxjNKWLBrzmDtxCoo1PBbLQH8JPRHAswRENBfQLM5xxAPxs4uhaah1g5k9WnnHRLaggXJ19Dn5UpDVsbf05iXZvkCyq34uW/BM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

A controller can write a lower memory.high with O_NONBLOCK and continue as soon
as the write succeeds. At 693c2e04e, memory_high_write() installs the
threshold and skips the writer-side reclaim loop on that path. The limit
and the measured current usage can therefore disagree for an unbounded interval.

Would a short operator example under memory.high be useful? It would separate
the write acknowledgement, the later observation of memory.current at or below
the target, and a timed-out convergence attempt. It would also show where
memory.events:high and memory.pressure help explain reclaim and stalls. That
example could preserve the current ABI.

https://github.com/torvalds/linux/blob/693c2e04e3f1d4c59af236e1211b7b8cb165a790/mm/memcontrol.c#L4969-L5018
https://docs.kernel.org/admin-guide/cgroup-v2.html#memory-interface-files

Evidence is source review at the linked revision. Runtime timing needs a
delegated cgroup test with a working set that mostly reuses existing pages.
Source review and this RFC draft were assisted by Codex.

Thanks,
Artur Onysko

