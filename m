Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17FEA606A335
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eziiqvN4
Received: by kanga.kvack.org (Postfix)
	id 388976B063F; Wed,  2 Dec 2026 04:59:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 360936B0660; Wed,  2 Dec 2026 04:59:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2798B6B0661; Wed,  2 Dec 2026 04:59:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 084076B063F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:59:40 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AAFCC1C2972
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:38 +0000 (UTC)
X-FDA: 85498596036.21.759CCF5
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	by imf07.hostedemail.com (Postfix) with ESMTP id DAEFC40005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:59:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eziiqvN4;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of vdonnefort@google.com designates 209.85.208.52 as permitted sender) smtp.mailfrom=vdonnefort@google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205577;
	b=eI55xBx4L11uJSZCrOQUOXMig+OICtRZw4TVw9OubbsyKOCGZ8FM6f3Vz3FejRkoh92bkf
	UXrb+KGT9qBjkqq1ZOplO8EDlqKANAvbCUhk8kgQ9MIT2x4XWi0CHPnlBjt5mN5FwMeJrh
	ztt9rd572BpKuUqEXow3XXv3CjDgMJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205577;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
	b=n+0TCMQYxSOwwasVsvp/xFc0XST9+KQPR23FOYklAoGSEVXFFZE0AqiYVKKT6CjAexynVp
	vFxSSVvr9Z8OvlVXctngEzs3cu6uSyNUhfONbjKlyoM3V0gZn956Yyy/ZM3vxIExc4mia0
	E11T35jQzd+KZR+YjL+jKa5Zhjdkric=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=eziiqvN4;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf07.hostedemail.com: domain of vdonnefort@google.com designates 209.85.208.52 as permitted sender) smtp.mailfrom=vdonnefort@google.com
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so16507738a12.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205575; x=1796810375; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=eziiqvN4GSepC+Y7/LI7f0d/3IfcG338794Ysmi6i+asl5EBt/cZbTNi6FLG3VFTyo
         rQLPoOx6z3NI71N/pM028H6UuGMPlYJHOZruutxc7nbBRsjFqIoNA9TnDg7bjq5T9qmJ
         rJdkbzfs/O3THsYs+5Uv14yXhLGq/2KVo+7ew/747FbEDPs0fSoxTUR4cAiUnombPY47
         oVeUZ44+lRHVqnWrOGUIXALwr82g5544fGP1/q23BVFe4HRVhNRuwm+4rEFJqnFgnrQG
         ceCpIK8Z+9OhYFmyHUZWZH3PD2Uvp4dQnY8Yx9TBWoU+SWJ6kPxnsITf5pFbGS5WKZSa
         pGYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205575; x=1796810375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=Z3ycP+xH45QkCfCPhzDJ3B8ZcuN/FrE5EBnH0RPiTgzKWKQmA8nMK+sdcdA0UpoiLF
         KvODcK3gZNwujLdxgyC5plc1YAWRPTPUJZbbj9qjhx/gNdGCSXmFArdQMsatgvzMdCan
         EVhwk7QDTf6rOR7rjH9f7NvdTyEyEQxihPofCW57cf59IegZwFc2KpvWuezQO5JR6C5C
         qh3NSRFEWkhXJb/SA1aBEJ2GHUmIgE5VeC4v/SJRRBhqGixXx+hBPYeEE5H/SYcJLU4c
         oKdz1VD/5ABDDo3G/Q8DYsIX/TOUMkMe4QyetH3U/QtAb5kOG6/rGArjZsAuwpySPqg3
         8+oQ==
X-Forwarded-Encrypted: i=1; AL+hErGMOQJT2SMB9cpIRDL7XK9Im6+VW6pVXkswu8xa2BbOnNe7KAenPtx6SO/OQOshOdYGhanCxPf26A==@kvack.org
X-Gm-Message-State: APuU4Z+pFffFPiVBrXLMTUzvtnTCNUPND47hm4w+oiMmG5Q3S2jO6tRF
	Qe1EYP5TlmwtT9WIq9jJ3+mc4f9SG625syWuq7uVw8ZTjRDHp6TByfj9njMlwsadmw==
X-Gm-Gg: AZFdTZd+x/Kwn5rh9kSrjxRonIDHVuyuxONCNz+hh/KYHK5+iDa97tdAFC4yLvf41Fu
	zD4rgpLy7RrDvQvE6QUlxvLb5RslD+oO5WK2y3p3LG4pB2aV5fSxifkwuIG9wJTf6G6EmldKuu7
	Vd9lP0SMdpBTS9GxUy//EEc0w5tg0Q50b/UZBCYXyAuJ7zQUjOvnHof17lft13JUn7tEquc6tmY
	Z8bx2iyuRXdsGJm8GJIIF7USIU8L6p+z8/3eyLDXSc4CBy3fcHMZ0TCXOvuM3nFbt41Xj18Ye8/
	+Hz5Q9DEZnvYI9VRsVrQZ480wk7X4p+LBrAnMs0xY/LDYbrGuKLveH7mEDsMmvB80cWvDEQG8cq
	F+a+hXGyFZJWDY/lH9WuRSqffutrbv5fLKxNSPV2ieHA2qJwj6S9uc7ctxKMaixGY5RpIAstgLh
	WbPXAeWqRllE+pXnbS/+F8rMIHqefR8CeKfBY50+m8fGvpzLMH+NU/5ysZeZE+yWgq4x2ALa1c3
	bYb1rVs220X/DqNQuzIoSuO/Ibze5v6FA1UeMrb327W3WosEuYkpm+jjlYEY3ejI14XCH3XjayR
	Bed4En0KWdKnhvHjLqHmNWbklFF+pzoG//xUnjLuXGx05DMuJ8OqXHDERLUKA8ct8P0DcDzPAlX
	RCPTO8aShfbxZC/BknygZ
X-Received: by 2002:aa7:df08:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6bc5f9ed382mr1125037a12.32.1796205574973;
        Wed, 02 Dec 2026 01:59:34 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14341535a12.30.2026.12.02.01.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:33 -0800 (PST)
Date: Wed, 2 Dec 2026 09:59:30 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179578166371.172025.10770561998032628043.b4-review@b4>
X-Stat-Signature: rna4qqhdhbuz454cekhgtsjd774duogp
X-Rspamd-Queue-Id: DAEFC40005
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796205576-574459
X-HE-Meta: U2FsdGVkX19i1YYB0l7lapdgnABLFIOuDKq2jDFGQQy3Y6KPV+GMgVwGVUPazb/5tFv2/SSm7tL8le+jhNQzH9g6m/sdqKp01nBi2oinh6A05YL0bKM6r2uUyem8qNp30pPnCl0JPGR//IIgn/oOGkpFX9yBPqt0NlE/LhycC17z6aAwtdDiJB2sWS282JYDsvOsEtKNo+lAUF4JkhaG+4ivljPfcI951OOEP6oAug4qjjyLsDyU9g2xE5csGtKXVko2Yxt9UNkaLq/CrO553IwOTyGUDxDb0WEsxoBrozab0CUYB09oIGDjbm3ItXxAEBd4Og9iIlC/rkxFD2yGwwRElCu3RzlFVVZj2yhSYLExbDoodq+aCqL4j6G9stlYzTSIrZgIe2HOI/6nMzdmlDTJAhgIcCEC1q0rq53O/1pof5sO+nVlYQcUtanXJFMqjznpcTBGC4E6FU+pZu8PO6Syhs6VoP3/+TCTAun86eKqEvWps6ztVyeL47NWpovuqYQAWIWhj0XLA0BdXuJLWeQqZ1MWR9gC5XU+3ptOrGrS0QfxtXNMrf4jV5/cuKjY/j3eRJfE5+jND7BFi3X2CmHc3BweNg3JnL9BU4685ZfX5AbumigA+DZyVL9gwjjBjKFIuDqbN+cRnjfwbiVftWoTBXjg8doq5MHwYwjvEW63DLNWlwOMK53YE/WYRyaJQ43RYCiWadjc0uT1khNocZFBXWII/DQsVJiUq295m1x8LAvpeRJ4UP/Ls5iqhi81yHcwNuUswSQbiuvdc4cQfE8FEtReIfy0lHU9iYx6749VynOaTBV+7iHKh38bwY56p6ZxZql++h3aqXfWu2S0LlinvkkoLl2+xPnDRntWUkbeCPbMzNny0Qi7nwT71BJJVNWjif3OuKz1PPeXlHGxkMWN/7KslhpNM2PkVU0QCwy+xJSdPBHpza/y88itM4hyhBZmwDMHE9jOnXFNsEQ
 5WmN2WMe
 OTBfXXYwfjt5vd2V6fDxD9Z8brFB4/nqQsrEwJQeoOf66lIZ/7gW6XM2HC+KuoOtcovsSlWObo81RLMg7C7EA4qEy0RdVRW7aAyt6MC5vyE+HDN2PflzJGcyILqJt0XrchK8sgWBjjeoHz3cxR2CXMjuDGSS1VpPBCKd5agU+sWqxdAIwjNwtJsI3THEbx9HZnoJsAC86XGbQ1JMryCsswgK/YzK5bOl94QHKaWkOHZJRQW0tirdmfP05FINP6Cp49lPahIuC7xeV27vDuwXyZAgFEY4Duj8t8WbkmCQhWL62PLjOBDyJS+vv4jBLiEZzbF6wWGVnmhHd33AYc4UBLlTMWrxdaNwJbdYgwXaaIp3svf8bN95IeWCUiYCRIYzop3GOMt82dFGTVqfb96RQ6Gg7U0TTLI0ZsPYvn7KdVO+D95Lo+IJNUluWcFnrxWbTDDMfs77yGpYIwz4rM3VZWh+9JYjhimkTx+gs2OhK1JtGMdvLMZMMVq5ebnH4CB7IUNo3LIkq/UPUPLkD02MT7zODkH+9HnWoaXcGENBViL6uwptHMHlv9Bl0nM1n7KkGO9+qUJZFxKbi7JbmAUFKMmici3w2xfLNLiVRUuGGVyqHcrnwa2fUas2dxjkKios9SutuOgATQnH5pSfbivG8zJbdarXCbqTGURDYLTZEoWF5U3piQjwfOz3EuFf5B1VpxQ4EYYW+iCWihOWY9fyvPYAn5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> 
> One thing I forgot to ask during last review, in case of hypervisor
> support like pKVM how are going to handle unmap from stage-2? As I can
> see from code pKVM doesn't support FF-A lend calls to unmap pages from
> stage-2.
> 
> I think overall it is important to unmap memory from both stage-1 and
> stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> the secure world. Is there plan to support stage-2 unmapping like in
> case of pKVM?

Unmapping from the stage-1 is enough to protect against speculative accesses.

Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
the original intent for this series. The hypervisor really isn't the place to do
the unmapping. The platform should be able to work without the need for a
hypervisor.

-- 
Vincent

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>

