Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F92D606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrSUlXXF
Received: by kanga.kvack.org (Postfix)
	id 759BD6B05B0; Wed,  9 Dec 2026 02:49:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E3366B05B1; Wed,  9 Dec 2026 02:49:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 584EB6B05B2; Wed,  9 Dec 2026 02:49:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 24AD36B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:49:03 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A2993A0315
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:49:02 +0000 (UTC)
X-FDA: 85523668524.01.1647A84
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf18.hostedemail.com (Postfix) with ESMTP id C6D231C0009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:49:00 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XrSUlXXF;
	spf=pass (imf18.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796802540;
	b=j4Ebuzrm7zbdOhHOmGZn91K+xARVxxdb8N4vuldhdM+WiZ6OCk14LuRWfrX/f8+y9Yt5Wd
	+LmttRo6BlGSg/osXm/UfzzXdM/jt7a41R0CxU05y+WRfjn/krGXms6Fxq7yueXYNFJyyZ
	HfWCLd43EQk5DVYExCUaMsb7jf67LLw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796802540;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mkcD/jn98XpUemcHCoRzZay4eOy0eHbHBuYAw8mwi30=;
	b=ewgdToBVA6IstmOTw426IXX63VYzY/zQy73gYwCljDu6+1XCFAU5bFBkAsNNRAeNURQfut
	Sv/vv091oe94NQusAyR0PBtBeelT7R4jF/12SCrigsCicyPFgvwU749ybmnZo9AfvbdAEu
	akBLaA6BL808LpGbC5CEXbbxOLXcBzM=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XrSUlXXF;
	spf=pass (imf18.hostedemail.com: domain of thomas.andersson@gmail.com designates 209.85.221.52 as permitted sender) smtp.mailfrom=thomas.andersson@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso303640f8f.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 23:49:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802539; cv=none;
        d=google.com; s=arc-20260327;
        b=rQpW3K7sbNgQ0atrk/dNdspUpsOyu1xI+ppDLdHw+iMH6tw60YNwzd4abiIeQWZCzE
         5sZo9q4zPpuvoYK/0xnadpcMdi17lQTBilB0XDWrB/8zkhVN5YMXaGOc0qlZibZzv/Mh
         lVFtvaJvrSSL13mj5jEOrighIUdV15EunyzEfF8sivkLoA5m/xiqxrldPBfC4Jf0ldVO
         GRzkGwS8e2gb6vXY1NxV847YrALMVZviCzKDf5lEHI/ap2DDlleHGnFtpk/LmUAmtoo5
         dXQXB3TfCzIozWJH46w8nVRo2RZv2s21AcylP0qnmmzpopIFhz5tMq6YTzYg/ddm+XEl
         4fEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mkcD/jn98XpUemcHCoRzZay4eOy0eHbHBuYAw8mwi30=;
        fh=3OYjAq0QjslLtYeeezzHmfIJn/q4V4B7j/NOMgGTS6I=;
        b=BoKGGP41deYYfS5ggK+nkQQeiNWidYT5PJplpKygdQA+6M5/MV5hdAxhEIRRAq3aWD
         8ArC3xGwuQLxCewhjk75lrgut2zpIbkITE5zSZpRDI/7jGpTQ2pmjGMRLWfgG4inNHzx
         vDCU+PKL9fTgmlHkSYARBiifttOg0x+PsL/9Uda5rt+h4B8ndyYCujHFhiTxQrHrtfQh
         ThXA1puHK1cUWLXDxXKph3xZWAOCvuMEZUq0A87qR6day01NlByM8vnwPCl/TmtgTxF+
         Y67zbVPWKd6ifEvetWsiGWYQVN40h4lOpY+9PU9uUMDvbpHgg088S7cVGdgbJIy4rf+M
         U7Xg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802539; x=1797407339; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mkcD/jn98XpUemcHCoRzZay4eOy0eHbHBuYAw8mwi30=;
        b=XrSUlXXFt+k2/HecQSFmAdddNcgCivRWHjYFF6KHsxsiBET5KrDeOuZlQGHXqOsL+L
         4aZKGM04wI427PxLGlujbwR+B04y+VzlYAPYUlFK2zYrptiYM21jnaOV29y5f2Nf+GR8
         2LWWgGQu4IeKtklurJNeY+i+qyZ3Iv+mT/OHLDPvbDEASaicIVFAXQ12GJhM3+F589ZW
         sLJx79iMA7puAb6JCA9A37Uq40W6RR6tm1lATZC0IYZIBl7I7UD6hPaOex9h0G5IWU8d
         psxoR7gFqlMgxiul7n3i3hcLAAz6l89L+Hp5W0VVnsi2GCl+N9+dlbah6zaAKy/QLrxL
         wtlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802539; x=1797407339;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mkcD/jn98XpUemcHCoRzZay4eOy0eHbHBuYAw8mwi30=;
        b=tNXn9XAkcLB5yg5biwkeaYKhYlu6fMzBi7I0yrXa7ZaJVy67VY7hi7j0nTc/yDbbB7
         /el9GrC3Yn/HywwJeOY0kkEv21ikXQcCwj4YS+PykDXk10d55sPmM/DGfrO2IYTybo13
         G0+05pVDB5AR6t1uiXQk/CMeWikvshQdi+eAFvb1D3Ys5ycEPOTTYPI8rPS/duArB2lf
         0PuZl/uTED0sEN1P9v4OvPBgQh5pF/wntwmEenMtAoCW6ovvh0IbViBl6LW69LtDsTob
         Onpr+hKYghvz14n7wv2SA5GGd1Ol/ZmDLw2B8VAQMllSqcYxKsdZKl08Roe5Z7mpCXLi
         ESbg==
X-Gm-Message-State: APuU4Z9YKeBJVWdOEQsqkpgIHoT9R3badO1vpqHN7svUyBYxailtoaCG
	6d9HR4RDtfXK4OfaNR4rA0UUDdxGsjxdBjavFUcHcf3UXLJQth9u8u3vKGp9wQPIVRm/hDvjLo1
	AshOKvi67xKN7lyTQXVYy8waW4MnoJ/4=
X-Gm-Gg: AZFdTZcbUYc9AG9tO7Ye9lehhBRw21sX152LZ2LEEZEZuDcFu+ok4hRYqP6RWXDdNcw
	pr076WYnUwREbuZVX5duXGhA9uhpfkCS6gtIPHws5M+P8GCd+217TxxYLIgLIlgK3Ahj1OhfdT5
	0UrH0DEOoecIETUmk254/7bQZNnyeJTpkyiXwbVoA+sjN1dxy/i/nBdl9jzwoBNtSJxLbeds39u
	aocT4GE0wCh5YORh9CEUEkeGXAxAoGio0GGMXLFqPgy29UcE6aL+kxxqkxt0rOU+QHxVCrXZYEg
	Gl1OqtkiffOQGZRuPcY47ftAdQOYsDhTofVooSlHXHlR11Fm9bs5m7YZFWkU2BE4Xcq3Er9XbQv
	C7GURKTg/zeOFTyOuDlQiO/GkTSSo2+Ij5+yley8jNkBnY2jEiVwFqqGOmHWli21qLiK8+S7AvR
	sCQzKWu5rWLJEiUUJ4gHhvmHVUzl1STCOVpCcwfoIqU9RKXRUxdmYxkN1R0mn0TUvEFFBbtPLfz
	AMPdS0XHXCq1Wy4HjICXoSI2EdUSLsNFInsWulnP8M2DWcjKAlD/KJIEppG8wWY3z1wnVxiQOsl
	lNcI9Mtd/nZg4pKghv5rnmKERaZ3pzOhVs9vQETxISJeubUDmM5RUQ==
X-Received: by 2002:a05:600c:3b86:b0:4a3:5a98:c279 with SMTP id
 5b1f17b1804b1-4bc0ed408abmr40289385e9.8.1796802538829; Tue, 08 Dec 2026
 23:48:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAD56fSa87xY6E7edYkSMjLh8Z_5Y-PYpjapjNTGyp8cfTecPNg@mail.gmail.com>
 <CAGsJ_4zQ81jsZwAjZWNrv1rCwusK5f+qrUZ1PM8Po_9HDHO9EQ@mail.gmail.com>
 <CAD56fSYSj6L-hWuDFBP4S7qzUu0W7TBJbZaLYiCpvWRnX+km4g@mail.gmail.com> <CAGsJ_4zNrHeAgjMwhNtt9t4J0M8W08CD79ui6AG94-sPq179PA@mail.gmail.com>
In-Reply-To: <CAGsJ_4zNrHeAgjMwhNtt9t4J0M8W08CD79ui6AG94-sPq179PA@mail.gmail.com>
From: Thomas Andersson <thomas.andersson@gmail.com>
Date: Wed, 9 Dec 2026 08:48:41 +0100
X-Gm-Features: Aa3M54pr5j9E8AclbDgjtV1PoORvc-x8rXx5Fmu7uxBG72R3RnMRUue45CI-h7k
Message-ID: <CAD56fSYQnoDDnp+8f9mjFGB5hPOh1qHBJ2DZkWJYEbOzR044Fw@mail.gmail.com>
Subject: Re: [REPORT] 7.3: kswapd marks the node hopeless within ~1 s under
 MGLRU with ~45 GB of inactive file cache; classic LRU does not
To: Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: d5sx84bnmgahiwuyrhrkr17uoujakpje
X-Rspam-User:
X-Rspamd-Queue-Id: C6D231C0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796802540-865153
X-HE-Meta: U2FsdGVkX18iAzsfQzTCPHsqdBAH7BwCSsndIuTrXmb1YQsxvJfYBhpqiJFfnEoM/CKMsrjsSprKo6YT5UdhAY/yj9v7Ex1hIr/R0UkBaUdFTdr1Q3y1jo0lyAGqM+TKJavH2t8PCcuAxAjnMin0u6iBmZkdlrsonbE88BSGx0zWwjWUGrfuotO9J1gxSPC12OOVAejcaz+byzo+OdHxyHQTVsdU+th5n8XzwdZAYCBekXXxnHRLHnm435i1dh6QNQ6XLKZvbhstGTtsf+FbxNxMHAppTe8eND9yuXFzyCSHnBY/dFt/fmkMjuX4F73YpMmnsifv3IpgHgiRNA0XxreNBQFQl9meqNnEqIWCOep3RQ8NmcG8p47SZzvXH3FUGTXpWYdmoA+5EBRWquaR2iCmO7MOahTzBrE+ZUal14jY/NNhuKmlwAoXcuM0ZaT1+XV0GCOSCDx8/SinccrM9q6RwlWBWawAaNdZpXo9s96C51uYP/y6q0EyzzzCy6MCbd2jnyweDwRdH/ScobJK7sajwDodaSFQCOLXAckNkJsA5O/IEE37I+uwrk27HZ7LmtbqyQC76WwWjtzULIlmV8Hxi30ND84BAeGWGhuhW+dbLHdNKmMdd0Gu5ANGFzI6ga0d69dDVr7xs0d0Ye+hhu7vMAO2VMiYqvFLZCa1CyKPHifSfpNoHK1om1M/Iv/QRlueaeU5vwxP0DRNfU/oAu4p2quz4wTONJL5njiMZBHTo4XEaeNgj73T2n+AFL5AaJyoRZRbLku7jGDLaVeaaEQZc58jfxYEZeKlSC2ezeWsrNOE+wBrQ6MA/3MYonc/x0sl3KP7w6hwVZzGZ0brGRs5z3Boe5eLGXq08aCFm6TblJ20fM65UXu6+IlAJUeEcLJdJryRkcelTxIiPjHsG5kjgoyWZadmeUX3hnzZcPAXzg7D9VlYqKf1nr6CdeW9sxRoGdYKTY1vyHXLArU
 EGZhMttR
 JdfRuDTD1TfDIWGKMH5lek60nuhnCGANI9i0VeV/lHfZ+tl8Zp6FLOF7E4fP6AmlBUhsKbnYQ7fo1kRIQp5EZCfNtLWNzFJoWGU4jEQzrFPm/EEIfyC+1s6xl3RTBwg9KQXQg4ub6o3EDNPhl4wUdzB7J7AujLQpvQbJ/CDMzBziUcFSmDR89u5oVrVkSI3t3//3UytrEAhb8CbQQa5Bkx/PoC9vnqq+cwNDsMNWDlwH9SA29UWlXu+tXm2SsFmCRqCUTVM5jnWFHNm7O8NpHIHrtQsML8sF+gxSh0X3YzrpTTW9sgRplTQhUsYLSwIZks0h5L/4T0jAGaPyzWJH+imGK6PN0OL8iZIkYePefcgcjJ8m7nDGdSeJnO4Q0637YZgEZzBB/YDwjRdYEeFdGxZPSTRSaE6C0mLyYL84ZT9STFdtw0foxJ+fwqP+znfpBfynjnBmeTO0IGQJU7jds/9YSQrmtzcyoKiOHQg0qet6EQul+ij3CVzyJDuEqvLqW1e/hfet4K4Uu07tTWq7j/dctHuRmWWnOLdF9nekzA5/Xh4F4HQ92F1Tnab/JLTKr9hBFGqu0AZUUwARIAzQz+RpdXMfOxtb55nJwWICZMNAGg36GSJJMq7C2bxITwzeROnaxAGOizRZbPviglT5+Ft6tYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry,

Thanks for the detailed answer, and for the pointers to Harry's and
T.J.'s patches.

> In any case, you'll need commit 9436a736a148 if a parent memcg
> goes offline after its child.

Understood. That is our pattern all day, so we will wait until 7.3.y
carries 9436a736a148, and Harry's fix if it goes to stable. Then we
will do a single traced run with MGLRU back on. Until then the machine
stays on classic LRU, which has been stable since we switched.

For that run we will add what you asked for:
- the tracepoints in scan_folios() and its return value;
- which memcg shrink_many() is processing when kswapd gives up;
- nr_pages for each generation per memcg, to catch an accounting
mismatch that leaves nr_to_scan at 0.

On offlined zones: no memory blocks are offline here, and memory
hotplug is not in use. The last week of kernel logs, with MGLRU
disabled, shows no lru_gen_exit_memcg warnings.

I'll report back on this thread with the results.

Thanks,
Thomas

