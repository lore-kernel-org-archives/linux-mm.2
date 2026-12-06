Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A352E606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 22:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=KRfwhXQd
Received: by kanga.kvack.org (Postfix)
	id BB02D6B05B8; Sun,  6 Dec 2026 17:36:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B60B86B05B9; Sun,  6 Dec 2026 17:36:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4F316B05BA; Sun,  6 Dec 2026 17:36:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8507B6B05B8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:36:19 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 08FAA1407A8
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:36:19 +0000 (UTC)
X-FDA: 85515018078.08.9096751
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf25.hostedemail.com (Postfix) with ESMTP id 15D72A0011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:36:16 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KRfwhXQd;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796596577;
	b=TnP7Mg3gDcLutf1xs3WcZl3+FoY0zaSuKl4x38dP8krXfnCamLXP0Ot32WN4sEzIRihjJk
	GbHxBEUIHYyURkKgRYoL3hvaJhtaxuBwcqj/NkmRfk5fIJ3HiWvdVVy+/sKtgGA+p6qCVg
	E5+R5AyoEDIlD1Tybl+vESOA4yn9wsU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796596577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
	b=NcQtDziExHw55/8ryWDiDDK4Wq3l8DEIMQjmPAxq/nlboEWRbmbeqIqKnPZw9pU8uQXT7e
	Eo0b4EOCvR6cxS9C+caGvRiADUj6t/Cu++I7s/2mWx8IwFQlBMHah+wST4Jh97a7M+lMT1
	rIZcnAfJ2U4NloRkgr6pjCJt+axeI1M=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=KRfwhXQd;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.174 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4fb5d96b3so35371677b3.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 14:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596576; x=1797201376; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
        b=KRfwhXQdbXOP2PCiWyv6gexzYFSnbibpgfxrWdlXHhA/g13eNxXQt9VCJvtSvDrIR5
         Z1ilMe0dSGs5+RJ3juyKnn9iNLoBtudhfaERgbL5HM5L9gBoqAsQFtlrQtoRtAbpLXs9
         W9k6j54OZGicY73yjzbQcb19TVDmX2kTnT77g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596576; x=1797201376;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VL2X69OTlF5svx2vq1qkJfkGOGCOleEbZUnfPlXzQpM=;
        b=el3lMEvo+5roM1AbPEvB9ekRB1WRaYBHIYKTnkkbQ6V59obhadzSxrrlSiBbOGeehY
         ZYlPmhyV/M9njdf1xeXXod1L0hTL4/9L3Z08XHrw1ZJESz3b1fdwjuaKRx25aM1OWKFd
         MZGGbE4IrucTOn9YcUWJNqngDmDcrNNmxypA3yxPRtR4xuWtLupD6P0eYSKL7flBW914
         XovQDHqe841Gh0hyTXZOQtpTmFdp/ksV87ny2xxTBkSybGTOVu83rKJIUkKs1uesiHgy
         Ueq/D77DT1bgY4qts+7xopKUEsV68s7r9QGVoy2dZslGTomAPgmzs7eFMNlU4/QoHLvl
         /+sw==
X-Forwarded-Encrypted: i=1; AL+hErGnl0vt8P21zWEi+rWvq48EiVftfSTvjQiDYDPigYKGEOgtyuQ1axUou9rfF6cVcwy/jS5q0BeUZg==@kvack.org
X-Gm-Message-State: AB4q+uHBKgpolZHMdZWfCggSsdfSUACHqR1wQSmwcXOPcZ+QcZwjyOTZ
	3J14HT0tpj7QyiuffJ19OHJUeMba2djTJnkX56se4H26OfTiLleUiTevmgVlXQ/Sv/8=
X-Gm-Gg: AZFdTZcSS2a4/f/0jd11WAmmMZLfSIRq4z3iecNm2kl/rw8Vzho6b71PgG1npG6xKbM
	M2uckxo+IS1dlJTYOQjwRv9w0uycWaxKKp0Rzs0Owb8l16SqwmUMmC2ULZFPQ7mAektBeTnHRoe
	aOt4K+LWPnG/xHVFza1yrDp/OFkEkJDoJfVbnWbIOUysiZg76/CEFkdPEuVbjD5k8cKM3d6mEIm
	drgpWz98dD8tYw+sXbgAFQ0gIdP5P4Krb5gE6NcusDIytZpoxlHNtQTd3FtURIsqwt/lWZjU/vT
	XBNEs+NbffcJRPXMOLxfApkbX5bhQRg94xhmC5TDItFZCFOsNzFdEmhOk24C5cHZePaHyzJXUpI
	om7Lc56iBj7aBUOuw/6D6dDoM47fOan2odY+AmpDVXqfxbACtsO227C1EM88BEWRigb8Zpg/5aJ
	NDlkLSOPi/WFyRG3aj2O7KlaPATFkKrT0yPoqSF0i7fKpZta3vTYOSFXhLaA1wliBdjYZmyDrT7
	5HX+nd14K7aAjQv5W3JFYPEyoTRuj0HWmck9thh5MxoNVTVneNlCJHltEi6kZLOVFUiwXWNOxlY
	vdBqVD/iRCBjvjwVx5yBJaV9wctK+JGvEfOIwtjCdTd/Ai+9CX9wuAJmOWbZW/4tY4EEI55ATJn
	reaOA5Ktf1qR2xQtNyZyPo/GPGhCpiushkP7zgcem4uOuH05gXulsFMPMdu9zoVY/m7t6pajaWM
	+HCFtlI1IrHx98KToBNr4jidCjLCgDc1NP+NrT9yA0YQKHV4uSwcQCuyzxXBVU2w6Xt0f0TqlD0
	qyB/xMJz4MealSW3YbiKvNS
X-Received: by 2002:a05:690c:6187:b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b660630945mr32931117b3.9.1796596576250;
        Sun, 06 Dec 2026 14:36:16 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d846besm38002947b3.25.2026.12.06.14.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:36:14 -0800 (PST)
Date: Sun, 06 Dec 2026 14:36:12 -0800
From: Chris Down <chris@chrisdown.name>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>, zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [PATCH v2 0/2] mm: memcg: fix memory.high allocator throttling
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
Message-ID: <axXjXH3LHF_gpCIW@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: x1ao45camk4ss7axieqi6dz1dfj3gw3r
X-Rspam-User:
X-Rspamd-Queue-Id: 15D72A0011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796596576-716105
X-HE-Meta: U2FsdGVkX1/JC+1LPAiBtMRm2GG+cP1U7tMClkGCziWbgvAUJ0lH9CUEIyFqncnxiOwq3slPIrLR08yWkmdEGY/8/OncYcUC5WoL11A/Jo2zJvdA24LkkjufPodIlI0eeLN4NkJqemIzOdepz7Vg3LgjCFJG6Eef7lDmf7kloa6UOvX4MPK0ruirYnEztGf2zNOfIOLBKD13bJrS4MZCUBN4lidP4MNhEeQ/YivRAMCIf8miF5kg7GluPbL4Hpih6rR+D6ykA8CqjFEzmjPwh78OlAPeOQhP87c6GalghElH2i7/d0cYE2cMlB2/kBHMPMr+ROfF/VfNppu05vMlovrCvG4hXjiU+lKROyv/5uQ7KJZPZQOn5febFeCic81q8r88GSQwk5RsX8/HbGQ/ZJlBz9KdYy1lxK5iRCXqCy26wxqteIDic2y9ppCsI64oEfNs0RvATN39Y/nZdW5nHijogpgXLn/h/IcSaLS1LuL0BkUs/CfXrXhmrOUIrDCBmZXdd+QUSlhjir1Nb8a/7XaSPJsgPNJM4bnKGm4DbARzPLWCww4dHrNvvzbrZBYh0Jggxf8t+XUFxv3HGpsNDCOLuetq7EucHBmWrMRs2hh03jjOJFPoMI8GS5/RBc6wl3LCEv0W6HfP+t/1vVWQSH6KdXH6ngtQtEAw1PQ9ngionoW1AkO8k6b6BuvJjoAghQGtbFKd4it+WuSW2FZku3Q2s4QsZYpIAOIS55ndF5Cf75mNUD2OWEl5HMfzWrCwHTgw/Lgp4Ai79OR1ADuNmKuildWGkotSGfqNzuBhNq/2ZeIXl0Ud8N3UFEb4dDzI91UQqJTw9RaetV4EYUG3VzWhJOmw3121JBpSwbzc2KEryVkVa5vAe95QS2FwPhdFyHaIAZq//HhwMhcu3BIfG0u/wfDFPQmqJypTooLbXi4KEK22qdy4ir4z6med3EDQbbgOYcyJ/RRN9CktEk9
 ofMbJuT3
 YJ27yyazzQFE9vndjWjF8+iOXgnwt7vrmlOI1+qr3I26GAMDrnZGuJJiyKXBlvmgNYaZlo2gfHatexXYq9SPglccsTfrE5LdCtBs2UGn1JRRYhJxzHyOXnqCWQhx2dPWe+LaMroTSofDVLt6H5bgCqqqsosv/vqwu+Rg/oER6IR2HICDZ1pU88X0JJTon0SB0Zsnzy17S66ZfhHSxooJuAepipT+2x0cqOBeBJZxkP2SpMrYoFpcL3jaZledPleFErVA/HU7Sueq5hFEBgJXFNCsF88ndqMBhmWyVKTNcKMFt6DrdzScB3Hpg0lBs5WAnwS1lzUuBM9uZjMbocGkdzLWRV/ex6kJjJJ3V2qHXPAILRA1CcJt9nFVEJhdEaNmfjtRZvb6sDu1a7X57f8M0ZHGPyokr7ajF79kakODNoCM6SNVk4zW5quJX0thxucDb+Tsg8rY2DiCZuA22Km3S9ssNkPdD+6dK0p20mhRza5OnFDdTo2VO579BPevN80BitPag98b0+tfFtHJA7dW0/41ZFTFNLl1AJtnWIL2jQ1kQ5WoTSZa14AqjSAcK+MCAxK02vnKncwy0KqaXTDmxgUIwRjEo0rKkp8sjMx4YsfyekqAyH5cTeNgzzDJAygO2pFHJGtJlb6ZJKKJyDqM3kZNQy6Bk7jBLHf9eawsHszA3X27yHEVe/MRdOg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hui,

Thanks for reworking this, v2 looks good to me.

Reviewed-by: Chris Down <chris@chrisdown.name>

