Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7296E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BQFmFuLX
Received: by kanga.kvack.org (Postfix)
	id 51D1E6B05B4; Wed, 30 Dec 2026 03:48:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F55A6B05B7; Wed, 30 Dec 2026 03:48:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E3D56B05B8; Wed, 30 Dec 2026 03:48:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1044B6B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:48:05 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 46264140AEE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:48:05 +0000 (UTC)
X-FDA: 85600022130.15.C98E594
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf09.hostedemail.com (Postfix) with ESMTP id 2E862140010
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:48:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=BQFmFuLX;
	spf=pass (imf09.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798620483;
	b=h92nHi1R8ZaBvjdn54u/lfSUjMmbWiqFPXgwsbTcnm/TtuRxJmFz6uw6MEv9se9eJSlMWH
	nC/fc1Ue5tUX9pyB2K2I4OxfYUHfkpKuTDxClGUfZdjtWjdPxvSii4kuW9eFrYEWgSI9dk
	WXcNQ6hvla2oIZ9sc1VDO44NW0y7Tms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798620483;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
	b=XmLmvGXMaLaUQIq9dV5F6TqNHxBGDvEua1MYqY7deWjwyaR5S0DJw4whF4GLSLJA90Hlu8
	Lt1GBIAgaRhvh9sqik1uyh7oV00yzxeFfOCutduQigcIhnVbb9kyIErHOeADkKIcuMm+wc
	FbJpgMiLVFU7FiNdHR3zJafnCal4uDE=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=BQFmFuLX;
	spf=pass (imf09.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2265086f8f.1
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798620481; x=1799225281; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
        b=BQFmFuLXFCisWA2O0RbockNlPAw9JPrETPv9scYahuuu8YkRx/f/2dPoW+3RRyHjr3
         d1oCQBCMkrhDhU3alB9crQKneh89sCHMc9zbr+tKh7KNV9ciNvz7eTwSTzJ3f2eQdDfR
         /QPP4Cbzu8+1RG8oyGaEhhzF42c322Y16uwLoZQlTsgnX+Doh/y8XanceU9KDNxAasnp
         g+GvXvsxuTeduZ8DuHxYRjdwMXSH/M0b4O9UUsL6eIsfJSCYk+lYm6Nl2bqJhIEUXTKG
         JmyNChzbKz6tYmTwOiAkkeGDRT7868I48GPcB8/mpd+UA1XqcCtja2yomo/13wlZh/0v
         PxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620481; x=1799225281;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ka5e5Sqs3lWLcNN6Ib67+uCiLbMGPZjAzLur+60MNhc=;
        b=isVXNky10UW9cBS+p+D9Lu6RjK0gQvs+QB5faPLyM6FaoYBb+2Kd7V6/5xWULbHh1M
         TDp1xDX9aOk/ALhQ+Ljs22PheO0fXXJKrfoaRlR9ESjHysL4hTACyRpVgbxrCrnO51VN
         HKL8qLLOJ0RJt0oLS+9BXtp3BL2RbQoNX52/0oQlYA9PfdEX7pXnkfDkiAH0nbHs8kvx
         QllDbn4a+RFoSkTa+jO/s7VxR+xNGIBen+ru8VDo1CMKuDX5FrPpAwhyr+Y9sg0EzMTj
         2CF1L4VGrwJunxBLw3LACVk8lMPfFHhwAuWfdV+NznI7aP/b5ghoO4xZI7Dyaq5lMG3N
         gdZA==
X-Gm-Message-State: AB4q+uEJd7uu6StltLbp0WrHDXnhlcGeRqiCWj5o3H8BR3n2mgle6uh8
	+lS4foGohC5l2fvMVfbL6d3uhkBVS6Z8kAXE6Jsr/O3ylON4PR0eLmCXpolWREh+r2tIEJAtZE4
	jGVRZz6E=
X-Gm-Gg: AZFdTZfpNIprsx46rwcLKv7F4whHSulUFizwjNDko+gXXOjr3eVKfquitVsJnnWF739
	tHaOz4pcFbVCbDwX43QihHFKvHqQvND6ntrOTqB5Q0uR0dwQkV0LFJ1oK2SjUWAdVbw87HXR38A
	rxta/ufnIu599koV2YRjGVmusvCRXTh8BafIm6xdKXaDkZORFB+OhEUQYpJd5Ec4zfFohUoUQvp
	30qRJVZZGQ+L5AKaGMvxROefvHKutYnz9h2NyIoG1i54psmpgQnPhatPU5WsFGX8Y0dWnCLgDsj
	n9OO8fLq78FR+7uQ9Okc3lgqDwjkAT4sB22YWvfodPxwIxUod4Tu9MrklDOl4nOmBGSKKfNZqmt
	jodKQkQCmRX5cNZx/7k93RfpULLRrvV50aUCfuGD3be7NC5wfNR9bIoS/13khO3AoBmj3zuzPtR
	rbeYQri0rNZf+XpgjLj6Eg36sJuEXcJ5XW7SKSR6iaVxnQfIA+rCVn5B2SsQpbnyHdRXddijn4B
	H129B2N7ipwMkaHDtQk77JFRfWHF956CmvaxxlSqNnU/PInDXb7+GDSsISLYeyEXM83vr3KMjzG
	i/8eV87uiyzmRDno8TKYUTi9XNIlVsJyql7e0TISijDhe936eszVKXgr5CfbaQ==
X-Received: by 2002:a5d:618c:0:b0:4ef:f93c:85dc with SMTP id ffacd0b85a97d-4f00def13fbmr35484037f8f.38.1798620481448;
        Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm52293372f8f.8.2026.12.30.00.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:48:01 -0800 (PST)
Date: Wed, 30 Dec 2026 09:48:00 +0100
From: Michal Hocko <mhocko@suse.com>
To: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: linux-mm@kvack.org, cgroups@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTFQIUd7w98h04r@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2E862140010
X-Rspam-User:
X-Stat-Signature: cnctpagg1s5c5c3u8ogp1yjz9f4ptm9h
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798620483-825451
X-HE-Meta: U2FsdGVkX1+m1QHzzn4woVJzXJ31/wYZsNbq7QSYBgfenSY99RZpQ4XHYgpRUTnWXWLYfzSOhJFaAqru3GlrD54ZvRDdmNTttNukjQeQDpUeKVyX1x2yBv7QAcrBBh/Qo4bsLi6X+FRN78/n85B5ARekr5RsqzrWWvSQPh+ZJ1nWqPVpiXHlc4fJw8fKtbBIFwBCUJOyb+j8J9XSFlNmFaRqgKocdDwxyoiE0kGy6+x6+TQk36uUL8jPIe/DV0fKJPBliTJpW7rlkHBix0z2qAXNL2KXdSyqcvb02va5PzfenQ2u4WKYGZzat9to0sWeT5xG4yUwicoW+P9hAQo9Jy/0joyuz5Oxz3TQM/v1F5pNhEsmHsppw4Ktb/8fGPlmf23qsoTgvtccnzTPcLCSpmC7/pzivpCp+PXw9wuBLOvImi3BYhRakuZMM9xlu3BS5JfJXfMJTRWvhmxyAwrtwplpkSilxc95k2VPPJH6AsFeokfv0ULsIH+2afKPrP4jLVMPQOtw8E4eyLHKHjQM16FTJwarZ5254WXxUXBcOBMCAhHiQPFRVQDV9/gT6iZQVIM1kXRrHE4tA5JWBQAG9rrsV5dpKBNRXj0CFJnCY7fVZLGrSUIzJx0n+i7nVQSdpSJ50zhXC1Ff0THgnKhUOryqWSxssv0LxIkvhrJffvmYtairR+axBYIHx+K7lyhELNobxmkEMNRUxEbBNtmwsFZ4X7av2lRjbkLxZbb8V2iHiuVHjG4tksagj6yudpH6HVTSXKPHEJYKuUDiFIumITEE46xxVRxPZtSXmOg0uHl7Qy9pqOjenS0TrOIqi/juJAH2vGLonsVC94Tc9dXPzmuHfAEMvU3QWagzNF85MIkkslzgSL1CfCEpCGLnnMZf2MHehRNP4vaE9nGeqYUSIlpTF/22IhPdIOCYuw/5oNHhkXjC+gnQcsB+qBOXs8s0Vjg6dzYm1rvPIzuXD/2
 fn1gtaiD
 3MlUWMmWDDt11YSmuI2w6X+TSIlCboOH8V7Ln+yEwYDOZBGBaUvtwyCQG23uhx6QrOdvYhxJTbhXy3wlNl35QrhZvspYCAZbc+HR0aA30t0yJypLMEK1FTSwtUTNyvzaAoHr3/E/HSqqUpeCCe3K5Mo0STabLUNNxHLFe69Dlt9ldzUxz+qUu2mAvdwCttiTHMysoknKsuff18X5hjbW32yBd7AgSQrv2aqc2VrlGGA5uiuJWzNr4w9PPev85NwniwnfngjONn9W4UBjJQWiISEbQnxDqtyi8osh8UK1YKFVRUpw2F+X4sEmPL/uGWuqIIbw/vYuyDg0aWOL+8Pq2VptPRpqIYGQqp2f/xT8tUu2xkfrrLX2urpuTKa64cBVIQ/iRYgg20R3o28mcRAXuBY+l+RLwBQ8WOfkHZe2E9xUUj8Dsf2MpDi/fhtqfvoSLchqh+ryS7SWxdXfKORUqu52TW4NVlMFrXjUvAFx68gaPaGicPuRg48s4XYJlq4qxeZ/IiH3W6XOR+Ymww21S9G49Kimec0CersjsOhZPl5O5xzPkpFk9cCiCVlOK/6rH+NMJBhcu1o7Znzw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 29-12-26 15:10:42, Robert Kolchmeyer wrote:
[...]
> Thank you for looking into it! This patch helps a lot (reduced
> OOM-kills by ~80% in my local testing), but the significant disparity
> between memory.current and memory.stat remains (this can have impact
> on Kubernetes pod eviction).

Thanks for testing! I think we want something like this even if it
doesn't resolve the problem completely. It makes what happens to be
timing sensitive misbehaving more predictable.

> Setting MEMCG_CHARGE_BATCH to ((256U * 1024U) >> PAGE_SHIFT) fully
> resolved the OOM-kills in my local testing and also pretty much
> resolved the disparity between memory.current and memory.stat.

Was this on top of the patch to wait for flushes or without?
-- 
Michal Hocko
SUSE Labs

