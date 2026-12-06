Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3DF8A606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oYrFsKtD
Received: by kanga.kvack.org (Postfix)
	id 5BAF96B05B2; Sat,  5 Dec 2026 21:06:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56C3F6B05B3; Sat,  5 Dec 2026 21:06:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 481F26B05B4; Sat,  5 Dec 2026 21:06:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DB53F6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:06:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7293D1C4146
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:06:06 +0000 (UTC)
X-FDA: 85511917932.18.C058369
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf15.hostedemail.com (Postfix) with ESMTP id A6BEBA000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:06:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oYrFsKtD;
	spf=pass (imf15.hostedemail.com: domain of rientjes@google.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796522764;
	b=E3zGEK4LaMwr7DJ5l2H6GT1thOQCYn//v7uH1nnY5NG340UxZ8T4wJJRkk5/xkSVAsaC2a
	i+mV3xF6VWg4IPfvpe8liniq5bGVc7RPcegqfMZ5RCDalTtXWEkvkc9kzaXHovKMBvs8dV
	/wDoVN/AZ3Qxb++WUKy5lzXc29y5At4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796522764;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J5vfUG+EGhV4cT2XUBNEDW3S/PFmHbRgnZIzJH8N8Fo=;
	b=fkemPARky0KZp+nuD7UyF2N5sJIrCPV9psmxpAzwfkmyD0X+fZiKyhbsKD5l+pU7T6Absj
	UaiLJ7DiwzvI9AmVHtS8SZ62kk6cgTNWfiPP7oWWmxWX6WnJnOxp7R0X/gw1pR5MlSWexz
	/8J1RSjdcBwJrars3aNtU0lzEPSEF5c=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oYrFsKtD;
	spf=pass (imf15.hostedemail.com: domain of rientjes@google.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=rientjes@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so33375ad.1
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 18:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796522763; x=1797127563; darn=kvack.org;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5vfUG+EGhV4cT2XUBNEDW3S/PFmHbRgnZIzJH8N8Fo=;
        b=oYrFsKtDyPP/F5VfG0gt1it9IWJSJ+cKuAhOGV819ul5mP0+ZzfDwSqLy3CqpS3aDc
         5nszrOlskr+DXfP737OYpiIew2MOgXdiScpgwL3HHBIaus0mklTX80cADkhCktr3m6Fr
         LmsQQD0veSNf468gD+N1+oYxzabfDo+L1pRqBWJjlaay1x4ha4b/VlpTJraelYCZiS9P
         BrHHoHhlAh4tVHKlcp2oHT1ACnl9wgA4ow0LT/CWd62MuHWWdZzJP53MEb23WVG4xq0E
         WqaeY3TKC2P9GU/AZpt4ygcPGJcl1PX13Wn/JPQAK4aJG7ka3IdF6gi8v/canAs2M9PG
         ApHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522763; x=1797127563;
        h=content-type:mime-version:references:message-id:in-reply-to:subject
         :cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5vfUG+EGhV4cT2XUBNEDW3S/PFmHbRgnZIzJH8N8Fo=;
        b=X0VgF2Mlpr9ySMLKvK7eITwk3/1+u5gLzCi4zHlmD62zGwpkj/QYzRm+WVPG+fAJ8r
         SfIoEC4DKmJmWsnLKlrU2IDRZx3/HHBGTFa2ZCoGhLE5muycu4/psLz5wosPV4kWAmVy
         gOOa8UAiFPzEtFY9cg//zTPMH8vIIBz+oF1HOcthCzoUtASWOJl1fV+Xn0xWBCyKysVA
         q8vrb8LeRkcYio8+/9fybcjC3Mfi8ny3UsXA4m9gxJCHASlZMJD4rjB8eNbNx+s1S/mG
         FIIRyDcOQK/AYcYBCj7cIpOGePPDCBwsR+rChSrTrJkwgSBtYDfnpCflE/ger33v5Xj+
         LW0g==
X-Forwarded-Encrypted: i=1; AL+hErHxQaUH39AOwEaHq3kkoyvYOb1oTAt0N2IF0pz84Vgy0EOL+xjM8gOBLmernkBSynMEzH28J33KEA==@kvack.org
X-Gm-Message-State: AB4q+uHpqdlW9qFz0Vh1OeINcP7Fz2KooMx23RUWWrl+cI5y660F4m2n
	4dFgYKhtND74k7d9FfEZRp9zCON6cFQhBgIpSJXnkKmnfC3DQJaL+NeOcjIXmN6IIg==
X-Gm-Gg: AZFdTZdYrxNIVM8J6z8ASyPv5t0FN9bgxXdQ4+YzBKuAZNd2XAcnwWGHZr0VfR793PV
	swfzaHjcaiuyleIJ1/WJaNDS4OVJ+OpdhNZgFFZ2GHfopca9liF0Te4FoCHAs/z9Xmdg7rQg9T6
	zVtineV1CMFVE5TmQO7wK84BWTK+2Z+NCtiSOA8o20WFlEASHlrKH9FW9DV6wpuIHouX9WYfKzk
	NC5nOSdoEmoQ/qMaOZZ5aMyLJhtv7iUbTN6hrqiM5D5CByeqnHmbctoE65tXBbzc4gJSyKsOux2
	1e4gxqdfBIbMlvEqBwjiiRgI5K4rTDKpHdddZL4iEVQ15n6zJVjTFxHfyxCX0f4gG/NVkdESFzW
	ccD1lnHyUvI202mezSFyDD6025/Rg1rfb3UI5b/g2IpwrQBvSdUDH0aMEOYy93c2gwBQB7Dyi6y
	IARsSL/G7ZbanOiMM4lCegwz3WTSYHpM7UFKpLE8p+7bf/IM39PXJzdWlMkbb/aupCx7ps3v6AB
	+gszWe1x5xFHzQanITYUYt6IapFq8NN2+in9aGkx8nthPKn0vePBQzztTNYjiJ5+htsg5R5RjQo
	MpidKO3Y1XeVpbQtjBjMfBVGe4YPuLbJ96pcsXaq4AQomgp0X1Ka6wGxXWPD4bNOsIas69BYPkS
	+XkDgI5clTjSAbEeUw4zOMcF53THgmHIDGmRmWbgC+TV3G5RTZ1eUVQXgiVwL7UbrcpkrN+Vefu
	61F6xBif9tshQjnnPi0pGNneFzPESYTSRFHrnx9ILvBQ==
X-Received: by 2002:a17:903:4686:b0:2f1:b8a0:2237 with SMTP id d9443c01a7336-2f1f4d67f79mr1482255ad.35.1796522762912;
        Sat, 05 Dec 2026 18:06:02 -0800 (PST)
Received: from [2a00:79e0:2eb4:9:4af:b01b:ed89:6bed] ([2a00:79e0:2eb4:9:4af:b01b:ed89:6bed])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc35aecsm10382564a91.9.2026.12.05.18.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:06:02 -0800 (PST)
Date: Sat, 5 Dec 2026 18:06:01 -0800 (PST)
From: David Rientjes <rientjes@google.com>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
    Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
cc: Andrew Morton <akpm@linux-foundation.org>, 
    David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
    Sarthak Sharma <sarthak.sharma@arm.com>, 
    Johannes Weiner <hannes@cmpxchg.org>, 
    Suren Baghdasaryan <surenb@google.com>, 
    Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
    Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
    Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
In-Reply-To: <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
Message-ID: <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
References: <20261129212551.1812084-1-rientjes@google.com> <20261129212551.1812084-3-rientjes@google.com> <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A6BEBA000C
X-Stat-Signature: ybbh6srsbthjkpc1k7tsk647xidnjrz1
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796522764-852955
X-HE-Meta: U2FsdGVkX19MiNoJ8/jfMV3aBNQyVHFxvHNShX08fT2iNQDRDaro5iT+JH5HvxkdAPRgiyFSB9UHyZNGaUbYtyVJiaTEJRwquhZ/2v6Z86BiChPkwG0JmKQGFraDPLNB0RgoEf+zcUXjxTXFzmhfGXo3dPfzYUEqZgywpfv/i4x82P6TVf2DfMrBibWvLpzygfwviWGoyUI2tjU5ALAU22PM7fz30olRKnQJ6wmKFFgZdwbvMCGtIqnunsbBGLYUdFNd8lnsonrEHW5Ev7IkLJlR4TRcmHuLSDESYijL6lPPNWcHFRRBWx0eGTNYPOiRMXhu+EOyhY2Ta0Khqb1oeQ7jjU2dbDmw4OQPJ1SxC0bvlH3K7LldQsLa6R7MO2G0D4l1lsncm6HLwaG5buvB/b6AWgn03aR7RsfHjW0mZ6g2q5ui8oGbhBUITQ+ws6+lkgsOuDopvztntOLgh+Uv1lKG7Q4KKEaLk328dlpTlheQ21kAzJtq4nPQWKy3sMUIHOUnqpPClj4gDOgzHQVuz5YxJt+FTFZd5gL+SEJEpVlKr66JXDvoyBgqMKZMWmM/sXFFXZHUucGgTGU4ijzvCFpOFir8SPiF1tRHc8qB30pFjVIZCc0FJ7DzD4Poc1pUwdMkhoNUjxQocoGVndO88hJsrmOp6rCJf2JKX3ZXgOlRPbLZ7hF77tBSSsojHlJgL/ccuWOTgCwb2eVdN+eNXUhvalHwir0gHDdBk5hNLfvpk5WhhZrS5h2PQtec2Su/XRVcWk5yDCTtTDJCsuYQusj+6pLCRNy+DQ1fL0Snp64d3K97bqXm5dWB9B1O9n/8/AGgiVwm9ft2+jzr07yjh5rNAj4MidF6nGGScXbmXnh/Pqu2Lo79CMuovr4W3eoa08jGeGRhWe3tlMzksu1P4ea07fpSbPn0ELAtsyn3wodfjwcz/o6L9DVD1AtceMoFpjyarXCxULu4WVxPPVt
 ZVgMmCLp
 y2SKTxk2AS403j8lhGlfg69+BxdHwTXzLx5/SgBy3IcwmwSaYjaRtLb8XBhFL2HRyOREJcW0WbPGY2flcyl9r2qJcWD+mxYgckYYI2ZanYriQqb6+tUhlaR5FZCcRykrT6OZeHPMIqv1K4Ou0NpZWmlTpIAe9+DIiTh00yYb3ApuKYOyMByK3hR5Pk9C48l1Mkh/5PUEdCRTGvB2UpHYaYaOmMEC8WL4azkxf0X6NoM792eyOAuoWaDsdcChBpXLhxUlZCFbtRFRZi1QWO2cFddZj7rEn9moV5wlAq77F16XoDLAD9EjWzSyO7z0pautsKdFziEpsQfRrOdKXdHc5k2+7olRfbuWl2tDkvBTNDobOgEvDX9gE5BzcQgUrk5JPrKvEw0HydzSk+AA4qhoWendbaf+qs6zUVhZc8ISC+6ZtCC3E2Asg5lsmLcZY4dTwXinP2TEOb8zz4aVJu9otZsrCRIE+SBsbxdSMSYEzl7nUwgs6FRuhvkKsBevPUzU5BRE6zMV6Wfhi3hf/6SeVqsSDnpFcGCOMx6rpCRcjH9JMwZth7vQ4mDtF+z34J01BnYyvFzU7n4A5+5w43vi8MPgIUP70y6TIXykURLWAR7MtYXFEQ1GbZDoGZCPYPOasx8X6tHCFsdNdmIVRqWHhEJ5FvRz29SiCNQJ1yqV8xa/0rAPZRyIkxL9KX+fkeKktGOP59TnxmTIVTA3fFm1NYy76smy8nyKf6yEgF+XACG0mohvpZbh26TXApw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:

> > Signed-off-by: Christoph Lameter <cl@gentwo.org>
> > Signed-off-by: David Rientjes <rientjes@google.com>
> 
> In this case the co-developed-by should include Mathieu as well? And then
> also S-o-b to be according to the rules?
> 

Good question.  Will include the co-developed-by.

Mathieu, can I add your Signed-off-by?

> ...
> 
> > +
> > +MODULE_LICENSE("GPL");
> > +MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
> > +MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");
> 
> ^ because this
> 
> > +MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
> > +MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
> 
> 

