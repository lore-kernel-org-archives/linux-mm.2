Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44069606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fFslsJWN
Received: by kanga.kvack.org (Postfix)
	id D30386B0874; Thu, 10 Dec 2026 09:49:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE1146B0875; Thu, 10 Dec 2026 09:49:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD0D06B0876; Thu, 10 Dec 2026 09:49:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 550B76B0874
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:49:25 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E3BD812073E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:49:24 +0000 (UTC)
X-FDA: 85528356648.17.98D7451
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf25.hostedemail.com (Postfix) with ESMTP id 149CEA0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:49:22 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fFslsJWN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796914163;
	b=w7XId4h3biIOVDYF/jokuws1YW/o+URlVYINt2f1gPkzdvFeFXDthnxJl9rOh9q+fGajli
	jw+ncAeTl8j6EN3Jd17fYFbcf9y0ffGp1UT0mpMNlO51A3yERRlltADxtvMIFakVotqGaN
	v6y2mTZc76sdQawdzdHkKGEt49bvTmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796914163;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
	b=gNm6YrYjAzPy+FqJlFI0eWF9sNanGLNaNaOlgqUPfL8igB/Y5X5wxc1pI+MbYujMyCRtbZ
	1UTaDZ2Sm7750cIt7Bb6v28A1wzRnOh//MHQf91q7bQygQv9JB5ztHjAwXLM7ZT/FhfpOl
	WXJu08D9jd2kMoBiK9D2+HaScrzeCOQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fFslsJWN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1098967a91.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914162; x=1797518962; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
        b=fFslsJWNZ0qkklGU8cWYWOIS61pNyj2/4799eMhbQi1b9DI0QAfEiOMOXCDYK+rJ6Y
         6GMb6JezOy2DSkNqhh9k3Dl6uj28ztqufRNux8TfSQmkLFdpD7Vei0NyX9dbhUEBDXkw
         qW6Q6b7fWSGzsDmNPIJG6CEMFGNdlXlKAzmj+8cKHtIhJaAAKEhtPfh1lx/WhPy5EBG0
         s+Y9cS5QNTJchl3UG93RGdEqwIWo4hT/or7p7Rd63VB12iOKGX491S0OEGlqhjtjglG6
         G/G1t8SydP1pmk79y5s4w5PrPsEnJ7z9zICO9nt5wgQzlITel2WnKcJw+rFiWOVIZzfu
         0Skw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914162; x=1797518962;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
        b=M1ENQ9LLzsyoZOvamr7tYKXtpqBtdeHOVZrFywB3oaYAgw8C65pJQtVEkNtflj5io2
         BwyxIlQrPubwWgdWzPnYrfyYYQ46CXi3W1vxhoNJJas8PiEmuynRbrLib2lITd9wGiQh
         jpRfTOOaXFKlRBaq/cPAnPERhwp9as8uc1O++z4NqJva9kuXTMYL4EUARzCSh3JJ5tST
         z4FcptKBryfpHynGgqxxYi8Bs9U9q6or6QfjoAXblgxS60z8WN/6ktWV/AJZy1YFhUC/
         4zL60o46fJLfStSD/bUVsarEE3Iywfp+ibg1vyt00n5vG48TVLNaKQ+EfoZJfFg5NVvL
         RHYg==
X-Forwarded-Encrypted: i=1; AL+hErHabCYVoMBVYyhM2L1w05nSqYJohqpoemW5TSnbrWcoaA7kivJNRrm1+vuSaB3yw2GfvOl3tGTySw==@kvack.org
X-Gm-Message-State: AB4q+uG+815WpUC4dqhEINRU+pQUNQe7BJY2uvSqdzraE6EmTP8X3Akf
	FtZUmkAgQo16WxwmBqV4UWsDBLBVFordSuHcvb7ue1b/2JCQJW8vVmlJ
X-Gm-Gg: AZFdTZcaRYL1Srlk8O9Ar1FktN7raA1Xhf7M9PJ42LDYBXB2xvLwyRHIHuD8o9EWYie
	O4hf8wxz0YvtXu32AXvZ+3Cv6sdlavt+Vx8Rouyy4jDGeyKqT3aIj+RQZmIBcgeHIyn6npHKQ7w
	fNxDQGkhCRQZog5RAasdcxqMxKQeT5D9vIeluK4BP/jGCLbA4ojdM3HeD4tGnUFVAI5dJX9WWvh
	AoLYqnNS/PJ+ZeeWkaoWlGbwajDf/qqcLNSah+JQqyuSM9/qr9eWcP1bYWFcVHKDkPL14mbZBG5
	zZH+GqMV/nj/CqZS8zLDUX5MofFob75UNnQmlfW5SufY/3wNYMsbYfZybGwYiqiXiPDJhhb/czr
	YXrbbuaNhTVCNGJBapQGSRsYTGkSvcuabQ17INR+PV7A20wlFNzJbsJzLmJ3tduWGdcM8tK5yPR
	yBDRDKfoc3GOGvgAtQhxMHChH+q/6LKy/E/4/5CXEiEPt0asm+XdGisDYYRxkTKFy5s2OwkvYju
	BZnbcVtpG73IFQ+3NlKD5717fMYV8XaWVHcxqTD3EdtanMywFLLJG/0IwwOgFOuMJ9pDXUPx9Ge
	SvcaT87Nxrde2uJipCmsajV/LpS/tvG/x+jTwY3rFkecDHS8F83qT5lBa+ex9ihwc8W4uspih/h
	F8ifZ/0UnyvVP6hqDovYsD66Kq6lvOXuO8BYsGF3sXw==
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b86f34ad0dmr6478989a91.47.1796914161836;
        Thu, 10 Dec 2026 06:49:21 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a12fc514sm3653520a91.17.2026.12.10.06.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:49:21 -0800 (PST)
Date: Thu, 10 Dec 2026 22:49:13 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com, 
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <20261210224349.G1402@cchengyang.duckdns.org>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
 <20261209154039.GV2883950@noisy.programming.kicks-ass.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209154039.GV2883950@noisy.programming.kicks-ass.net>
X-Stat-Signature: 79iybor3ic6z16b3x6niq86tu8crqoy8
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 149CEA0012
X-HE-Tag: 1796914162-505820
X-HE-Meta: U2FsdGVkX18fKHcNNjjESVs87RvvWaf/zZAD085pUtrop5lTe8R7x3mW0x1WVMmkpAeNYd6KEN71OMq1gWpjIXZ2Y9FPwkzGAI+IHiH+n2ESEaIx5s5QO7aIALRN8ckPbwWW1VzpygCCUqMmErG7z2MJLoMWV0N/Oyt1NazKmYkkbP/OfgGUQ4jSa/G0/m04cPpUPT/rp8b0OF6lFimdoM+z+yuvn7NL5WtOnvORYX83UfakY8qnsSqAxxA3pnmaABiVF07MYXbqC0DTQwZPGsQoTTO1GYpwlZw2tXxm4eGyek3GBRUaqiiLkogxlA3HPkkQf7WWu9LgRUdAmL2578PTk2pTrammZGSh5ePnW6sCZ5Q3Ch5ZLl0T5nnjRispF3Y202K6gANWk1BYW6lkYG7pjBYhs4yVCrCPakTCMBAoZGYTVoTB9tdfBxSPpaSYfiXJlJLwIHM3eo6sdXQR+SPI12iIveio3MggJ5qxnKec3hKq7smXRZ26Cc0v3T87XrnkJogJsySqRGwO1u/5LbsAt2usIVr1vRFg3BKuvGx+78trcJF0mGswzxT317ZzyD0qQZV2DA+x0ZKKR4brkA7nTscJiiOgaAZq/NJwii4ZNDRNKik93a8JCm0ZRZtA9iEmE+GbYtJfPSnvL+L6FBD0PN2W0m3naQyaZhWQJKuOB4SxBz6ZEeAgnBa1WW+xML0nRANGQxCVb13RHinlZj9pIXvhrsdIK07kL3BrmWAle6odWQxmmjwh3/6q/7egw//a4bFPkeKRXwYWgxly+QWlueNyTu8Dr9JBmhucThSoNEMc6TqTE3VohebkS6pLGXvwOSy1A0yPls01l8X6xNSBhjyKKekfum1hVpxUe6clgazDrr8LeA0jVd7n/Z3Pwovox2G31uuFTmsViSx3oS4EXbRfs04IxCYk5cdgW+sdQuoeO6/xg+kqOqxyVcLlpW/82pbwMWEQQxjiEiW
 7zQMSr0k
 8agXKEAWK5ApnlFa2U3O3eSCgekMRsb/Gg4gYZkdN6Xb79s4K3SIDA91xLUj2Z7e74iYUkUHxdoIyEOLmJ9LvvyxwncQZ9porIk1rfBr9UwJl89Wc5wErzwrq9OaY45nSFfhSN4njznMouazUUIk9CMQDSt5S/ZpnGHSAUnXY85RuV1XkEAp0W9BS050ZqOw9WlNj6poi1ouN9gW7+1f1fl8cGox8xXrYZlxGqkO2Z+LmP8an8JNRyHXNY7Zzx0AlpVa5CZ0UC10WvYfxQet1fzz3OxcElQvxeRkUEGCgABleHtERnAuBm1ER9+w3DAY7L7rX6IfbDf8pw5f+JNsRZHEuuMnhRCt49PElInkC1Dl7otLNpov5WIReQjgC/EaoOZSstFXT+zOZFOAKrFMhdQmliUG3Efj1iSY/8IYCBowUQetQGOKobHYNTQAZMBd6a4j0Nde2aETFDAjHyTkwnNhWynUOR1UbbPCOqRe2987CthcXcIV2d8IWBbQqTrdWEw4OUAnbo15QMw64dEr5dnSSikoi0qMbgluUxIL7vVGA5h+ErowthgCSshuhL0OaIXVsBaafK7u0HEtV8JVTzxSjgx6G8U24Ay3xs7i0uMOp6K/aOJ7eyeCmTzXoId86gMT6H3b6y9tHDPLfzMbLHlXAwdl54RWKlxIujr8yh/vtvYXRfo7h8rKhJbYvoHTGlhnbMo575Vvj9CjwtKbi8loE6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On Wed, Dec 09, 2026 at 04:40:39PM +0100, Peter Zijlstra wrote:
[...]

> ISTR suggesting deprecating/removing fake numa support for x86 due to
> qemu and friends allowing spoofing all sorts of numa topologies in a
> more consistent manner.

As Mike suggested, I replied in the v2 thread [1] and asked about this
there. PTAL, thanks.

[1]: https://lore.kernel.org/all/20261210212707.G974e@cchengyang.duckdns.org/

-- 
Cheers,
Cheng-Yang

