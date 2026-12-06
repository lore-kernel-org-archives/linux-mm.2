Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E531606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=fod6aiZJ
Received: by kanga.kvack.org (Postfix)
	id BD6096B05B1; Sun,  6 Dec 2026 10:40:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B86BF6B05B5; Sun,  6 Dec 2026 10:40:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A9D8A6B05B6; Sun,  6 Dec 2026 10:40:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8A0476B05B5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:40:37 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 38A9F1C4110
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:40:37 +0000 (UTC)
X-FDA: 85513970514.14.9B4043C
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5069140003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:40:35 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=fod6aiZJ;
	spf=pass (imf01.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.171 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796571635;
	b=zG7uyDiqGGHqwOuM/uv//lDI3bZnKWsBDCHS2Q5BuCDxyAfgwQCqehQQZDXS3Zp2ubIWan
	nNwrMKjibdr5SimBmx9DPBV1XTTm0q5druT1j8bMosFjkZdZ1KDE3wjbCxRymYp+hKS94L
	l27Fi9qhEyNngdZP5hGfNOZCJZ1kl7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796571635;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
	b=o8N6Hiiron01bVblTVMlL1M9OP9sD+zm7ICHt2EyMCB/ycJdCu+5P00sdja5LJHcoeMkgH
	vnFkctV0hqrCGsfu3NYngYhZ8jUgxuulTrWbn1sWwhyppcPv6Qd404lO4yvFMRo86JMCkU
	TnojrN4kc+VL9EIH5N9fcb0TE3XXzqc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=fod6aiZJ;
	spf=pass (imf01.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.171 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e2ec4b42so12419567b3.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 07:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571634; x=1797176434; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
        b=fod6aiZJ+wypmJ7gf+ZuyTacbUHi34g69CR0mmQsqm6UWVD/ooA/tYD1BWfN2KQOdf
         S366m1O5ewAz8KePjVYe6BWAj9QsyQYuM+Ue3fSjGi5hOQF49GUVf8/huDe/kPYr6tGh
         UQwZsldp7nZyLjrMiRsv8TxlvvJmfrrslDMMaSGX5abns7CM6AmYHiz8qwEsnhWvctRh
         RAdgCPr7zTBo6gxpsERCOUc1746rCMokkSWTEZqIk2W/CHLI8B39kCkkF1/xkKTrAzrf
         hZ8ZttfoqtstcW8TYYxFJqDfxShqcahy7Nkk4JqkP5DdZU3bShmfr6kspZbFpiY49gTO
         ibTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571634; x=1797176434;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iP8TadhpdJf190gtinJBfENDccGYBlyL/KVEiP/VtQY=;
        b=WXrrA+OdEPWFG6RszCJvdpPYltoVz9XLvs+0AEZCRO5waGdkk3HJCcW5YKdAOz2rkk
         M/sHDFkOXM78DXmZu6sol3003QA2CguJWMuffGFTTw9KXC+Ks8DdRSYHSP68JazdjbXM
         Pz+7G8YvAK/zOD8NtneEqW0xyn5pa+RIApTXhbfWQTopy2uXejrL0qzdM/1TUSLSISW0
         KRN6MK7Y7zB7qQTpNnHlXTS4tcp/UCh+XHhGTRX/FMX2p3y0e3MkQ3lWASe3Qxt8gCRI
         kXzwMi/rAkn1digqqVoy/wv5Pwu5yenPsyWLvHrJnVN0iY+O7neadRupy11kA0r6aC+k
         U9ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEvs1+eVj3AHR7NnozIU6YeH7V7azFZiHglHXWWz9a9DY5Sne2+iuuLhNNUTqc21oh0euEqeL2Ewg==@kvack.org
X-Gm-Message-State: AB4q+uGjwrgzcA87lQybUUxKMrCBhsE31WcweMf7aqsRH0nOOgbYilJq
	pKy6wrIEQBzRxdFYVmqstOVJOzYR2lTLNdrOaDdXbAgUX9a8l5v2xFWjkf36QDCoRtU=
X-Gm-Gg: AZFdTZdHd/FlmJRCEXagLMGzhWi4YDUaB/Siw5WCbI11f9EuQFmkSBEMv6saX3UhPgX
	TKV5yPJKDdcWRiJmMEu+BVZKKwG4rIZZeYx6zQwqns1ooig4RrrBtkz8/pJ1Im+FQREhQb+nyGq
	nTFAziZ4mlfSWCyak0n5uspdTxUI4Exl1Uxpq5xqbqDJnBsMRCQyIGkIlBIWEKJQS4NbM7m3oxS
	02Idebh+AcMC14zDE4rP+WYGkq7kkJmRWKHmNqJQThycLI2y/VcxN4BnvT0Y4KPeux3c8UFXe1O
	bJ9FHG9pdTe208wo7Yhk4QsHFoIHpaRjZzzQf0RTU5Nzk3IIPcZubAFG1CTzWzhYbedFl0YIgHL
	rw8grHfqbstts11vpLvb4nlnbuzBO40yz0355z5ZcrnhANzpJPs5bSMFnEMBMx9MJS4tUtvbYop
	Xppvs//JoBXgaDa5Hxsmj5wwNvSwzIRzNJNQxK3lLyQnAvUiJ1c3c26Bb5TgsbDVesczxsej6b9
	SoK+s/lMs8jqA8Ee1qZulGfLE7E2/EEe1xz7ePPe4/3s/UhHXSGRC5d4e/PkVwF3TBb/SKTQ8U7
	26t5L8uBbO8G9lw+pQkbZyxfkw==
X-Received: by 2002:a05:690c:650e:b0:8b4:d6ad:563e with SMTP id 00721157ae682-8b660d963dfmr36823357b3.52.1796571634299;
        Sun, 06 Dec 2026 07:40:34 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3desm34121597b3.23.2026.12.06.07.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:40:33 -0800 (PST)
Date: Sun, 6 Dec 2026 10:40:32 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
Message-ID: <axWB8KvF1Ym1Mp5_@cmpxchg.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5069140003
X-Stat-Signature: b1qd1snq6nfwx6r9nxsqrf74gzbadx34
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796571635-400251
X-HE-Meta: U2FsdGVkX19Gq27Hj077SJkToAw/qQcmby3oO3zkR1upt00vFUw7RVM0MF25Ht0dcqX2khWtBRm3iQtca2cjeKml/2Isi0ejuIpPOvatJrJD+wtcMshkCmnnmKt3iBmVGmYjQdZ17eHoFf46JtMobaj0EP1dAj10M9fYuoSxdlwFsqovLws60Cl+/4JlshrbCM59z1baQk9EPF9oE+HYmEG+lOr6Vq827SX2y8KgiJya3UuRcCUkurLV8B+sFacWSM8mqziTi+N7poIAoab8U15D1aK6+UstYj7Ya2bRU7Ei0NKfn8rB0Bhk6zGtesEiHIlth+/BemPTRDzjGQPICV6ni/RmsM+WF8eOHMBaNlZLvevbS7P4bAZLQ0dpl2VU+jWb1peCKxlrVdGY+pA2if5SP4eM2SDSCxPtPZ6uTcATczYo8FubC9bl2pcmtIt5rZCp6X8YQVAB4PNlMs3Ei4ZfNICiWgFKGS2zkOHtGPtWkBHQmPk3OcaUrDGkpVE7BLQW7p5mf2dz/18gWBDktxp29SHQqidaBnL5yVyXKLPDi8MnMrRi5gMahduVUKr2hHqTf8uKRfNFnQWEef4eJ9ZcKksg+HS4j6l7l3kvDpb+xJU+OPVb7HC7+t7/G/w+LVirKVbqfCFUbAHP4sh6YgyVDHqt1xj+Dw2gbWJF/HF0idSLgi40x+h+WJsWs0uTPl1zu8BRl4GTiLUFRWA1OmibduwfdI3ZK7TBAZLQVmBojzs4U/JX8LHu2t4wAQsiKcJHgOLyS/Zb04vrsfAYarAyDiLghhnBq2VKb1LPMiEBFTuCx4jEz7aghTYBxDfepP22mR6zyTdQLmvFZ6GHPYRGlU23pg7uP8der84NtcgWYt5xYjpNTX40wBHJlqLTf0SRenp9cngNt6jx/42oXadzYPrIgQr4hq86/LhutxOjLOy+vbL2elnPsliTQ0rLmwdHlXW+FSZZP+9FVi9
 GAiXVXnd
 FKh+eYZNVkC96Ru6+zpk/bh4c0ljOhAKj/IAreg+Cp2Yon4PIR/NTPjEsEGfWq0+MXXP4tVS2emKfTTkMMvzvsWea+kB+duEMcLckk4/v2DlInHfLkCe91SWl8hiHhVyt6cYWl2rE3Db+Sx7yhv/FcB2FLD9XH8/pUnPzKkw0eVNixHDMV4zyYtEliobnIcAZCCKr0qSP9KWFaZOh4XD9pxDiy9MJ7L5kRGH8SxfJ5ZyQQWEuhiaRMajsTuTgIfhSiJW2qDSvS9Pa9GtRQzDfPhIEfeXqJxxyzBUVU4HxMvGmC7hXqzHxe0fW/ekdFW9JazEtpMcUGW+mgfWA0GMga0YCJUztPzpWq20fS1QCTLmqvZq4Z4CKZ2JhNo6vd0L6sve5i5ojigESEL81e3yuEtJT/MblV9zm9iCAofWctjw/qKbooasACIIMLuAE18+1mw1yh/MWjgf5gFvNksCDWqJiDnBH8Ca9JebyaWqJwmX528EXioGAqrg2aAnfW4qwdf+RgY9/JbLDwiYiO9fpSVnoouoLl7nhnTnbmgQV3vy6LeW6nAuJeiA4gsYRyA9O0up0NITCWaA6VmptodNAq5AoNmjr0k+r7AixWd9CXStx4yvIgCEI20oEOnj0iXeBWvcaKoayIju4s6mkcfJWrLJ0r1he5eSspUnHWjGTjf2++nn46ONb/fCNuO0xiRBB+KLRhjc4qT60xzQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 04:04:19PM +0000, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Johannes Weiner <hannes@cmpxchg.org>

