Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 697B5606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OusqIW79
Received: by kanga.kvack.org (Postfix)
	id 586356B05B4; Thu,  3 Dec 2026 17:41:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 537016B05B5; Thu,  3 Dec 2026 17:41:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44D106B05B6; Thu,  3 Dec 2026 17:41:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 09E7E6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:41:30 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8A07D401DB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:41:29 +0000 (UTC)
X-FDA: 85504144698.16.E5B5437
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf28.hostedemail.com (Postfix) with ESMTP id A717CC000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:41:27 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OusqIW79;
	spf=pass (imf28.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796337687;
	b=KP7D7gsGEagbaJkjWSdsSgBn5fdNP1r5mn9WvQ8hkIeSCS0MAnuMbB4LlJRqAkX5XILXsW
	9N+yNRDAlh0o552pwYV3woiVvNQGxZ+hEjfe48hBkKvFrdvBOh2jdPFuXGB2dZppl+aSqc
	HLMPvGwjqIy9A7oRdMD2nse47vOjsh0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796337687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UrHR8LNGnYd146SrWaXr8GqMb6OLDRb5bA1wCQMI84k=;
	b=MlpzefJV+Mc1B4W3MVGig9wJ1oShzTpQcPwEZCmiShRy43MnrWfUwPSYtwmNoeAziNB5Yq
	j991AqUMXB5C3ve1uq0FZlH/9g9FLkGwbt7eBqzBaALBb8rWP2ZTXSi0i2I2NtBoT0f7cs
	KlFQgERTOUy7XGmKdXRve0+QMqvpT6Q=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OusqIW79;
	spf=pass (imf28.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4b467581b98so2032085e9.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 14:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796337686; x=1796942486; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UrHR8LNGnYd146SrWaXr8GqMb6OLDRb5bA1wCQMI84k=;
        b=OusqIW796Zt1nPr1Xs1klJqPTbbpZx3F6WKkoKzY9Rlq/5Oz9QgiJLxDzwHA0YaxSZ
         MILB6kzbhrbEtfu/xQx2q1/G0ClrqTJryuqpTIqx+m30800LjPEQKVUhi7zb4lZS4EDe
         B3+L+/u4iZHeGVCAK+MFwWM6Zj/VkzdOSaflPdx02Nlyd3MPU3my8A6sW4hZg5Yl34wW
         yTb25Y2GVVOyK74ywtCx2aRPi+AMPj5/AGu9a1hNBnIq/8SFGz4UM608b5oXtM5FatRI
         9+bseCX+cf20iwATQoSUQd1vjj0rlqBL1a3BVMyxKXwjR5oe91X5KFJU5lesB7SAO+mZ
         pkrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796337686; x=1796942486;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UrHR8LNGnYd146SrWaXr8GqMb6OLDRb5bA1wCQMI84k=;
        b=T0S7iYx7uQvHGK1KYE7McR6ex4fGxX+tBlkSF+MFbxpFtVRRRTNN2pF0/PMNW1bs4e
         a7gt/d/6DFrs/P/0zAXiXuwU+Axt1knmVQMJkRFCZK1hxx77H+X3tVmPzsRVEX23DFey
         bSz5GwdIdwi0p8ZHkrF+8sxbG5EoNQqKXNT9Wm/m34r065XZuwJLHkIHPfCVTQGzgbxz
         X7MQp+2mjcQ41K4Px3jUCm2dhRjXUZXa8xaGNDoaxXG9nAltHewwVTxevbtbRkjH6fha
         h2HtkultIM2Yj+6sK2xAho/R7zfDs/Fj+iGStIOPVDNnmZ0QrrHS9Q6im0I3g2nGnTc+
         /nTg==
X-Forwarded-Encrypted: i=1; AL+hErH0fCT9N+9oBBC+LkYibpHd/ASE/QDIM+ozCVhfQs3An0bWncrBgWuQRm8rBlPYOOG4iC6REALjUg==@kvack.org
X-Gm-Message-State: APuU4Z/NEoTbtbwgiNbzLO3JRFxpqmHiT5NMOGpTWChhU5dfHTVClHxD
	8CQUgge61CAvSotcODziZLsUroPFzZ1KjjQDDDFi2uT0lXpbfL7RihVc
X-Gm-Gg: AZFdTZfHctaE8MeCay4AEyZVA4l2F/YpyF9SJy0UMVl0op2OKue9eEwsBTP8MakH+PK
	WqZ5aKaaw3T61vwK7TK+WMQALr/1Q37hh60JFylV2MMooJLUJps1HlTzAJy1Q4rh2LzHkI6xLXn
	apO5bVvpOCE2w9Knrog4FAfyd4aL03aD76apZxa4OiH0v69akzEMBpQMWphp2uEDfq02Wxi1sld
	poryqGpz01oDhtoLhlWREbs2VNuu2kkFL3TBnV6oX5inkJk0hUJpokm/gkEjd17iDkiFo3vYoO1
	6JZqv3JSvWLT2fL6SiUW9AmOZ9AfY9MGmtCxHhy3AfPeeav0JYvUh2a9+relsjVk/l3ZJ34k9fd
	ZUxY5fQD8gXv303n+c/GVPYlLDyDcKUTlSFvej/R50HkgNZw8pNiOU0iu5pS8L5yHxhjDjppFav
	CcNg+G188UPGQMiPPST69v93tBTU2KpYOCdw/bXIdmzyNTnJVNrr57QQR7o4N2uiJYaullbH7iO
	TAq4B5lkYwgyPjdCFTs5flWgoucoMAFQoCSWiJruFgq0uQlxJ8ufAfryNVw3j/0W7J/hODLqSU+
	RxYAHGu38efrY9lDDZmTSKOimWJw/4AN6WJS9+os5QdCX7biCA1ENvGPUQJhTMYd
X-Received: by 2002:a05:600c:354f:b0:4ab:e27d:e241 with SMTP id 5b1f17b1804b1-4bbeb8dc31cmr1391625e9.15.1796337685943;
        Thu, 03 Dec 2026 14:41:25 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm175410185e9.11.2026.12.03.14.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:41:25 -0800 (PST)
Date: Thu, 3 Dec 2026 22:41:24 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Marco Elver <elver@google.com>, Alexander Potapenko <glider@google.com>,
 Dmitry Vyukov <dvyukov@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 kasan-dev@googlegroups.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 kernel-team@meta.com, the arch/x86 maintainers <x86@kernel.org>, Peter
 Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH v2] kfence: don't allow static keys mode on x86
Message-ID: <20261203224124.5377af4b@pumpkin>
In-Reply-To: <axCgNQE5y6jFX8JT@chrisdown.name>
References: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
	<CANpmjNO5Du0ixPsQVzC7Kbmcha=+si3_4SCk9AdfSh4_ovhTPQ@mail.gmail.com>
	<axCgNQE5y6jFX8JT@chrisdown.name>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ksdo78smrhjgsifw4jthy4wtp49p11tg
X-Rspam-User:
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: A717CC000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1796337687-47681
X-HE-Meta: U2FsdGVkX1+nC6g4vghMeNrze3PdsqDyfqDij1ffS382XysR1ZDpzQxBnQx0q8wI8Svk9xJOM2qn5sUkMW4O5dVqqjMh2DAl+0yim6ecjOuv+BGIADnlqY7sFGnUkVrVJIdHVrsGaJzfdKdMKaNQ+AaAdGuHWJIuY5ZROHePvplRYF3T/QacxR0m6u1xPI1K9scRULYRClYQZ5wVgW4KQBbqj1VoNwLlUpNeFbCU1s9SPEPk3B/A1k1SJTaCdqs4S3dazOvH9J/Q5Nesvy5uxDcMlC0N3ItcZyMdno6AfC86bprSGUZ6mzvbTJgjivcL+hO80npCrQGBDg8sC2AJOVT/v3ZeaGcinFHF5vZ8L98yjY3XDLLJ1mmhiZo9HeWwkaLolc6vGtysUMOQ3zS2EjDr/RiHD2XJZ4Oop+hIDlZguO8vKnrTiKjADD0H1HS/GvB0ojaZr9EByJ+CH4iHqnuHWBHLXm+FSgtmWGCvJz7pL8hmyWsop4xMEj1psmkxwhfauunVN1MzVkeFigSwgyoWHb2lqDE18Td53nVN8L/u+oUotD5mTkv9OlQH3SmT5ZdVfaoIiuCQD3tESNUzeXH88xPe08RUfZgiAz1zpGJ6SxUmtP27nM4xvsBvhdQVsGHy0r+ZeQUgSqSOaJALZvhY/RGNKrmxfkPsUnvr6OMbDwf17t6CpqucanOEqGEooKr5uA880UOLqElIDvsApTO8Cc2FoaGa8DbAXYzy50cWlQe0zq3yeyDKr7acWL2zVipOu/aLzBrnFo5CA1AdlE1XyV61e7xNyKynq0DAN692yf0dZ+LxqqjSiDUObIP4KqKeiKHfuklJmT/2EylC9HHEX29vYPrIjxOXMCZbKr4ZTP/fa61gzpcgV+Rc7l5XpC7z5EpWF0sX+lZQdYCxwWWEV1XGotNRnSKs013+QVQ63hbF12F10QkThOdjwZIDDSRQ+3ZeggpGlNxOjai
 tNsd80FC
 86+j+fcp7+GygSFJf9jXRxqef6Uf7yfcdC1QB1K6WcB5m34XY/WZ+F4INagaLjzNKGX0gV0m6UDkNa3nW5myheMwozrqA1ODnJpT40SWzv+D7GbBnJVaK4VyATkNsw7nXnUYQfqEXNYRlCU4BFoCN+CGMWsjdpn/snjOqfaSOD0r8rwlfA32GMjIF/ZRc4izKQguas/PPUbiFVq6W1vqUHHs10cYU8JiDxSjs9T4LAXoxr11WJCjr8ZgHEeYjNz1WIRz+AF+jtaywnQJaNxk0W/BjR8ckqlIuj0atYswSqs0SXeH5zEf5W4jivuL7NpPqPNeur8ixL7qUXIwz2z9HNTvEyKV2nlgofFx5pqebuTnh71NQl3DmAm1ZexPiDuCB1RSU6Cu4rusgyklL7Hr3FlMruN3GUA7qzEsAIiNTbi6ffCLRhiijYrP8c+J0hchzZCgz9h928hzbKo9kNPPxWorvzzJ3xL18pq5xycgVQB0CMpqBlJ3/lUgfa1ClWH93Vx7iEgN8D6CHK2hvdxpThrdzjUX5myz7yYfLna1rvZCqK8Np11Owdaok1iSYs6/pIvsj5ZKFpCsTri2tFKj8QIAkpyMmABxxmfHlAZTadok0Xx+mNgnHP8d/AW5sQXF4yElP70J4q4iG8xOg9oNolwxsUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 14:48:21 -0800
Chris Down <chris@chrisdown.name> wrote:

> Hi Marco,
> 
> Marco Elver writes:
> >Having pondered this a bit longer, I'm quite split on what to do. One
> >option is to leave as-is, but does knowing it's constrained by EXPERT
> >cover the case you were worried about?  
> 
> Hmm, let me think a bit more about this. I agree with you and Peter that
> losing x86 build and test coverage of those paths is a real cost for the
> architectures that keep the option.
> 
> Thanks for reviewing all the versions. Let me get back on this once I
> understand a bit more about under what conditions this was set, and why
> some tiers are using this. But for now feel free to consider this not
> needed to worry about :-)

I wondered why it was done at all.
I can imaging the static key being used to enable/disable kfence, but a
single extra memory access inside a memory allocater that is running with
'a bit of extra debug' enabled seems unlikely to be measurable.

I was more intrigued to see that is can't actually be turned off, and seems
to always be enabled (some time after boot) if compiled in.

David

> 
> Thanks!
> 
> Chris
> 


